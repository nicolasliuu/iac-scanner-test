# IaC Scanner Test Repository

This repository contains intentional fake secrets for testing the IaC scanner pipeline.

## Test Secrets Included

This repository intentionally contains fake secrets in various formats to test detection:

1. **AWS Credentials** in `main.tf` - Hardcoded AWS access keys in Terraform provider
2. **Database Password** in `main.tf` - Hardcoded MySQL password  
3. **Environment Variables** in `.env` - Multiple API keys and tokens
4. **GitHub PAT** in `.env` - Real GitHub personal access token (read-only public repos)
5. **Version History** - Additional secrets in git history

## Purpose

This repository serves as a test case for the IaC scanner to verify:
- Secret detection across multiple file types
- Git history scanning capabilities
- End-to-end pipeline functionality
- Discord webhook notifications

## Warning

All secrets in this repository are fake examples except for the GitHub PAT which has minimal read-only permissions and should never be used in production.