---
name: determine-ci-permissions
description: Work out the complete, least-privilege permissions a CI job needs before it runs. Use when creating or changing a CI role, or when a pipeline is denied access.
---

# Determine CI permissions

Aim to get the whole set right at once, instead of adding one permission per failed run.

1. **List what the job does**, step by step, including the scripts and tools it calls. For
   infrastructure code, cover each resource's whole life: create, read, update, tag and delete.
2. **Add the indirect needs:** state storage and locks, encryption keys, registry sign-in, passing
   roles to services, and roles a service creates on first use.
3. **Look up the exact actions** in the provider's authorization reference. If the job has already
   run under a broader identity, compare with the audit log.
4. **Narrow the scope** to the job's own resources, by name or tag. The reference also says which
   actions can't be limited to a resource, and which condition keys each request really carries.
5. **Limit who can use it** to the specific repo, branch or environment. Keep read-only jobs, such
   as plans, on a separate role from jobs that write.
6. **Test before the pipeline does.** Simulate the calls that should succeed and some that should be
   refused. Simulators miss some cases, so finish with a real run.

When fixing a denial, check the rest of the job for the same gap before changing the role.

Report each permission with the step that needs it, and the reason for anything broad.
