package require_labels

test_pod_with_team if {
  results := violation with input as {
    "parameters": {
      "label": ["team"]
    },
    "review": {
      "object": {
        "metadata": {
          "labels": { "team": "test" }
        }
      }
    }
  }
  count(results) == 0
}

test_pod_without_team if {
  results := violation with input as {
    "parameters": {
      "labels": ["team"]
    },
    "review": {
      "object": {
        "metadata": {}
      }
    }
  }
  count(results) > 0
}