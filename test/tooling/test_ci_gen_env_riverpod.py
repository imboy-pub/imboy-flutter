"""NEW-10: ci_gen_env.sh --check-riverpod 六类漂移分类与执行合同。

用 CI_GEN_ENV_BUILD_OVERRIDE 测试钩子以受控"生成器替身"驱动脚本，
在临时 git 仓构造最小 Riverpod 结构（源 + part 声明 + 产物 + build.yaml），
逐场景断言退出码与漂移报告路径。不依赖 flutter/build_runner、无网络、
无设备；全部写入 TemporaryDirectory。

脚本合同（与 .github/scripts/ci_gen_env.sh 对齐）：
- 顺序：生成前 snapshot → 生成（override 或真实 build_runner）→ restore 前比较；
- 脏树不得提前退出（负例必须在实际生成后判定，wrote/测试钩子证据在日志）；
- --check-riverpod 模式清 build_runner 增量缓存（增量跳过会掩盖手改产物）。
"""
import os
import shutil
import subprocess
import tempfile
import textwrap
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
SCRIPT = ROOT / '.github' / 'scripts' / 'ci_gen_env.sh'

SOURCE_TEMPLATE = textwrap.dedent("""\
    import 'package:flutter_riverpod/flutter_riverpod.dart';

    part '{stem}.g.dart';

    @riverpod
    String {stem_camel}(Ref ref) => 'x';
""")

PRODUCT_TEMPLATE = textwrap.dedent("""\
    // GENERATED CODE - DO NOT MODIFY BY HAND
    part of '{stem}.dart';

    String _${stem_camel}Hash() => r'{hash}';
""")

GOOD_HASH = 'aaaa1111bbbb2222cccc3333dddd4444eeee5555'


def _camel(stem: str) -> str:
    parts = stem.split('_')
    return parts[0] + ''.join(p.title() for p in parts[1:])


def _cleanup(repo: Path) -> None:
    shutil.rmtree(repo, ignore_errors=True)


class CiGenEnvRiverpodTestCase(unittest.TestCase):
    """Run ci_gen_env.sh --check-riverpod against synthetic repos."""

    def _init_repo(self, *, build_yaml_sources, source_stem,
                   product_present=True, product_tracked=True,
                   ignore_product=False, part_declaration=True,
                   product_hash=GOOD_HASH, allow_empty_snapshot=False,
                   annotated_source=True):
        """Build a minimal repo: source, (product), build.yaml, env templates."""
        repo = Path(tempfile.mkdtemp(prefix='ci-gen-env-riverpod-'))
        self.addCleanup(_cleanup, repo)
        (repo / '.github' / 'templates').mkdir(parents=True)
        (repo / '.github' / 'templates' / 'env_dev.dart').write_text('// t\n')
        (repo / '.github' / 'templates' / 'env_pro.dart').write_text('// t\n')
        (repo / 'lib' / 'config').mkdir(parents=True)  # 模板 cp 目标目录
        rel_src = f'lib/{source_stem}.dart'
        stem = Path(source_stem).name
        source = SOURCE_TEMPLATE.format(stem=stem, stem_camel=_camel(stem))
        if not annotated_source:
            source = source.replace('@riverpod\n', '')
        if not part_declaration:
            source = source.replace(f"part '{stem}.g.dart';\n\n", '')
        (repo / rel_src).parent.mkdir(parents=True, exist_ok=True)
        (repo / rel_src).write_text(source)
        rel_g = f'lib/{source_stem}.g.dart'
        if product_present:
            (repo / rel_g).write_text(
                PRODUCT_TEMPLATE.format(stem=stem, stem_camel=_camel(stem),
                                        hash=product_hash))
        # Classification cases need one valid tracked product so that only
        # their target fails, after the empty-snapshot guard and generation.
        if not allow_empty_snapshot and (
                not product_present or not product_tracked or ignore_product):
            stem_anchor = 'snapshot_anchor_provider'
            anchor = dict(stem=stem_anchor, stem_camel=_camel(stem_anchor))
            (repo / f'lib/{stem_anchor}.dart').write_text(
                SOURCE_TEMPLATE.format(**anchor))
            (repo / f'lib/{stem_anchor}.g.dart').write_text(
                PRODUCT_TEMPLATE.format(**anchor, hash=GOOD_HASH))
            build_yaml_sources = [*build_yaml_sources, f'lib/{stem_anchor}.dart']
        gitignore_lines = ['.env*', '.dart_tool/']
        if ignore_product:
            gitignore_lines.append(rel_g)
        (repo / '.gitignore').write_text('\n'.join(gitignore_lines) + '\n')
        (repo / 'build.yaml').write_text(
            'targets:\n  $default:\n    builders:\n      riverpod_generator:\n'
            '        enabled: true\n        generate_for:\n' +
            ''.join(f'          - {s}\n' for s in build_yaml_sources))
        env = dict(os.environ)
        env.pop('CI', None)
        env.pop('CI_GEN_ENV_BUILD_OVERRIDE', None)
        subprocess.run(['git', 'init', '-q'], cwd=repo, check=True, env=env)
        subprocess.run(['git', 'config', 'user.email', 't@example.invalid'],
                       cwd=repo, check=True, env=env)
        subprocess.run(['git', 'config', 'user.name', 't'], cwd=repo,
                       check=True, env=env)
        if ignore_product or product_tracked or not product_present:
            # 被忽略产物加不进索引；tracked 全量 add；missing 场景无产物可加
            subprocess.run(['git', 'add', '.'], cwd=repo, check=True, env=env)
        else:
            # untracked 场景：产物留在工作树不入索引
            subprocess.run(['git', 'add', '.', ':(exclude)' + rel_g],
                           cwd=repo, check=True, env=env)
        subprocess.run(['git', 'commit', '-qm', 'init'], cwd=repo, check=True, env=env)
        return repo, rel_g

    def _run(self, repo, override=None):
        env = dict(os.environ)
        env.pop('CI', None)
        if override is None:
            env.pop('CI_GEN_ENV_BUILD_OVERRIDE', None)
        else:
            env['CI_GEN_ENV_BUILD_OVERRIDE'] = override
        # macOS CI runners emit locale-dependent bytes in stderr; decode
        # explicitly so a stray non-UTF-8 byte cannot fail the contract test.
        return subprocess.run(
            ['bash', str(SCRIPT), '--check-riverpod'],
            cwd=repo, env=env, capture_output=True, text=True,
            encoding='utf-8', errors='replace')

    def _rewrite_cmd(self, rel_g: str, stem_camel: str) -> str:
        """Override that simulates the generator rewriting the product."""
        return (
            "printf '%s\\n' "
            "'// GENERATED CODE - DO NOT MODIFY BY HAND' "
            f"\"part of '{rel_g[len('lib/'):-len('.g.dart')]}.dart';\" "
            "'' "
            f"\"String _\\${stem_camel}Hash() => r'{GOOD_HASH}';\" "
            f"> {rel_g}"
        )

    # 1) 正例：工作树产物 == 生成器输出（override 为 no-op）→ exit 0
    def test_positive_passes(self):
        repo, rel_g = self._init_repo(
            build_yaml_sources=['lib/calc_provider.dart'],
            source_stem='calc_provider')
        proc = self._run(repo, override='echo "fake generator ran" > /dev/null')
        self.assertEqual(proc.returncode, 0, proc.stdout + proc.stderr)
        self.assertIn('[riverpod-drift] PASS', proc.stdout)
        self.assertIn('生成前 snapshot：1 个已跟踪产物', proc.stdout)

    # 2) stale：篡改 hash → 生成器重写正确值 → exit 1 并指出路径
    def test_stale_tampered_hash_fails_after_real_generation(self):
        repo, rel_g = self._init_repo(
            build_yaml_sources=['lib/calc_provider.dart'],
            source_stem='calc_provider')
        tampered = (repo / rel_g).read_text().replace(GOOD_HASH, 'deadbeef' * 5)
        (repo / rel_g).write_text(tampered)
        proc = self._run(repo, override=self._rewrite_cmd(rel_g, 'calcProvider'))
        self.assertEqual(proc.returncode, 1, proc.stdout + proc.stderr)
        self.assertIn('stale', proc.stdout)
        self.assertIn(rel_g, proc.stdout)
        # 实际生成证据（非 dirty 预检退出）
        self.assertIn('测试钩子', proc.stdout)

    # 3) missing：@riverpod 源无产物 → exit 1 missing
    def test_missing_product_fails(self):
        repo, rel_g = self._init_repo(
            build_yaml_sources=['lib/calc_provider.dart'],
            source_stem='calc_provider', product_present=False,
            product_tracked=False)
        proc = self._run(repo, override='true')
        self.assertEqual(proc.returncode, 1, proc.stdout + proc.stderr)
        self.assertIn('missing', proc.stdout)
        self.assertIn(rel_g, proc.stdout)

    # 4) 漏提交：产物存在但未 git add → exit 1 untracked
    def test_untracked_product_fails(self):
        repo, rel_g = self._init_repo(
            build_yaml_sources=['lib/calc_provider.dart'],
            source_stem='calc_provider', product_tracked=False)
        proc = self._run(repo, override='true')
        self.assertEqual(proc.returncode, 1, proc.stdout + proc.stderr)
        self.assertIn('untracked', proc.stdout)
        self.assertIn(rel_g, proc.stdout)

    # 5) 被忽略产物：.gitignore 排除 Riverpod 产物 → exit 1 ignored
    def test_ignored_product_fails(self):
        repo, rel_g = self._init_repo(
            build_yaml_sources=['lib/calc_provider.dart'],
            source_stem='calc_provider', product_tracked=False,
            ignore_product=True)
        proc = self._run(repo, override='true')
        self.assertEqual(proc.returncode, 1, proc.stdout + proc.stderr)
        self.assertIn('ignored', proc.stdout)
        self.assertIn(rel_g, proc.stdout)

    # 6) part owner 孤儿：产物在但 owner 缺 part 声明 → exit 1
    def test_part_owner_orphan_fails(self):
        repo, rel_g = self._init_repo(
            build_yaml_sources=['lib/calc_provider.dart'],
            source_stem='calc_provider', part_declaration=False)
        proc = self._run(repo, override='true')
        self.assertEqual(proc.returncode, 1, proc.stdout + proc.stderr)
        self.assertIn('part-owner 孤儿', proc.stdout)
        self.assertIn(rel_g, proc.stdout)

    # 7) generate_for 漏登记：产物源不在 build.yaml → exit 1
    def test_generate_for_missing_fails(self):
        repo, rel_g = self._init_repo(
            build_yaml_sources=['lib/other_provider.dart'],
            source_stem='calc_provider')
        proc = self._run(repo, override='true')
        self.assertEqual(proc.returncode, 1, proc.stdout + proc.stderr)
        self.assertIn('generate_for 漏登记', proc.stdout)
        self.assertIn('lib/calc_provider.dart', proc.stdout)

    # 8) 脏树不提前退出：无关脏文件在场，负例仍实际生成后判漂移
    def test_dirty_tree_does_not_short_circuit(self):
        repo, rel_g = self._init_repo(
            build_yaml_sources=['lib/calc_provider.dart'],
            source_stem='calc_provider')
        (repo / 'UNRELATED_DIRTY.txt').write_text('dirty\n')
        tampered = (repo / rel_g).read_text().replace(GOOD_HASH, 'deadbeef' * 5)
        (repo / rel_g).write_text(tampered)
        proc = self._run(repo, override=self._rewrite_cmd(rel_g, 'calcProvider'))
        self.assertEqual(proc.returncode, 1, proc.stdout + proc.stderr)
        self.assertIn('测试钩子', proc.stdout)  # 生成确实执行
        self.assertIn('stale', proc.stdout)
        self.assertIn(rel_g, proc.stdout)

    # 9) 非 _provider 后缀产物同样覆盖（11 个 *_page/*_notifier 类场景）
    def test_non_provider_suffix_covered(self):
        repo, rel_g = self._init_repo(
            build_yaml_sources=['lib/page/mine_page.dart'],
            source_stem='page/mine_page')
        proc = self._run(repo, override='true')
        self.assertEqual(proc.returncode, 0, proc.stdout + proc.stderr)
        self.assertIn('[riverpod-drift] PASS', proc.stdout)
        self.assertIn('生成前 snapshot：1 个已跟踪产物', proc.stdout)

    # 10) owner 自身与 part 文件都带 @riverpod 注解：同一产物只推导一次
    #     （去重回归——否则缺失/未跟踪会被重复报路径并多计 drift_count）
    def test_owner_and_part_annotation_deduped(self):
        repo, rel_g = self._init_repo(
            build_yaml_sources=['lib/calc_provider.dart'],
            source_stem='calc_provider', product_present=False,
            product_tracked=False)
        owner_src = repo / 'lib' / 'calc_provider.dart'
        owner_src.write_text(
            owner_src.read_text().replace(
                "part 'calc_provider.g.dart';\n",
                "part 'calc_provider.g.dart';\npart 'calc_detail.dart';\n"))
        (repo / 'lib' / 'calc_detail.dart').write_text(
            "@riverpod\nString calcDetail(Ref ref) => 'y';\n")
        proc = self._run(repo, override='true')
        self.assertEqual(proc.returncode, 1, proc.stdout + proc.stderr)
        self.assertEqual(proc.stdout.count('[riverpod-drift] missing'), 1,
                         proc.stdout)
        self.assertIn('漂移 1 处', proc.stdout + proc.stderr)

    def test_empty_snapshot_fails_before_generation(self):
        repo, _ = self._init_repo(
            build_yaml_sources=['lib/calc_provider.dart'],
            source_stem='calc_provider', product_present=False,
            allow_empty_snapshot=True)
        proc = self._run(repo, override='touch generator-ran')
        self.assertEqual(proc.returncode, 1, proc.stdout + proc.stderr)
        self.assertIn('snapshot 为空', proc.stderr)
        self.assertFalse((repo / 'generator-ran').exists())

    def test_empty_annotation_scan_fails_after_generation(self):
        repo, _ = self._init_repo(
            build_yaml_sources=['lib/calc_provider.dart'],
            source_stem='calc_provider', annotated_source=False)
        proc = self._run(repo, override='touch generator-ran')
        self.assertEqual(proc.returncode, 1, proc.stdout + proc.stderr)
        self.assertIn('期望产出集合为空', proc.stderr)
        self.assertTrue((repo / 'generator-ran').exists())


if __name__ == '__main__':
    unittest.main()
