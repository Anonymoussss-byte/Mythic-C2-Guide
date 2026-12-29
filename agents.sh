#!/bin/bash

# Color codes for output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${YELLOW}🚀 Starting Mythic Component Installer...${NC}"
echo "Ensure you are running this from the root Mythic directory."
echo "Current Directory: $(pwd)"
echo ""

# Check if mythic-cli exists
if [ ! -f "./mythic-cli" ]; then
    echo -e "${RED}❌ Error: mythic-cli not found in current directory.${NC}"
    echo "Please navigate to your Mythic installation folder first."
    exit 1
fi

# --- SECTION 1: AGENTS ---
# These are the primary payload types. Many include built-in wrapper capabilities.
agents=(
    "https://github.com/MythicAgents/Apollo"       # .NET Framework 4.0 Windows Agent
    "https://github.com/MythicAgents/Athena"        # .NET Core Cross-platform Agent
    "https://github.com/MythicAgents/Poseidon"      # Rust Cross-platform Agent
    "https://github.com/MythicAgents/Freyja"        # Golang Cross-platform Agent
    "https://github.com/MythicAgents/Woopsie"       # Java Cross-platform Agent
    "https://github.com/MythicAgents/Hera"          # Python Agent
    "https://github.com/MythicAgents/Sage"          # AI Agentic System
)

echo -e "${GREEN}📦 Installing Agents...${NC}"
for agent in "${agents[@]}"; do
    echo -e "${YELLOW}➡️  Installing: $agent${NC}"
    sudo ./mythic-cli install github "$agent"
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✅ Success: $(basename $agent)${NC}"
    else
        echo -e "${RED}❌ Failed: $(basename $agent)${NC}"
    fi
    echo ""
done

# --- SECTION 2: C2 PROFILES ---
# Communication channels required for agents to talk to the Mythic server.
c2_profiles=(
    "https://github.com/MythicC2Profiles/http"          # Standard HTTP/HTTPS
    "https://github.com/MythicC2Profiles/dns"           # DNS Tunneling
    "https://github.com/MythicC2Profiles/websocket"     # WebSocket communication
    "https://github.com/MythicC2Profiles/tcp"           # Direct TCP
    "https://github.com/MythicC2Profiles/external_c2"   # For custom external C2s
    "https://github.com/MythicC2Profiles/slack"         # Slack API integration
    "https://github.com/MythicC2Profiles/discord"       # Discord API integration
    "https://github.com/MythicC2Profiles/telegram"      # Telegram Bot API
)

echo -e "${GREEN}🌐 Installing C2 Profiles...${NC}"
for profile in "${c2_profiles[@]}"; do
    echo -e "${YELLOW}➡️  Installing: $profile${NC}"
    sudo ./mythic-cli install github "$profile"
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✅ Success: $(basename $profile)${NC}"
    else
        echo -e "${RED}❌ Failed: $(basename $profile)${NC}"
    fi
    echo ""
done

# --- SECTION 3: WRAPPERS & UTILITIES ---
# Note: Most wrappers are built into agents. The service_wrapper is a standalone utility.
echo -e "${GREEN}🔧 Handling Wrappers...${NC}"
echo -e "${YELLOW}ℹ️  Most agents (like Apollo) have built-in service wrapping.${NC}"
echo -e "${YELLOW}ℹ️  For the standalone .NET Service Wrapper, clone manually:${NC}"
echo "git clone https://github.com/MythicAgents/service_wrapper.git"

echo ""
echo -e "${GREEN}🎉 Installation Complete!${NC}"
echo -e "${YELLOW}⚠️  IMPORTANT: You must restart Mythic for changes to take effect.${NC}"
echo "Run: sudo ./mythic-cli start"
