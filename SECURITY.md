# Security

This document covers the repository-specific security expectations for Firefly Browser contributors and maintainers.

## Secrets and Sensitive Data

- Never commit `.env`, signing credentials, private keys, notarization credentials, or any other secret material.
- Do not paste secrets into issues, pull requests, screenshots, or logs shared publicly.
- Keep local release credentials in `.env` and use `.env.example` as the template for required variables.
- Treat generated logs and exported artifacts as potentially sensitive until reviewed.

## Updates

Firefly checks the public GitHub releases API and opens the official release page only with user consent. It never installs updates automatically. Verify Developer ID signatures and notarization before distributing a production release.

## Release Credentials

The release scripts expect credentials in a local `.env` file. Depending on the workflow, this includes:

- `APPLE_ID`
- `TEAM_ID`
- `DEVELOPMENT_TEAM`
- `APP_SPECIFIC_PASSWORD_KEYCHAIN`
- `SIGNING_IDENTITY`
- `DEVELOPER_ID_PROFILE`

For the current release flow, see:

- `./scripts/build.sh`
- `./scripts/publish.sh`
- `./scripts/release.sh`

Contributors working on regular code or documentation changes should not need access to release credentials.

## Safe Working Practices

- Review `git status` and `git diff --cached` before every commit.
- Do not add private keys, provisioning profiles, or notarization credentials to the repository, even temporarily.
- Be careful when sharing crash logs, build logs, and environment output if they may include local paths, account identifiers, or signing details.
- Follow least-privilege access for Apple Developer and release infrastructure credentials.

## Reporting Security Issues

If you discover a security issue or accidental secret exposure, do not open a public issue with exploit details or credential contents. Contact the maintainer privately through GitHub so the issue can be handled without further exposure.
