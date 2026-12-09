@'
# STATUS
Current phase/step: Phase 1, Step 1.3 (MySQL tables)
Done: Phase 0 (setup, branch, docs); Step 1.1 (requirements frozen); Step 1.2 (entities and ER diagram in docs/design.md)
In progress: docs/schema.sql (CREATE TABLE script), tested on MySQL running in Docker
Decisions: fresh build on feature/library-management-v1; Spring Boot + React + MySQL; Java 25, Maven 3.9.16; merge to main only when complete; campus library, accounts created by librarian (no self-registration); no reservations in v1; fine Rs 2/day capped at Rs 100 per loan; 3+ unpaid fines block borrowing; books/copies with history are retired, not deleted; one role per user; custom exceptions in Phases 3, 4, 6; notifications out of v1 (optional Phase 14)
Open doubts: -
Last commit: docs: add schema and ER diagram
'@ | Set-Content docs\STATUS.md -Encoding UTF8

$plan = Get-Content docs\PLAN.md -Raw
$plan = $plan.Replace('| 1.2 | Entities and ER diagram (docs/design.md) | In progress |', '| 1.2 | Entities and ER diagram (docs/design.md) | Done |')
$plan = $plan.Replace('| 1.3 | Turn the design into MySQL tables (SQL script) | Todo |', '| 1.3 | Turn the design into MySQL tables (SQL script) | In progress |')
$plan | Set-Content docs\PLAN.md -Encoding UTF8

git add .
git commit -m "docs: update status and plan after step 1.2"
git push