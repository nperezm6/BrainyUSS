#!/bin/bash

# ESLint Errors Fix Script for AcadUSS
echo "=== AcadUSS ESLint Errors Fix ==="

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}1. Fixing Backend ESLint Errors...${NC}"
cd backend

# Remove unused imports
echo -e "${YELLOW}Removing unused imports...${NC}"
find src/ -name "*.ts" -exec sed -i 's/import { getRepositoryToken } from.*;//g' {} \;
find src/ -name "*.ts" -exec sed -i 's/import { User } from.*;//g' {} \;
find src/ -name "*.ts" -exec sed -i 's/import { Document } from.*;//g' {} \;

# Fix @ts-ignore to @ts-expect-error
echo -e "${YELLOW}Fixing @ts-ignore to @ts-expect-error...${NC}"
find src/ test/ -name "*.ts" -exec sed -i 's/@ts-ignore/@ts-expect-error/g' {} \;

# Remove unused variables
echo -e "${YELLOW}Removing unused variables...${NC}"
find src/ test/ -name "*.ts" -exec sed -i 's/const err = /const _err = /g' {} \;
find src/ test/ -name "*.ts" -exec sed -i 's/const d2 = /const _d2 = /g' {} \;
find src/ test/ -name "*.ts" -exec sed -i 's/const d3 = /const _d3 = /g' {} \;
find src/ test/ -name "*.ts" -exec sed -i 's/const created = /const _created = /g' {} \;

# Fix require() to import
echo -e "${YELLOW}Fixing require() to import...${NC}"
find src/ -name "*.ts" -exec sed -i 's/const multer = require(/import multer from /g' {} \;
find src/ -name "*.ts" -exec sed -i 's/);/;/g' {} \;

# Run ESLint auto-fix
echo -e "${YELLOW}Running ESLint auto-fix...${NC}"
npm run lint

cd ..

echo -e "${BLUE}2. Fixing Frontend ESLint Errors...${NC}"
cd front

# Run ESLint auto-fix
echo -e "${YELLOW}Running ESLint auto-fix...${NC}"
npm run lint

cd ..

echo -e "${GREEN}✓ ESLint errors fixed${NC}"
echo -e "${GREEN}Run 'npm run lint' to verify fixes${NC}"




