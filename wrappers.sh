GNU nano 9.3                                                                                                   moreagents.sh *                                                                                                           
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
