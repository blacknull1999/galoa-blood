#!/bin/bash
set -eo pipefail
A=$1
export GALOA_DATA="$PWD/data" GALOA_TOKEN=0123456789abcdef0123
"$A" version | grep -q 0.1.0
"$A" status --json | grep -q '"version":"0.1.0"'
"$A" voices | grep -q "Ngọc Linh"
(echo '{"jsonrpc":"2.0","id":1,"method":"tools/list"}'; sleep 2) | "$A" mcp | grep -q lean_search
"$A" serve --port 8733 &
P=$!
sleep 3
curl -fsS -H "Authorization: Bearer $GALOA_TOKEN" -d '{}' http://127.0.0.1:8733/v1/list | grep -q problems
test "$(curl -s -o /dev/null -w '%{http_code}' http://127.0.0.1:8733/v1)" = 401
kill $P
rm -rf "$GALOA_DATA"
echo passed
