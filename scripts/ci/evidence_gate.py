#!/usr/bin/env python3
import argparse, datetime, json, sys
from pathlib import Path
REQUIRED={'scope','status','input_fingerprint','workflow_fingerprint','toolchain','source_commit','run_id','artifact_digest','provenance','expires_at'}
def main():
 p=argparse.ArgumentParser(); p.add_argument('--impact',required=True); p.add_argument('--receipts',required=True); p.add_argument('--expected',required=True); p.add_argument('--trusted-commits',default=''); p.add_argument('--output',default='ci-final-gate.json'); a=p.parse_args()
 impact=json.loads(Path(a.impact).read_text()); data=json.loads(Path(a.receipts).read_text()); expected=json.loads(Path(a.expected).read_text()); trusted=set(filter(None,a.trusted_commits.split(','))); accepted={}; errors=[]
 now=datetime.datetime.now(datetime.timezone.utc)
 for r in data.get('receipts',[]):
  missing=REQUIRED-set(r)
  if missing: errors.append('missing fields: '+','.join(sorted(missing))); continue
  scope=r['scope']
  if r['status']!='PASS': errors.append('non-PASS receipt: '+scope); continue
  if r['provenance'] not in {'fresh','inherited-from-trusted-main'}: errors.append('invalid provenance: '+scope); continue
  if r['provenance']=='fresh' and r['source_commit']!=impact['head']: errors.append('fresh receipt not bound to current HEAD: '+scope); continue
  if r['provenance']=='inherited-from-trusted-main' and r['source_commit'] not in trusted: errors.append('untrusted inheritance source: '+scope); continue
  exp=expected.get(scope,{})
  if r['input_fingerprint']!=exp.get('input_fingerprint'): errors.append('input fingerprint mismatch: '+scope); continue
  if r['workflow_fingerprint']!=exp.get('workflow_fingerprint'): errors.append('workflow fingerprint mismatch: '+scope); continue
  if r['toolchain']!=exp.get('toolchain'): errors.append('toolchain mismatch: '+scope); continue
  digest=str(r['artifact_digest'])
  if not digest.startswith('sha256:') or len(digest.split(':',1)[1])!=64: errors.append('invalid artifact digest: '+scope); continue
  try: expiry=datetime.datetime.fromisoformat(r['expires_at'].replace('Z','+00:00'))
  except Exception: errors.append('invalid expiry: '+scope); continue
  if expiry.tzinfo is None or expiry<=now: errors.append('expired receipt: '+scope); continue
  if scope in accepted: errors.append('duplicate scope: '+scope); continue
  accepted[scope]=r
 missing=sorted(set(impact['affected_scopes'])-set(accepted)); errors.extend('missing PASS receipt: '+x for x in missing)
 result={'schema_version':2,'head':impact['head'],'impact_fingerprint':impact['impact_fingerprint'],'required_scopes':impact['affected_scopes'],'accepted_scopes':sorted(accepted),'missing_scopes':missing,'errors':errors,'status':'PASS' if not errors else 'FAIL'}
 Path(a.output).write_text(json.dumps(result,indent=2)+'\n'); print(json.dumps(result,indent=2)); return 0 if not errors else 1
if __name__=='__main__': raise SystemExit(main())
