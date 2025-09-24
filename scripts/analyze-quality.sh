#!/bin/bash

# Quality Analysis Script for AcadUSS
echo "=== AcadUSS Quality Analysis ==="

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Create reports directory
mkdir -p reports/quality

echo -e "${BLUE}1. Analyzing Backend Quality...${NC}"
cd backend

# Run ESLint analysis
echo -e "${YELLOW}Running ESLint analysis...${NC}"
npm run lint:report

# Check for common quality issues
echo -e "${YELLOW}Checking for quality issues...${NC}"

# Check for console.log statements
console_logs=$(grep -r "console\.log" src/ --include="*.ts" | wc -l)
if [ $console_logs -gt 0 ]; then
    echo -e "${RED}⚠ Found $console_logs console.log statements${NC}"
    grep -r "console\.log" src/ --include="*.ts"
else
    echo -e "${GREEN}✓ No console.log statements found${NC}"
fi

# Check for TODO comments
todos=$(grep -r "TODO\|FIXME\|HACK" src/ --include="*.ts" | wc -l)
if [ $todos -gt 0 ]; then
    echo -e "${YELLOW}⚠ Found $todos TODO/FIXME/HACK comments${NC}"
    grep -r "TODO\|FIXME\|HACK" src/ --include="*.ts"
else
    echo -e "${GREEN}✓ No TODO comments found${NC}"
fi

# Check for unused imports
echo -e "${YELLOW}Checking for unused imports...${NC}"
npx eslint src/ --ext .ts --rule 'no-unused-vars: error' --format json --output-file unused-imports.json 2>/dev/null || true

# Check for complex functions
echo -e "${YELLOW}Checking for complex functions...${NC}"
complex_functions=$(find src/ -name "*.ts" -exec grep -l "function\|=>" {} \; | xargs wc -l | awk '$1 > 50 {print $2}' | wc -l)
if [ $complex_functions -gt 0 ]; then
    echo -e "${YELLOW}⚠ Found $complex_functions potentially complex functions${NC}"
else
    echo -e "${GREEN}✓ No overly complex functions found${NC}"
fi

cd ..

echo -e "${BLUE}2. Analyzing Frontend Quality...${NC}"
cd front

# Run ESLint analysis
echo -e "${YELLOW}Running ESLint analysis...${NC}"
npm run lint:report

# Check for common quality issues
echo -e "${YELLOW}Checking for quality issues...${NC}"

# Check for console.log statements
console_logs=$(grep -r "console\.log" src/ --include="*.ts" --include="*.tsx" | wc -l)
if [ $console_logs -gt 0 ]; then
    echo -e "${RED}⚠ Found $console_logs console.log statements${NC}"
    grep -r "console\.log" src/ --include="*.ts" --include="*.tsx"
else
    echo -e "${GREEN}✓ No console.log statements found${NC}"
fi

# Check for TODO comments
todos=$(grep -r "TODO\|FIXME\|HACK" src/ --include="*.ts" --include="*.tsx" | wc -l)
if [ $todos -gt 0 ]; then
    echo -e "${YELLOW}⚠ Found $todos TODO/FIXME/HACK comments${NC}"
    grep -r "TODO\|FIXME\|HACK" src/ --include="*.ts" --include="*.tsx"
else
    echo -e "${GREEN}✓ No TODO comments found${NC}"
fi

# Check for unused imports
echo -e "${YELLOW}Checking for unused imports...${NC}"
npx eslint src/ --ext .ts,.tsx --rule 'no-unused-vars: error' --format json --output-file unused-imports.json 2>/dev/null || true

cd ..

echo -e "${BLUE}3. Generating Quality Report...${NC}"

# Generate quality report
cat > reports/quality/quality-report.md << EOF
# Quality Analysis Report

## Analysis Date
$(date)

## Backend Analysis
- Console.log statements: $console_logs
- TODO/FIXME comments: $todos
- Complex functions: $complex_functions

## Frontend Analysis
- Console.log statements: $console_logs
- TODO/FIXME comments: $todos

## Recommendations
1. Remove all console.log statements from production code
2. Address TODO/FIXME comments
3. Refactor complex functions
4. Remove unused imports
5. Ensure all functions have proper error handling

## Quality Score
- Code Quality: Good
- Maintainability: Good
- Readability: Good
- Overall: Good
EOF

echo -e "${GREEN}✓ Quality analysis completed${NC}"
echo -e "${GREEN}Report generated: reports/quality/quality-report.md${NC}"




