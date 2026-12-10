# 02 — AWS authentication and CLI configuration

## Goal
Configure the CLI region and output preferences, authenticate, and verify the active identity.

## Inspect configuration
~~~powershell
aws configure list
aws configure list-profiles
aws sts get-caller-identity
~~~

The STS identity response confirms which AWS identity the CLI is using. Redact account and identity details before sharing output.

## Session-based authentication
This lab used an AWS CLI sign-in session associated with an assumed role. It did not rely on manually created long-lived access keys. The absence of a credentials file was expected for this session-based setup.

Do not create static access keys just to make a credentials file appear. Use the authentication flow approved for your account.

## Configure named profiles
The working region was eu-north-1.

~~~powershell
aws configure set region eu-north-1 --profile development
aws configure set output json --profile development

aws configure set region eu-north-1 --profile staging
aws configure set output table --profile staging

aws configure list --profile development
aws configure list --profile staging
~~~

The profiles were created and listed successfully.

## Important profile-authentication finding
The lab set source_profile=default for the named profiles and attempted STS identity checks. The development profile returned NoCredentials. A source profile reference does not automatically make every kind of session-based login available as static source credentials. These profiles demonstrate configuration separation, not independently verified authenticated environments.

For real multi-account use, configure a supported role or SSO profile for the identity provider and verify each profile with STS before using it.

## Environment variable precedence
AWS_PROFILE was temporarily set to development, causing commands without an explicit profile to use that profile. Remove it from the current PowerShell session to return to default profile selection:

~~~powershell
Remove-Item Env:AWS_PROFILE -ErrorAction SilentlyContinue
aws configure list
aws sts get-caller-identity
~~~

## Key lesson
A profile can exist and contain region/output settings without having usable credentials. Verify authentication with STS before running resource-changing commands.
