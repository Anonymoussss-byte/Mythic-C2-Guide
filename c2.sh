#!/bin/bash

# Color codes
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}🚀 Starting Full Mythic Stack Installation...${NC}"
echo "Current Directory: $(pwd)"

# Check for mythic-cli
if [ ! -f "./mythic-cli" ]; then
    echo -e "${RED}❌ Error: mythic-cli not found. Run this from the Mythic root folder.${NC}"
    exit 1
fi

# --- SECTION 1: AGENTS ---
echo -e "\n${GREEN}📦 Installing Agents...${NC}"
agents=(
    "https://github.com/MythicAgents/Hera"
    "https://github.com/MythicAgents/Thanatos"
    "https://github.com/MythicAgents/Erebus"
    "https://github.com/MythicAgents/Kharon-MTC"
    "https://github.com/MythicAgents/Xenon"
    "https://github.com/MythicAgents/Apfell"
    "https://github.com/MythicAgents/Venus"
    "https://github.com/MythicAgents/Forge"
    "https://github.com/MythicAgents/Arachne"
)

for agent in "${agents[@]}"; do
    echo -e "${YELLOW}➡️  Installing Agent: $(basename $agent)${NC}"
    sudo ./mythic-cli install github "$agent"
    if [ $? -eq 0 ]; then echo -e "${GREEN}✅ Success${NC}"; else echo -e "${RED}❌ Failed${NC}"; fi
done

# --- SECTION 2: C2 PROFILES ---
echo -e "\n${GREEN}🌐 Installing C2 Profiles...${NC}"
c2_profiles=(
    "https://github.com/MythicC2Profiles/tcp"
    "https://github.com/MythicC2Profiles/slack"
    "https://github.com/MythicC2Profiles/mqtt"
    "https://github.com/MythicC2Profiles/dynamic-http"
    "https://github.com/MythicC2Profiles/smb"
    "https://github.com/MythicC2Profiles/websocket"
    "https://github.com/MythicC2Profiles/github"
    "https://github.com/MythicC2Profiles/dns"
    "https://github.com/MythicC2Profiles/discord"
    "https://github.com/MythicC2Profiles/lldp"
    "https://github.com/MythicC2Profiles/azureblob"
    "https://github.com/MythicC2Profiles/httpx"
    "https://github.com/MythicC2Profiles/msteams"
    "https://github.com/MythicC2Profiles/http"
)

for profile in "${c2_profiles[@]}"; do
    echo -e "${YELLOW}➡️  Installing C2: $(basename $profile)${NC}"
    sudo ./mythic-cli install github "$profile"
    if [ $? -eq 0 ]; then echo -e "${GREEN}✅ Success${NC}"; else echo -e "${RED}❌ Failed${NC}"; fi
done

# --- SECTION 3: WRAPPERS (Manual Clones) ---
echo -e "\n${GREEN}🔧 Installing Wrappers (via Git Clone)...${NC}"
wrappers=(
    "https://github.com/MythicAgents/scarecrow_wrapper.git"
    "https://github.com/MythicAgents/service_wrapper.git"
    "https://github.com/MythicAgents/pickle_wrapper.git"
    "https://github.com/elreydetoda/container_wrapper.git"
)

for wrapper in "${wrappers[@]}"; do
    echo -e "${YELLOW}➡️  Cloning Wrapper: $(basename $wrapper .git)${NC}"
    git clone "$wrapper"
    if [ $? -eq 0 ]; then 
        echo -e "${GREEN}✅ Cloned successfully${NC}"
    else 
        echo -e "${RED}❌ Failed to clone${NC}"
    fi
done

echo -e "\n${BLUE}⚠️  IMPORTANT NEXT STEPS:${NC}"
echo "1. Some wrappers may require additional dependencies (check their README.md)."
echo "2. Restart Mythic to load all new Agents and C2 Profiles."
echo ""
echo -e "${YELLOW}Run: sudo ./mythic-cli restart${NC}"
