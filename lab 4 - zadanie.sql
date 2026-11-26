CREATE TABLE zadanie (
id_zadania INT auto_increment
primary key,
nazwa_zadania varchar(150)
not null,
priorytet enum('normalny', 'wysoki', 'niski'),
opis text null,
pracownik int null,
foreign key (pracownik)
references
pracownik(id_pracownika)
on delete set null
);

alter table zadanie
modify priorytet enum('normalny', 'wysoki', 'niski')
default 'normalny';

insert into zadanie
(nazwa_zadania, pracownik)
select
concat('Zadanie dla pracownika ', id_pracownika),
id_pracownika
from pracownik;

alter table zadanie
add foreign key (pracownik)
references
pracownik(id_pracownika)
on delete set null;

alter table zadanie
add godziny_szacowane int default 8;

update zadanie
set godziny_szacowane = 4
where id_zadania = 1;

update zadanie
set godziny_szacowane = 12
where id_zadania = 2;

update zadanie
set godziny_szacowane = 16
where id_zadania = 3;

alter table zadanie
modify godziny_szacowane int
default 6;

insert into zadanie
(nazwa_zadania)
values ('Przygotowanie dokumentacji');

delete from zadanie
where nazwa_zadania = 'Przygotowanie domukentacji';

alter table zadanie
drop foreign key zadanie_ibfk_2;

alter table zadanie
add foreign key (projekt)
references projekt(id_projektu)
on delete set null;

delete from projekt
where id_projektu = 1;

select *
from zadanie
where projekt is null;

select * from zadanie