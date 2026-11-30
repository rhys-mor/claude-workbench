#!/bin/bash
set -euxo pipefail

# Test spec review process
test_spec_review() {
  spec_review "1234"
  # Verify checks for acceptance criteria, file disjointness, etc.
}

# Test admin token operations
test_admin_token_ops() {
  admin_token_ops
  # Verify no Claude execution, maintainer-only operations
}

# Test security findings reporting
test_security_findings() {
  security_findings
  # Verify WB-D57 compliance
}

# Test merge state checks
test_merge_state_check() {
  merge_state_check
  # Verify UNKNOWN state handling and row count limits
}

# Test spec drafting rules
test_spec_drafting() {
  spec_drafting
  # Verify no drafting in driver, parallel session rules
}

# Test reaction freshness checks
test_reaction_freshness() {
  reaction_freshness
  # Verify content time comparison logic
}

test_spec_review
test_admin_token_ops
test_security_findings
test_merge_state_check
test_spec_drafting
test_reaction_freshness