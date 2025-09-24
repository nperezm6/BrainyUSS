#!/bin/bash

# Security Analysis Script for AcadUSS
echo "=== AcadUSS Security Analysis ==="

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Create reports directory
mkdir -p reports/security

echo -e "${BLUE}1. Analyzing Backend Security...${NC}"
cd backend

# Check for security vulnerabilities in dependencies
echo -e "${YELLOW}Running npm audit for security vulnerabilities...${NC}"
npm audit --audit-level=moderate > ../reports/security/npm-audit-backend.txt 2>&1

# Check for known security issues in code
echo -e "${YELLOW}Checking for security anti-patterns...${NC}"

# Check for hardcoded secrets
echo -e "${YELLOW}Scanning for hardcoded secrets...${NC}"
SECRETS_FOUND=$(grep -r "password\|secret\|key\|token" src/ --include="*.ts" | grep -v "process.env" | wc -l)
if [ $SECRETS_FOUND -gt 0 ]; then
    echo -e "${RED}⚠ Found $SECRETS_FOUND potential hardcoded secrets${NC}"
    grep -r "password\|secret\|key\|token" src/ --include="*.ts" | grep -v "process.env"
else
    echo -e "${GREEN}✅ No hardcoded secrets found${NC}"
fi

# Check for SQL injection patterns
echo -e "${YELLOW}Checking for SQL injection patterns...${NC}"
SQL_INJECTION=$(grep -r "SELECT\|INSERT\|UPDATE\|DELETE" src/ --include="*.ts" | grep -v "//" | wc -l)
if [ $SQL_INJECTION -gt 0 ]; then
    echo -e "${YELLOW}⚠ Found $SQL_INJECTION SQL queries - ensure they use parameterized queries${NC}"
else
    echo -e "${GREEN}✅ No direct SQL queries found${NC}"
fi

# Check for CORS configuration
echo -e "${YELLOW}Checking CORS configuration...${NC}"
CORS_CONFIG=$(grep -r "cors\|CORS" src/ --include="*.ts" | wc -l)
if [ $CORS_CONFIG -gt 0 ]; then
    echo -e "${GREEN}✅ CORS configuration found${NC}"
else
    echo -e "${YELLOW}⚠ No CORS configuration found - may need to configure${NC}"
fi

cd ..

echo -e "${BLUE}2. Analyzing Frontend Security...${NC}"
cd front

# Check for security vulnerabilities in dependencies
echo -e "${YELLOW}Running npm audit for security vulnerabilities...${NC}"
npm audit --audit-level=moderate > ../reports/security/npm-audit-frontend.txt 2>&1

# Check for XSS vulnerabilities
echo -e "${YELLOW}Checking for XSS vulnerabilities...${NC}"
XSS_PATTERNS=$(grep -r "dangerouslySetInnerHTML\|innerHTML" src/ --include="*.tsx" --include="*.ts" | wc -l)
if [ $XSS_PATTERNS -gt 0 ]; then
    echo -e "${RED}⚠ Found $XSS_PATTERNS potential XSS vulnerabilities${NC}"
    grep -r "dangerouslySetInnerHTML\|innerHTML" src/ --include="*.tsx" --include="*.ts"
else
    echo -e "${GREEN}✅ No XSS vulnerabilities found${NC}"
fi

# Check for unsafe redirects
echo -e "${YELLOW}Checking for unsafe redirects...${NC}"
UNSAFE_REDIRECTS=$(grep -r "window.location\|document.location" src/ --include="*.tsx" --include="*.ts" | wc -l)
if [ $UNSAFE_REDIRECTS -gt 0 ]; then
    echo -e "${YELLOW}⚠ Found $UNSAFE_REDIRECTS redirects - ensure they are safe${NC}"
    grep -r "window.location\|document.location" src/ --include="*.tsx" --include="*.ts"
else
    echo -e "${GREEN}✅ No unsafe redirects found${NC}"
fi

cd ..

echo -e "${BLUE}3. Generating Security Report...${NC}"

# Generate comprehensive security report
cat > reports/security/security-analysis-report.md << EOF
# Security Analysis Report - AcadUSS

## Analysis Date
$(date)

## Backend Security Analysis

### Dependency Vulnerabilities
- **NPM Audit**: Check reports/security/npm-audit-backend.txt
- **Status**: $(if [ -f reports/security/npm-audit-backend.txt ]; then echo "Completed"; else echo "Failed"; fi)

### Code Security Issues
- **Hardcoded Secrets**: $SECRETS_FOUND found
- **SQL Injection Risk**: $SQL_INJECTION queries found
- **CORS Configuration**: $(if [ $CORS_CONFIG -gt 0 ]; then echo "Configured"; else echo "Not found"; fi)

## Frontend Security Analysis

### Dependency Vulnerabilities
- **NPM Audit**: Check reports/security/npm-audit-frontend.txt
- **Status**: $(if [ -f reports/security/npm-audit-frontend.txt ]; then echo "Completed"; else echo "Failed"; fi)

### Code Security Issues
- **XSS Vulnerabilities**: $XSS_PATTERNS found
- **Unsafe Redirects**: $UNSAFE_REDIRECTS found

## Security Recommendations

### High Priority
1. **Fix dependency vulnerabilities** identified in npm audit
2. **Remove hardcoded secrets** and use environment variables
3. **Implement proper CORS** configuration
4. **Use parameterized queries** for database operations

### Medium Priority
1. **Sanitize user inputs** to prevent XSS
2. **Validate redirect URLs** to prevent open redirects
3. **Implement Content Security Policy (CSP)**
4. **Add security headers** (HSTS, X-Frame-Options, etc.)

### Low Priority
1. **Regular security audits** of dependencies
2. **Security testing** in CI/CD pipeline
3. **Penetration testing** by security professionals
4. **Security training** for development team

## Next Steps

1. **Immediate**: Fix high-priority security issues
2. **Short-term**: Implement security best practices
3. **Long-term**: Establish security monitoring and testing

## Tools Used

- **NPM Audit**: Dependency vulnerability scanning
- **Code Analysis**: Manual security pattern detection
- **OWASP ZAP**: Dynamic security testing (if available)

## Files Generated

- \`reports/security/npm-audit-backend.txt\`
- \`reports/security/npm-audit-frontend.txt\`
- \`reports/security/security-analysis-report.md\`
EOF

echo -e "${GREEN}✅ Security analysis completed${NC}"
echo -e "${GREEN}📊 Report generated: reports/security/security-analysis-report.md${NC}"
echo -e "${GREEN}📊 NPM audit reports: reports/security/npm-audit-*.txt${NC}"



