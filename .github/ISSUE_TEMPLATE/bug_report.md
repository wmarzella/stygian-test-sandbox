---
name: Bug report
about: Create a report to help us improve Stygian agent infrastructure
title: '[BUG] '
labels: ['bug']
assignees: ''
---

# Bug Report

## Summary
A clear and concise description of what the bug is.

## Environment
- **Agent Type**: (build/plan/researcher/implementer/reviewer/deep-analysis)
- **Model**: (Haiku/Sonnet/Opus)
- **Platform**: (ECS Fargate/local/other)
- **Repository**: (primary/context repo name)
- **Branch**: 
- **Commit Hash**: 

## Steps to Reproduce
1. Go to '...'
2. Execute command '...'
3. Trigger webhook with payload '...'
4. See error

## Expected Behavior
A clear and concise description of what you expected to happen.

## Actual Behavior
A clear and concise description of what actually happened.

## Error Details

### Error Messages
```
Paste any error messages here
```

### Logs
```
Paste relevant log output here
```

### Stack Trace
```
Paste full stack trace if available
```

## Infrastructure Context
- **AWS Region**: 
- **ECS Task Definition**: 
- **IAM Role**: 
- **GitHub Token Status**: (authenticated/expired/missing)
- **Tool Access**: (git/gh/python3/node/terraform/dbt/sqlfluff/aws-cli/snowsql)

## Agent Configuration
```json
Paste relevant sections from opencode.json if applicable
```

## Task/Webhook Details
- **Source**: (Slack/Telegram/webhook)
- **Command**: 
- **Delegation Path**: (which agents were spawned)
- **Cost Tier**: (Haiku/Sonnet/Opus)

## Data Infrastructure Context
**Check all that apply:**
- [ ] dbt model compilation/execution
- [ ] Airflow/MWAA DAG failure  
- [ ] Terraform plan/apply
- [ ] Snowflake query optimization
- [ ] Schema migration
- [ ] Cost management issue
- [ ] GitHub PR/workflow issue

## Additional Context
Add any other context about the problem here, including:
- Related issues or PRs
- Workarounds attempted
- Impact on data pipelines
- Frequency of occurrence

## Screenshots/Attachments
If applicable, add screenshots to help explain your problem.

## Proposed Solution
If you have ideas on how to fix this, please share them here.

---

**For Stygian Team Use:**
- [ ] Reproduced locally
- [ ] Agent logs reviewed
- [ ] Cost impact assessed
- [ ] Fix implemented
- [ ] Tests added
- [ ] Documentation updated