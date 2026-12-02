set -euo pipefail
got="$(go env GOVERSION)"
echo "go env GOVERSION=${got}"
if [ "${got}" != "go1.27.4" ]; then echo "::error::expected go1.27.4, got ${got}"; exit 1; fi
