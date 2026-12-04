#!/usr/bin/env python3
import argparse, hashlib, json, subprocess
from pathlib import Path
RULES={
"backend":["src/","test/","include/","config/","api/","priv/migrations/","docker/","deploy/","Makefile","erlang.mk",".github/workflows/","scripts/"],
"flutter":["lib/","test/","integration_test/","assets/","pubspec.yaml","pubspec.lock","analysis_options.yaml","scripts/",".github/workflows/"],
"admin":["src/","tests/","scripts/","package.json","bun.lock","tsconfig","vite.config","playwright.config",".github/workflows/"]}
FULL=[".github/workflows/","scripts/ci/","Makefile","erlang.mk","pubspec.lock","bun.lock","Dockerfile","docker/","deploy/"]
def main():
 p=argparse.ArgumentParser();p.add_argument("--base",required=True);p.add_argument("--head",default="HEAD");p.add_argument("--repo-family",choices=RULES,required=True);p.add_argument("--output",default="ci-impact.json");a=p.parse_args()
 paths=sorted(set(filter(None,subprocess.check_output(["git","diff","--name-only","--diff-filter=ACDMRT",a.base+"..."+a.head],text=True).splitlines())))
 full=any(x==p or x.startswith(p) for x in paths for p in FULL)
 scopes=[]
 for scope in ({"backend":["compile","eunit","postgres","api-contract","security","release"],"flutter":["analyze","unit-test","codegen","api-contract","security","build"],"admin":["lint-typecheck","unit-test","e2e","api-contract","security","build"]}[a.repo_family]):
  scopes.append(scope)
 if full: affected=scopes
 else:
  affected=[]
  for path in paths:
   hits=[s for s in scopes if any(path==p or path.startswith(p) or p in path for p in RULES[a.repo_family])]
   if not hits: full=True; break
   affected.extend(hits)
  if full: affected=scopes
 report={"schema_version":1,"repo_family":a.repo_family,"base":a.base,"head":a.head,"changed_paths":paths,"affected_scopes":sorted(set(affected)),"full_suite_required":full,"impact_fingerprint":hashlib.sha256((a.repo_family+"\n"+a.base+"\n"+a.head+"\n"+"\n".join(paths)).encode()).hexdigest(),"policy":"conservative-v1; unknown/workflow/toolchain changes require full suite","note":"Impact classification is not a PASS receipt; skipping requires independently verified trusted evidence."}
 Path(a.output).write_text(json.dumps(report,indent=2)+"\n");print(json.dumps(report,indent=2))
if __name__=="__main__": main()
