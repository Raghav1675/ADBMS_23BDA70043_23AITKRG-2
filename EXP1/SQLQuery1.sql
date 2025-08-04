-- Step 1: Create the Author table 
CREATE TABLE Author ( 
    author_id INT PRIMARY KEY, 
    author_name VARCHAR(100), 
    country VARCHAR(50) 
);

-- Step 2: Create the Book table with a foreign key reference to Author 
CREATE TABLE Book ( 
    book_id INT PRIMARY KEY, 
    title VARCHAR(150), 
    author_id INT, 
    FOREIGN KEY (author_id) REFERENCES Author(author_id) 
); 
 
-- Step 3: Insert dummy records into Author 
INSERT INTO Author (author_id, author_name, country) VALUES 
(1, 'Neil Gaiman', 'United Kingdom'), 
(2, 'Margaret Atwood', 'Canada'), 
(3, 'Chimamanda Ngozi Adichie', 'Nigeria'); 
 
-- Step 4: Insert dummy records into Book 
INSERT INTO Book (book_id, title, author_id) VALUES 
(201, 'American Gods', 1), 
(202, 'The Handmaid''s Tale', 2), 
(203, 'Half of a Yellow Sun', 3); 
 
-- Step 5: Perform an INNER JOIN to get the required data 
SELECT  
    B.title AS book_title, 
    A.author_name, 
    A.country 
FROM  
    Book B 
INNER JOIN  
    Author A ON B.author_id = A.author_id;
