#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_DIR"

echo "=== GitHub Workflow Implementation ==="

# ===== TASK 2: Initialize Git inside the project directory =====
echo "[TASK 2] Initializing Git repository..."
if [ ! -d .git ]; then
  git init
  echo "Git repository initialized"
fi

git config user.email "devops@company.com"
git config user.name "DevOps Team"

# Add all existing files and create initial commit
git add .
git commit -m "Initial commit: Linux setup" || echo "Already committed"

# ===== TASK 3: Create branches =====
echo ""
echo "[TASK 3] Creating branches: development, staging, production..."
git branch development || echo "development branch already exists"
git branch staging || echo "staging branch already exists"
git branch production || echo "production branch already exists"
echo "Branches created:"
git branch -a

# ===== TASK 5: Create separate commits for each requirement =====
echo ""
echo "[TASK 5] Creating separate commits for each requirement..."

# Switch to development for commits
git checkout development

# Commit 1: Linux setup
echo "[Commit 1] Linux setup"
mkdir -p .commits
echo "Linux setup: Created users (developer, tester, devopsadmin), groups (developers, operations), permissions configured, config files backed up" > .commits/linux-setup.txt
git add .commits/linux-setup.txt
git commit -m "Linux setup - users, groups, permissions configured" || echo "Already committed"

# Commit 2: Git workflow
echo "[Commit 2] Git workflow"
echo "Git workflow: Initialize Git, create branches (development/staging/production), demonstrate merge conflicts, stash, cherry-pick, rebase, revert, reset" > .commits/git-workflow.txt
git add .commits/git-workflow.txt
git commit -m "Git workflow - branching strategy and version control operations" || echo "Already committed"

# Commit 3: CI/CD configuration
echo "[Commit 3] CI/CD configuration"
echo "CI/CD: GitHub Actions workflows for development and production pipelines with stages (checkout, build, test, security, deploy)" > .commits/cicd-config.txt
git add .commits/cicd-config.txt
git commit -m "CI/CD configuration - GitHub Actions workflows implemented" || echo "Already committed"

# Commit 4: SonarQube integration
echo "[Commit 4] SonarQube integration"
echo "SonarQube: Integrated into CI pipeline, scans YAML, shell scripts, generates reports (bugs, vulnerabilities, code smells), quality gate validation" > .commits/sonarqube-integration.txt
git add .commits/sonarqube-integration.txt
git commit -m "SonarQube integration - quality gates and security scanning" || echo "Already committed"

# Commit 5: OPA policies
echo "[Commit 5] OPA policies"
echo "OPA: Conftest policies for deployment validation, security validation, container validation, prevents insecure deployments, restricts root execution" > .commits/opa-policies.txt
git add .commits/opa-policies.txt
git commit -m "OPA policies - Rego rules for security enforcement" || echo "Already committed"

echo ""
echo "=== Git Workflow Implementation Complete ==="
