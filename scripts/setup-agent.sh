#!/bin/bash

# EASY MY AI SET - Cross-platform Setup Script (macOS/Linux)

PROJECT_DIR=${1:-$(pwd)}
MASTER_DIR="$(cd "$(dirname "$0")/.." && pwd)"
AGENT_DIR="$PROJECT_DIR/.agents"
SKILLS_SOURCE="$MASTER_DIR/.agents/skills"
WORKFLOWS_SOURCE="$MASTER_DIR/.agents/workflows"

echo -e "\033[0;36m🚀 EASY MY AI SET - Setup Starting...\033[0m"
echo "📍 Target: $PROJECT_DIR"

# Create .agents directory if not exists
mkdir -p "$AGENT_DIR"

sync_folder() {
    local source=$1
    local name=$2
    local dest="$AGENT_DIR/$name"

    if [ -d "$dest" ] || [ -L "$dest" ]; then
        echo -e "\033[0;33m⚠️  $name already exists. Skipping...\033[0m"
        return
     Mac
    fi

    echo -e "🔗 Linking $name..."
    ln -s "$source" "$dest"
    
    if [ $? -eq 0 ]; then
        echo -e "\033[0;32m✅ Linked $name (Symlink)\033[0m"
    else
        echo -e "\033[0;33m❌ Symlink failed. Falling back to Copy...\033[0m"
        cp -r "$source" "$dest"
        echo -e "\033[0;32m✅ Copied $name\033[0m"
    fi
}

# Sync Skills and Workflows
sync_folder "$SKILLS_SOURCE" "skills"
sync_folder "$WORKFLOWS_SOURCE" "workflows"

echo -e "\n\033[0;36m✨ Setup Complete! Your AI Agent is now powered by EASY MY AI SET.\033[0m"
echo "🔍 Next Steps:"
echo "1. Check .agents/skills for available capabilities."
echo "2. Add MCP configs from $MASTER_DIR/mcps to your tool settings."
echo "3. Restart your AI Assistant to apply changes."
