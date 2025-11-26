# Workflow Status Init Instructions

## Purpose
Initialize the BMad workflow tracking system for a new project.

## When to Use
- Starting a brand new project
- Resetting workflow tracking
- Setting up the template for first use

## Steps

1. **Provide Project Information**
   - Project name
   - Project type (greenfield/brownfield)
   - Selected track (quick-flow/bmad-method/enterprise)

2. **System Initializes**
   - Creates `bmm-workflow-status.yaml`
   - Sets initial status for all workflow items
   - Configures based on selected track

3. **Verification**
   - Check the generated tracking file
   - Confirm project settings are correct

## Output
- `bmad/tracking/bmm-workflow-status.yaml` - Initialized tracking file
