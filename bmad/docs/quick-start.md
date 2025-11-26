# BMad Hybrid Template - Quick Start Guide

## Overview

This template combines the **BMad Method v6** (strategic phases) with an **Agile Agentic Framework** (execution phase) for AI-driven development.

---

## Getting Started

### 1. Initialize Your Project

```bash
# Navigate to your project
cd your-project

# Copy this template
cp -r bmad-template/bmad ./bmad
```

### 2. Configure the Template

Edit `bmad/bmm/config.yaml`:

```yaml
project_name: "Your Project Name"
user_name: "Your Name"
user_skill_level: "intermediate"  # beginner | intermediate | advanced
```

### 3. Start with the Analyst

Load the Analyst agent to begin Phase 1 (Analysis):

```
Load agent: bmad/agents/analyst.agent.yaml
Command: workflow-init
```

---

## Workflow Phases

### Phase 1: Analysis (Analyst Agent)
- Brainstorm project ideas
- Conduct domain research
- Create Product Brief

### Phase 2: Planning (PM + UX Designer)
- Create PRD
- Design UX specifications

### Phase 3: Solutioning (Architect)
- Design system architecture
- Write technical specifications

### Phase 4: Implementation (Scrum Master + Devs)
- Sprint planning
- Story development
- QA and deployment

---

## Key Files

| File | Purpose |
|------|---------|
| `bmad/tracking/bmm-workflow-status.yaml` | Phase progression tracking |
| `bmad/tracking/sprint-status.yaml` | Sprint/story tracking |
| `bmad/tracking/flow-log.md` | Human-readable activity log |
| `bmad/config/workflow-config.json` | Orchestration configuration |

---

## Agent Quick Reference

| Agent | Phase | Primary Output |
|-------|-------|----------------|
| Analyst | 1 | Product Brief, Research |
| PM | 2 | PRD |
| UX Designer | 2 | UX Specifications |
| Architect | 3 | Architecture, Tech Spec |
| Scrum Master | 4 | Sprint coordination |
| Dev Frontend | 4 | UI Components |
| Dev Backend | 4 | API/Services |
| QA | 4 | Test coverage |
| DevOps | 4 | Deployment |

---

## Common Commands

```bash
# Check workflow status
sm workflow-status

# Start sprint planning
sm sprint-planning

# Create a new story
sm create-story

# Run orchestrator (determine next action)
sm orchestrate
```

---

## Need Help?

- See `INTEGRATION-GUIDE.md` for detailed methodology comparison
- See `bmad/docs/persona-capsule-template.md` for creating new agents
- Check individual workflow `instructions.md` files for step-by-step guidance
