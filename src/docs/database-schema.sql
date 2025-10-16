CREATE TABLE authors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    bio TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) COMMENT 'Table to store authors information';

CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) COMMENT 'Table to store blog post categories';

CREATE TABLE tags (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) COMMENT 'Table to store tags for blog posts';

CREATE TABLE posts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    content TEXT NOT NULL,
    author_id INT,
    category_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (author_id) REFERENCES authors(id) ON DELETE SET NULL,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL
) COMMENT 'Table to store blog posts';

CREATE TABLE comments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    post_id INT,
    author_name VARCHAR(255) NOT NULL,
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (post_id) REFERENCES posts(id) ON DELETE CASCADE
) COMMENT 'Table to store comments on blog posts';

CREATE TABLE media (
    id INT AUTO_INCREMENT PRIMARY KEY,
    post_id INT,
    url VARCHAR(255) NOT NULL,
    type VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (post_id) REFERENCES posts(id) ON DELETE CASCADE
) COMMENT 'Table to store media files associated with blog posts';

-- Sample seed data
INSERT INTO authors (name, email, bio) VALUES
('John Doe', 'john@example.com', 'A passionate writer.'),
('Jane Smith', 'jane@example.com', 'Loves to share knowledge.');

INSERT INTO categories (name, description) VALUES
('Technology', 'Posts related to technology.'),
('Lifestyle', 'Posts about lifestyle and wellness.');

INSERT INTO tags (name) VALUES
('Programming'),
('Health'),
('Travel');

INSERT INTO posts (title, content, author_id, category_id) VALUES
('First Post', 'This is the content of the first post.', 1, 1),
('Second Post', 'This is the content of the second post.', 2, 2);

INSERT INTO comments (post_id, author_name, content) VALUES
(1, 'Alice', 'Great post!'),
(1, 'Bob', 'Thanks for sharing.');

INSERT INTO media (post_id, url, type) VALUES
(1, 'http://example.com/image1.jpg', 'image'),
(2, 'http://example.com/video1.mp4', 'video');