package require_labels

violation contains {"msg":msg, "details": {"missing_labels": missing}} if {
  required := {label | label := input.parameters.labels[_]}
  provided := {label | input.review.object.metadata.labels[label]}
  missing := required - provided
  count(missing) > 0
  msg := sprintf("Pods must have a '%v' label", [missing])
}