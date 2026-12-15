import importlib.util, unittest
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
def load():
 s=importlib.util.spec_from_file_location('impact',ROOT/'scripts/ci/impact_analysis.py'); m=importlib.util.module_from_spec(s); s.loader.exec_module(m); return m
class ImpactTests(unittest.TestCase):
 def test_backend_qr_test_does_not_mark_api_contract_or_release(self):
  m=load(); scopes,full,_=m.classify(['test/api/qr_login_claim_acceptance_tests.erl'],'backend')
  self.assertFalse(full); self.assertIn('eunit',scopes); self.assertIn('postgres',scopes); self.assertNotIn('api-contract',scopes); self.assertNotIn('release',scopes)
 def test_workflow_change_forces_full_suite(self):
  m=load(); scopes,full,_=m.classify(['.github/workflows/backend-ci.yml'],'backend')
  self.assertTrue(full); self.assertEqual(set(m.RULES['backend']),set(scopes))
 def test_unknown_path_fails_open_to_full_suite(self):
  m=load(); scopes,full,reasons=m.classify(['random/unknown.file'],'admin')
  self.assertTrue(full); self.assertTrue(reasons); self.assertEqual(set(m.RULES['admin']),set(scopes))
 def test_flutter_codegen_entrypoint_classified(self):
  # NEW-10：校验入口 ci_gen_env.sh 变更显式归类 codegen（不再仅靠
  # unclassified 兜底 full），产物/配置/锁仍由既有 patterns 覆盖。
  m=load()
  scopes,full,_=m.classify(['.github/scripts/ci_gen_env.sh'],'flutter')
  self.assertIn('codegen',scopes)
  scopes2,full2,_=m.classify(['lib/page/chat/chat/chat_provider.g.dart','build.yaml'],'flutter')
  self.assertIn('codegen',scopes2); self.assertFalse(full2)
  # 锁文件变更仍强制 full suite（既有设计，NEW-10 不放宽）
  _,full3,_=m.classify(['pubspec.lock'],'flutter')
  self.assertTrue(full3)
 def test_missing_base_requires_full_suite(self):
  # NEW-10：base 不可解析（如 force-push 删除 / 空 event.before）不得产出
  # 空报告——full_suite_required=True 并写明原因。
  import json, subprocess, tempfile
  with tempfile.TemporaryDirectory() as td:
   subprocess.run(['git','init','-q',td],check=True)
   out=Path(td)/'impact.json'
   r=subprocess.run(['python3',str(ROOT/'scripts/ci/impact_analysis.py'),'--repo-family','flutter','--base','deadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeef','--head','HEAD','--output',str(out)],cwd=ROOT,capture_output=True,text=True)
   self.assertEqual(r.returncode,0,r.stderr)
   data=json.loads(out.read_text())
   self.assertTrue(data['full_suite_required'])
   self.assertTrue(any('missing/unusable base' in x for x in data['full_suite_reasons']))
 def test_no_diffable_range_requires_full_suite(self):
  # NEW-10：schedule/dispatch 场景 base==head（空 diff）不得输出空影响
  # 报告——full_suite_required=True。
  import json, subprocess, tempfile
  with tempfile.TemporaryDirectory() as td:
   repo=Path(td); subprocess.run(['git','init','-q',str(repo)],check=True)
   subprocess.run(['git','config','user.email','t@example.invalid'],cwd=repo,check=True)
   subprocess.run(['git','config','user.name','t'],cwd=repo,check=True)
   (repo/'README.md').write_text('x\n')
   subprocess.run(['git','add','.'],cwd=repo,check=True); subprocess.run(['git','commit','-qm','init'],cwd=repo,check=True)
   sha=subprocess.check_output(['git','rev-parse','HEAD'],cwd=repo,text=True).strip()
   out=repo/'impact.json'
   r=subprocess.run(['python3',str(ROOT/'scripts/ci/impact_analysis.py'),'--repo-family','flutter','--base',sha,'--head',sha,'--output',str(out)],cwd=repo,capture_output=True,text=True)
   self.assertEqual(r.returncode,0,r.stderr)
   data=json.loads(out.read_text())
   self.assertTrue(data['full_suite_required'])
   self.assertTrue(any('no diffable range' in x for x in data['full_suite_reasons']))
if __name__=='__main__': unittest.main()
