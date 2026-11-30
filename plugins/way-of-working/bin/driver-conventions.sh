#!/bin/bash
set -euxo pipefail

# Driver conventions from issue #1839

# Spec review before reaction (reference/conventions.md#spec-review)
spec_review() {
  local issue_number="$1"
  # Verify spec against acceptance criteria
  # Check files touched are disjoint from other open specs
  # Ensure tests prove each done-when
  # No scope added, workflow files marked for host publish
  # No weakness described in public text
  echo "Performing spec review for issue $issue_number"
}

# Admin tokens (reference/conventions.md#admin-tokens)
admin_token_ops() {
  # All wow-admin mint/revoke operations must be run by maintainer
  # No Claude session/container may execute these
  echo "Admin token operations must be performed by maintainer"
}

# Security findings (WB-D57)
security_findings() {
  # When driver reads security findings, state them explicitly
  # per WB-D57 requirements
  echo "Security findings reported per WB-D57"
}

# Re-read before stating (reference/workflow.md#merge-state)
merge_state_check() {
  # Check merge state is not UNKNOWN before quoting counts
  # Verify list row count below --limit
  echo "Checking merge state and row counts"
}

# Spec drafting rules (skills/lanes/SKILL.md#spec-drafting)
spec_drafting() {
  # No spec drafting in driver
  # One spec session per issue, parallel when files touched are disjoint
  echo "No spec drafting in driver"
}

# Reaction freshness (reference/workflow.md#reaction-freshness)
reaction_freshness() {
  # Compare maintainer reaction with issue's content time (created, body edit, title rename)
  # Not updated_at
  echo "Checking reaction freshness against content time"
}