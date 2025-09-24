#!/bin/bash

# Quality Issues Fix Script for AcadUSS
echo "=== AcadUSS Quality Issues Fix ==="

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}1. Fixing Backend Quality Issues...${NC}"
cd backend

# Remove console.log statements
echo -e "${YELLOW}Removing console.log statements...${NC}"
find src/ -name "*.ts" -exec sed -i 's/console\.log([^;]*);*//g' {} \;
find src/ -name "*.ts" -exec sed -i 's/console\.log([^;]*);*$//g' {} \;

# Fix ESLint issues automatically
echo -e "${YELLOW}Fixing ESLint issues...${NC}"
npm run lint -- --fix

# Remove unused imports
echo -e "${YELLOW}Removing unused imports...${NC}"
npx eslint src/ --ext .ts --fix --rule 'no-unused-vars: error' 2>/dev/null || true

# Format code
echo -e "${YELLOW}Formatting code...${NC}"
npm run format

cd ..

echo -e "${BLUE}2. Fixing Frontend Quality Issues...${NC}"
cd front

# Remove console.log statements
echo -e "${YELLOW}Removing console.log statements...${NC}"
find src/ -name "*.ts" -o -name "*.tsx" | xargs sed -i 's/console\.log([^;]*);*//g'
find src/ -name "*.ts" -o -name "*.tsx" | xargs sed -i 's/console\.log([^;]*);*$//g'

# Fix ESLint issues automatically
echo -e "${YELLOW}Fixing ESLint issues...${NC}"
npm run lint -- --fix

# Remove unused imports
echo -e "${YELLOW}Removing unused imports...${NC}"
npx eslint src/ --ext .ts,.tsx --fix --rule 'no-unused-vars: error' 2>/dev/null || true

cd ..

echo -e "${GREEN}✓ Quality issues fixed${NC}"
echo -e "${GREEN}Run 'npm run lint' to verify fixes${NC}"




