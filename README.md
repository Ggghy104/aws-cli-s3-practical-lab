# AWS CLI and Amazon S3 Practical Lab

A hands-on AWS CLI project completed in Windows PowerShell. It covers CLI installation, session-based authentication, profiles, S3 object operations, synchronization, queries, and foundational security checks.

> Learning portfolio project. This documents a practical lab, not a production deployment.

## Environment

| Item | Value |
|---|---|
| Shell | Windows PowerShell |
| CLI | AWS CLI v2 |
| Region | eu-north-1 |
| Main service | Amazon S3 |
| Authentication | Session-based AWS CLI sign-in / assumed role |

Sensitive account identifiers, session ARNs, and credentials are intentionally excluded. The original bucket name is also omitted; use the BUCKET_NAME environment variable in examples.

## Objectives

- Install and verify AWS CLI v2.
- Configure the CLI region and inspect profiles.
- Verify the active identity with AWS STS.
- Create and inspect an S3 bucket.
- Upload, download, list, and inspect objects.
- Synchronize local and S3 paths with exclusions and dry runs.
- Review encryption, public-access blocking, and versioning.
- Prepare a repeatable PowerShell security report.

## Results

| Area | Status |
|---|---|
| CLI installation | Completed |
| Initial default-profile STS check | Successful |
| Named profiles | Created; separate authentication not successful |
| S3 bucket and object operations | Completed |
| S3 sync, exclusions, and dry runs | Completed |
| SSE-S3 encryption and public-access block | Verified |
| Versioning | Enabled; status verified |
| Bucket policy and lifecycle exercises | Attempted; final state not independently verified |
| PowerShell report script | Prepared; execution not independently verified |
| Cross-service integration | Intentionally deferred |

## Repository structure

~~~text
.
├── README.md
├── docs/
│   ├── 01-aws-cli-installation.md
│   ├── 02-aws-authentication-and-configuration.md
│   ├── 03-s3-bucket-setup.md
│   ├── 04-s3-object-management.md
│   ├── 05-aws-s3-sync.md
│   ├── 06-s3-security-and-compliance.md
│   └── 07-lessons-learned.md
├── scripts/
│   └── s3-security-report.ps1
├── screenshots/
│   └── .gitkeep
└── .gitignore
~~~

## Quick start

Set your bucket name in the current PowerShell session:

~~~powershell
$env:AWS_DEFAULT_REGION = "eu-north-1"
$env:BUCKET_NAME = "replace-with-your-unique-bucket-name"

aws --version
aws sts get-caller-identity
aws s3api get-bucket-location --bucket $env:BUCKET_NAME
~~~

The last command assumes the bucket exists and your active identity can inspect it. Follow the numbered documents for the full workflow.

## Security and cost notes

The lab observed SSE-S3 encryption (AES256), all four bucket-level Block Public Access settings enabled, and versioning enabled. The bucket policy and lifecycle final states still need independent verification.

S3 storage, requests, and retained object versions may incur charges. Lifecycle expiration is not immediate cleanup. Review the bucket and its versions before removing lab resources; do not delete unrelated buckets. Never commit credentials, tokens, session details, account identifiers, or unredacted screenshots.

## Lab status and limitations

See docs/07-lessons-learned.md for the detailed completion record. Named profile authentication did not work with the attempted source_profile arrangement. Two different object contents were uploaded to a versioned key, but the full version listing was not captured cleanly. The security-report script was prepared, but its execution output was not captured. EC2/IAM/Lambda cross-service integration was deferred by choice.
