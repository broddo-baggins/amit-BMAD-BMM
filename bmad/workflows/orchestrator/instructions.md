# Orchestrator Workflow Instructions

## Purpose

The Orchestrator workflow is the central control mechanism for the BMad Hybrid methodology. It reads the current workflow state and recommends (or triggers) the next agent action.

## When to Use

Run the orchestrator when:
- Starting a new work session
- After completing any agent task
- When unsure which agent should act next
- To get a status overview of the project

## How It Works

### 1. State Assessment

The orchestrator reads:
- `bmad/tracking/sprint-status.yaml` - Machine state
- `bmad/tracking/flow-log.md` - Activity history
- `bmad/config/workflow-config.json` - Transition rules

### 2. Phase Detection

Based on current state, it determines:
- Current phase (1-4)
- Active agent (if any)
- Blockers (if any)
- Required next action

### 3. Agent Routing

**Strategic Phases (1-3)**:
| Phase | Primary Agent | Key Output |
|-------|--------------|------------|
| 1 - Analysis | Analyst | product-brief.md |
| 2 - Planning | PM, UX | prd.md, ux-design.md |
| 3 - Solutioning | Architect | architecture.md, epics/ |

**Execution Phase (4)**:
| Story State | Agent | Action |
|-------------|-------|--------|
| No story | Scrum Master | sprint-planning |
| Draft | Scrum Master | story-ready-for-dev |
| Approved (FE) | Dev Frontend | implement-ui |
| Approved (BE) | Dev Backend | implement-api |
| Ready for review | QA | design-tests |
| QA passed | DevOps | deploy-staging |
| Deployed | Scrum Master | story-done |

### 4. Recommendation Output

The orchestrator outputs:
- Recommended agent
- Recommended action (menu trigger)
- Rationale for recommendation
- Current blockers (if any)

## Running the Orchestrator

### From Scrum Master Agent

```
*orchestrate
```

### Manual State Check

```
*workflow-status
```

## Handling Recommendations

When the orchestrator recommends an agent:

1. **Load the recommended agent** in Cursor
2. **Run the recommended action** (e.g., `*implement-ui`)
3. **Complete the work** following agent guidelines
4. **Run orchestrator again** to get next recommendation

## Overriding Recommendations

You can override the orchestrator if:
- You have domain knowledge it lacks
- External factors require different sequencing
- You need to address a blocker first

To override:
1. Note the override in `flow-log.md`
2. Manually update `sprint-status.yaml` if needed
3. Proceed with your chosen action

## Blocker Handling

When blockers are detected:
1. Orchestrator pauses normal routing
2. Blocker details are logged
3. User is notified for resolution
4. Once resolved, remove blocker from `sprint-status.yaml`
5. Run orchestrator again

## Troubleshooting

### "No recommendation available"
- Check that `sprint-status.yaml` has valid state
- Ensure required phase artifacts exist
- Verify no circular blocker conditions

### "State out of sync"
- Run `*sync-tracking` from Scrum Master
- Manually verify YAML matches flow-log.md
- Resolve any conflicts

### "Wrong agent recommended"
- Check story type in sprint-status.yaml
- Verify phase artifacts are complete
- Override if business context requires it

