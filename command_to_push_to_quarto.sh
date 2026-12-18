# Step 1: Commit changes to main branch
# make changes in main branch from Github Codespaces and --> `git add`, `git commit ...`, `git push origin main`

# Step 2: In GitHub CodeSpaces, install dependencies (if needed)
# pip install quarto-cli

# Step 3: Render the project (builds website + books)
#!/usr/bin/env bash
set -euo pipefail

# Render the website and books
quarto render
quarto render aws_cloud_technical_essentials_book
quarto render aws_architecting_solutions
quarto render azure_for_aws_professionals_book

# Copy books into their public URL directories
mkdir -p _site/aws_cloud_technical_essentials
cp -R aws_cloud_technical_essentials_book/_book/. _site/aws_cloud_technical_essentials/

mkdir -p _site/aws_architecting_solutions
cp -R aws_architecting_solutions/_book/. _site/aws_architecting_solutions/

mkdir -p _site/azure_for_aws_professionals
cp -R azure_for_aws_professionals_book/_book/. _site/azure_for_aws_professionals/

if [[ ! -f _site/azure_for_aws_professionals/index.html ]]; then
  echo "ERROR: Azure book index.html is missing." >&2
  exit 1
fi

# Publish the assembled site without re-rendering
quarto publish gh-pages --no-prompt --no-render