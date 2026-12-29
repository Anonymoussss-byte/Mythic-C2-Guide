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

# Check if git is installed
if ! command -v git &> /dev/null; then
    echo -e "${RED}❌ Error: git is not installed. Please install git first.${NC}"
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

success_count=0
fail_count=0

for wrapper in "${wrappers[@]}"; do
    dir_name=$(basename "$wrapper" .git)
    
    # Check if directory already exists
    if [ -d "$dir_name" ]; then
        echo -e "${YELLOW}⚠️  Directory '$dir_name' already exists, skipping${NC}"
        continue
    fi
    
    echo -e "${YELLOW}➡️  Cloning Wrapper: $dir_name${NC}"
    git clone "$wrapper"
    
    if [ $? -eq 0 ]; then 
        echo -e "${GREEN}✅ Cloned successfully: $dir_name${NC}"
        ((success_count++))
    else   
        echo -e "${RED}❌ Failed to clone: $dir_name${NC}"
        ((fail_count++))
    fi
done  

echo -e "\n${BLUE}═══════════════════════════════════════${NC}"
echo -e "${GREEN}✅ Successfully cloned: $success_count wrappers${NC}"
if [ $fail_count -gt 0 ]; then
    echo -e "${RED}❌ Failed to clone: $fail_count wrappers${NC}"
fi
echo -e "${BLUE}═══════════════════════════════════════${NC}"

echo -e "\n${BLUE}⚠️  IMPORTANT NEXT STEPS:${NC}"
echo "1. Some wrappers may require additional dependencies (check their README.md)."
echo "2. Restart Mythic to load all new Agents and C2 Profiles."
echo ""    
echo -e "${YELLOW}Run: sudo ./mythic-cli restart${NC}"
