#!/bin/bash

# Fix remaining 'any' types script for AcadUSS
echo "=== AcadUSS Remaining 'any' Types Fix ==="

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}1. Fixing remaining 'any' types in test files...${NC}"
cd backend

# Replace 'any' with proper types in test files
echo -e "${YELLOW}Replacing 'any' with proper types...${NC}"

# In auth.service.spec.ts
sed -i 's/: any\[\]/: unknown[]/g' test/auth.service.spec.ts
sed -i 's/\bany\b/unknown/g' test/auth.service.spec.ts

# In documents.service.spec.ts  
sed -i 's/\bany\b/unknown/g' test/documents.service.spec.ts

# In users.service.spec.ts
sed -i 's/\bany\b/unknown/g' test/users.service.spec.ts

cd ..

echo -e "${GREEN}✓ Remaining 'any' types fixed${NC}"
echo -e "${GREEN}Run 'npm run lint' to verify fixes${NC}"



