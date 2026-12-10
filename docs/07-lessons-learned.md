# 07 — Lessons learned and lab status

## What this lab covered
This practical introduction to AWS CLI from Windows PowerShell used Amazon S3 as its main service. It reinforced the difference between CLI configuration, authentication, and authorization for individual API actions.

## Completion record

| Exercise | Status | Evidence / note |
|---|---|---|
| Install AWS CLI v2 | Complete | CLI used successfully |
| Default-profile authentication | Complete | Initial STS identity check succeeded |
| Named profiles | Partial | Profiles listed; development STS check returned NoCredentials |
| Bucket and object operations | Complete | S3 operations performed |
| S3 sync and exclusions | Complete | Upload and download completed |
| Sync dry runs | Complete | Change preview and exclusion behavior tested |
| Bandwidth setting | Configured | 1MB/s returned; later unset not confirmed |
| Encryption and public-access block | Verified | SSE-S3/AES256 and four block flags observed |
| Versioning | Verified | Status returned as Enabled |
| Multiple object versions | Partially demonstrated | Two different uploads made; complete listing not captured |
| Bucket policy | Attempted / unverified | Final policy not independently inspected |
| Lifecycle configuration | Attempted / unverified | Final configuration not independently inspected |
| PowerShell report script | Prepared / unverified | Execution output not captured |
| Cross-service integration | Deferred | Intentionally not performed |

## Key lessons

### Authentication and profiles are different
A named profile is a configuration container. It does not guarantee usable credentials. Verify each profile with STS before using it.

### Permissions are action-specific
Permission to read a known object does not imply permission to list every bucket or perform administrative actions. Interpret AccessDenied in the context of the specific API action.

### Dry runs reduce risk
Use --dryrun before a sync that could overwrite or delete destination data. Review both paths carefully, especially when using --delete.

### Versioning changes deletion and storage behavior
Versioning can help recover earlier object states, but retained versions consume storage. A delete marker does not necessarily remove prior versions.

### Verify configuration changes
A successful command submission is not the same as confirming the final state. Follow changes with read-only inspection commands and retain sanitized output.

## Known limitations
- Named profile authentication was not fully resolved.
- Bucket policy and lifecycle final states were not independently verified.
- The full object-version listing was not captured cleanly.
- The PowerShell report script was prepared, but successful execution was not confirmed.
- No EC2, IAM role, Lambda, or API Gateway integration was performed in this project.

These limitations are recorded to keep the portfolio documentation accurate.

## Cost awareness and cleanup
S3 storage, requests, and retained versions may incur charges. Review bucket contents and version history before cleanup. Do not delete unrelated buckets or resources. Lifecycle rules do not guarantee immediate deletion.

## Next steps
A future project can resolve supported named-profile authentication, verify policy and lifecycle configurations, capture sanitized evidence, and separately implement a small cross-service integration lab.
