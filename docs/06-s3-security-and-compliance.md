# 06 — S3 security and compliance checks

## Goal
Inspect encryption, public-access protections, versioning, and practice policy and lifecycle configuration.

## Encryption
~~~powershell
aws s3api get-bucket-encryption --bucket $env:BUCKET_NAME --output json
~~~

The lab verified server-side encryption with S3-managed keys (SSE-S3), reported as AES256.

## Block Public Access
~~~powershell
aws s3api get-public-access-block --bucket $env:BUCKET_NAME --output json
~~~

All four bucket-level Block Public Access options were observed as enabled. Review account-level settings and bucket policies as well when assessing exposure.

## Enable and verify versioning
~~~powershell
aws s3api put-bucket-versioning `
  --bucket $env:BUCKET_NAME `
  --versioning-configuration Status=Enabled

aws s3api get-bucket-versioning --bucket $env:BUCKET_NAME
~~~

The status response was Enabled.

Two different contents were uploaded to sync-demo/report.txt, demonstrating multiple writes to a versioned key. The table output from the version-listing command was not captured cleanly, so the complete version list is not claimed as independently verified.

For a clearer listing:

~~~powershell
aws s3api list-object-versions `
  --bucket $env:BUCKET_NAME `
  --prefix "sync-demo/report.txt" `
  --query "Versions[].{Key:Key,VersionId:VersionId,IsLatest:IsLatest,Size:Size}" `
  --output table
~~~

## Bucket policy exercise
A policy exercise was performed to deny requests when aws:SecureTransport is false. The step was reported as completed, but the final policy document and resulting state were not captured for independent verification.

Inspect the current policy:

~~~powershell
aws s3api get-bucket-policy --bucket $env:BUCKET_NAME --query Policy --output text
~~~

Check the principal, resource ARN, conditions, and effect before applying any policy. A restrictive policy can unexpectedly block legitimate access.

## Lifecycle exercise
A lifecycle configuration exercise was attempted for a demonstration prefix, with expiration after 365 days. The final configuration was not independently verified.

~~~powershell
aws s3api get-bucket-lifecycle-configuration --bucket $env:BUCKET_NAME
~~~

Lifecycle expiration is asynchronous, not immediate cleanup. In a versioned bucket, noncurrent versions need separate lifecycle handling if they should expire. Check retention requirements first.

## Security checklist
- [x] SSE-S3 encryption observed.
- [x] All four bucket-level public-access block settings observed as enabled.
- [x] Versioning status observed as enabled.
- [ ] Bucket policy final state independently verified.
- [ ] Lifecycle configuration final state independently verified.
- [ ] Object-version listing captured and reviewed.

See scripts/s3-security-report.ps1 for a read-only inspection helper. Its successful execution was not independently confirmed during this lab.
