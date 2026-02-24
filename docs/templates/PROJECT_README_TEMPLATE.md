# Project: <Name>

## Overview

> What problem does this solve? Who is it for? Keep this to 3-4 sentences max.

---

## Architecture

### Components
- List key AWS services and their roles

### Data Flow
1. Step 1
2. Step 2

### Trust Boundaries
- What trust boundaries exist between components?
- What's public vs. private?

---

## Security Goals

| Threat | Mitigation |
|--------|-----------|
| Unauthorized access | (describe control) |
| Data exfiltration | (describe control) |
| Privilege escalation | (describe control) |

---

## NIST Alignment

**RMF Steps Touched**: Categorize / Select / Implement / Assess *(circle applicable)*

| Control Family | Controls Applied | Rationale |
|---------------|-----------------|-----------|
| AC | AC-2, AC-6 | *(explain)* |
| AU | AU-2, AU-6 | *(explain)* |
| SC | SC-7, SC-8 | *(explain)* |

---

## Implementation

### Key Decisions
- **Decision**: *(what you chose)* — **Why**: *(rationale)*

### Tradeoffs
- *(What you gave up for simplicity, cost, or scope)*

---

## Validation / Evidence

| Test | Method | Result |
|------|--------|--------|
| Control X works | *(how tested)* | ✅ Pass / ❌ Fail |

- Screenshots: `evidence/screenshots/`
- Log excerpts: `evidence/validation-notes.md`

---

## Runbooks

- [Deployment](runbooks/deployment.md)
- [Incident Response](runbooks/incident-response.md)
- [Teardown](runbooks/teardown.md)

---

## Lessons Learned

- What worked well
- What you'd improve
- What surprised you
