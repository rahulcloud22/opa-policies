RULE="kubernetes/$1"

echo "Running tests for rule: $RULE"

ROOT_DIR="$(pwd)"

POLICY_DIR="$ROOT_DIR/$RULE"

docker run --rm -v "$POLICY_DIR:/policy" -w /policy openpolicyagent/opa:latest test .
# docker run --rm -v "$POLICY_DIR:/policy" -w /policy openpolicyagent/opa:latest eval --input input.json --data src.rego 'data'
