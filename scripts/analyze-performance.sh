#!/bin/bash

# Performance Analysis Script for AcadUSS Frontend
echo "=== AcadUSS Performance Analysis ==="

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Create reports directory
mkdir -p reports/performance

echo -e "${BLUE}1. Starting Frontend Development Server...${NC}"
cd front

# Start development server in background
echo -e "${YELLOW}Starting Vite development server...${NC}"
npm run dev &
DEV_PID=$!

# Wait for server to start
echo -e "${YELLOW}Waiting for server to start...${NC}"
sleep 15

# Check if server is running
if ! curl -s http://localhost:5173 > /dev/null; then
    echo -e "${RED}❌ Development server failed to start${NC}"
    kill $DEV_PID 2>/dev/null
    exit 1
fi

echo -e "${GREEN}✅ Development server started${NC}"

echo -e "${BLUE}2. Running Lighthouse Analysis...${NC}"

# Run Lighthouse analysis
echo -e "${YELLOW}Running Lighthouse analysis...${NC}"
npm run lighthouse:dev

# Check if Lighthouse analysis completed
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Lighthouse analysis completed${NC}"
else
    echo -e "${RED}❌ Lighthouse analysis failed${NC}"
fi

# Stop development server
echo -e "${YELLOW}Stopping development server...${NC}"
kill $DEV_PID 2>/dev/null

cd ..

echo -e "${BLUE}3. Analyzing Performance Metrics...${NC}"

# Check if Lighthouse reports exist
if [ -d "front/reports/lighthouse" ]; then
    echo -e "${GREEN}✅ Lighthouse reports generated${NC}"
    
    # Find the latest report
    LATEST_REPORT=$(find front/reports/lighthouse -name "lighthouse-summary-*.md" | sort | tail -1)
    
    if [ -n "$LATEST_REPORT" ]; then
        echo -e "${YELLOW}📊 Latest Lighthouse Summary:${NC}"
        cat "$LATEST_REPORT"
    fi
else
    echo -e "${RED}❌ No Lighthouse reports found${NC}"
fi

echo -e "${BLUE}4. Performance Recommendations...${NC}"

# Generate performance recommendations
cat > reports/performance/performance-recommendations.md << EOF
# Performance Recommendations for AcadUSS Frontend

## Analysis Date
$(date)

## Key Performance Metrics

### Core Web Vitals
- **LCP (Largest Contentful Paint)**: Target < 2.5s
- **FID (First Input Delay)**: Target < 100ms  
- **CLS (Cumulative Layout Shift)**: Target < 0.1

### Performance Score Targets
- **Performance**: ≥90
- **Accessibility**: ≥90
- **Best Practices**: ≥90
- **SEO**: ≥90

## Optimization Recommendations

### 1. Image Optimization
- Use WebP format for images
- Implement responsive images
- Add lazy loading for images
- Compress images before upload

### 2. JavaScript Optimization
- Code splitting for routes
- Tree shaking for unused code
- Minification and compression
- Remove unused dependencies

### 3. CSS Optimization
- Critical CSS inlining
- Remove unused CSS
- Use CSS custom properties
- Optimize font loading

### 4. Network Optimization
- Enable gzip compression
- Use CDN for static assets
- Implement service workers
- Optimize API calls

### 5. Accessibility Improvements
- Add alt text to images
- Improve color contrast
- Ensure keyboard navigation
- Add ARIA labels

### 6. SEO Improvements
- Add meta descriptions
- Optimize heading structure
- Implement structured data
- Improve page titles

## Implementation Priority

### High Priority
1. Image optimization
2. JavaScript bundle splitting
3. Critical CSS inlining
4. Accessibility fixes

### Medium Priority
1. Service worker implementation
2. CDN integration
3. Advanced caching strategies
4. Performance monitoring

### Low Priority
1. PWA features
2. Advanced SEO optimizations
3. Analytics integration
4. A/B testing setup

## Monitoring

### Tools to Use
- Lighthouse CI
- WebPageTest
- Chrome DevTools
- Performance monitoring

### Metrics to Track
- Core Web Vitals
- Performance scores
- User experience metrics
- Conversion rates

## Next Steps

1. Implement high-priority optimizations
2. Set up continuous monitoring
3. Establish performance budgets
4. Create performance testing pipeline
EOF

echo -e "${GREEN}✅ Performance analysis completed${NC}"
echo -e "${GREEN}📊 Reports generated in: reports/performance/${NC}"
echo -e "${GREEN}📊 Lighthouse reports in: front/reports/lighthouse/${NC}"



