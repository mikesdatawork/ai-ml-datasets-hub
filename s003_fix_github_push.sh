#!/bin/bash

# s003_fix_github_push.sh
# Script to push existing files to the already created GitHub repository

echo "Pushing files to existing GitHub repository..."

# Variables
REPO_NAME="ai-ml-datasets-hub"
GITHUB_USERNAME="mikesdatawork"
REPO_URL="https://github.com/$GITHUB_USERNAME/$REPO_NAME.git"

# Display current directory and files
echo "Current directory: $(pwd)"
echo "Files to be pushed:"
ls -la

# Ensure git is initialized in this directory
if [ ! -d .git ]; then
    echo "Initializing git repository..."
    git init
    echo "Git repository initialized."
else
    echo "Git repository already exists."
fi

# Check remote status
if git remote | grep -q "origin"; then
    echo "Remote 'origin' already exists. Updating it..."
    git remote set-url origin "$REPO_URL"
else
    echo "Adding remote 'origin'..."
    git remote add origin "$REPO_URL"
fi

echo "Configuring git..."
git config --local user.name "$GITHUB_USERNAME" 2>/dev/null || echo "User name already configured"
git config --local core.autocrlf input 2>/dev/null || echo "Core autocrlf already configured"

# Make sure files are tracked
echo "Adding files to git..."
git add README.md datasets.md -v

# Commit files
echo "Committing files..."
git commit -m "Add dataset catalog and documentation" -v

# Set main branch and force push to ensure content goes through
echo "Pushing to GitHub..."
git branch -M main
git push -u origin main --force -v

echo "Process completed. Check repository at: $REPO_URL"