# amit-BMAD-BMM

**Beta Release** | AI-Driven Development Methodology Template

A hybrid methodology combining **BMad Method v6** strategic planning with an **Agile Agentic Framework** for execution-phase automation.

---

## What is This?

This template provides a complete AI-assisted software development workflow:

| Phase | Focus | Agents |
|-------|-------|--------|
| **Phase 1: Analysis** | Discovery, research, product definition | Analyst |
| **Phase 2: Planning** | Requirements, UX design | PM, UX Designer |
| **Phase 3: Solutioning** | Architecture, technical design | Architect |
| **Phase 4: Implementation** | Sprint execution, deployment | SM, Dev-FE, Dev-BE, QA, DevOps |

### Key Features

- **14 Specialized Agents** - Each with defined roles, workflows, and outputs
- **37 Workflow Definitions** - Step-by-step guidance for every task
- **Orchestrator System** - Automated agent routing based on project state
- **Dual Tracking** - YAML (machine state) + Markdown (human readable)
- **Persona Capsules** - Clear agent boundaries with inputs/outputs/triggers

---

## Quick Start

### 1. Copy to Your Project

```bash
cp -r bmad/ /path/to/your-project/bmad/
```

### 2. Configure

Edit `bmad/bmm/config.yaml`:

```yaml
project_name: "Your Project Name"
user_name: "Your Name"
```

### 3. Initialize

Load the **Analyst** agent and run:

```
*workflow-init
```

### 4. Follow the Workflow

| Step | Agent | Command | Output |
|------|-------|---------|--------|
| 1 | Analyst | `*product-brief` | `docs/product-brief.md` |
| 2 | PM | `*prd` | `docs/prd.md` |
| 3 | Architect | `*create-architecture` | `docs/architecture.md` |
| 4 | SM Enhanced | `*orchestrate` | Agent routing |

---

## Directory Structure

```
bmad/
|-- agents/                     # 14 agent definitions
|   |-- analyst.agent.yaml         Phase 1
|   |-- pm.agent.yaml              Phase 2
|   |-- ux-designer.agent.yaml     Phase 2
|   |-- architect.agent.yaml       Phase 3
|   |-- scrum-master-enhanced.yaml Phase 4 (orchestrator)
|   |-- dev-frontend.agent.yaml    Phase 4
|   |-- dev-backend.agent.yaml     Phase 4
|   |-- qa.agent.yaml              Phase 4
|   |-- devops.agent.yaml          Phase 4
|   +-- (5 more utility agents)
|
|-- workflows/                  # 37 workflow directories
|   |-- 1-analysis/
|   |-- 2-plan-workflows/
|   |-- 3-solutioning/
|   |-- 4-implementation/
|   |-- diagrams/
|   |-- testarch/
|   +-- orchestrator/
|
|-- tracking/                   # Project state files
|   |-- bmm-workflow-status.yaml   Phase tracking
|   |-- sprint-status.yaml         Sprint/story state
|   |-- flow-log.md                Activity log
|   +-- tasks.md                   Task breakdown
|
|-- config/
|   +-- workflow-config.json    # Orchestration rules
|
|-- bmm/
|   +-- config.yaml             # Project configuration
|
+-- docs/
    |-- quick-start.md
    +-- persona-capsule-template.md
```

---

## Workflow Architecture

### Strategic Phases (BMad Core)

```
[Analyst] ---> [PM] ---> [Architect]
    |           |            |
    v           v            v
 Product     PRD.md      Architecture
 Brief                   + Epics
```

### Execution Phase (Hybrid Extension)

```
                    +---> [Dev-Frontend] ---+
                    |                       |
[Scrum Master] -----+---> [Dev-Backend] ----+---> [QA] ---> [DevOps]
      ^             |                       |
      |             +---> (parallel work) --+
      |                                            |
      +--------------------------------------------+
                   orchestrator loop
```

---

## Agent Overview

### BMad Core Agents

| Agent | Role | Key Workflows |
|-------|------|---------------|
| **Analyst** | Discovery, research | product-brief, research, brainstorm |
| **PM** | Requirements, planning | prd, create-epics, tech-spec |
| **Architect** | Technical design | architecture, diagrams, implementation-readiness |
| **UX Designer** | User experience | create-ux-design, wireframes |
| **Scrum Master** | Sprint coordination | sprint-planning, story management |
| **Dev** | Implementation | dev-story, code-review |
| **TEA** | Test engineering | test-design, test-review, atdd |
| **Tech Writer** | Documentation | document-project |

### Hybrid Extension Agents (with Persona Capsules)

| Agent | Trigger | Outputs |
|-------|---------|---------|
| **SM Enhanced** | Always (orchestrator) | Routing decisions, tracking sync |
| **Dev Frontend** | `story.type IN [frontend, ui]` | UI components |
| **Dev Backend** | `story.type IN [backend, api]` | API/services |
| **QA** | `story.status == ready_for_review` | Test coverage |
| **DevOps** | `story.qa_status == passed` | Deployments |

---

## Tracking System

### YAML Layer (Machine State)

```yaml
# sprint-status.yaml
current_story:
  id: "STORY-001"
  type: "fullstack"
  status: "in_progress"
  frontend_status: "complete"
  backend_status: "in_progress"
```

### Markdown Layer (Human Readable)

```markdown
## Sprint: Sprint 1

- [x] Product brief approved
- [x] PRD created
- [>] Architecture in progress
- [ ] Implementation not started
```

### Checkbox Mapping

| Checkbox | YAML Status |
|----------|-------------|
| `[ ]` | pending |
| `[>]` | in_progress |
| `[x]` | complete |
| `[!]` | blocked |
| `[-]` | cancelled |

---

## Token Cost Estimates

| Project Size | Duration | Estimated Tokens | Cost (Claude) |
|--------------|----------|------------------|---------------|
| Small | 1-2 weeks | 150-300K | $1.50 - $3 |
| Medium | 4-6 weeks | 600K - 1.2M | $6 - $12 |
| Large | 3+ months | 2-4M | $20 - $40 |

### Per-Phase Breakdown

| Phase | Small | Medium | Large |
|-------|-------|--------|-------|
| Analysis | 15-25K | 40-60K | 100-150K |
| Planning | 20-35K | 50-80K | 120-200K |
| Solutioning | 30-50K | 80-150K | 200-400K |
| Implementation | 100-200K | 400-800K | 1.5-3M |

---

## Documentation

| Document | Description |
|----------|-------------|
| [INTEGRATION-GUIDE.md](INTEGRATION-GUIDE.md) | Methodology comparison and cost analysis |
| [TESTING-SIMULATION.md](TESTING-SIMULATION.md) | Workflow execution demonstration |
| [FINAL-AUDIT-REPORT.md](FINAL-AUDIT-REPORT.md) | Template validation results |
| [bmad/docs/quick-start.md](bmad/docs/quick-start.md) | Getting started guide |
| [bmad/docs/persona-capsule-template.md](bmad/docs/persona-capsule-template.md) | Agent creation template |

---

## Credits

- **BMad Method v6**: [bmad-code-org/BMAD-METHOD](https://github.com/bmad-code-org/BMAD-METHOD)
- **Hybrid Extensions**: Agile Agentic Framework concepts

---

## Version

**Beta** - Initial release for testing and feedback

---

## License

This template builds upon the BMad Method. See the original repository for licensing terms.
