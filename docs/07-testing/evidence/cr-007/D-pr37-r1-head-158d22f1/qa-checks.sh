#!/usr/bin/env bash
# 品保 PR #38 head run 46577913581 判讀腳本（只讀本目錄檔案）
cd "$(dirname "$0")"
for j in sast-gosec sca-govulncheck unit-test secrets-gitleaks; do f=job-$j.log
 echo "== $j"
 echo "spec1.27.4=$(grep -c 'Setup go version spec 1.27.4' $f) goversion=$(grep -c 'go version go1.27.4 linux/amd64' $f) GOVERSION=$(grep -c "GOVERSION='go1.27.4'" $f) GOROOT=$(grep -c "GOROOT='/opt/hostedtoolcache/go/1.27.4/x64'" $f) GOTOOLCHAIN_local=$(grep -c "GOTOOLCHAIN='local'" $f) GOTOOLCHAIN_auto=$(grep -c "GOTOOLCHAIN='auto'" $f)"
 echo "neg1.27.3=$(grep -cE 'go1\.27\.3|go-1\.27\.3|spec 1\.27\.3|/go/1\.27\.3/' $f) switch_download=$(grep -cE 'switching to go|downloading go1\.' $f) assert_out=$(grep -c 'go env GOVERSION=go1.27.4' $f) datarace=$(grep -c 'WARNING: DATA RACE' $f)"
 grep -oE 'setup-go-Linux-x64-[a-z0-9]+-go-[0-9.]+-[0-9a-f]{64}' $f | sort -u
done
echo "== L4"; grep -cP 'mod\tgithub.com/securego/gosec/v2\tv2.30.0\th1:67aF6LHa7SAL6QEc4es857GrXTT50gUqmrl0XPhtDx0=' job-sast-gosec.log; grep -c 'gosec h1 OK' job-sast-gosec.log
echo "== L5"; grep -c '"$(go env GOPATH)/bin/gosec" -fmt=text -no-fail=false -severity=high -tests ./...' job-sast-gosec.log; grep -E 'Files  :|Lines  :|Nosec  :|Issues :' job-sast-gosec.log | awk '{print $(NF-2),$(NF-1),$NF}'
echo "== L6"; grep -P '^sca-govulncheck\tRun govulncheck\t' job-sca-govulncheck.log > runvuln-step.txt
echo "NoVuln=$(grep -c 'No vulnerabilities found\.' runvuln-step.txt) alsoFound=$(grep -c 'This scan also found' runvuln-step.txt) GO-2026-6859(job)=$(grep -c GO-2026-6859 job-sca-govulncheck.log) VulnN(job)=$(grep -c 'Vulnerability #' job-sca-govulncheck.log)"
echo "== L7"; J=go-test-json/go-test.json
jq -r 'select(.Test!=null and (.Action=="pass" or .Action=="fail" or .Action=="skip"))|.Action' $J | sort | uniq -c
echo "pkg_fail=$(jq -r 'select(.Action=="fail" and .Test==null)|.Package' $J | wc -l) CT_pass=$(jq -r 'select(.Action=="pass" and .Test!=null and (.Test|test("^TestCT")))|.Test' $J | wc -l) CT_fail=$(jq -r 'select(.Action=="fail" and .Test!=null and (.Test|test("^TestCT")))|.Test' $J | wc -l) json_DATA_RACE=$(grep -c 'DATA RACE' $J)"
jq -r 'select(.Action=="pass" and .Test!=null)|"\(.Package) \(.Test)"' $J | LC_ALL=C sort | sha256sum
grep -c -- '--- PASS: TestENG011_PerSourceIsolationByPeerAddress' job-unit-test.log; grep -c 'go test -race -json ./...' job-unit-test.log
echo "== exit code lines"; grep -c 'exit code' job-*.log
