# 03 — S3 bucket setup and configuration

## Goal
Create a bucket, set a reusable bucket variable, and inspect foundational configuration.

## Set region and bucket variable
Use a globally unique bucket name that you own:

~~~powershell
$env:AWS_DEFAULT_REGION = "eu-north-1"
$env:BUCKET_NAME = "replace-with-your-unique-bucket-name"
~~~

The original lab bucket name is intentionally omitted from this public documentation.

## Create the bucket
For eu-north-1, specify the location constraint:

~~~powershell
aws s3api create-bucket `
  --bucket $env:BUCKET_NAME `
  --region eu-north-1 `
  --create-bucket-configuration LocationConstraint=eu-north-1
~~~

If the bucket already exists and is owned by your account, inspect it instead of blindly rerunning creation.

## Inspect location and encryption
~~~powershell
aws s3api get-bucket-location --bucket $env:BUCKET_NAME
aws s3api get-bucket-encryption --bucket $env:BUCKET_NAME
~~~

The lab observed SSE-S3 encryption using AES256.

## Inspect public-access protection
~~~powershell
aws s3api get-public-access-block --bucket $env:BUCKET_NAME
~~~

All four bucket-level settings were observed as true: BlockPublicAcls, IgnorePublicAcls, BlockPublicPolicy, and RestrictPublicBuckets.

These controls reduce accidental public exposure but do not replace careful bucket policies and identity permissions.

## Important
Bucket names are globally unique within an AWS partition. Keep the name in an environment variable and check the active account and region before making changes.
