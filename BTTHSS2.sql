use cntt3_database;
create table book (
    book_id char(5) primary key,
    book_name varchar(200) not null,
    quantity_book int not null check (quantity_book >= 0),
    price decimal(10,2) default 5000
);
create table borrow_books (
    borrow_book_id int auto_increment primary key,
    book_id char(5) not null,
    borrow_date date not null default (current_date()),
	foreign key (book_id) references book (book_id)
);
alter table book
add column NgayNhap date;