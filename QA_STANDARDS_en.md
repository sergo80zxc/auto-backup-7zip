# QA Standards — auto-backup-7zip

This document defines the standards and best practices for QA documentation in the auto-backup-7zip project.

---

## 1. Purpose

The goal of this document is to:
- Establish unified QA documentation standards.
- Define file naming conventions.
- Specify the structure and format of documents.
- Ensure traceability between requirements, test cases, and bugs.

---

## 2. File Naming Conventions

### 2.1 Requirements
**Format:** `REQ-XXX-<MODULE-NAME>.md`

**Examples:**
- `REQ-001-BACKUP-BASIC.md`
- `REQ-002-BACKUP-NAMING.md`
- `REQ-003-BACKUP-VARIABLES.md`

**Rules:**
- REQ-XXX — a three-digit number.
- MODULE — uppercase letters, words separated by hyphens.
- The number never changes, even if the requirement is removed.
- The filename must match the Title inside the file.

### 2.2 Test Cases
**Format:** `TC-XXX-<MODULE-NAME>.md`

**Examples:**
- `TC-001-BACKUP-DEFAULT.md`
- `TC-002-BACKUP-CUSTOM-PATHS.md`
- `TC-003-BACKUP-CYRILLIC.md`

**Rules:**
- TC-XXX — a three-digit number.
- MODULE — uppercase letters, words separated by hyphens.
- The number never changes.
- The filename must match the Title inside the file.

### 2.3 Bug Reports
**Format:** `BUG-YYY-TC-XXX-<MODULE-NAME>.md`

**Examples:**
- `BUG-001-TC-001-BACKUP-DEFAULT.md`
- `BUG-002-TC-003-BACKUP-CYRILLIC.md`

**Rules:**
- BUG-YYY — a unique bug number.
- TC-XXX — the test case that found the bug (if applicable).
- MODULE — a short module name.
- If a bug is found via a checklist but a test case is created later, TC-XXX is still used.

### 2.4 Checklists
**Format:** `CL-XXX-<MODULE>-<TYPE>.md`

**Types:** SMOKE, REGRESSION, FUNCTIONAL, SANITY

**Examples:**
- `CL-001-BACKUP-SMOKE.md`
- `CL-002-BACKUP-REGRESSION.md`

### 2.5 Test Results
**Format:** `TEST-RESULTS-YYYY-MM-DD-XX.md`

**Examples:**
- `TEST-RESULTS-2025-12-27-01.md`
- `TEST-RESULTS-2025-12-27-02.md`

**Rules:**
- One run = one file.
- The file is never edited after completion.
- If status is Failed — BUG-ID is mandatory.
- If status is Blocked — the reason is mandatory.

---

## 3. Document Structure Standards

### 3.1 Requirement Structure
```markdown
ID: REQ-XXX
Title: <MODULE-NAME>
Module: <MODULE-NAME>
Priority: High / Medium / Low
Source: <SPECIFICATION v1.0>

Description:
- (Clear description of the requirement)

Acceptance Criteria:
- (Measurable, verifiable criteria)

Related Test Cases:
- TC-XXX

Related Bugs:
- BUG-YYY (if any)
```

### 3.2 Test Case Structure
```markdown
ID: TC-XXX
Title: <MODULE-NAME>
Module: <MODULE-NAME>
Priority: High / Medium / Low

Preconditions:
- (Conditions that must be met before the test)
- (Environment, data, permissions, versions)

Steps:
1. ...
2. ...
3. ...
(One step = one action)

Expected Result:
- (Clear, measurable, unambiguous expected result)

Postconditions:
- (What should remain after the test execution)
- (Cleanup: delete temporary files if necessary)

Related Requirements:
- REQ-XXX

Related Bugs:
- BUG-YYY (if any)
```

### 3.3 Bug Report Structure
```markdown
ID: BUG-YYY
Found in: TC-XXX <MODULE-NAME>
Found during: CL-XXX <type> (if found via checklist)
Module: <MODULE-NAME>
Severity: Critical / Major / Minor
Priority: High / Medium / Low

Preconditions:
- (Conditions for reproduction)
- (Environment, product version, permissions)

Steps to Reproduce:
1. ...
2. ...
3. ...
(One step = one action)

Expected Result:
- (Clear, unambiguous, measurable expected result)

Actual Result:
- (Actual behavior, without emotions)

Attachments:
- (Logs, screenshots, if any)

Status: Open / In Progress / Fixed / Closed / Cannot Reproduce / Deferred
```

### 3.4 Checklist Structure
```markdown
ID: CL-XXX
Title: <MODULE>-<TYPE>
Module: <MODULE-NAME>
Type: SMOKE / REGRESSION / FUNCTIONAL / SANITY

Checklist:
[ ] ...
[ ] ...
[ ] ...

Rules:
- One item = one check
- Affirmative phrasing
- No steps
- No Expected Result
- If a bug is found → create a test case
```

### 3.5 Test Results Structure
```markdown
Date: YYYY-MM-DD
Run: <TYPE> v<VERSION>
Tester: <name>
Environment: <OS, TOOLS, VERSIONS>

| Test Case ID | Name              | Status  | Bug     | Comment |
|--------------|-------------------|---------|---------|---------|
| TC-XXX       | <name>            | Passed  | -       | -       |
| TC-YYY       | <name>            | Failed  | BUG-ZZZ | ...     |

Found Bugs:
- BUG-XXX-TC-YYY-<MODULE-NAME>

Conclusion:
- (Brief summary of the test run results)
```

---

## 4. Test Case Statuses

- **Passed** — test completed successfully
- **Failed** — test failed, BUG-ID is mandatory
- **Blocked** — test cannot be performed (reason is mandatory)

---

## 5. Bug Severity Levels (Severity)

- **Critical** — System crash, data loss, security breach
- **Major** — Core functionality broken, no workaround
- **Minor** — Minor problem, workaround exists

---

## 6. Bug Priorities (Priority)

- **High** — Must be fixed before release
- **Medium** — Should be fixed if time permits
- **Low** — Can be deferred to future versions

---

## 7. Documentation Quality Rules

- No emotions
- Facts only
- Steps — one action per step
- Expected Result — measurable
- Actual Result — without assumptions
- Bugs are never deleted
- Tests are never renamed

---

## 8. Traceability

Every requirement must have:
- At least one test case (REQ → TC)
- Status tracked in the traceability matrix

Every bug must have:
- A link to the test case that found it (TC → BUG)
- Status tracked in the traceability matrix

---

## 9. Version Control

- All QA artifacts are versioned along with the code
- Document version matches the product version
- Changes are tracked in CHANGELOG.md

---

---

## 10. QA Lifecycle (Workflow)

This section defines the strict sequence of creating and updating QA artifacts in the project. Following this order ensures documentation integrity and requirements traceability.

### 10.1 Phase 1: Preparation (Pre-Testing)

| # | Artifact | Purpose | When Created |
|---|----------|---------|--------------|
| 1 | **QA_STANDARDS** | Project constitution. Defines rules for formatting requirements, tests, bugs, checklists, file naming, and QA artifact structure. | **Once** at project start. Updated when processes change. |
| 2 | **SPECIFICATION** (Requirements) | Formal product requirements: functional, non-functional, constraints, use cases, acceptance criteria. | Before development of **each version**. Updated when adding functionality. |
| 3 | **Test Cases** | Detailed requirement verification scenarios. One test case = one scenario with clear steps and expected result. | After Requirements approval. Ensure **full coverage** of requirements with tests. |
| 4 | **Checklists** | Quick checks without detailed steps. Used for SMOKE, SANITY, REGRESSION testing. | After Test Cases creation. For **frequent runs** and quick verification of main functionality. |

**Important:** All Phase 1 documents are created **before testing begins**. You cannot test what is not described in Requirements.

---

### 10.2 Phase 2: Testing

| # | Artifact | Purpose | When Created |
|---|----------|---------|--------------|
| 5 | **Bug Reports** | Defect documentation upon discovery. Contains reproduction steps, expected and actual results, environment, attachments. | **During testing** when finding discrepancies with requirements. Basis for fixes. |
| 6 | **Test Results** | Recording status of each test for a specific run: Passed / Failed / Blocked + bug links. | **After each test run**. Documentary confirmation of version quality. |
| 7 | **TRACEABILITY MATRIX** | REQ → TC → BUG relationship matrix. Shows requirements coverage with tests and found defects. | Created after Test Cases. **Continuously updated** when adding Requirements, Test Cases, or Bug Reports. |

**Important:** TRACEABILITY-MATRIX is a living document. It is updated throughout the entire version lifecycle.

---

### 10.3 Phase 3: Release

| # | Artifact | Purpose | When Created |
|---|----------|---------|--------------|
| 8 | **CHANGELOG** | History of changes between versions: Added / Fixed / Changed / Removed. | Created when **first version** appears (v1.0). **Continuously updated** in `[Unreleased]` section. |

**Important:** CHANGELOG is updated **continuously** during development (`[Unreleased]` section). Before release, the `[Unreleased]` section is renamed to version number (e.g., `[v2.0] - 2025-01-15`).

---

### 10.4 Why This Sequence?

**Principle:** You cannot create an artifact if its dependencies are not ready.

```
QA_STANDARDS
    ↓ (defines rules for)
SPECIFICATION
    ↓ (is the basis for)
Test Cases
    ↓ (verify)
SPECIFICATION
    ↓ (during testing we find)
Bug Reports
    ↓ (recorded in)
Test Results
    ↓ (everything tracked in)
TRACEABILITY MATRIX
    ↓ (changes recorded in)
CHANGELOG
```

**Violating the sequence leads to:**
- Tests without requirements (unclear what to verify)
- Bugs without test cases (unclear how to reproduce)
- Lost traceability (unclear which requirements are covered)
- Documentation chaos

---

### 10.5 Practical Rules

**1. Requirements → Tests → Testing**
```
Cannot: Write tests before requirements
Can: Write tests based on Requirements
```

**2. One requirement = Minimum one test**
```
REQ-001 → TC-001 (mandatory!)
REQ-001 → TC-002 (additional, if needed)
```

**3. Bug found = Bug report created**
```
During TC-003 → found issue → BUG-001-TC-003
```

**4. Run completed = Results documented**
```
TEST-RESULTS-2025-12-27-01.md
Cannot edit after completion!
```

**5. Something changed = Update traceability**
```
Added REQ-006 → updated TRACEABILITY-MATRIX
Created TC-015 → updated TRACEABILITY-MATRIX
Found BUG-005 → updated TRACEABILITY-MATRIX
```

---

## 11. Links
- [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)
- [Semantic Versioning](https://semver.org/spec/v2.0.0.html)
- [ISTQB Glossary](https://glossary.istqb.org/)
- Project SPECIFICATION (source of requirements)
- Project CHANGELOG (version history)

---

**Version:** 1.0  
**Last Updated:** 2026-01-04  
**Author:** Sergey Gulyaev
