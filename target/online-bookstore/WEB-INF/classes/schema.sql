create table if not exists users (
    id int primary key auto_increment,
    username varchar(50) not null unique,
    password varchar(100) not null,
    full_name varchar(100) not null,
    role varchar(20) not null
);

create table if not exists categories (
    id int primary key auto_increment,
    name varchar(100) not null,
    description varchar(255)
);

create table if not exists books (
    id int primary key auto_increment,
    title varchar(200) not null,
    author varchar(100) not null,
    price decimal(10,2) not null,
    stock int not null,
    cover_url varchar(255),
    description text,
    category_id int not null,
    constraint fk_books_category foreign key (category_id) references categories(id)
);

insert into users (id, username, password, full_name, role) values
(1, 'admin', 'admin123', 'Store Manager', 'ADMIN'),
(2, 'reader', 'reader123', 'Returning Reader', 'USER')
on duplicate key update
username = values(username),
password = values(password),
full_name = values(full_name),
role = values(role);

insert into categories (id, name, description) values
(1, 'Fiction', 'Contemporary novels, classics, and literary discoveries'),
(2, 'Business', 'Leadership, economics, entrepreneurship, and workplace thinking'),
(3, 'Technology', 'Software, data, AI, and practical engineering books'),
(4, 'Lifestyle', 'Creativity, habits, design, food, and everyday living')
on duplicate key update
name = values(name),
description = values(description);

insert into books (id, title, author, price, stock, cover_url, description, category_id) values
(1, 'Tomorrow, and Tomorrow, and Tomorrow', 'Gabrielle Zevin', 96.00, 42, 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?auto=format&fit=crop&w=600&q=80', 'A warm and ambitious novel about friendship, creative work, and the lives built around games.', 1),
(2, 'Lessons in Chemistry', 'Bonnie Garmus', 82.00, 38, 'https://images.unsplash.com/photo-1519682337058-a94d519337bc?auto=format&fit=crop&w=600&q=80', 'A witty, heartfelt story about science, independence, and a woman refusing to be underestimated.', 1),
(3, 'The Psychology of Money', 'Morgan Housel', 68.00, 55, 'https://images.unsplash.com/photo-1554224155-6726b3ff858f?auto=format&fit=crop&w=600&q=80', 'Timeless lessons about wealth, behavior, risk, and the choices that shape financial life.', 2),
(4, 'Atomic Habits', 'James Clear', 75.00, 64, 'https://images.unsplash.com/photo-1506784983877-45594efa4cbe?auto=format&fit=crop&w=600&q=80', 'A practical guide to building better habits through small systems and consistent improvement.', 4),
(5, 'Designing Data-Intensive Applications', 'Martin Kleppmann', 118.00, 27, 'https://images.unsplash.com/photo-1515879218367-8466d910aaa4?auto=format&fit=crop&w=600&q=80', 'A trusted technology title for understanding reliable, scalable, and maintainable data systems.', 3),
(6, 'The Creative Act', 'Rick Rubin', 88.00, 31, 'https://images.unsplash.com/photo-1495446815901-a7297e633e8d?auto=format&fit=crop&w=600&q=80', 'A reflective guide to creativity, attention, and making meaningful work in any discipline.', 4)
on duplicate key update
title = values(title),
author = values(author),
price = values(price),
stock = values(stock),
cover_url = values(cover_url),
description = values(description),
category_id = values(category_id);
