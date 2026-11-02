select * from tab
select * from ticket

create table ticket (
    ticket_id number primary key,
    schedule_id number(3),
    seat_id number(3),
    price number(6),
    constraint fk_ticket_schedule foreign key (schedule_id) references schedule(schedule_id),
    constraint fk_ticket_seat foreign key (seat_id) references seat(seat_id)
)

create sequence ticket_idx
    start with 1
    increment by 1
    nocycle
    nocache;

select * from schedule
select * from seat
select * from ticket
insert into ticket values(ticket_idx.nextval,6 , 5, 30000)
insert into ticket values(ticket_idx.nextval,18 , 5, 30000)
insert into ticket values(ticket_idx.nextval,6 , 16, 30000)
insert into ticket values(ticket_idx.nextval,18 , 20, 30000)
insert into ticket values(ticket_idx.nextval,18 , 40, 30000)
insert into ticket values(ticket_idx.nextval,25 , 5, 30000)
insert into ticket values(ticket_idx.nextval,25 , 13, 30000)
insert into ticket values(ticket_idx.nextval,25 , 31, 30000)
insert into ticket values(ticket_idx.nextval,25 , 45, 30000)
insert into ticket values(ticket_idx.nextval,25 , 59, 30000)
insert into ticket values(ticket_idx.nextval,27 , 5, 30000)
insert into ticket values(ticket_idx.nextval,27 , 6, 30000)
insert into ticket values(ticket_idx.nextval,27 , 7, 30000)
insert into ticket values(ticket_idx.nextval,27 , 8, 30000)
insert into ticket values(ticket_idx.nextval,27 , 9, 30000)
insert into ticket values(ticket_idx.nextval,27 , 31, 30000)
insert into ticket values(ticket_idx.nextval,27 , 32, 30000)

commit




