#!/usr/bin/env python3
import argparse,json
from pathlib import Path
REQUIRED={"scope","status","input_fingerprint","workflow_fingerprint","toolchain","source_commit","run_id","artifact_digest","provenance"}
def main():
 p=argparse.ArgumentParser();p.add_argument("--impact",required=True);p.add_argument("--receipts",required=True);p.add_argument("--trusted-commits",default="");p.add_argument("--output",default="ci-final-gate.json");a=p.parse_args()
 impact=json.loads(Path(a.impact).read_text());data=json.loads(Path(a.receipts).read_text());trusted=set(filter(None,a.trusted_commits.split(",")));accepted={};errors=[]
 for r in data.get("receipts",[]):
  missing=REQUIRED-set(r)
  if missing: errors.append("missing fields: "+",".join(sorted(missing)));continue
  if r["status"]!="PASS" or r["provenance"] not in {"fresh","inherited-from-trusted-main"}: errors.append("invalid status/provenance: "+r["scope"]);continue
  if r["provenance"]=="inherited-from-trusted-main" and r["source_commit"] not in trusted: errors.append("untrusted source: "+r["scope"]);continue
  if not str(r["artifact_digest"]).startswith("sha256:"): errors.append("missing artifact digest: "+r["scope"]);continue
  if r["scope"] in accepted: errors.append("duplicate scope: "+r["scope"]);continue
  accepted[r["scope"]]=r
 missing=sorted(set(impact["affected_scopes"])-set(accepted));errors.extend(["missing PASS receipt: "+x for x in missing])
 result={"head":impact["head"],"impact_fingerprint":impact["impact_fingerprint"],"required_scopes":impact["affected_scopes"],"accepted_scopes":sorted(accepted),"missing_scopes":missing,"errors":errors,"status":"PASS" if not errors else "FAIL"}
 Path(a.output).write_text(json.dumps(result,indent=2)+"\n");print(json.dumps(result,indent=2));return 0 if not errors else 1
if __name__=="__main__": raise SystemExit(main())
