CREATE TABLE categories (
                            id   BIGINT       NOT NULL AUTO_INCREMENT,
                            name VARCHAR(100) NOT NULL,
                            PRIMARY KEY (id),
                            UNIQUE KEY uk_categories_name (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE authors (
                         id   BIGINT       NOT NULL AUTO_INCREMENT,
                         name VARCHAR(150) NOT NULL,
                         PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE users (
                       id            BIGINT       NOT NULL AUTO_INCREMENT,
                       college_id    VARCHAR(30)  NOT NULL,
                       full_name     VARCHAR(100) NOT NULL,
                       email         VARCHAR(150) NOT NULL,
                       password_hash VARCHAR(255) NOT NULL,
                       role          ENUM('ADMIN','LIBRARIAN','MEMBER') NOT NULL,
                       member_type   ENUM('STUDENT','FACULTY','STAFF') NULL,
                       active        BOOLEAN      NOT NULL DEFAULT TRUE,
                       created_at    DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
                       PRIMARY KEY (id),
                       UNIQUE KEY uk_users_college_id (college_id),
                       UNIQUE KEY uk_users_email (email),
                       CONSTRAINT chk_users_member_type CHECK (
                           (role = 'MEMBER' AND member_type IS NOT NULL)
                               OR (role <> 'MEMBER' AND member_type IS NULL)
                           )
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE books (
                       id               BIGINT       NOT NULL AUTO_INCREMENT,
                       isbn             VARCHAR(17)  NULL,
                       title            VARCHAR(255) NOT NULL,
                       publisher        VARCHAR(150) NULL,
                       publication_year SMALLINT     NULL,
                       category_id      BIGINT       NOT NULL,
                       status           ENUM('ACTIVE','RETIRED') NOT NULL DEFAULT 'ACTIVE',
                       created_at       DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
                       PRIMARY KEY (id),
                       UNIQUE KEY uk_books_isbn (isbn),
                       KEY idx_books_title (title),
                       CONSTRAINT fk_books_category FOREIGN KEY (category_id) REFERENCES categories (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE book_authors (
                              book_id   BIGINT NOT NULL,
                              author_id BIGINT NOT NULL,
                              PRIMARY KEY (book_id, author_id),
                              CONSTRAINT fk_book_authors_book   FOREIGN KEY (book_id)   REFERENCES books (id),
                              CONSTRAINT fk_book_authors_author FOREIGN KEY (author_id) REFERENCES authors (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE book_copies (
                             id               BIGINT      NOT NULL AUTO_INCREMENT,
                             book_id          BIGINT      NOT NULL,
                             accession_number VARCHAR(30) NOT NULL,
                             status           ENUM('AVAILABLE','ON_LOAN','LOST','DAMAGED','RETIRED') NOT NULL DEFAULT 'AVAILABLE',
                             created_at       DATETIME    NOT NULL DEFAULT CURRENT_TIMESTAMP,
                             PRIMARY KEY (id),
                             UNIQUE KEY uk_book_copies_accession (accession_number),
                             CONSTRAINT fk_book_copies_book FOREIGN KEY (book_id) REFERENCES books (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE loans (
                       id            BIGINT   NOT NULL AUTO_INCREMENT,
                       copy_id       BIGINT   NOT NULL,
                       member_id     BIGINT   NOT NULL,
                       issued_by     BIGINT   NOT NULL,
                       issue_date    DATE     NOT NULL,
                       due_date      DATE     NOT NULL,
                       return_date   DATE     NULL,
                       renewal_count TINYINT  NOT NULL DEFAULT 0,
                       PRIMARY KEY (id),
                       KEY idx_loans_member_return (member_id, return_date),
                       CONSTRAINT fk_loans_copy      FOREIGN KEY (copy_id)   REFERENCES book_copies (id),
                       CONSTRAINT fk_loans_member    FOREIGN KEY (member_id) REFERENCES users (id),
                       CONSTRAINT fk_loans_issued_by FOREIGN KEY (issued_by) REFERENCES users (id),
                       CONSTRAINT chk_loans_dates    CHECK (due_date >= issue_date),
                       CONSTRAINT chk_loans_renewals CHECK (renewal_count BETWEEN 0 AND 1)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE fines (
                       id          BIGINT       NOT NULL AUTO_INCREMENT,
                       loan_id     BIGINT       NOT NULL,
                       amount      DECIMAL(8,2) NOT NULL,
                       status      ENUM('UNPAID','PAID') NOT NULL DEFAULT 'UNPAID',
                       paid_on     DATETIME     NULL,
                       recorded_by BIGINT       NULL,
                       PRIMARY KEY (id),
                       UNIQUE KEY uk_fines_loan (loan_id),
                       CONSTRAINT fk_fines_loan        FOREIGN KEY (loan_id)     REFERENCES loans (id),
                       CONSTRAINT fk_fines_recorded_by FOREIGN KEY (recorded_by) REFERENCES users (id),
                       CONSTRAINT chk_fines_amount     CHECK (amount >= 0 AND amount <= 100)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;