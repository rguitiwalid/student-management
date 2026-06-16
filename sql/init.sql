CREATE TABLE IF NOT EXISTS students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    age INT NOT NULL
);

INSERT INTO students (name, email, age) VALUES
    ('Alice Martin', 'alice@example.com', 20),
    ('Bob Dupont', 'bob@example.com', 22),
    ('Carla Gomez', 'carla@example.com', 21);
