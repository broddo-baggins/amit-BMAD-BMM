# Test Strategy Template

## Project: {project_name}

---

## 1. Test Scope

### In Scope
- {List features/components to be tested}

### Out of Scope
- {List items explicitly not tested}

---

## 2. Test Levels

### Unit Testing
- **Coverage Target**: {percentage}%
- **Framework**: {Jest/Vitest/PyTest/etc.}
- **Responsibility**: Developers

### Integration Testing
- **Coverage Target**: {percentage}%
- **Framework**: {tool}
- **Responsibility**: Developers + QA

### End-to-End Testing
- **Coverage Target**: {critical paths}
- **Framework**: {Playwright/Cypress/etc.}
- **Responsibility**: QA

### Performance Testing
- **Scope**: {what to test}
- **Tools**: {k6/Artillery/etc.}
- **Thresholds**: {response time, throughput}

---

## 3. Test Environment

| Environment | Purpose | Data |
|-------------|---------|------|
| Local | Developer testing | Mock data |
| CI/CD | Automated tests | Seeded test data |
| Staging | Pre-production validation | Anonymized prod data |

---

## 4. Test Data Strategy

- **Generation**: {how test data is created}
- **Management**: {how test data is maintained}
- **Cleanup**: {how test data is cleaned up}

---

## 5. Defect Management

| Severity | Response Time | Resolution Time |
|----------|--------------|-----------------|
| Critical | Immediate | 24 hours |
| High | 4 hours | 48 hours |
| Medium | 24 hours | 1 week |
| Low | As capacity | Next sprint |

---

## 6. Risk Assessment

| Risk | Impact | Mitigation |
|------|--------|------------|
| {risk} | {impact} | {mitigation} |

---

## 7. Sign-off Criteria

- [ ] All critical tests passing
- [ ] Code coverage meets targets
- [ ] No open critical/high defects
- [ ] Performance thresholds met
- [ ] Security scan passed

