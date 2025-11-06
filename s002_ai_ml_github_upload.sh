#!/bin/bash

# s002_ai_ml_github_upload.sh
# Simplified script to create and push an AI/ML focused datasets repository to GitHub

echo "Setting up AI/ML Datasets GitHub Repository..."

# Variables - customize these
REPO_NAME="ai-ml-datasets-hub"
REPO_TITLE="DataFlux: AI/ML Dataset Nexus"
REPO_DESCRIPTION="Curated collection of high-quality datasets optimized for AI/ML pipelines, data engineering, and model training workflows"
GITHUB_USERNAME=""

# Prompt for GitHub username if not set
if [ -z "$GITHUB_USERNAME" ]; then
    read -p "Enter your GitHub username: " GITHUB_USERNAME
fi

# Check if in the correct directory
if [ ! -f "README.md" ] || [ ! -f "datasets.md" ]; then
    echo "Error: README.md and datasets.md must exist in the current directory."
    exit 1
fi

# Update README with AI/ML focus
cat > README.md << 'EOF'
# DataFlux: AI/ML Dataset Nexus

A comprehensive collection of high-quality datasets specifically curated for artificial intelligence and machine learning workflows.

## 🔍 Overview

This repository provides a structured catalog of public datasets ideal for:
- Training and fine-tuning machine learning models
- Building data pipelines and ETL processes
- Benchmarking algorithm performance
- Practicing data cleaning and preprocessing techniques
- Supporting research in various AI domains

## 📊 Dataset Categories

- **Tabular Data** - Structured datasets for regression and classification
- **Image Collections** - Datasets for computer vision tasks
- **Text Corpora** - Natural language processing and generation datasets
- **Time Series** - Sequential data for predictive modeling
- **Graph Data** - Network and relationship datasets
- **Audio Samples** - Speech and sound processing collections
- **Multimodal** - Combined data types for advanced applications

## 🛠️ Data Pipeline Integration

### Data Acquisition
Browse our collection to find datasets suitable for your specific AI/ML project requirements.

### Data Preprocessing
Many datasets require cleaning, normalization, and feature engineering before model training:
- Handle missing values
- Normalize numerical features
- Encode categorical variables
- Balance class distributions
- Filter outliers

### Model Training
Use these datasets to:
- Train supervised learning models
- Develop unsupervised clustering algorithms
- Fine-tune pre-trained models
- Validate model performance
- Test transfer learning capabilities

### Evaluation & Refinement
Leverage these datasets to:
- Perform cross-validation
- Measure model performance
- Identify bias in training data
- Implement iterative improvement cycles

## 📚 Contents

See [datasets.md](datasets.md) for the complete catalog of datasets organized by category.

## 🤝 Contributing

Contributions welcome! If you know of high-quality datasets suitable for AI/ML applications, please submit a pull request.

## 📄 License

This catalog is available under the MIT License. Individual datasets may have their own licenses.
EOF

# Initialize git repository (if not already initialized)
if [ ! -d .git ]; then
    git init
fi

# Stage files
git add README.md datasets.md

# Commit changes
git commit -m "Enhanced repository with AI/ML focus and improved documentation"

# Create and push to GitHub
echo "Creating and pushing to GitHub repository..."

# Option 1: Using GitHub CLI if available
if command -v gh &> /dev/null; then
    gh auth login
    # Check if repo exists first
    if gh repo view "$GITHUB_USERNAME/$REPO_NAME" &>/dev/null; then
        echo "Repository already exists, pushing to it..."
    else
        echo "Creating new repository..."
        gh repo create "$REPO_NAME" --public --description "$REPO_DESCRIPTION" --source=. --remote=origin
    fi
else
    # Option 2: Manual method with git commands
    echo "GitHub CLI not found. Setting up repository manually..."
    
    # Add remote if it doesn't exist
    if ! git remote | grep -q "origin"; then
        echo "Please create a repository named '$REPO_NAME' on GitHub, then press Enter."
        read -p "Repository created? Press Enter to continue..." confirm
        git remote add origin "https://github.com/$GITHUB_USERNAME/$REPO_NAME.git"
    fi
    
    # Set main branch and push
    git branch -M main
    git push -u origin main
fi

echo "✅ Repository setup complete!"
echo "🌐 GitHub repository: https://github.com/$GITHUB_USERNAME/$REPO_NAME"
echo "📊 Your AI/ML dataset hub is now live!"