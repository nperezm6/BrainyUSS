const fs = require('fs');
const path = require('path');

// Read the Lighthouse JSON report
const reportPath = path.join(__dirname, '../front/reports/lighthouse/lighthouse-report.report.json');

if (!fs.existsSync(reportPath)) {
  console.log('❌ Lighthouse report not found');
  process.exit(1);
}

const report = JSON.parse(fs.readFileSync(reportPath, 'utf8'));

console.log('🔍 === LIGHTHOUSE ANALYSIS RESULTS ===');
console.log(`📱 URL: ${report.finalUrl}`);
console.log(`📅 Date: ${new Date(report.fetchTime).toLocaleString()}`);
console.log('');

// Extract category scores
console.log('📊 === OVERALL SCORES ===');
Object.entries(report.categories).forEach(([key, category]) => {
  const score = Math.round(category.score * 100);
  const emoji = score >= 90 ? '🟢' : score >= 50 ? '🟡' : '🔴';
  console.log(`${emoji} ${category.title}: ${score}/100`);
});

console.log('');

// Extract key performance metrics
console.log('⚡ === PERFORMANCE METRICS ===');
const audits = report.audits;
const performanceMetrics = [
  'first-contentful-paint',
  'largest-contentful-paint',
  'speed-index',
  'cumulative-layout-shift',
  'total-blocking-time',
  'interactive'
];

performanceMetrics.forEach(auditId => {
  const audit = audits[auditId];
  if (audit && audit.score !== null) {
    const value = audit.displayValue || audit.numericValue;
    const emoji = audit.score >= 0.9 ? '🟢' : audit.score >= 0.5 ? '🟡' : '🔴';
    console.log(`${emoji} ${audit.title}: ${value}`);
  }
});

console.log('');

// Extract key issues
console.log('⚠️ === KEY ISSUES ===');
const issues = Object.values(audits).filter(audit => 
  audit.score !== null && audit.score < 0.9
).slice(0, 10);

if (issues.length === 0) {
  console.log('✅ No major issues found');
} else {
  issues.forEach(audit => {
    const emoji = audit.score >= 0.9 ? '🟢' : audit.score >= 0.5 ? '🟡' : '🔴';
    console.log(`${emoji} ${audit.title}: ${audit.description}`);
  });
}

console.log('');

// Generate recommendations
console.log('💡 === RECOMMENDATIONS ===');
const categories = report.categories;

if (categories.performance.score < 0.9) {
  console.log('🚀 Performance: Optimize images, enable compression, minimize JavaScript');
}

if (categories.accessibility.score < 0.9) {
  console.log('♿ Accessibility: Add alt text, improve contrast, ensure keyboard navigation');
}

if (categories['best-practices'].score < 0.9) {
  console.log('✅ Best Practices: Update dependencies, use HTTPS, follow security practices');
}

if (categories.seo.score < 0.9) {
  console.log('🔍 SEO: Add meta descriptions, improve heading structure');
}

console.log('');
console.log('📁 Full reports available in: front/reports/lighthouse/');
console.log('   - HTML Report: lighthouse-report.report.html');
console.log('   - JSON Report: lighthouse-report.report.json');



