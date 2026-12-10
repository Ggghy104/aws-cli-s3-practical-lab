# 01 — AWS CLI installation

## Goal
Install AWS CLI v2 on Windows and verify that PowerShell can invoke it.

## Verify
~~~powershell
aws --version
Get-Command aws
~~~

The first command should print an AWS CLI version string. The second should resolve the executable. If PowerShell cannot find aws, reopen the terminal after installation so PATH changes are loaded.

## Help
~~~powershell
aws help
aws s3 help
aws s3api help
~~~

The high-level aws s3 commands simplify common file transfers. The lower-level aws s3api commands expose individual S3 API operations.

## Outcome
AWS CLI v2 was installed and used successfully in this lab.

## Security reminder
Installation does not authenticate you. Configure authentication separately, and never publish credentials or credential-file contents.
