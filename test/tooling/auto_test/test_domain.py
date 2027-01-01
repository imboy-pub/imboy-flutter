"""Step 9 tooling tests: domain matrix / fixtures contract（DOM-002 / DOM-003 面）。

覆盖：
- matrix 连续生成两次字节一致；--check 只比较；真实 target 存在性。
- 启用 feature 无 capability 映射 => 报错；缺 app/backend target 未标 BLOCKED => 报错。
- 证据等级下调 / D 级填充 => 报错。
- fixtures contract 六匿名账号 + 互异设备身份 + 无凭证字段。
"""
from __future__ import annotations

import json
import os
import sys
import tempfile
import unittest
from unittest.mock import patch
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / 'scripts'))

from auto_test_lib import domain  # noqa: E402

FIXTURES_DOC = json.loads((ROOT / 'test' / 'auto_test' / 'fixtures_contract.json').read_text(encoding='utf-8'))


class BackendRootSelectionTest(unittest.TestCase):
    def test_explicit_backend_applies_to_manifest_discovery_and_validation(self):
        with tempfile.TemporaryDirectory() as tmp:
            base = Path(tmp)
            app = base / 'imboyapp'
            sibling = base / 'imboy'
            explicit = base / 'candidate'
            app.mkdir()
            for backend, feature in ((sibling, 'sibling_feature'),
                                     (explicit, 'candidate_feature')):
                (backend / 'config').mkdir(parents=True)
                (backend / domain.MANIFEST_REL).write_text(
                    json.dumps({'selected_features': [feature]}), encoding='utf-8')
                (backend / 'test').mkdir()
                (backend / 'test' / (feature + '.erl')).touch()
                (backend / 'Makefile').write_text(feature + ':\n', encoding='utf-8')
            globs = ['test/*.erl', 'make:sibling_feature', 'make:candidate_feature']
            with patch.dict(os.environ):
                os.environ.pop('IMBOY_BACKEND_ROOT', None)
                self.assertEqual(domain.load_selected_features(app), ['sibling_feature'])
                self.assertEqual(domain._backend_targets(app, globs),
                                 ['make:sibling_feature', 'test/sibling_feature.erl'])
            with patch.dict(os.environ, {'IMBOY_BACKEND_ROOT': str(explicit)}):
                self.assertEqual(domain.load_selected_features(app), ['candidate_feature'])
                self.assertEqual(domain._backend_targets(app, globs),
                                 ['make:candidate_feature', 'test/candidate_feature.erl'])
                matrix = {'capabilities': [
                    {'capability_id': 'synthetic', 'backend_targets':
                     ['test/candidate_feature.erl', 'test/sibling_feature.erl']}]}
                errors = domain.validate_domain(app, matrix)
                self.assertTrue(any('backend target 不存在' in e and
                                    'test/sibling_feature.erl' in e for e in errors))
                self.assertFalse(any('backend target 不存在' in e and
                                     'test/candidate_feature.erl' in e for e in errors))
            with patch.dict(os.environ, {'IMBOY_BACKEND_ROOT': ''}):
                with self.assertRaises(ValueError):
                    domain.load_selected_features(app)
            with patch.dict(os.environ, {'IMBOY_BACKEND_ROOT': str(base / 'missing')}):
                with self.assertRaises(FileNotFoundError):
                    domain.load_selected_features(app)


    def test_preflight_route_drift_uses_explicit_backend_root(self):
        with tempfile.TemporaryDirectory() as tmp:
            base = Path(tmp)
            app = base / 'imboyapp'
            app.mkdir()
            explicit = base / 'candidate'
            (explicit / 'config').mkdir(parents=True)
            (explicit / domain.MANIFEST_REL).write_text(
                json.dumps({'selected_features': []}), encoding='utf-8')
            def fake_run(cmd, cwd=None, timeout=120):
                return {'command': ' '.join(cmd), 'exit_code': 0,
                        'stdout_tail': [], 'stderr_tail': []}
            with patch.dict(os.environ, {'IMBOY_BACKEND_ROOT': str(explicit)}), \
                    patch.object(domain, '_run', side_effect=fake_run) as run, \
                    patch.object(domain, '_probe_http', return_value={'reachable': False}), \
                    patch.object(domain, 'generate_domain_matrix', return_value={'capabilities': []}):
                snapshot = domain.collect_preflight_snapshot(app, base / 'output')
            self.assertEqual(run.call_args_list[0].kwargs['cwd'], explicit.resolve())
            self.assertEqual(snapshot['route_drift']['source_root'], str(explicit.resolve()))
            self.assertFalse(snapshot['backend']['identity_verified'])


class DomainGenerationTest(unittest.TestCase):
    """真实仓库：确定性 + 校验 + 在盘 --check。"""

    @classmethod
    def setUpClass(cls):
        cls.root = ROOT
        first = domain.generate_domain_matrix(cls.root)
        second = domain.generate_domain_matrix(cls.root)
        cls.first = first
        cls.first_text = domain.render_json(first)
        cls.second_text = domain.render_json(second)

    def test_deterministic_bytes(self):
        self.assertEqual(self.first_text, self.second_text)

    def test_disk_file_matches_check(self):
        self.assertEqual(domain.check_domain(self.root), [])

    def test_capability_and_feature_counts(self):
        self.assertEqual(len(self.first['capabilities']), 48)
        self.assertEqual(set(self.first['feature_mapping']),
                         set(domain.load_selected_features(ROOT)))
        for feature, item in self.first['feature_mapping'].items():
            self.assertEqual(item['disposition'], 'mapped', feature)
            self.assertTrue(item['capabilities'], feature)

    def test_capability_ids_are_unique(self):
        ids = [cap['capability_id'] for cap in self.first['capabilities']]
        self.assertEqual(len(ids), len(set(ids)))

    def test_all_capabilities_have_real_targets(self):
        for cap in self.first['capabilities']:
            self.assertTrue(cap['app_targets'], cap['capability_id'])
            self.assertTrue(cap['backend_targets'], cap['capability_id'])
            self.assertIsNone(cap['blocked_code'])
            for target in cap['app_targets']:
                self.assertTrue((self.root / target).is_file(), f'{cap["capability_id"]}: {target}')

    def test_level_distribution(self):
        levels = {c['required_evidence_level'] for c in self.first['capabilities']}
        self.assertTrue(levels <= {'A', 'B'})
        e2ee_true_chat = {'e2ee.c2c_olm', 'e2ee.c2g_megolm_roomkey', 'e2ee.multi_device_fanout',
                          'e2ee.attachment', 'e2ee.backup_recovery', 'e2ee.history_member_boundary',
                          'group.e2ee'}
        by_id = {c['capability_id']: c for c in self.first['capabilities']}
        for cap in e2ee_true_chat:
            self.assertEqual(by_id[cap]['required_evidence_level'], 'A', cap)

    def test_make_target_special_form(self):
        e2ee_caps = [c for c in self.first['capabilities'] if c['domain'] == 'e2ee']
        self.assertTrue(any('make:e2ee-verify' in c['backend_targets'] for c in e2ee_caps))


class DomainValidationTest(unittest.TestCase):
    def setUp(self):
        self.matrix = domain.generate_domain_matrix(ROOT)
        self.assertEqual(domain.validate_domain(ROOT, self.matrix), [])

    def _mutated(self):
        return json.loads(json.dumps(self.matrix))

    def _mapped_feature(self) -> str:
        """取当前 profile 实际启用的 feature 做变异（feature_mapping 只含 selected）。"""
        feature = next(iter(self.matrix['feature_mapping']), None)
        self.assertIsNotNone(feature, '当前 profile 的 feature_mapping 为空，无法做映射变异')
        return feature

    def test_feature_without_mapping(self):
        matrix = self._mutated()
        feature = self._mapped_feature()
        del matrix['feature_mapping'][feature]
        errors = domain.validate_domain(ROOT, matrix)
        self.assertTrue(any('无 capability 映射' in e and feature in e for e in errors), errors)

    def test_feature_mapping_dangling_capability(self):
        matrix = self._mutated()
        feature = self._mapped_feature()
        matrix['feature_mapping'][feature]['capabilities'] = ['ghost.no_such_capability']
        errors = domain.validate_domain(ROOT, matrix)
        self.assertTrue(any('指向不存在 capability' in e for e in errors), errors)

    def test_missing_capability_from_matrix(self):
        matrix = self._mutated()
        matrix['capabilities'] = [c for c in matrix['capabilities']
                                  if c['capability_id'] != 'e2ee.policy_gate']
        errors = domain.validate_domain(ROOT, matrix)
        self.assertTrue(any('缺少必须覆盖 capability: e2ee.policy_gate' in e for e in errors), errors)

    def test_duplicate_capability_id_rejected(self):
        matrix = self._mutated()
        cap = next(c for c in matrix['capabilities'] if c['capability_id'] == 'rtc.c2c_call')
        matrix['capabilities'].append(dict(cap))
        errors = domain.validate_domain(ROOT, matrix)
        self.assertIn('matrix capability_id 重复: rtc.c2c_call', errors)

    def test_missing_app_target_without_blocked(self):
        matrix = self._mutated()
        cap = next(c for c in matrix['capabilities'] if c['capability_id'] == 'e2ee.policy_gate')
        cap['app_targets'] = []
        errors = domain.validate_domain(ROOT, matrix)
        self.assertTrue(any('缺 app target 且未 BLOCKED' in e for e in errors), errors)

    def test_missing_backend_target_without_blocked(self):
        matrix = self._mutated()
        cap = next(c for c in matrix['capabilities'] if c['capability_id'] == 'org.lifecycle')
        cap['backend_targets'] = []
        errors = domain.validate_domain(ROOT, matrix)
        self.assertTrue(any('缺 backend target 且未 BLOCKED' in e for e in errors), errors)

    def test_nonexistent_targets_rejected(self):
        matrix = self._mutated()
        cap = next(c for c in matrix['capabilities'] if c['capability_id'] == 'moment.visibility')
        cap['app_targets'] = ['test/unit_test/ghost_test.dart']
        cap['backend_targets'] = ['test/logic/ghost_tests.erl']
        errors = domain.validate_domain(ROOT, matrix)
        self.assertTrue(any('app target 不存在' in e for e in errors), errors)
        self.assertTrue(any('backend target 不存在' in e for e in errors), errors)

    def test_level_downgrade_rejected(self):
        matrix = self._mutated()
        cap = next(c for c in matrix['capabilities'] if c['capability_id'] == 'e2ee.c2c_olm')
        cap['required_evidence_level'] = 'B'
        errors = domain.validate_domain(ROOT, matrix)
        self.assertTrue(any('证据等级低于类型最低值' in e for e in errors), errors)

    def test_level_d_rejected(self):
        matrix = self._mutated()
        cap = next(c for c in matrix['capabilities'] if c['capability_id'] == 'bot.webhook_delivery')
        cap['required_evidence_level'] = 'D'
        errors = domain.validate_domain(ROOT, matrix)
        self.assertTrue(any('非法证据等级' in e or 'D 级不得作为要求等级' in e for e in errors), errors)

    def test_blocked_marker_allows_missing_targets(self):
        matrix = self._mutated()
        cap = next(c for c in matrix['capabilities'] if c['capability_id'] == 'location.share')
        cap['app_targets'] = []
        cap['backend_targets'] = []
        cap['blocked_code'] = 'BLOCKED_PRODUCT_DRIFT'
        errors = domain.validate_domain(ROOT, matrix)
        self.assertFalse(any('target' in e for e in errors), errors)


class FeatureManifestMappingTest(unittest.TestCase):
    def test_selected_features_all_mapped(self):
        # profile 可裁剪（如 phase1_delivery 无 project/e2ee），只要求当前启用集全映射。
        selected = domain.load_selected_features(ROOT)
        self.assertTrue(selected, '当前 profile selected_features 为空')
        for feature in selected:
            self.assertIn(feature, domain.FEATURE_CAPABILITY_MAP, feature)
            self.assertTrue(domain.FEATURE_CAPABILITY_MAP[feature], feature)

    def test_project_feature_maps_all_six_project_capabilities(self):
        expected = {
            'project.create_update_status',
            'project.member_invite_remove_owner_transfer',
            'project.task_assign_status', 'project.milestone',
            'project.channel_link', 'project.aggregations_workspace_boundary',
        }
        self.assertEqual(set(domain.FEATURE_CAPABILITY_MAP.get('project', [])), expected)
        specs = [s for s in domain.CAPABILITY_SPECS
                 if s['capability_id'] in expected]
        self.assertEqual(len(specs), 6)
        self.assertTrue(all(s['feature_key'] == 'project' for s in specs))

    def test_rtc_feature_requires_c2c_device_and_signaling_evidence(self):
        matrix = domain.generate_domain_matrix(ROOT)
        self.assertEqual(domain.FEATURE_CAPABILITY_MAP.get('rtc'), [
            'rtc.c2c_call', 'rtc.signaling_negative', 'rtc.relay_force', 'rtc.feature_gate',
        ])
        cap = next(c for c in matrix['capabilities'] if c['capability_id'] == 'rtc.c2c_call')
        self.assertEqual(cap['feature_key'], 'rtc')
        self.assertEqual(cap['required_evidence_level'], 'A')
        self.assertIsNone(cap['blocked_code'])
        self.assertEqual(set(cap['requirements']), {
            'device.android', 'device.macos', 'backend.local', 'livekit',
            'fixture.disposable_account',
        })
        self.assertEqual(cap['fixture'], 'iso:user_device_a+user_device_b')
        self.assertTrue({
            'integration_test/rtc/c2c_call_matrix_a_side_test.dart',
            'integration_test/rtc/c2c_call_matrix_b_side_test.dart',
            'integration_test/rtc/rtc_negative_matrix_test.dart',
            'test/unit_test/page/chat/p2p_call_livekit_test.dart',
            'test/unit_test/page/chat/p2p_call_preview_test.dart',
            'test/unit_test/page/chat/p2p_call_floating_test.dart',
            'test/unit_test/widget/incoming_call_view_test.dart',
            'test/unit_test/page/chat/p2p_call_state_machine_test.dart',
            'test/unit_test/page/chat/webrtc_protocol_alignment_test.dart',
            'test/unit_test/service/message_webrtc_msgid_scoping_test.dart',
            'test/unit_test/rtc/rtc_strict_gate_test.dart',
            'test/unit_test/rtc/rtc_relay_stats_judge_test.dart',
            'test/unit_test/page/contact/people_info_rtc_feature_gate_test.dart',
        }.issubset(cap['app_targets']))
        self.assertEqual(set(cap['backend_targets']), {
            'test/api/rtc_room_handler_tests.erl',
            'test/logic/rtc_room_logic_tests.erl',
            'test/logic/webrtc_ws_logic_tests.erl',
        })
        self.assertNotIn('integration_test/rtc/rtc_group_regression_test.dart', cap['app_targets'])

    def test_rtc_negative_relay_and_gate_keep_required_evidence(self):
        matrix = domain.generate_domain_matrix(ROOT)
        expected = {
            'rtc.signaling_negative': {
                'level': 'B',
                'requirements': {'backend.local', 'fixture.disposable_account'},
                'app': {
                    'integration_test/rtc/rtc_negative_matrix_test.dart',
                    'test/unit_test/service/message_webrtc_msgid_scoping_test.dart',
                    'test/unit_test/page/chat/webrtc_protocol_alignment_test.dart',
                    'test/unit_test/component/chat/message_webrtc_builder_test.dart',
                },
                'backend': {
                    'test/logic/webrtc_ws_logic_tests.erl',
                    'test/logic/rtc_room_logic_tests.erl',
                },
            },
            'rtc.relay_force': {
                'level': 'A',
                'requirements': {'device.android', 'backend.local'},
                'app': {
                    'integration_test/rtc/rtc_relay_realdevice_test.dart',
                    'test/unit_test/rtc/rtc_relay_stats_judge_test.dart',
                },
                'backend': {'test/api/rtc_room_handler_tests.erl'},
            },
            'rtc.feature_gate': {
                'level': 'B',
                'requirements': {'backend.local'},
                'app': {
                    'test/unit_test/page/contact/people_info_rtc_feature_gate_test.dart',
                    'test/unit_test/page/chat/widget/extra_items_feature_gate_test.dart',
                    'test/unit_test/app_core/feature_flags/app_feature_registry_test.dart',
                    'test/unit_test/rtc/rtc_strict_gate_test.dart',
                    'test/unit_test/api/rtc_room_api_test.dart',
                    'test/unit_test/store/api/rtc_room_api_test.dart',
                    'integration_test/rtc/rtc_group_regression_test.dart',
                },
                'backend': {
                    'test/lib/imboy_feature_tests.erl',
                    'test/api/feature_gate_middleware_tests.erl',
                },
            },
        }
        for capability_id, evidence in expected.items():
            with self.subTest(capability_id=capability_id):
                capabilities = [c for c in matrix['capabilities']
                                if c['capability_id'] == capability_id]
                self.assertEqual(len(capabilities), 1)
                cap = capabilities[0]
                self.assertEqual(cap['feature_key'], 'rtc')
                self.assertEqual(cap['required_evidence_level'], evidence['level'])
                self.assertEqual(cap['disposition'], 'required')
                self.assertIsNone(cap['blocked_code'])
                self.assertTrue(evidence['requirements'].issubset(cap['requirements']))
                self.assertTrue(evidence['app'].issubset(cap['app_targets']))
                self.assertTrue(evidence['backend'].issubset(cap['backend_targets']))

    def test_feature_key_values_are_manifest_or_core(self):
        # CAPABILITY_SPECS 是跨 profile 全集：feature_key 只需属于已知 feature 全集或 core，
        # 不得要求每个 spec 的 feature 都在当前 profile 的 selected 中（profile 可裁剪）。
        known_features = set(domain.FEATURE_CAPABILITY_MAP)
        for spec in domain.CAPABILITY_SPECS:
            self.assertIn(spec['feature_key'], known_features | {'core'}, spec['capability_id'])


class FixturesContractTest(unittest.TestCase):
    """DOM-003：六匿名账号 + 互异设备身份 + 无凭证。"""

    def test_real_contract_valid(self):
        self.assertEqual(domain.validate_fixtures_contract(FIXTURES_DOC), [])

    def test_six_anonymous_accounts(self):
        aliases = sorted(a['alias'] for a in FIXTURES_DOC['accounts'])
        self.assertEqual(aliases, [
            'orgA_admin', 'orgA_member', 'orgA_nonmember', 'orgA_owner', 'orgB_member', 'orgB_owner',
        ])

    def test_device_identities_distinct_pair(self):
        devices = FIXTURES_DOC['device_identities']
        self.assertEqual(sorted(d['account_alias'] for d in devices), ['orgA_member', 'orgA_owner'])
        self.assertEqual(len({d['device_alias'] for d in devices}), 2)
        self.assertEqual({d['platform'] for d in devices}, {'android', 'macos'})

    def test_missing_account_rejected(self):
        bad = json.loads(json.dumps(FIXTURES_DOC))
        bad['accounts'] = bad['accounts'][:5]
        errors = domain.validate_fixtures_contract(bad)
        self.assertTrue(any('六匿名账号' in e for e in errors), errors)

    def test_credential_field_rejected(self):
        for key, value in (
            ('access_token', 'x'), ('password', 'x'), ('api_key', 'x'),
            ('private_key', 'x'), ('phone_number', '13800000000'),
        ):
            bad = json.loads(json.dumps(FIXTURES_DOC))
            bad['accounts'][0][key] = value
            errors = domain.validate_fixtures_contract(bad)
            self.assertTrue(any('凭证字段' in e for e in errors), (key, errors))

    def test_device_identity_must_be_owner_and_member(self):
        bad = json.loads(json.dumps(FIXTURES_DOC))
        bad['device_identities'] = [
            {'device_alias': 'user_device_a', 'account_alias': 'orgA_admin', 'platform': 'android'},
        ]
        errors = domain.validate_fixtures_contract(bad)
        self.assertTrue(any('device_identities' in e for e in errors), errors)

    def test_marker_and_namespace_rules_required(self):
        bad = json.loads(json.dumps(FIXTURES_DOC))
        del bad['run_marker_rule']
        errors = domain.validate_fixtures_contract(bad)
        self.assertTrue(any('run_marker_rule' in e for e in errors), errors)


if __name__ == '__main__':
    unittest.main()
