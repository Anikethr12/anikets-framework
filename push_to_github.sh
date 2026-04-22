#!/bin/bash

# Aniket's Framework - GitHub Push Assistant
# This script helps you connect your local repo to GitHub and perform the initial push.

echo -e "\033[1;36m🛡️  Aniket's Framework - GitHub Launch Assistant\033[0m"
echo "----------------------------------------------------"

# Check if git is initialized
if [ ! -d ".git" ]; then
    echo "[-] Initializing Git repository..."
    git init
    git add .
    git commit -m "Initial commit of Aniket's Framework"
fi

echo -e "\n[*] Enter your new GitHub Repository URL (e.g., https://github.com/USERNAME/anikets-framework.git):"
read repo_url

if [ -z "$repo_url" ]; then
    echo "[!] Error: No URL provided. Exiting..."
    exit 1
fi

# Set remote
echo "[*] Setting remote origin to: $repo_url"
git remote remove origin 2>/dev/null
git remote add origin "$repo_url"

# Set branch name to main
git branch -M main

# Attempt to push
echo -e "\n[*] Launching code to GitHub..."
echo "[!] You may be prompted for your GitHub Username and Password/Personal Access Token."
git push -u origin main

if [ $? -eq 0 ]; then
    echo -e "\n\033[1;32m✅ SUCCESS! Your project is now live on GitHub.\033[0m"
    echo "[*] Visit your repo at: $repo_url"
else
    echo -e "\n\033[1;31m❌ Push failed. Please check your credentials and try again.\033[0m"
fi
