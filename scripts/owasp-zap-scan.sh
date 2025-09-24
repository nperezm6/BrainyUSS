#!/bin/bash

# OWASP ZAP Security Scan Script for AcadUSS
echo "=== AcadUSS OWASP ZAP Security Scan ==="

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Create reports directory
mkdir -p reports/security

echo -e "${BLUE}1. Installing OWASP ZAP...${NC}"

# Check if ZAP is already installed
if ! command -v zap.sh &> /dev/null; then
    echo -e "${YELLOW}Installing OWASP ZAP...${NC}"
    
    # Download ZAP (Linux version for CI/CD)
    if [[ "$OSTYPE" == "linux-gnu"* ]]; then
        wget -q https://github.com/zaproxy/zaproxy/releases/download/v2.14.0/ZAP_2.14.0_Linux.tar.gz
        tar -xzf ZAP_2.14.0_Linux.tar.gz
        export PATH=$PATH:$(pwd)/ZAP_2.14.0
    else
        echo -e "${YELLOW}For Windows, please install OWASP ZAP manually from: https://www.zaproxy.org/download/${NC}"
        echo -e "${YELLOW}Or use Docker: docker run -t owasp/zap2docker-stable zap-baseline.py -t http://localhost:3000${NC}"
    fi
else
    echo -e "${GREEN}✅ OWASP ZAP already installed${NC}"
fi

echo -e "${BLUE}2. Starting Backend Server...${NC}"

# Start backend server in background
cd backend
npm start &
BACKEND_PID=$!

# Wait for backend to start
echo -e "${YELLOW}Waiting for backend server to start...${NC}"
sleep 10

# Check if backend is running
if ! curl -s http://localhost:3000/health > /dev/null; then
    echo -e "${RED}❌ Backend server failed to start${NC}"
    kill $BACKEND_PID 2>/dev/null
    exit 1
fi

echo -e "${GREEN}✅ Backend server started${NC}"

echo -e "${BLUE}3. Running OWASP ZAP Security Scan...${NC}"

# Run ZAP baseline scan
echo -e "${YELLOW}Running OWASP ZAP baseline scan on backend...${NC}"

# Create ZAP scan script
cat > zap-scan.py << 'EOF'
#!/usr/bin/env python3
import sys
import time
from zapv2 import ZAPv2

# ZAP configuration
zap = ZAPv2(proxies={'http': 'http://127.0.0.1:8080', 'https': 'http://127.0.0.1:8080'})

def scan_target(target_url):
    print(f"🔍 Scanning: {target_url}")
    
    # Spider scan
    print("🕷️ Starting spider scan...")
    scan_id = zap.spider.scan(target_url)
    
    # Wait for spider to complete
    while int(zap.spider.status(scan_id)) < 100:
        print(f"Spider progress: {zap.spider.status(scan_id)}%")
        time.sleep(2)
    
    print("✅ Spider scan completed")
    
    # Active scan
    print("🎯 Starting active scan...")
    scan_id = zap.ascan.scan(target_url)
    
    # Wait for active scan to complete
    while int(zap.ascan.status(scan_id)) < 100:
        print(f"Active scan progress: {zap.ascan.status(scan_id)}%")
        time.sleep(2)
    
    print("✅ Active scan completed")
    
    # Generate report
    print("📊 Generating security report...")
    
    # Get alerts
    alerts = zap.core.alerts()
    
    # Categorize alerts by risk
    high_risk = [alert for alert in alerts if alert['risk'] == 'High']
    medium_risk = [alert for alert in alerts if alert['risk'] == 'Medium']
    low_risk = [alert for alert in alerts if alert['risk'] == 'Low']
    info_risk = [alert for alert in alerts if alert['risk'] == 'Informational']
    
    # Generate summary
    summary = f"""
# OWASP ZAP Security Scan Report

## Scan Summary
- **Target**: {target_url}
- **Scan Date**: {time.strftime('%Y-%m-%d %H:%M:%S')}
- **Total Alerts**: {len(alerts)}

## Risk Distribution
- 🔴 **High Risk**: {len(high_risk)} alerts
- 🟡 **Medium Risk**: {len(medium_risk)} alerts
- 🟠 **Low Risk**: {len(low_risk)} alerts
- ℹ️ **Informational**: {len(info_risk)} alerts

## High Risk Issues
"""
    
    for alert in high_risk:
        summary += f"- **{alert['name']}**: {alert['description']}\n"
    
    summary += "\n## Medium Risk Issues\n"
    for alert in medium_risk:
        summary += f"- **{alert['name']}**: {alert['description']}\n"
    
    summary += "\n## Recommendations\n"
    if len(high_risk) > 0:
        summary += "- 🚨 **URGENT**: Address high-risk vulnerabilities immediately\n"
    if len(medium_risk) > 0:
        summary += "- ⚠️ **IMPORTANT**: Fix medium-risk issues within 30 days\n"
    if len(low_risk) > 0:
        summary += "- 📋 **PLAN**: Schedule low-risk fixes for next sprint\n"
    
    return summary, alerts

if __name__ == "__main__":
    target = sys.argv[1] if len(sys.argv) > 1 else "http://localhost:3000"
    summary, alerts = scan_target(target)
    
    # Save report
    with open('reports/security/owasp-zap-report.md', 'w') as f:
        f.write(summary)
    
    print("✅ OWASP ZAP scan completed")
    print(f"📊 Report saved: reports/security/owasp-zap-report.md")
    print(f"📈 Total vulnerabilities found: {len(alerts)}")
EOF

# Make script executable
chmod +x zap-scan.py

# Run ZAP scan
echo -e "${YELLOW}Starting OWASP ZAP scan...${NC}"

# Start ZAP daemon
zap.sh -daemon -port 8080 &
ZAP_PID=$!

# Wait for ZAP to start
sleep 10

# Run scan
python3 zap-scan.py http://localhost:3000

# Stop ZAP
kill $ZAP_PID 2>/dev/null

# Stop backend
kill $BACKEND_PID 2>/dev/null

cd ..

echo -e "${GREEN}✅ OWASP ZAP security scan completed${NC}"
echo -e "${GREEN}📊 Report generated: reports/security/owasp-zap-report.md${NC}"