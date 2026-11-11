create table user_info (
    member_id number primary key,
    phone varchar2(20)
)

create sequence user_info
    start with 1
    increment by 1
    nocycle
    nocache;

desc user_info   
   
create table movie (
    movie_id number(3) primary key,
    title varchar2(100),
    runtime number(4)
)

create sequence movie_id
    start with 1
    increment by 1
    nocycle
    nocache;

create table screen(
    screen_id number(2) primary key,
    screen_num varchar2(10),
    total_seats number(3)
)  

desc screen

create table schedule (
    schedule_id number(3) primary key,
    movie_id number(3),
    screen_id number(2),
    show_date date,
    show_start_time varchar2(5),
    show_end_time varchar2(5),
    constraint fk_schedule_movie foreign key (movie_id) references movie(movie_id),
    constraint fk_schedule_screen foreign key (screen_id) references screen(screen_id)
)

desc schedule  

create table seat (
    seat_id number(3) primary key,
    screen_id number(2),
    seat_row varchar2(2),
    seat_col number(10),
    constraint fk_seat_screen foreign key (screen_id) references screen(screen_id)
)

desc seat

create table ticket (
    ticket_id number(10) primary key,
    schedule_id number(3),
    seat_id number(3),
    price number(6),
    constraint fk_ticket_schedule foreign key (schedule_id) references schedule(schedule_id),
    constraint fk_ticket_seat foreign key (seat_id) references seat(seat_id)
)

create sequence ticket_id
    start with 1
    increment by 1
    nocycle
    nocache;

desc ticket

create table product (
    product_id number(2) primary key,
    menu varchar2(100),
    category varchar2(50),
    price number(10),
    stock number(5)
)

desc product

create table orders (
    order_id number primary key,
    total_amount number(10),
    order_date date
)

create sequence order_id
    start with 1
    increment by 1
    nocycle
    nocache;

desc orders

create table order_item (
    order_item_id number(3) primary key,
    order_id number,
    product_id number(2),
    quantity number(3),
    price number(6),
    constraint fk_order_item_order foreign key (order_id) references orders(order_id),
    constraint fk_order_item_product foreign key (product_id) references product(product_id)
)

desc order_item

CREATE TABLE admin_user (
    admin_id   VARCHAR2(30) PRIMARY KEY,
    admin_pw   VARCHAR2(100) NOT NULL,
    admin_name VARCHAR2(50) DEFAULT '°ü¸®ÀÚ',
    reg_date   DATE DEFAULT SYSDATE
);

desc admin_user

commit

select * from tab

drop table movie

purge recyclebin

select * from product

-- PRODUCT Å×ÀÌºí ¿µÈ­°ü ½º³¼ ´õ¹Ì µ¥ÀÌÅÍ INSERT
INSERT INTO PRODUCT (product_id, menu, category, price, stock) VALUES (30, '°í¼ÒÆËÄÜ(L)', 'ÆËÄÜ', 6000, 50);
INSERT INTO PRODUCT (product_id, menu, category, price, stock) VALUES (31, '´ÞÄÞÆËÄÜ(L)', 'ÆËÄÜ', 6500, 50);
INSERT INTO PRODUCT (product_id, menu, category, price, stock) VALUES (32, '¹Ý¹ÝÆËÄÜ(L)', 'ÆËÄÜ', 7000, 40);
INSERT INTO PRODUCT (product_id, menu, category, price, stock) VALUES (40, 'ÄÝ¶ó(M)', 'À½·á', 3000, 100);
INSERT INTO PRODUCT (product_id, menu, category, price, stock) VALUES (41, '»çÀÌ´Ù(M)', 'À½·á', 3000, 100);
INSERT INTO PRODUCT (product_id, menu, category, price, stock) VALUES (50, 'Ä¥¸®ÇÖµµ±×', '½º³¼', 5500, 30);
INSERT INTO PRODUCT (product_id, menu, category, price, stock) VALUES (51, 'Ä¡ÁîÇÖµµ±×', '½º³¼', 5500, 30);
INSERT INTO PRODUCT (product_id, menu, category, price, stock) VALUES (52, 'ÇÃ·¹ÀÎ³ªÃÝ', '½º³¼', 5000, 25);
INSERT INTO PRODUCT (product_id, menu, category, price, stock) VALUES (53, '¹öÅÍ±¸ÀÌ¿ÀÂ¡¾î', '½º³¼', 7000, 20);
INSERT INTO PRODUCT (product_id, menu, category, price, stock) VALUES (60, '·¯ºêÄÞº¸(ÆËÄÜL+ÄÝ¶ó2)', 'ÄÞº¸', 12000, 15);

-- DB ¿µ±¸ ¹Ý¿µ (ÇÊ¼ö!)
COMMIT;

SELECT 
    o.order_id,
    o.order_date,
    p.menu,
    p.category,
    oi.quantity,
    oi.price,
    (oi.quantity * oi.price) AS item_total,
    o.total_amount AS order_total
FROM ORDERS o
JOIN ORDER_ITEM oi ON o.order_id = oi.order_id
JOIN PRODUCT p    ON oi.product_id = p.product_id
ORDER BY o.order_id, oi.order_item_id;

INSERT INTO ORDERS (order_id, total_amount, order_date) VALUES (101, 18000, SYSDATE - 1);
INSERT INTO ORDERS (order_id, total_amount, order_date) VALUES (102, 8500, SYSDATE);
INSERT INTO ORDERS (order_id, total_amount, order_date) VALUES (103, 12000, SYSDATE);


INSERT INTO ORDER_ITEM (order_item_id, order_id, product_id, quantity, price) VALUES (1, 101, 30, 2, 6000); 
INSERT INTO ORDER_ITEM (order_item_id, order_id, product_id, quantity, price) VALUES (2, 101, 40, 2, 3000); 
INSERT INTO ORDER_ITEM (order_item_id, order_id, product_id, quantity, price) VALUES (3, 102, 50, 1, 5500);  
INSERT INTO ORDER_ITEM (order_item_id, order_id, product_id, quantity, price) VALUES (4, 102, 41, 1, 3000);  
INSERT INTO ORDER_ITEM (order_item_id, order_id, product_id, quantity, price) VALUES (5, 103, 60, 1, 12000); 

select * from order_item

SELECT sequence_name FROM user_sequences;
CREATE SEQUENCE order_id START WITH 1 INCREMENT BY 1;

select * from orders

commit




