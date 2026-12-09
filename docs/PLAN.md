@'
# PLAN: Library Management System (Spring Boot + React + MySQL)

Campus library for college students, staff and faculty. Built step by step on branch
feature/library-management-v1. Merge to main only when the project is complete.

## Working rules
- One step at a time. Move on only when the step is confirmed done and all doubts are clear.
- After every finished step: update docs/STATUS.md, add lines to docs/learnings.md, commit and push.
- Scope is frozen in docs/requirements.md. Changes to scope are decided together first.

## Phases

| Phase | What we do | Status |
|---|---|---|
| 0 | Orientation: tool check, branch, docs | Done |
| 1 | Requirements and domain design: requirements, ER diagram, MySQL table scripts | In progress |
| 2 | Backend skeleton: Spring Boot, MySQL, Flyway migrations, layered structure | Todo |
| 3 | Core CRUD: Books, Authors/Categories, Members, with custom exceptions for not-found and duplicates | Todo |
| 4 | Borrow/return workflow: transactions, business rules, custom business-rule exceptions, due dates, renewals, fines | Todo |
| 5 | Security: JWT login, roles (Admin, Librarian, Member) | Todo |
| 6 | API quality: validation, global exception handler, pagination/search, OpenAPI docs | Todo |
| 7 | Backend testing: JUnit, Mockito, MockMvc, Testcontainers | Todo |
| 8 | React setup: Vite, routing, API layer, auth state | Todo |
| 9 | Frontend features: catalog and search, borrowing, admin screens | Todo |
| 10 | Frontend tests and end-to-end integration | Todo |
| 11 | Docker and Docker Compose for the whole stack | Todo |
| 12 | CI with GitHub Actions: build and test on every push | Todo |
| 13 | Free deployment, README, final polish | Todo |
| 14 | Optional extension: email reminders for due and overdue loans (decide after Phase 10) | Optional |

## Phase 1 steps
| Step | What we do | Status |
|---|---|---|
| 1.1 | Requirements: roles, features, business rules, out of scope | Done |
| 1.2 | Entities and ER diagram (docs/design.md) | In progress |
| 1.3 | Turn the design into MySQL tables (SQL script) | Todo |
| 1.4 | Review the whole design and freeze it | Todo |

## Custom exceptions (where they appear)
- Phase 3: ResourceNotFoundException, DuplicateResourceException
- Phase 4: CopyNotAvailableException, LoanLimitExceededException, MemberBlockedException,
  RenewalNotAllowedException, InvalidOperationException
- Phase 6: one global handler (@RestControllerAdvice) turns every exception into a clean JSON error
  '@ | Set-Content docs\PLAN.md -Encoding UTF8
  git add .
  git commit -m "docs: update plan (custom exceptions, no reservations, status column)"
  git push