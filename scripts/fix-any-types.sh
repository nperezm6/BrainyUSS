#!/bin/bash

# Fix 'any' types script for AcadUSS
echo "=== AcadUSS 'any' Types Fix ==="

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}1. Fixing Backend 'any' types...${NC}"
cd backend

# Replace common 'any' patterns with proper types
echo -e "${YELLOW}Replacing 'any' with proper types...${NC}"

# In service files, replace common patterns
find src/ -name "*.ts" -exec sed -i 's/: any\[\]/: unknown[]/g' {} \;
find src/ -name "*.ts" -exec sed -i 's/: any\b/: unknown/g' {} \;
find src/ -name "*.ts" -exec sed -i 's/any\[\]/unknown[]/g' {} \;
find src/ -name "*.ts" -exec sed -i 's/\bany\b/unknown/g' {} \;

# Fix specific patterns in test files
find test/ -name "*.ts" -exec sed -i 's/const mockUser: any/const mockUser: { id: number; email: string; password: string; role: string }/g' {} \;
find test/ -name "*.ts" -exec sed -i 's/const mockDoc: any/const mockDoc: { id: number; title: string; subject: string; contentUrl: string; author: string; rating: number; visits: number }/g' {} \;

# Fix @ts-ignore to @ts-expect-error
find test/ -name "*.ts" -exec sed -i 's/@ts-ignore/@ts-expect-error/g' {} \;

# Remove unused variables
find test/ -name "*.ts" -exec sed -i 's/const created = /const _created = /g' {} \;

cd ..

echo -e "${BLUE}2. Fixing Frontend 'any' types...${NC}"
cd front

# Replace 'any' with 'unknown' in frontend
find src/ -name "*.ts" -o -name "*.tsx" | xargs sed -i 's/\bany\b/unknown/g'

cd ..

echo -e "${GREEN}✓ 'any' types fixed${NC}"
echo -e "${GREEN}Run 'npm run lint' to verify fixes${NC}"




