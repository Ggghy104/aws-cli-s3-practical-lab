# 05 — S3 synchronization

## Goal
Synchronize a local directory with an S3 prefix, exclude temporary files, preview changes, and download remote contents.

## Prepare local paths
~~~powershell
$env:BUCKET_NAME = "replace-with-your-unique-bucket-name"
$LabPath = Join-Path $HOME "aws-cli-tutorial"
$SyncPath = Join-Path $LabPath "sync-demo"
$DownloadPath = Join-Path $LabPath "sync-download"

New-Item -ItemType Directory -Force -Path $SyncPath | Out-Null
New-Item -ItemType Directory -Force -Path $DownloadPath | Out-Null

"Notes for the S3 sync lab." | Set-Content (Join-Path $SyncPath "notes.txt")
"Initial report content." | Set-Content (Join-Path $SyncPath "report.txt")
"Temporary working file." | Set-Content (Join-Path $SyncPath "temporary.tmp")
~~~

## Preview local-to-S3 sync
~~~powershell
aws s3 sync $SyncPath "s3://$env:BUCKET_NAME/sync-demo/" --exclude "*.tmp" --dryrun
~~~

A dry run previews operations without transferring files.

## Perform sync
~~~powershell
aws s3 sync $SyncPath "s3://$env:BUCKET_NAME/sync-demo/" --exclude "*.tmp"
~~~

The lab uploaded text files while excluding the temporary .tmp file.

## Download from S3
~~~powershell
aws s3 sync "s3://$env:BUCKET_NAME/sync-demo/" $DownloadPath
Get-ChildItem $DownloadPath
~~~

The demonstration text files were downloaded successfully.

## Detect changes
After editing a local file, preview again:

~~~powershell
"Updated report content." | Set-Content (Join-Path $SyncPath "report.txt")
aws s3 sync $SyncPath "s3://$env:BUCKET_NAME/sync-demo/" --exclude "*.tmp" --dryrun
~~~

The preview identified the changed report as an update candidate.

## Understand --delete
The --delete option removes destination objects absent from the source. It can be destructive if either path is wrong or incomplete.

~~~powershell
aws s3 sync $SyncPath "s3://$env:BUCKET_NAME/sync-demo/" --exclude "*.tmp" --delete --dryrun
~~~

Review every proposed deletion before removing --dryrun. In this lab, a dry run without the exclusion showed the local temporary file as an upload candidate; it was not deleted.

## Bandwidth configuration
A bandwidth limit was configured on the development profile:

~~~powershell
aws configure set max_bandwidth 1MB/s --profile development
aws configure get max_bandwidth --profile development
~~~

The setting returned 1MB/s. It was not confirmed as unset afterward. This affects CLI transfer behavior for that profile, not the bucket itself.
