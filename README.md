# Stygian Test Sandbox

A testing environment for Stygian data infrastructure agents running on AWS ECS Fargate, powered by OpenCode AI.

## Overview

This repository serves as a sandbox for testing Stygian's autonomous data infrastructure agents. Stygian agents execute data engineering tasks dispatched from the control plane via webhooks, Slack, or Telegram, with intelligent cost-aware delegation across multiple AI models.

## Key Features

- **Multi-tier AI Architecture**: Cost-optimized model routing (DeepSeek V3 → Sonnet → Opus)
- **Persistent Memory System**: Task history and learned patterns survive ECS restarts
- **Specialized Skills**: Domain-specific capabilities for dbt, Terraform, Airflow, and Snowflake
- **Advanced Verification**: Automated linting, evidence collection, and diff review
- **GitHub Integration**: Automated PR creation with comprehensive documentation

## Architecture

### Agent Hierarchy

| Agent Type | Model | Cost Tier | Purpose |
|------------|-------|-----------|---------|
| `researcher` | DeepSeek V3 | Tier 1 (10x cheaper) | File reads, searches, exploration |
| `implementer` | Sonnet | Tier 2 | Code changes, file writing |
| `reviewer` | Sonnet | Tier 2 | Diff review, correctness checks |
| `deep-analysis` | Opus | Tier 3 (5x expensive) | Complex debugging, architecture |

### Core Components

- **Agent Controller** (`AGENTS.md`): Runtime behavior and workflow definitions
- **OpenCode Config** (`opencode.json`): Model routing and permission rules
- **Memory System** (`memory/`): Persistent learning across task executions
- **Skills Library** (`.opencode/skills/`): Domain-specific expertise modules
- **Verification Tools** (`/opt/agent/verification/`): Quality gates and evidence collection

## Getting Started

### Prerequisites

This agent runs on AWS ECS Fargate with:
- Git, GitHub CLI (authenticated)
- Python 3, Node.js, Terraform
- dbt, sqlfluff, aws-cli, snowsql
- OpenCode AI runtime

### Configuration

The agent is configured via:

1. **OpenCode Configuration** (`opencode.json`)
   - Model definitions and cost tiers
   - Tool permissions and safety limits
   - Agent behavior specifications

2. **Agent Instructions** (`AGENTS.md`)
   - Workflow definitions for code changes
   - Memory system usage patterns
   - Cost-aware delegation rules

### Webhook Integration

Send tasks via webhook to `/test`:

```json
{
  "source": "test",
  "client_id": "stygian-internal",
  "message": "Your task description here"
}
```

## Development Workflow

### For Simple Tasks
```
1. Create branch: agent/<description>
2. Make changes
3. Commit with conventional format
4. Run lint check
5. Push and create PR
```

### For Complex Tasks
```
1. Gather context (read REPO_MAP.md, use retrieve-context)
2. Create branch: agent/<description>
3. Make changes (delegate to implementer if needed)
4. Commit with conventional format
5. Run lint verification
6. Spawn reviewer for non-trivial changes
7. Push and create PR with evidence
```

## Memory System

The agent maintains persistent memory across restarts:

- **`MEMORY.md`**: Procedural rules and learned conventions
- **`CAUSAL.md`**: Diagnosed failure patterns and solutions
- **`YYYY-MM-DD.md`**: Daily task logs

Memory files are stored in the `memory/` directory and survive ECS task restarts via EFS.

## Available Skills

Specialized capabilities loaded dynamically:

| Skill | Purpose |
|-------|---------|
| `model-hierarchy` | Cost-optimized AI routing |
| `dbt-diagnosis` | dbt model failure analysis |
| `airflow-triage` | MWAA/DAG failure debugging |
| `terraform-review` | Infrastructure change review |
| `snowflake-optimization` | Query and cost optimization |
| `schema-migration` | Backward-compatible schema changes |

## Tools and Utilities

### Verification Pipeline
- **Lint Check**: `/opt/agent/verification/lint_output.sh`
- **Evidence Collection**: `/opt/agent/verification/evidence_collector.sh`
- **Full Pipeline**: `python3 /opt/agent/verification/run_pipeline.py`

### Search and Analysis
- **Context Retrieval**: `retrieve-context "query"`
- **Structural Search**: `sg --pattern "PATTERN" --lang sql .`
- **Fast File Find**: `fd "pattern" .`
- **Fast Grep**: `rg "pattern" .`

### dbt Integration
- **Manifest Query**: `manifest-query <command> <model>`
- **Target Isolation**: `/opt/agent/verification/dbt_target_isolate.sh`
- **Log Parsing**: `parse-logs <format> <path>`

## Contributing

### Code Changes

1. All branches follow `agent/<short-description>` naming
2. Use conventional commits: `type(scope): description`
3. Run lint verification before pushing
4. Include evidence for data model changes
5. PRs require reviewer approval for complex changes

### Documentation

- Update `MEMORY.md` for new procedural rules
- Add to `CAUSAL.md` for confirmed failure patterns
- Document daily work in `YYYY-MM-DD.md`

## Safety Features

- Automatic credential scanning
- Destructive command blocking
- File size and content validation
- Branch naming enforcement
- Cost monitoring and alerts

## Repository Structure

```
.
├── AGENTS.md              # Agent runtime instructions
├── opencode.json          # OpenCode configuration
├── REPO_MAP.md            # Auto-generated codebase summary
├── memory/                # Persistent agent memory
│   ├── MEMORY.md         # Procedural rules
│   ├── CAUSAL.md         # Failure patterns
│   └── YYYY-MM-DD.md     # Daily logs
├── .opencode/            # OpenCode runtime
│   ├── skills/           # Specialized capabilities
│   └── agents/           # Agent definitions
└── .github/              # GitHub configuration
    └── FUNDING.yml       # Sponsorship info
```

## License

This project is part of the Stygian data infrastructure platform.

---

**Stygian Agent** - Autonomous data infrastructure with intelligent cost optimization