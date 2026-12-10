# Read-only S3 security report
# Requires AWS CLI v2, an authenticated session, and BUCKET_NAME.
# This script does not modify AWS resources.

$ErrorActionPreference = "Continue"
$Bucket = $env:BUCKET_NAME

if ([string]::IsNullOrWhiteSpace($Bucket)) {
    Write-Error "Set BUCKET_NAME before running this script."
    exit 1
}

Write-Host "`n===== S3 SECURITY REPORT =====" -ForegroundColor Cyan
Write-Host "Bucket: $Bucket"

Write-Host "`n1. VERSIONING"
aws s3api get-bucket-versioning --bucket $Bucket --output json

Write-Host "`n2. ENCRYPTION"
aws s3api get-bucket-encryption --bucket $Bucket --output json

Write-Host "`n3. PUBLIC ACCESS PROTECTION"
aws s3api get-public-access-block --bucket $Bucket --output json

Write-Host "`n4. BUCKET POLICY"
aws s3api get-bucket-policy --bucket $Bucket --query Policy --output text

Write-Host "`n5. LIFECYCLE CONFIGURATION"
aws s3api get-bucket-lifecycle-configuration --bucket $Bucket --output json

Write-Host "`n===== REPORT COMPLETE =====" -ForegroundColor Cyan
