#!/usr/bin/env bash

PATH="kubernetes/$1"
REGO_FILE="src.rego"
TEMPLATE_FILE="constraint_template.yaml.tmpl"
OUTPUT_FILE="constraint_template.yaml"

/usr/bin/awk '
  /#src.rego/ {
    while ((getline line < "'"$PATH/$REGO_FILE"'") > 0) {
      print "             " line
    }
    close("'"$PATH/$REGO_FILE"'")
    next
  }
  { print }
' "$PATH/$TEMPLATE_FILE" > "$PATH/$OUTPUT_FILE"
