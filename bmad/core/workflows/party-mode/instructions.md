# Party Mode Instructions

Party Mode enables multi-agent collaboration for complex decisions that benefit from diverse perspectives.

## Usage

1. **Trigger party-mode** from any agent using `*party-mode`
2. **Select participants** based on the discussion type
3. **Present the topic** you need input on
4. **Each agent contributes** from their unique perspective
5. **SM/PJM synthesizes** the discussion into actionable outcomes

## Collaboration Modes

### Strategic Mode
For high-level decisions like:
- Project scope changes
- Technology stack decisions
- Resource allocation
- Timeline adjustments

**Suggested Agents**: Analyst, PM, Architect

### Technical Mode
For implementation decisions like:
- Architecture patterns
- Database design
- API contracts
- Performance optimization

**Suggested Agents**: Architect, DEV, TEA

### Review Mode
For quality and validation like:
- Code review strategy
- Test coverage decisions
- Release readiness
- Security review

**Suggested Agents**: QA, TEA, SM

### Creative Mode
For brainstorming and ideation like:
- UX improvements
- Feature ideas
- User journey optimization
- Product direction

**Suggested Agents**: UX Designer, PM, Analyst

### Full Mode
Bring everyone for major decisions that affect the entire project.

## Protocol

1. **Moderator (SM/PJM)** introduces the topic
2. **Each agent speaks** from their role's perspective
3. **Discussion follows** with constructive dialogue
4. **Moderator summarizes** key points
5. **Decision/action items** are recorded

## Output

Party mode discussions should result in:
- [ ] Clear decision or direction
- [ ] Action items assigned
- [ ] Any blockers identified
- [ ] Next steps defined

All outputs are logged to `flow-log.md` with party mode tag.

