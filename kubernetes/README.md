## Directory Structure

- **kubernetes/** - Kubernetes constraint templates and constraints
  - `exclude-namespaces-global.yaml` - Global namespace exclusion configuration
  - `require-labels/` - Constraint template and rules for enforcing required Kubernetes labels
    - `constraint_template.yaml.tmpl` - Gatekeeper constraint template definition
    - `constraint.yaml` - Constraint instance configuration
    - `src.rego` - Rego policy rules
    - `src_test.rego` - Rego policy tests

- **scripts/** - Utility scripts
  - `inject_rego.sh` - Script to inject Rego code into constraint templates
  - `test_rego.sh` - Script to test Rego policies

## Policy Rules

This repository includes policies for:
- **Required Labels** - Enforces mandatory Kubernetes labels on resources
