@'
# STATUS
Current phase/step: Phase 1, Step 1.2 (entities and ER diagram)
Done: Phase 0 (setup, branch, docs); Phase 1 Step 1.1 (requirements frozen in docs/requirements.md)
In progress: docs/design.md (entity list + ER diagram)
Decisions: fresh build on feature/library-management-v1; Spring Boot + React + MySQL; Java 25, Maven 3.9.16; merge to main only when complete; campus library, accounts created by librarian (no self-registration); no reservations in v1; fine Rs 2/day capped at Rs 100 per loan; 3+ unpaid fines block borrowing; books/copies with history are retired, not deleted; one role per user
Open doubts: -
Last commit: docs: finalize requirements (no reservations, librarian-created accounts)
'@ | Set-Content docs\STATUS.md
git add .
git commit -m "docs: update status after step 1.1"
git push