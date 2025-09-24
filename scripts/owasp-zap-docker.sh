#!/bin/bash

# OWASP ZAP Docker Security Scan Script for AcadUSS
echo "=== AcadUSS OWASP ZAP Docker Security Scan ==="

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Create reports directory
mkdir -p reports/security

echo -e "${BLUE}1. Starting Backend Server...${NC}"

# Start backend server in background
cd backend
npm start &
BACKEND_PID=$!

# Wait for backend to start
echo -e "${YELLOW}Waiting for backend server to start...${NC}"
sleep 15

# Check if backend is running
if ! curl -s http://localhost:3000/health > /dev/null; then
    echo -e "${RED}❌ Backend server failed to start${NC}"
    kill $BACKEND_PID 2>/dev/null
    exit 1
fi

echo -e "${GREEN}✅ Backend server started${NC}"

echo -e "${BLUE}2. Running OWASP ZAP Docker Scan...${NC}"

# Check if Docker is available
if ! command -v docker &> /dev/null; then
    echo -e "${RED}❌ Docker not found. Please install Docker to run OWASP ZAP scan${NC}"
    kill $BACKEND_PID 2>/dev/null
    exit 1
fi

# Run OWASP ZAP baseline scan using Docker
echo -e "${YELLOW}Running OWASP ZAP baseline scan...${NC}"

# Create ZAP scan configuration
cat > zap-config.conf << 'EOF'
# OWASP ZAP Configuration for AcadUSS
# Baseline scan configuration

# Scan policy
scan.policy=baseline

# Report format
report.format=html,json

# Output directory
output.dir=reports/security

# Target URL
target.url=http://host.docker.internal:3000

# Scan options
scan.options=--hook=/zap/auth_hook.py
EOF

# Run ZAP baseline scan
echo -e "${YELLOW}Starting OWASP ZAP baseline scan...${NC}"
docker run --rm \
  -v $(pwd)/reports/security:/zap/wrk/:rw \
  -t owasp/zap2docker-stable \
  zap-baseline.py \
  -t http://host.docker.internal:3000 \
  -J zap-report.json \
  -r zap-report.html \
  -x zap-report.xml \
  -s zap-report.md

# Check if scan completed successfully
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ OWASP ZAP scan completed successfully${NC}"
else
    echo -e "${YELLOW}⚠ OWASP ZAP scan completed with warnings${NC}"
fi

# Stop backend server
kill $BACKEND_PID 2>/dev/null

echo -e "${BLUE}3. Analyzing Security Results...${NC}"

# Check if reports were generated
if [ -f reports/security/zap-report.json ]; then
    echo -e "${GREEN}✅ Security reports generated${NC}"
    
    # Extract key metrics from JSON report
    if command -v jq &> /dev/null; then
        echo -e "${YELLOW}📊 Security Scan Summary:${NC}"
        
        # Count alerts by risk level
        HIGH_RISK=$(jq '.alerts | map(select(.risk == "High")) | length' reports/security/zap-report.json)
        MEDIUM_RISK=$(jq '.alerts | map(select(.risk == "Medium")) | length' reports/security/zap-report.json)
        LOW_RISK=$(jq '.alerts | map(select(.risk == "Low")) | length' reports/security/zap-report.json)
        INFO_RISK=$(jq '.alerts | map(select(.risk == "Informational")) | length' reports/security/zap-report.json)
        
        echo "🔴 High Risk: $HIGH_RISK"
        echo "🟡 Medium Risk: $MEDIUM_RISK"
        echo "🟠 Low Risk: $LOW_RISK"
        echo "ℹ️ Informational: $INFO_RISK"
        
        # Show high-risk alerts
        if [ $HIGH_RISK -gt 0 ]; then
            echo -e "${RED}🚨 High Risk Alerts:${NC}"
            jq -r '.alerts[] | select(.risk == "High") | "- " + .name + ": " + .description' reports/security/zap-report.json
        fi
        
    else
        echo -e "${YELLOW}⚠ jq not found - install jq for detailed analysis${NC}"
    fi
else
    echo -e "${RED}❌ Security reports not generated${NC}"
fi

echo -e "${GREEN}✅ OWASP ZAP security scan completed${NC}"
echo -e "${GREEN}📊 Reports available in: reports/security/${NC}"
echo -e "${GREEN}   - HTML Report: zap-report.html${NC}"
echo -e "${GREEN}   - JSON Report: zap-report.json${NC}"
echo -e "${GREEN}   - XML Report: zap-report.xml${NC}"
echo -e "${GREEN}   - Markdown Report: zap-report.md${NC}"



