# QA Standards — auto-backup-7zip

This document defines the standards and best practices for QA documentation in the auto-backup-7zip project.

---

## 1. Purpose

The purpose of this document is to:
- Establish consistent QA documentation standards
- Define file naming conventions
- Specify document structure and format
- Ensure traceability between requirements, test cases, and bugs

---

## 2. File Naming Conventions

### 2.1 Requirements
**Format:** `REQ-XXX-<MODULE-NAME>.md`

**Examples:**
- `REQ-001-BACKUP-BASIC.md`
- `REQ-002-BACKUP-NAMING.md`
- `REQ-003-BACKUP-VARIABLES.md`

**Rules:**
- REQ-XXX — three-digit number
- MODULE — uppercase, words separated by hyphens
- Number never changes, even if requirement is removed
- Filename must match the Title inside the file

### 2.2 Test Cases
**Format:** `TC-XXX-<MODULE-NAME>.md`

**Examples:**
- `TC-001-BACKUP-DEFAULT.md`
- `TC-002-BACKUP-CUSTOM-PATHS.md`
- `TC-003-BACKUP-CYRILLIC.md`

**Rules:**
- TC-XXX — three-digit number
- MODULE — uppercase, words separated by hyphens
- Number never changes
- Filename must match the Title inside the file

### 2.3 Bug Reports
**Format:** `BUG-YYY-TC-XXX-<MODULE-NAME>.md`

**Examples:**
- `BUG-001-LIMITATION-PATH-VALIDATION.md`
- `BUG-002-TC-001-BACKUP-EMPTY-SOURCE.md`

**Rules:**
- BUG-YYY — unique bug number
- TC-XXX — test case that found the bug (if applicable)
- MODULE — brief module name
- If bug is found via checklist but test case created later, still use TC-XXX

### 2.4 Checklists
**Format:** `CL-XXX-<MODULE>-<TYPE>.md`

**Types:** SMOKE, REGRESSION, FUNCTIONAL, SANITY

**Examples:**
- `CL-001-BACKUP-SMOKE.md`
- `CL-002-BACKUP-REGRESSION.md`

### 2.5 Test Results
**Format:** `TEST-RESULTS-YYYY-MM-DD-XX.md`

**Examples:**
- `TEST-RESULTS-2026-01-04-01.md`
- `TEST-RESULTS-2026-01-04-02.md`

**Rules:**
- One run = one file
- File is never edited after completion
- If status is Failed — bug ID is mandatory
- If status is Blocked — reason is mandatory

---

## 3. Document Structure Standards

### 3.1 Requirement Structure
```markdown
ID: REQ-XXX
Title: <MODULE-NAME>
Module: <MODULE-NAME>
Priority: High / Medium / Low
Source: <FR-XX from SPECIFICATION or NFR>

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
- (Conditions that must be met before test execution)
- (Environment, data, permissions, versions)

Steps:
1. ...
2. ...
3. ...
(One step = one action)

Expected Result:
- (Clear, measurable, unambiguous expected behavior)

Postconditions:
- (What should remain after test execution)
- (Cleanup: delete temp files if needed)

Related Requirements:
- REQ-XXX

Related Bugs:
- BUG-YYY (if any)
```

### 3.3 Bug Report Structure
```markdown
ID: BUG-YYY
Found in: TC-XXX <MODULE-NAME>
Found during: CL-XXX <n> (if found via checklist)
Module: <MODULE-NAME>
Severity: Critical / Major / Minor
Priority: High / Medium / Low

Preconditions:
- (Conditions needed to reproduce)
- (Environment, product version, permissions)

Steps to Reproduce:
1. ...
2. ...
3. ...
(One step = one action)

Expected Result:
- (Clear, unambiguous, measurable expected behavior)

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
- Affirmative wording
- No steps
- No Expected Result
- If bug found → create test case
```

### 3.5 Test Results Structure
```markdown
Date: YYYY-MM-DD
Run: <TYPE> v<VERSION>
Tester: <NAME>
Environment: <OS, TOOLS, VERSIONS>

| Test Case ID | Name              | Status  | Bug     | Comment |
|--------------|-------------------|---------|---------|---------|
| TC-XXX       | <NAME>            | Passed  | -       | -       |
| TC-YYY       | <NAME>            | Failed  | BUG-ZZZ | ...     |

Found Bugs:
- BUG-XXX-TC-YYY <MODULE-NAME>

Conclusion:
- (Summary of test run results)
```

---

## 4. Test Case Statuses

- **Passed** — test executed successfully
- **Failed** — test failed, BUG-ID must be present
- **Blocked** — test cannot be executed (reason is mandatory)

---

## 5. Bug Severities

- **Critical** — System crash, data loss, security breach
- **Major** — Major functionality broken, no workaround
- **Minor** — Minor functionality issue, workaround exists

---

## 6. Bug Priorities

- **High** — Must be fixed before release
- **Medium** — Should be fixed if time permits
- **Low** — Can be deferred to future versions

---

## 7. Documentation Quality Rules

- No emotions
- Only facts
- Steps — one action per step
- Expected Result — measurable
- Actual Result — no assumptions
- Bugs are never deleted
- Tests are never renamed

---

## 8. Traceability

Every requirement must have:
- At least one test case (REQ → TC)
- Status tracked in Traceability Matrix

Every bug must have:
- Link to test case that found it (TC → BUG)
- Status tracked in Traceability Matrix

---

## 9. Version Control

- All QA artifacts are versioned with the code
- Document version matches product version
- Changes are tracked in CHANGELOG.md

---

## 10. Version Compatibility Policy

### Backward Compatibility Rules

When a new version (e.g., v2.0) is released, previous version artifacts (v1.0) may be updated **only** for the following reasons:

**Allowed updates to v1.0 artifacts:**
1. **Traceability improvements** — adding links to new v2.0 requirements (REQ-XXX) in v1.0 test cases
2. **Format unification** — standardizing document structure to match current templates
3. **Bug fixes in documentation** — correcting typos, broken links, or formatting issues
4. **Cross-version validation** — adding v2.0 validations that now apply to v1.0 test scenarios

**NOT allowed:**
1. Changing functional requirements content (v1.0 REQ descriptions)
2. Changing test case logic or steps (v1.0 TC scenarios)
3. Modifying acceptance criteria of v1.0 requirements
4. Removing or renaming v1.0 artifacts

### Rationale

This policy allows maintaining a **living traceability matrix** while preserving the **functional integrity** of previous versions. When v2.0 adds new validations (e.g., REQ-017 path validation), v1.0 test cases may reference these requirements because those validations now run during v1.0 tests execution in v2.0 codebase.

### Example (v2.0 project)

**v1.0 TC-001** was updated to include:
- `REQ-017` (SOURCE_DIR validation) — added in v2.0
- `REQ-018` (SOURCE_DIR not empty) — added in v2.0  
- `REQ-019` (7-Zip existence check) — added in v2.0

This is **allowed** because:
- TC-001 test steps remain identical to v1.0
- These validations now execute when TC-001 runs in v2.0
- It improves traceability without changing test functionality

**Documented:** 2026-01-12  
**Applies to:** v2.0 and all future versions

---

## 11. References

- [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)
- [Semantic Versioning](https://semver.org/spec/v2.0.0.html)
- Project SPECIFICATION (requirements source)
- Project CHANGELOG (version history)

---

**Version:** 2.0  
**Last Updated:** 2026-01-12  
**Author:** Sergey Gulyaev
