use infio_pyrzykt;
# ZADANIE 1
create table pracownik(id_pracownika int primary key auto_increment, imie varchar(40) not null, nazwisko varchar(60) not null, data_urodzenia date not null);
insert into pracownik(imie, nazwisko, data_urodzenia) values ('Jan','Kowalski', '1900-05-01'), ('Jan','Kowalski', '1900-05-01'), ('Jan','Kowalski', '1900-05-01');
update pracownik set data_urodzenia = '1996-06-15' where id_pracownika = 1;

# ZADANIE 2
create table zadanie(id_zadania int primary key auto_increment, nazwa_zadania varchar(150), priorytet varchar(20), opis text, pracownik int, constraint fk_pracownik foreign key(pracownik) references pracownik(id_pracownika) on delete set null);
alter table zadanie alter column  priorytet set default "normalny";
insert into zadanie (nazwa_zadania, priorytet, pracownik) values ('test1', 'test1', 1), ('test1', 'test1', 2), ('test1', 'test1', 3);

# ZADANIE 3
create table projekt (id_projektu int primary key not null auto_increment, nazwa_projektu varchar(150), data_rozpoczecia date, data_zakonczenia date);
alter table projekt add column menadzer_projektu int, add constraint fk_menadzer foreign key (menadzer_projektu) references pracownik(id_pracownika);
insert into projekt (nazwa_projektu, data_rozpoczecia, data_zakonczenia, menadzer_projektu) values ('test', '2026-11-09', "2026-11-10", 1),('test2', '2026-11-09', "2026-11-10", 2);
alter table zadanie add column projekt int, add constraint fk_zadanie_projekt foreign key (projekt) references projekt(id_projektu) on delete cascade;

# ZADANIE 4
create table sprint(id_sprintu int primary key auto_increment, numer_sprintu int unsigned not null, data_rozpoczecia date not null, data_zakonczenia date not null);
alter table zadanie add column sprint int, add constraint fk_zadanie_sprint foreign key (sprint) references sprint(id_sprintu) on delete set null;
insert into sprint (numer_sprintu, data_rozpoczecia , data_zakonczenia) values (1, "2026-11-01",'2026-11-02');
update zadanie set sprint = 1 where id_zadania in (1,2);

# ZADANIE 5
create table status (id_statusu int primary key auto_increment, nazwa_statusu varchar(20) not null);
insert into status (nazwa_statusu) values ('Do zrobienia'), ('w toku'), ('Zakonczone');

# ZADANIE 6
CREATE TABLE zadanie_has_status (id_zdarzenia INT PRIMARY KEY AUTO_INCREMENT, id_zadania INT NOT NULL, id_statusu INT NOT NULL, data_zdarzenia TIMESTAMP DEFAULT CURRENT_TIMESTAMP, CONSTRAINT fk_zhs_zadanie FOREIGN KEY (id_zadania) REFERENCES zadanie(id_zadania) ON DELETE CASCADE, CONSTRAINT fk_zhs_status FOREIGN KEY (id_statusu) REFERENCES status(id_statusu) ON DELETE CASCADE);
INSERT INTO zadanie_has_status (id_zadania, id_statusu) VALUES (1, 1), (1, 2), (2, 1); 
DELETE FROM projekt WHERE id_projektu = 1;
DROP TABLE sprint;


select * from pracownik;
SELECT CONSTRAINT_NAME, TABLE_NAME FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS WHERE CONSTRAINT_TYPE = 'FOREIGN KEY' AND TABLE_NAME = 'zadanie';
Select constraint_name, table_name from information_schema.table_constraints where constraint_type = 'FOREIGN KEY' and table_name = 'projekt';

#---------------------------------------------------------

# ZADANIE 1
alter table projekt drop foreign key fk_menadzer;
alter table zadanie drop foreign key fk_pracownik;
alter table pracownik modify id_pracownika int not null;
alter table pracownik drop primary key;
alter table pracownik add primary key (id_pracownika);
alter table pracownik modify id_pracownika int not null auto_increment;
alter table zadanie add constraint fk_zadanie_pracownik foreign key (pracownik) references pracownik(id_pracownika) on delete set null;
alter table projekt add constraint fk_menadzer foreign key (menadzer_projektu) references pracownik(id_pracownika);

# ZADANIE 2
describe zadanie;
describe projekt;
alter table zadanie add column godziny_szacowane int default 8;
update zadanie set godziny_szacowane  = 4 where id_zadania = 1;
update zadanie set godziny_szacowane  = 12 where id_zadania = 2;
update zadanie set godziny_szacowane  = 16 where id_zadania = 3;
alter table zadanie alter column godziny_szacowane set default 6;
insert into zadanie (nazwa_zadania) values ('Zadanie testowe');
select * from zadanie where nazwa_zadania = 'Zadanie testowe';
delete from zadanie where nazwa_zadania = 'Zadanie testowe';

# ZADANIE 3
alter table projekt add column opis_kratki varchar(50) null;
alter table projekt modify column opis_kratki varchar(200);
update projekt set opis_kratki = 'MVP' where id_projektu = 1;
update projekt set opis_kratki = 'pilne wdrożenie' where id_projektu = 2;
alter table projekt drop column opis_kratki;

# ZADANIE 4
alter table zadanie drop foreign key fk_zadanie_projekt;
alter table zadanie add constraint fr_zadanie_projekt foreign key(projekt) references projekt(id_projektu) on delete set null;
delete from projekt where id_projektu = 1;
select * from zadanie;

#===========================================
# ZADANIE 1
CREATE TABLE CLIENT as SELECT * from company_2025.CLIENT;
CREATE TABLE `ORDER` as SELECT * from company_2025.`ORDER`;
CREATE TABLE EMPLOYEE as SELECT * from company_2025.EMPLOYEE;

select * from `ORDER`;
select * from `ORDER` where ORDER_STATUS = 5;
select ORDER_ID, ORDER_STATUS from `ORDER` where  CLIENT_ID = 1 or CLIENT_ID = 3 or CLIENT_ID = 5;

# ZADANIE 2
select * from EMPLOYEE;
select * from CLIENT;

select * from EMPLOYEE where FIRST_NAME = "Agnieszka" and pensja = 3900;
select * from EMPLOYEE where pensja > 5000 and pensja < 7000;
select * from CLIENT where SHORT_NAME like '%eco%' and is_company = 1;

# ZADANIE 3
select * from `ORDER` where MONTH(order_date) in (6,7);
select * from CLIENT where TAX_IDENTIFIER is not null order by short_name asc;
select * from EMPLOYEE order by birth_date asc limit 5;

# ZADANIE 4
select FIRST_NAME from EMPLOYEE disc;
select CONCAT(FIRST_NAME, ' ', LAST_NAME) as polaczona_kolumna from EMPLOYEE where LAST_NAME like 'Ko%';
select LAST_NAME, pensja from EMPLOYEE where YEAR(DATE_OF_EMPLOYMENT) in (2010,2014);

# ZADANIE 5
select pensja, pensja * 0.75 as pensja_netto, pensja*0.25 as podatek from EMPLOYEE; 
select * from CLIENT where TAX_IDENTIFIER IS NULL;
select short_name from CLIENT where short_name like 'K%' or short_name like '%ski' order by short_name desc;

#====================================================================
select * from EMPLOYEE;

# ZADANIE 1
select avg(pensja) from EMPLOYEE;
select avg(pensja), count(EMPLOYEE_NAME) from EMPLOYEE order by JOB_POSITION_ID;
select DEPARTMENT_ID, avg(YEAR(curdate())- YEAR(BIRTH_DATE)) from EMPLOYEE group by DEPARTMENT_ID;

# ZADANIE 2
select DEPARTMENT_ID, sum(pensja) as laczna_pensja from EMPLOYEE group by DEPARTMENT_ID order by laczna_pensja;
select job_position_id, avg(pensja) as srednia_penjsa from EMPLOYEE group by job_position_id having count(*) >= 3 and avg(pensja) > 3000;
select department_id, count(distinct pensja) as liczba_roznych_pensji from EMPLOYEE group by department_id having count(*) >= 4 order by liczba_roznych_pensji asc;

# ZADANIE 3
create table department as select * from company_2025.DEPARTMENT;
create table JOB_POSITION as select * from company_2025.JOB_POSITION;
select * from department;
select * from JOB_POSITION;
select d.department_name, count(e.employee_name) as liczba_pracownikow from department d join EMPLOYEE e on d.department_id = e.department_id group by d.department_id, d.department_name;
select d.department_name, concat(e.first_name, ' ', e.last_name) as pracownik from department d join EMPLOYEE e on d.department_id = e.department_id order by d.department_name;

# ZADANIE 4
select e.LAST_NAME, jp.position_name from EMPLOYEE e join JOB_POSITION jp on e.job_position_id = jp.job_position_id where YEAR(e.birth_date) between 1990 and 1999;
select first_name, last_name from EMPLOYEE natural join JOB_POSITION where position_name = "Magazynier";
select concat(c1.short_name, ' - ', c2.short_name) as para_klientow from CLIENT c1 join CLIENT c2 on c2.CLIENT_ID = c1.CLIENT_ID + 5;

# ZADANIE 5

select  jp.position_name, avg(e.pensja) as srednie_zarobki from EMPLOYEE e join JOB_POSITION jp on e.job_position_id = jp.job_position_id join department d on e.department_id = d.department_id where d.department_name not in ('IT','HR') group by jp.job_position_id, jp.position_name having count(*) > 3;
select jp.position_name, e.first_name, e.last_name, (select max(e2.birth_date) from EMPLOYEE e2 where e2.job_position_id = e.job_position_id) as najmlodsza, (select min(e2.birth_date) from EMPLOYEE e2 where e2.job_position_id = e.job_position_id) as najstarsza, d.department_name from EMPLOYEE e join JOB_POSITION jp on e.job_position_id = jp.job_position_id join department d on e.department_id = d.department_id;

#=====================================================================
# ZADANIE 1

select * from CLIENT;
select * from `ORDER`;
select c.* from CLIENT c left join `ORDER` o on o.CLIENT_ID = c.CLIENT_ID where o.CLIENT_ID is null;
select * from CLIENT where CLIENT_ID not in(select CLIENT_ID from `ORDER`);
select * from INVENTORY;
SELECT * from UNIT_OF_MEASUREMENT;
select u.UNIT_NAME from INVENTORY i RIGHT JOIN UNIT_OF_MEASUREMENT u on i.UNIT_ID = u.UNIT_ID where i.PRODUCT_ID is null;
CREATE TABLE ORDER_POSITION as SELECT * from company_2025.ORDER_POSITION;
select * from PRODUCT;
select * from ORDER_POSITION;
select p.PRODUCT_NAME, avg(o.SELL_PRICE - p.PURCHASE_PRICE) as AVERAGE_DIFFERENCE from PRODUCT p join ORDER_POSITION o on p.PRODUCT_ID = o.PRODUCT_ID group by p.PRODUCT_ID, p.PRODUCT_NAME order by AVERAGE_DIFFERENCE DESC;

# ZADANIE 2
select * from EMPLOYEE;
CREATE TABLE ORDER_STATUS as SELECT * from company_2025.ORDER_STATUS;
select * from ORDER_STATUS;
select distinct d.DEPARTMENT_NAME from department d JOIN EMPLOYEE e on d.DEPARTMENT_ID = e.DEPARTMENT_ID join `ORDER` o on e.EMPLOYEE_NAME = o.EMPLOYEE_ID;
select d.DEPARTMENT_NAME, sum(op.AMOUNT * op.SELL_PRICE) as wartosc_calkowita from department d join EMPLOYEE e on d.DEPARTMENT_ID = e.DEPARTMENT_ID join `ORDER` o on EMPLOYEE_NAME = o.EMPLOYEE_ID join ORDER_POSITION op on o.ORDER_ID = op.ORDER_ID group by d.DEPARTMENT_ID, d.DEPARTMENT_NAME;
select d.DEPARTMENT_NAME, s.STATUS_NAME, sum(op.AMOUNT * op.SELL_PRICE) as wartosc_calkowita from department d join EMPLOYEE e on d.DEPARTMENT_ID = e.DEPARTMENT_ID join `ORDER` o on e.EMPLOYEE_NAME = o.EMPLOYEE_ID join ORDER_STATUS s on o.ORDER_STATUS = s.STATUS_ID join ORDER_POSITION op on o.ORDER_ID = op.ORDER_ID group by d.DEPARTMENT_ID, d.DEPARTMENT_NAME, s.STATUS_ID, s.STATUS_NAME order by d.DEPARTMENT_NAME, s.STATUS_NAME;

# ZADANIE 3
CREATE TABLE CATEGORY as SELECT * from company_2025.CATEGORY;

select CONCAT(PRODUCT_NAME, ' (', DESCRIPTION, ')') as pelna_nazwa_produktu from PRODUCT;
select concat_ws(
', ',
PRODUCT_ID,
CATEGORY_ID,
PRODUCT_NAME,
PURCHASE_PRICE,
DESCRIPTION
) as dane_produktow from PRODUCT;
select d.DEPARTMENT_NAME, group_concat(concat(e.FIRST_NAME, ' ', e.LAST_NAME) order by e.LAST_NAME, e.FIRST_NAME separator ', ') as pracownicy from department d left join EMPLOYEE e on d.DEPARTMENT_ID = e.DEPARTMENT_ID group by d.DEPARTMENT_ID, d.DEPARTMENT_NAME;
select c.CATEGORY_NAME, group_concat(p.PRODUCT_NAME order by p.PRODUCT_NAME separator ', ') as produkty_nie_sprzedane from CATEGORY c join PRODUCT p on c.CATEGORY_ID = p.CATEGORY_ID left join ORDER_POSITION op on p. PRODUCT_ID = op.PRODUCT_ID where op.PRODUCT_ID is null group by c.CATEGORY_ID, c.CATEGORY_NAME;

# ZADANIE 4

select ORDER_ID, if(
ORDER_STATUS in (3,4,7,10),
'Zakończone', 'Inny'
) as status_zamowienia from `ORDER`;

select p.PRODUCT_NAME, i.AMOUNT,
CASE
when i.AMOUNT = 0 then 'brak'
when i.AMOUNT > 0 and i.AMOUNT < 10 then 'mala ilosc'
when i.AMOUNT >= 10 and i.AMOUNT <= 30 then 'średnia ilosc'
else 'duża ilosc'
end as dostepnosc from PRODUCT p join INVENTORY i on p.PRODUCT_ID = i.PRODUCT_ID; 

select CLIENT_ID, IFNULL(TAX_IDENTIFIER, 'Klient indywidualny') as TAX_IDENTIFIER from CLIENT;

# ZADANIE 5

CREATE TABLE CLIENT_ADDRESS as SELECT * from company_2025.CLIENT_ADDRESS;
select * from CLIENT_ADDRESS;

select city, substr(POSTAL_CODE, 1, 2) as pierwsze_2_znaki from CLIENT_ADDRESS;

select CITY, group_concat(distinct substr(POSTAL_CODE, 1,2) order by substr(POSTAL_CODE, 1,2) separator ', ') as unikalne from CLIENT_ADDRESS group by CITY;
