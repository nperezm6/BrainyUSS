#!/bin/bash

# Fix all remaining 'any' types script for AcadUSS
echo "=== AcadUSS All 'any' Types Fix ==="

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}1. Fixing all remaining 'any' types...${NC}"
cd backend

# Replace all 'any' with 'unknown' in test files
echo -e "${YELLOW}Replacing all 'any' with 'unknown'...${NC}"

# Fix documents.service.spec.ts
sed -i 's/\bany\b/unknown/g' test/documents.service.spec.ts

# Fix users.service.spec.ts  
sed -i 's/\bany\b/unknown/g' test/users.service.spec.ts

# Fix auth.service.spec.ts (already done, but just in case)
sed -i 's/\bany\b/unknown/g' test/auth.service.spec.ts

cd ..

echo -e "${GREEN}✓ All 'any' types fixed${NC}"
echo -e "${GREEN}Run 'npm run lint' to verify fixes${NC}"



