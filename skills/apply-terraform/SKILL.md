---
name: apply-terraform
description: Plan, review and apply Terraform, OpenTofu or Terragrunt changes. Use when asked to plan or apply infrastructure, or to check it for drift.
---

# Apply Terraform

1. **Run it the way the repo documents:** its wrapper, container, credentials and versions.
2. **Save the plan to a file** outside the repo, and keep the complete output.
3. **Read every action, not just the totals.** Each one should follow from the code change.
   Look hardest at replacements, deletions, and changes to access or stored data. Anything
   unexplained may be drift: find out before going further.
4. **Summarise the plan and get approval**: what will change, what could be interrupted, and
   what can't be undone.
5. **Apply that saved plan.** If the code or the state has changed since, plan again.
6. **Verify.** A new plan should show no changes, and the thing itself should work.
7. **Delete the plan file**, since it can contain secrets.

If the state is locked, find out who holds the lock and whether they're still running before
releasing it. If an apply fails partway, plan again to see what was actually created.
