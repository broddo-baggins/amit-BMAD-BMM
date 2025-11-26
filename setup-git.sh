#!/bin/bash
# Git initialization script for amit-BMAD-BMM

set -e

echo "Initializing git repository..."
git init

echo "Adding all files..."
git add -A

echo "Creating initial commit..."
git commit -m "Initial commit: amit-BMAD-BMM Beta

BMad Hybrid Method Template combining:
- BMad Method v6 (strategic phases 1-3)
- Agile Agentic Framework (execution phase 4)

Features:
- 14 specialized agents
- 37 workflow definitions
- Orchestrator system for agent routing
- Dual tracking (YAML + Markdown)
- Persona Capsules for execution agents

Status: Beta release for testing"

echo "Creating beta tag..."
git tag -a v0.1.0-beta -m "Beta release - amit-BMAD-BMM

Initial beta release of the BMad Hybrid Method Template.

Includes:
- Complete agent definitions
- All workflow directories with instructions
- Tracking system (YAML + Markdown)
- Orchestrator workflow
- Documentation and audit reports"

echo ""
echo "Git repository initialized successfully!"
echo ""
echo "Repository: amit-BMAD-BMM"
echo "Tag: v0.1.0-beta"
echo ""
echo "Next steps:"
echo "  1. Create a GitHub repo named 'amit-BMAD-BMM'"
echo "  2. Run: git remote add origin https://github.com/YOUR_USERNAME/amit-BMAD-BMM.git"
echo "  3. Run: git push -u origin main --tags"

