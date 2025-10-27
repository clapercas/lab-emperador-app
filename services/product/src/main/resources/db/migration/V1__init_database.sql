create Table if not exists category (
    id INTEGER NOT NULL PRIMARY KEY,
    name VARCHAR(255),
    description VARCHAR(255)
);

CREATE TABLE if not exists product (
    id INTEGER NOT NULL PRIMARY KEY,
    name VARCHAR(255),
    description VARCHAR(255),
    available_quantity double precision not null,
    price numeric(38, 2),
    category_id INTEGER,
    constraint fk_category
    FOREIGN KEY(category_id) REFERENCES category(id)
);

create sequence if not exists category_seq increment by 50;
create sequence if not exists product_seq increment by 50;