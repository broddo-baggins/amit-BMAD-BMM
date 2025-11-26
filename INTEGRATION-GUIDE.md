# Integration Guide: BMad Hybrid vs Pure BMad vs RIPER-5

This guide explains when to use each approach and how they relate to each other.

## Approach Comparison

| Aspect | RIPER-5 | Pure BMad | BMad Hybrid |
|--------|---------|-----------|-------------|
| **Scope** | Single changes | Full projects | Full projects |
| **Agents** | Mode switching | 6 strategic agents | 6 strategic + 4 execution |
| **Tracking** | Manual | YAML workflow status | YAML + Markdown dual |
| **Orchestration** | User-directed | Menu-driven | State-machine + menus |
| **Setup Cost** | ~5K tokens | ~20-50K tokens | ~50K tokens |
| **Per-Feature** | 30-60K | 80-150K | 100-200K |
| **Best For** | Bug fixes, small changes | Greenfield projects | Production features |

## When to Use Each

### Use RIPER-5 When:

- Making a single bug fix
- Implementing a small, well-defined change
- Working on code you already understand
- Context fits in one conversation
- No multi-agent coordination needed

**Example**: "Fix the login button that's not responding to clicks"

### Use Pure BMad When:

- Starting a new project from scratch
- Need structured discovery and planning
- Working alone or with consistent AI sessions
- Want lightweight tracking without dual-layer sync
- Project is moderately complex

**Example**: "Build a new todo app with authentication"

### Use BMad Hybrid When:

- Building production features requiring multiple specialists
- Need clear handoffs between development phases
- Want human-readable audit trail alongside machine state
- Team needs to understand workflow state at a glance
- Project has frontend, backend, testing, and deployment concerns

**Example**: "Implement user subscription billing with Stripe integration"

## Migration Paths

### From RIPER-5 to BMad Hybrid

1. Keep your RIPER-5 rules for simple changes
2. Install BMad Hybrid when starting a feature
3. Use orchestrator to route between agents
4. Return to RIPER-5 for post-deployment fixes

```
Simple Change --> RIPER-5
New Feature --> BMad Hybrid --> RIPER-5 (for fixes)
```

### From Pure BMad to Hybrid

1. Copy existing `bmad/` folder
2. Add execution agents (dev-frontend, dev-backend, qa, devops)
3. Add enhanced scrum-master
4. Add tracking files (flow-log.md, tasks.md)
5. Add orchestrator workflow

### Hybrid Back to Pure BMad

If the hybrid approach is too heavy:
1. Keep only strategic agents (analyst, pm, architect, ux-designer)
2. Use standard dev.agent.yaml for all implementation
3. Remove dual tracking (keep only bmm-workflow-status.yaml)
4. Remove orchestrator workflow

## Coexistence Strategy

You can use all three approaches in the same Cursor workspace:

```
.cursorrules              # Global preferences
.cursor/rules/
  riper5mode.mdc         # RIPER-5 for quick changes
bmad/                     # BMad Hybrid for features
  agents/
  workflows/
  tracking/
```

### Decision Flow

```
Is this a bug fix or tiny change?
  YES --> Use RIPER-5
  NO  --> Is this a new feature requiring planning?
            YES --> Does it need multiple specialists?
                      YES --> Use BMad Hybrid
                      NO  --> Use Pure BMad
            NO  --> Use RIPER-5
```

## Token Cost Comparison

### Small Project (1 feature, 1-2 weeks)

| Approach | Tokens | Cost |
|----------|--------|------|
| RIPER-5 | 50-80K | $0.50 - $0.80 |
| Pure BMad | 100-150K | $1.00 - $1.50 |
| BMad Hybrid | 150-200K | $1.50 - $2.00 |

### Medium Project (MVP, 4-6 weeks)

| Approach | Tokens | Cost |
|----------|--------|------|
| RIPER-5 only | 300-500K | $3 - $5 |
| Pure BMad | 400-600K | $4 - $6 |
| BMad Hybrid | 600K - 1M | $6 - $10 |

### Large Project (Full product, 3+ months)

| Approach | Tokens | Cost |
|----------|--------|------|
| RIPER-5 only | 1-2M (high variance) | $10 - $20 |
| Pure BMad | 1.5-2.5M | $15 - $25 |
| BMad Hybrid | 2-4M | $20 - $40 |

**Note**: RIPER-5 for large projects has higher variance because lack of structure can lead to rework.

## Feature Comparison

### Tracking Capabilities

| Feature | RIPER-5 | Pure BMad | BMad Hybrid |
|---------|---------|-----------|-------------|
| Phase tracking | No | YAML | YAML |
| Sprint tracking | No | YAML | YAML |
| Activity log | No | No | Markdown |
| Task checkboxes | No | No | Markdown |
| Agent handoffs | No | Manual | Automated |
| Blocker tracking | No | No | Yes |

### Agent Capabilities

| Agent Type | RIPER-5 | Pure BMad | BMad Hybrid |
|------------|---------|-----------|-------------|
| Analyst | No | Yes | Yes |
| PM | No | Yes | Yes |
| Architect | No | Yes | Yes |
| UX Designer | No | Yes | Yes |
| Dev (generic) | Mode | Yes | Yes |
| Dev Frontend | No | No | Yes (Capsule) |
| Dev Backend | No | No | Yes (Capsule) |
| QA | No | No | Yes (Capsule) |
| DevOps | No | No | Yes (Capsule) |
| Orchestrator | No | No | Yes |

### Workflow Features

| Feature | RIPER-5 | Pure BMad | BMad Hybrid |
|---------|---------|-----------|-------------|
| Mode control | 5 modes | Agent menus | Agent menus |
| State machine | No | Implicit | Explicit |
| Completion hooks | No | No | Yes |
| Handoff protocol | No | Manual | Defined |
| Dual tracking sync | N/A | N/A | Yes |

## Integration Tips

### Combining Approaches

1. **Start strategic planning with BMad** (Phases 1-3)
2. **Use Hybrid for complex stories** (Phase 4)
3. **Switch to RIPER-5 for hotfixes** after deployment

### Global Rules Integration

Your `.cursorrules` can include preferences that apply across all approaches:

```markdown
# Global Preferences (apply to all agents)
- Prefer TypeScript over JavaScript
- Use Tailwind CSS for styling
- Follow TDD practices
- Communicate professionally
```

### Agent Loading Order

For a new feature using Hybrid:

1. Load Analyst --> Complete Phase 1
2. Load PM --> Complete Phase 2
3. Load Architect --> Complete Phase 3
4. Load Scrum Master --> Run `*orchestrate`
5. Follow orchestrator recommendations for Phase 4

## Troubleshooting

### "Which approach should I use right now?"

Ask yourself:
- Is this < 100 lines of change? --> RIPER-5
- Am I starting something new? --> BMad (Pure or Hybrid based on complexity)
- Is this a follow-up fix? --> RIPER-5

### "The hybrid feels too heavy"

Options:
1. Skip the orchestrator, route manually
2. Use only the tracking layer you need (YAML or MD, not both)
3. Fall back to pure BMad for simpler features

### "I'm losing context between agents"

The Hybrid addresses this with:
- Story Context XML (from BMad)
- flow-log.md for activity history
- Explicit handoff protocols
- sprint-status.yaml for machine state

If still losing context, ensure agents are reading the tracking files before starting work.

