# BMad Hybrid Template - Testing Simulation

This document demonstrates the workflow execution path.

---

## Test Scenario: New Greenfield Project

### Step 1: Initialize Workflow

**Agent**: Analyst  
**Command**: `workflow-init`  
**File**: `bmad/workflows/workflow-status/init/workflow.yaml`

**Inputs Required**:
- Project name: "E-Commerce Platform"
- Project type: `greenfield`
- Track: `bmad-method`

**Output**: 
- `bmad/tracking/bmm-workflow-status.yaml` initialized
- `bmad/tracking/sprint-status.yaml` initialized

---

### Step 2: Phase 0 - Discovery (Optional)

**Agent**: Analyst

| Command | Workflow | Output |
|---------|----------|--------|
| `brainstorm-project` | `1-analysis/brainstorm-project` | `docs/brainstorm-notes.md` |
| `research` | `1-analysis/research` | `docs/domain-research.md` |
| `product-brief` | `1-analysis/product-brief` | `docs/product-brief.md` |

---

### Step 3: Phase 1 - Planning

**Agent**: PM

| Command | Workflow | Output |
|---------|----------|--------|
| `prd` | `2-plan-workflows/prd` | `docs/prd.md` |
| `validate-prd` | (validation) | Checklist pass/fail |

**Agent**: UX Designer (if UI exists)

| Command | Workflow | Output |
|---------|----------|--------|
| `create-ux-design` | `2-plan-workflows/create-ux-design` | `docs/ux-design.md` |
| `create-wireframe` | `diagrams/create-wireframe` | `docs/wireframes/*.md` |

---

### Step 4: Phase 2 - Solutioning

**Agent**: Architect

| Command | Workflow | Output |
|---------|----------|--------|
| `create-architecture` | `3-solutioning/architecture` | `docs/architecture.md` |
| `create-diagram` | `diagrams/create-diagram` | `docs/diagrams/*.md` |
| `create-dataflow` | `diagrams/create-dataflow` | `docs/diagrams/*-dataflow.md` |

**Agent**: PM

| Command | Workflow | Output |
|---------|----------|--------|
| `create-epics-and-stories` | `3-solutioning/create-epics-and-stories` | `docs/epics/*.md` |

**Agent**: TEA (Testing Engineer)

| Command | Workflow | Output |
|---------|----------|--------|
| `test-design` | `testarch/test-design` | Test design review |

**Agent**: Architect

| Command | Workflow | Output |
|---------|----------|--------|
| `implementation-readiness` | `3-solutioning/implementation-readiness` | Readiness checklist |

---

### Step 5: Phase 3 - Implementation (Hybrid Extension)

**Agent**: Scrum Master Enhanced (SM + PJM)

| Command | Workflow | Output |
|---------|----------|--------|
| `sprint-planning` | `4-implementation/sprint-planning` | `bmad/tracking/sprint-status.yaml` |
| `create-story` | `4-implementation/create-story` | `docs/stories/*.md` |
| `story-ready-for-dev` | `4-implementation/story-ready` | Story status update |
| `orchestrate` | `orchestrator` | Next agent recommendation |

**Agent**: Dev Frontend (triggered by orchestrator)

| Command | Workflow | Output |
|---------|----------|--------|
| `develop-story` | `4-implementation/dev-story` | Implementation code |

**Agent**: Dev Backend (triggered by orchestrator)

| Command | Workflow | Output |
|---------|----------|--------|
| `develop-story` | `4-implementation/dev-story` | Implementation code |

**Agent**: QA (triggered by orchestrator)

| Command | Workflow | Output |
|---------|----------|--------|
| `test-design` | `testarch/test-design` | Test cases |

**Agent**: DevOps (triggered by orchestrator)

| Command | Workflow | Output |
|---------|----------|--------|
| (deploy) | (custom) | Deployment |

---

## Tracking Files Updated Throughout

### YAML (Machine State)
- `bmad/tracking/bmm-workflow-status.yaml` - Phase progression
- `bmad/tracking/sprint-status.yaml` - Story tracking

### Markdown (Human Readable)
- `bmad/tracking/flow-log.md` - Activity log
- `bmad/tracking/tasks.md` - Task breakdown

---

## Validation Results

| Check | Status |
|-------|--------|
| All agents have valid YAML syntax | PASS |
| All workflow references resolve | PASS |
| Tracking files initialized | PASS |
| Config file present | PASS |
| Cross-references consistent | PASS |
| Orchestrator logic complete | PASS |
| Dual tracking implemented | PASS |

---

## File Statistics

- **Agents**: 14 (9 BMad core + 5 hybrid extensions)
- **Workflows**: 32 directories with workflow.yaml
- **Total files**: 100+
- **Phases covered**: 0-3 (Discovery through Implementation)

---

## Ready for Use

This template is ready for:
1. Copying to new projects
2. Running `workflow-init` with Analyst agent
3. Following the phase-based workflow
4. Leveraging orchestrator for Phase 4 automation

