# Design: Library Management System

## 1. Schema (text)

Notation: PK = primary key, FK = foreign key, UK = unique, NN = not null.
[design.md](design.md)
```text
users
  id               BIGINT        PK, auto-increment
  college_id       VARCHAR(30)   NN, UK
  full_name        VARCHAR(100)  NN
  email            VARCHAR(150)  NN, UK
  password_hash    VARCHAR(255)  NN
  role             ENUM(ADMIN, LIBRARIAN, MEMBER)  NN
  member_type      ENUM(STUDENT, FACULTY, STAFF)   only for MEMBER, else NULL
  active           BOOLEAN       NN, default true
  created_at       DATETIME      NN

categories
  id               BIGINT        PK
  name             VARCHAR(100)  NN, UK

authors
  id               BIGINT        PK
  name             VARCHAR(150)  NN

books
  id               BIGINT        PK
  isbn             VARCHAR(17)   UK, may be NULL (old books)
  title            VARCHAR(255)  NN
  publisher        VARCHAR(150)
  publication_year SMALLINT
  category_id      BIGINT        FK -> categories.id, NN
  status           ENUM(ACTIVE, RETIRED)  NN, default ACTIVE
  created_at       DATETIME      NN

book_authors
  book_id          BIGINT        FK -> books.id
  author_id        BIGINT        FK -> authors.id
  PK (book_id, author_id)

book_copies
  id               BIGINT        PK
  book_id          BIGINT        FK -> books.id, NN
  accession_number VARCHAR(30)   NN, UK
  status           ENUM(AVAILABLE, ON_LOAN, LOST, DAMAGED, RETIRED)  NN, default AVAILABLE
  created_at       DATETIME      NN

loans
  id               BIGINT        PK
  copy_id          BIGINT        FK -> book_copies.id, NN
  member_id        BIGINT        FK -> users.id, NN   (the borrower)
  issued_by        BIGINT        FK -> users.id, NN   (the librarian)
  issue_date       DATE          NN
  due_date         DATE          NN
  return_date      DATE          NULL until returned
  renewal_count    TINYINT       NN, default 0

fines
  id               BIGINT        PK
  loan_id          BIGINT        FK -> loans.id, NN, UK   (at most one fine per loan)
  amount           DECIMAL(8,2)  NN
  status           ENUM(UNPAID, PAID)  NN, default UNPAID
  paid_on          DATETIME      NULL until paid
  recorded_by      BIGINT        FK -> users.id, NULL until paid
```

Rules the database cannot fully enforce (we enforce them in the service code, Phase 4):
max 3 active loans per member, only one open loan per copy, no renewal when overdue,
3+ unpaid fines block borrowing, fine capped at Rs 100 per loan.

## 2. ER diagram

```mermaid
erDiagram
    CATEGORIES ||--o{ BOOKS : has
    BOOKS ||--o{ BOOK_AUTHORS : "written by"
    AUTHORS ||--o{ BOOK_AUTHORS : writes
    BOOKS ||--o{ BOOK_COPIES : "has copies"
    BOOK_COPIES ||--o{ LOANS : "lent in"
    USERS ||--o{ LOANS : "borrows (member)"
    USERS ||--o{ LOANS : "issues (librarian)"
    LOANS ||--o| FINES : "may have"
    USERS ||--o{ FINES : "records payment"

    USERS {
        bigint id PK
        varchar college_id UK
        varchar full_name
        varchar email UK
        varchar password_hash
        enum role
        enum member_type
        boolean active
        datetime created_at
    }
    CATEGORIES {
        bigint id PK
        varchar name UK
    }
    AUTHORS {
        bigint id PK
        varchar name
    }
    BOOKS {
        bigint id PK
        varchar isbn UK
        varchar title
        varchar publisher
        smallint publication_year
        bigint category_id FK
        enum status
        datetime created_at
    }
    BOOK_AUTHORS {
        bigint book_id PK
        bigint author_id PK
    }
    BOOK_COPIES {
        bigint id PK
        bigint book_id FK
        varchar accession_number UK
        enum status
        datetime created_at
    }
    LOANS {
        bigint id PK
        bigint copy_id FK
        bigint member_id FK
        bigint issued_by FK
        date issue_date
        date due_date
        date return_date
        tinyint renewal_count
    }
    FINES {
        bigint id PK
        bigint loan_id FK
        decimal amount
        enum status
        datetime paid_on
        bigint recorded_by FK
    }
```
