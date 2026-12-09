# Learnings
step 0 :
git checkout -b : let us create and switch to the branch the new branch created is the copy of 
main branch that's why we clean it before using


step 1:
step 1.2
reasoning behind the schema designs
Why books and copies are separate: "Clean Code" is one book, but the library may own 4 physical copies. A loan is for one specific copy, not for the book in general. If we merged them, the title and author would be duplicated 4 times.

Why book_authors exists: relational tables can't store a list in one cell. A "many-to-many" relationship always needs a small link table in the middle.

Why fines is its own table: a fine has its own lifecycle (unpaid, then paid), and the rule "3 unpaid fines block borrowing" needs us to count them easily.

Mermaid lets you write a diagram as plain text, and a tool draws the picture from it. The text lives in your repo like code, so you can edit it, commit it and see the changes in Git history, with no dragging boxes around.
Three ways to see the picture
On GitHub (the easiest). Put the diagram inside a Markdown file between a fence that starts with three backticks and the word mermaid, and ends with three backticks:
```mermaid
erDiagram
    CATEGORIES ||--o{ BOOKS : has
```
It reads: table on the left + symbol + table on the right + : + label.

Symbol	Meaning
||	exactly one
|o	zero or one
}o	zero or many
}|	one or many

step 1.3 - convert the designs into mysql tables
Start a MySQL container:
docker run --name library-mysql -e MYSQL_ROOT_PASSWORD=root123 -e MYSQL_DATABASE=library_db -p 3306:3306 -d mysql:8.4
--name gives it a name we can refer to. MYSQL_ROOT_PASSWORD sets the admin password (root123 is fine for local practice only, never for a real deployment). MYSQL_DATABASE creates an empty database called library_db. -p 3306:3306 makes MySQL reachable from your laptop (Spring Boot will use this later). -d runs it in the background.

Open a MySQL prompt inside the container
docker exec -it library-mysql mysql -uroot -proot123 library_db

after that create the schemas
