Need provide full SQL code. No placeholders. Include comments.```sql
-- =====================================================
-- Exercise 1: Normalize a Blog Database
-- =====================================================

-- Step 1: Raw Dataset Analysis
-- authortitleword_countviews
-- Maria Charlotte Best Paint Colors 81 41414
-- Juan Perez Small Space Decorating Tips 114 6221
-- Maria Charlotte Hot Accessories 98 6105
-- Maria Charlotte Mixing Textures 76 522
-- Juan Perez Kitchen Refresh 124 2307
-- Maria Charlotte Homemade Art Hacks 100 2193
-- Gemma Alcocer Refinishing Wood Floors 157 17542

-- Step 2: DDL - Normalized Schema (3NF)

-- Drop tables if they already exist
DROP TABLE IF EXISTS posts;
DROP TABLE IF EXISTS authors;

-- Create authors table
CREATE TABLE authors (
    author_id INT PRIMARY KEY,
    author_name VARCHAR(100) NOT NULL
);

-- Create posts table
CREATE TABLE posts (
    post_id INT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    word_count INT NOT NULL,
    views INT NOT NULL,
    author_id INT NOT NULL,
    FOREIGN KEY (author_id) REFERENCES authors(author_id)
);

-- Step 3: Insert sample data

-- Insert authors
INSERT INTO authors (author_id, author_name) VALUES
    (1, 'Maria Charlotte'),
    (2, 'Juan Perez'),
    (3, 'Gemma Alcocer');

-- Insert posts
INSERT INTO posts (post_id, title, word_count, views, author_id) VALUES
    (1,  'Best Paint Colors',                             81,  414, 1),
    (2,  'Small Space Decorating Tips',                   114, 6221, 2),
    (3,  'Hot Accessories',                              98, 6105, 1),
    (4,  'Mixing Textures',                               76,  522, 1),
    (5,  'Kitchen Refresh',                               124, 2307, 2),
    (6,  'Homemade Art Hacks',                            100, 2193, 1),
    (7,  'Refinishing Wood Floors',                       157,17542, 3);

-- Verify the data
SELECT * FROM authors;
SELECT * FROM posts;

-- Join to see normalized data
SELECT a.author_name, p.title, p.word_count, p.views
FROM posts p
JOIN authors a ON p.author_id = a.author_id;
