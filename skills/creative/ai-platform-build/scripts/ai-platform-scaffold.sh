#!/bin/bash
# AI Platform Scaffold — creates the directory structure for a DevAgency-style AI platform
# Usage: ./ai-platform-scaffold.sh [project-dir]

set -e

PROJECT_DIR="${1:-ai-platform}"

echo "Scaffolding AI platform in: $PROJECT_DIR"

mkdir -p "$PROJECT_DIR"/{css,js,assets,references,templates,scripts}

# Create placeholder files
touch "$PROJECT_DIR"/index.html
touch "$PROJECT_DIR"/css/style.css
touch "$PROJECT_DIR"/js/script.js
touch "$PROJECT_DIR"/js/ai-chat.js
touch "$PROJECT_DIR"/js/ai-pricing.js
touch "$PROJECT_DIR"/js/contact.js
touch "$PROJECT_DIR"/js/anti-copy.js
touch "$PROJECT_DIR"/js/static-guard.js
touch "$PROJECT_DIR"/js/particles-config.js

echo "Done. Structure:"
find "$PROJECT_DIR" -type f | sort