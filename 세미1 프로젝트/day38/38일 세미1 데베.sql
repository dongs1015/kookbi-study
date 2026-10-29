create table user_info(
    memeber_id number primary key,
    phone varchar2(20)
)

create table screen(
    screen_id number(2) primary key,
    screen_num varchar2(10),
    total_seats number(3)
)

create table movie(
    movie_id number(3) primary key,
    title varchar2(100),
    runtime number(4)
)

create table product (
    product_id number(2) primary key,
    menu varchar2(100),
    category varchar2(50),
    price number(10),
    stock number(5)
)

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

create table seat (
    seat_id number(3) primary key,
    screen_id number(2),
    seat_row varchar2(2),
    seat_col number(10),
    constraint fk_seat_screen foreign key (screen_id) references screen(screen_id)
)

create table orders (
    order_id number primary key,
    total_amount number(10),
    order_date date
)

create table order_item (
    order_item_id number(3) primary key,
    order_id number,
    product_id number(2),
    quantity number(3),
    price number(6),
    constraint fk_order_item_order foreign key (order_id) references orders(order_id),
    constraint fk_order_item_product foreign key (product_id) references product(product_id)
)

create table ticket (
    ticket_id number(10) primary key,
    schedule_id number(3),
    seat_id number(3),
    price number(6),
    constraint fk_ticket_schedule foreign key (schedule_id) references schedule(schedule_id),
    constraint fk_ticket_seat foreign key (seat_id) references seat(seat_id)
)

select * from tab

DROP TABLE ticket;
DROP TABLE schedule;
DROP TABLE movie;

PURGE RECYCLEBIN

insert into movie values (1, '스파이더맨', 130); 
insert into movie values (2, '배트맨', 160);
insert into movie values (3, '아이언맨', 180);
insert into movie values (4, '치이카와', 116);
insert into movie values (5, '어벤져스', 140);
insert into movie values (6, '오디세우스', 120);
insert into movie values (7, '킹스맨', 190);
insert into movie values (8, '로맨스', 145);
insert into movie values (9, '스릴러', 127);

commit 

select * from schedule
select * from movie

insert into schedule values(1