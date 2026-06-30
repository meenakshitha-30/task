 USE mydatabase;
 -- CREATE TABLE
 CREATE TABLE Books(
  book_id INT UNIQUE AUTO_INCREMENT,
  title VARCHAR(50) NOT NULL,
  isbn VARCHAR(50) UNIQUE ,
  price DECIMAL(20,5),
  published_date DATE,
  in_stock INT DEFAULT 1,
  PRIMARY KEY(book_id));
  
  DESC Books;
  
  -- INSERTING DATA

INSERT INTO Books
   (title , isbn , price , published_date , in_stock)
VALUES
   ('english learning' , '852496' , 528 , '2020-08-09' , 10),
   ('tamil learning' , '4586282' , 752 , '2005-05-10' , 03),
   ('telugu learning' , '78951552' , 456 , '2000-08-05' , 18),
   ('social learning' , '8529637441' , 358 , '2023-10-25' , 15),
   ('maths learning' , '14662354' , 900 , '2001-02-28' , 03);
   
   SELECT *
   from Books;
   
   -- changing title to booktitle
   
   ALTER TABLE Books
   CHANGE COLUMN title book_title VARCHAR(70); 
   
   
   -- changing datatype
   ALTER TABLE Books
MODIFY COLUMN price FLOAT;

-- adding new value in container

ALTER TABLE Books
ADD COLUMN author_name VARCHAR(50) NOT NULL DEFAULT 'Unknown';


-- updating exisitig data

SET SQL_SAFE_UPDATES = 0;

UPDATE Books
SET price = price * 0.9
WHERE published_date < '2020-01-01';

SET SQL_SAFE_UPDATES = 1;

-- DELECT SPECIFIC RECORD
 
 DELETE FROM Books 
 WHERE in_stocks=0;
 SET SQL_SAFE_UPDATES = 0;
 
 -- AUTO INCREMENT values
 ALTER TABLE Books
AUTO_INCREMENT = 101;

INSERT INTO Books (book_title, isbn, price, published_date, in_stock, author_name)
VALUES ('C learning', '97526859', 458, '2005-08-28', 10, 'rama');

  DESC Books;
  
  -- SELECT WITH PATTERN MATCHING
  
  SELECT book_title, price, published_date
FROM Books
WHERE book_title LIKE '%History%'
AND price > 300
ORDER BY price DESC;

-- 2ND TABLE 

CREATE TABLE Members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    member_name VARCHAR(100) NOT NULL,
    join_date DATE NOT NULL DEFAULT (CURRENT_DATE)
);
 
DESC Members;
INSERT INTO Members (member_name, join_date)
VALUES
('Meena', '2004-01-25'),
('chencu', '2020-02-20'),
('padhu', '2023-08-19'),
('Devi', '2025-05-15'),
('samee', '2024-10-28');



  
SELECT * FROM Members;
 
 


   
   
  
  
  
  

  