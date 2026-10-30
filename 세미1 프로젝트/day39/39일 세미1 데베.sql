select * from tab
select * from movie
select * from schedule
select * from screen
select * from seat
select * from ticket

insert into screen values(1, '1包2D', 40)
insert into screen values(2, '2包3D', 60)
insert into screen values(3, '3包2D', 60)
insert into screen values(4, '4包3D', 60)
insert into screen values(5, '5包4D', 60)
insert into screen values(6, '6包4DX', 100)

insert into schedule values(1, 4, 1, TO_DATE('10/30', 'MM/DD'), '0900', '1100')
insert into schedule values(2, 1, 1, TO_DATE('10/30', 'MM/DD'), '1200', '1400')
insert into schedule values(3, 4, 1, TO_DATE('10/30', 'MM/DD'), '1500', '1700')
insert into schedule values(4, 3, 1, TO_DATE('10/30', 'MM/DD'), '1800', '2000')
insert into schedule values(5, 2, 1, TO_DATE('10/30', 'MM/DD'), '2100', '2300')

insert into schedule values(6, 5, 2, TO_DATE('10/30', 'MM/DD'), '0900', '1100')
insert into schedule values(7, 7, 2, TO_DATE('10/30', 'MM/DD'), '1200', '1400')
insert into schedule values(8, 6, 2, TO_DATE('10/30', 'MM/DD'), '1500', '1700')
insert into schedule values(9, 9, 2, TO_DATE('10/30', 'MM/DD'), '1800', '2000')
insert into schedule values(10, 8, 2, TO_DATE('10/30', 'MM/DD'), '2100', '2300')

insert into schedule values(11, 3, 3, TO_DATE('10/30', 'MM/DD'), '0900', '1100')
insert into schedule values(12, 2, 3, TO_DATE('10/30', 'MM/DD'), '1200', '1400')
insert into schedule values(13, 1, 3, TO_DATE('10/30', 'MM/DD'), '1500', '1700')
insert into schedule values(14, 4, 3, TO_DATE('10/30', 'MM/DD'), '1800', '2000')
insert into schedule values(15, 3, 3, TO_DATE('10/30', 'MM/DD'), '2100', '2300')

insert into schedule values(16, 8, 4, TO_DATE('10/30', 'MM/DD'), '0900', '1100')
insert into schedule values(17, 9, 4, TO_DATE('10/30', 'MM/DD'), '1200', '1400')
insert into schedule values(18, 5, 4, TO_DATE('10/30', 'MM/DD'), '1500', '1700')
insert into schedule values(19, 7, 4, TO_DATE('10/30', 'MM/DD'), '1800', '2000')
insert into schedule values(20, 6, 4, TO_DATE('10/30', 'MM/DD'), '2100', '2300')

insert into schedule values(21, 6, 5, TO_DATE('10/30', 'MM/DD'), '0900', '1100')
insert into schedule values(22, 8, 5, TO_DATE('10/30', 'MM/DD'), '1200', '1400')
insert into schedule values(23, 9, 5, TO_DATE('10/30', 'MM/DD'), '1500', '1700')
insert into schedule values(24, 8, 5, TO_DATE('10/30', 'MM/DD'), '1800', '2000')
insert into schedule values(25, 5, 5, TO_DATE('10/30', 'MM/DD'), '2100', '2300')

insert into schedule values(26, 7, 6, TO_DATE('10/30', 'MM/DD'), '0900', '1100')
insert into schedule values(27, 5, 6, TO_DATE('10/30', 'MM/DD'), '1200', '1400')
insert into schedule values(28, 1, 6, TO_DATE('10/30', 'MM/DD'), '1500', '1700')
insert into schedule values(29, 9, 6, TO_DATE('10/30', 'MM/DD'), '1800', '2000')
insert into schedule values(30, 3, 6, TO_DATE('10/30', 'MM/DD'), '2100', '2300')

BEGIN
    FOR r IN 1..4 LOOP
        FOR c IN 1..10 LOOP
            INSERT INTO seat
            VALUES (
                (r - 1) * 10 + c,
                1,
                r,
                c
            );
        END LOOP;
    END LOOP;
END;

BEGIN
    FOR r IN 1..6 LOOP
        FOR c IN 1..10 LOOP
            INSERT INTO seat
            VALUES (
                40+(r - 1) * 10 + c,
                2,
                r,
                c
            );
        END LOOP;
    END LOOP;
END;

BEGIN
    FOR r IN 1..6 LOOP
        FOR c IN 1..10 LOOP
            INSERT INTO seat
            VALUES (
                100+(r - 1) * 10 + c,
                3,
                r,
                c
            );
        END LOOP;
    END LOOP;
END;

BEGIN
    FOR r IN 1..6 LOOP
        FOR c IN 1..10 LOOP
            INSERT INTO seat
            VALUES (
                160+(r - 1) * 10 + c,
                4,
                r,
                c
            );
        END LOOP;
    END LOOP;
END;

BEGIN
    FOR r IN 1..6 LOOP
        FOR c IN 1..10 LOOP
            INSERT INTO seat
            VALUES (
                220+(r - 1) * 10 + c,
                5,
                r,
                c
            );
        END LOOP;
    END LOOP;
END;

BEGIN
    FOR r IN 1..10 LOOP
        FOR c IN 1..10 LOOP
            INSERT INTO seat
            VALUES (
                280+(r - 1) * 10 + c,
                6,
                r,
                c
            );
        END LOOP;
    END LOOP;
END;

select movie_id , screen_id
from schedule
where movie_id = 5

INSERT INTO TICKET VALUES (1, 1, 6, 12000);
INSERT INTO TICKET VALUES (2, 1, 8, 12000);
INSERT INTO TICKET VALUES (3, 1, 13, 12000);
INSERT INTO TICKET VALUES (4, 1, 40, 12000);

INSERT INTO TICKET VALUES (5, 2, 5, 12000);
INSERT INTO TICKET VALUES (6, 2, 10, 12000);
INSERT INTO TICKET VALUES (7, 2, 20, 12000);
INSERT INTO TICKET VALUES (8, 2, 34, 12000);

INSERT INTO TICKET VALUES (9, 3, 7, 12000);
INSERT INTO TICKET VALUES (10, 3, 18, 12000);
INSERT INTO TICKET VALUES (11, 3, 23, 12000);
INSERT INTO TICKET VALUES (12, 3, 36, 12000);

desc schedule;


