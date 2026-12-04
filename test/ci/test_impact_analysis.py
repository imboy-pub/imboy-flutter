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
if __name__=='__main__': unittest.main()
