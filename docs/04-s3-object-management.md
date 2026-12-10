# 04 — S3 object management

## Goal
Practice listing buckets, uploading and downloading objects, and inspecting metadata.

## Set variables
~~~powershell
$env:BUCKET_NAME = "replace-with-your-unique-bucket-name"
$LabPath = Join-Path $HOME "aws-cli-tutorial"
New-Item -ItemType Directory -Force -Path $LabPath | Out-Null
~~~

## List buckets and objects
~~~powershell
aws s3 ls
aws s3 ls "s3://$env:BUCKET_NAME/"
~~~

Listing all buckets requires permissions beyond access to a known bucket. An AccessDenied response to the first command does not necessarily mean object-level access is unavailable.

## Upload a file
~~~powershell
"Sample file created for the AWS CLI lab." |
  Set-Content -Path (Join-Path $LabPath "sample-file.txt")

aws s3 cp (Join-Path $LabPath "sample-file.txt") "s3://$env:BUCKET_NAME/sample-file.txt"
~~~

## Download a file
~~~powershell
$DownloadPath = Join-Path $LabPath "downloaded-sample-file.txt"
aws s3 cp "s3://$env:BUCKET_NAME/sample-file.txt" $DownloadPath
Get-Content $DownloadPath
~~~

## Inspect metadata
~~~powershell
aws s3api head-object `
  --bucket $env:BUCKET_NAME `
  --key "sample-file.txt"
~~~

Metadata can include content length, content type, ETag, and server-side encryption information.

## Delete carefully
In a versioned bucket, a normal delete may create a delete marker rather than permanently erase all versions. Confirm the bucket and key before deleting. Avoid broad recursive deletion commands unless the target and intended impact have been reviewed.
