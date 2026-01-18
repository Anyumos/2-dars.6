create database playlist;

\c playlist

create table "singer"(
    id serial primary key unique,
    name varchar not null,
    birth_year varchar not null,
    direction varchar not null,
);

insert into "singer"(name, birth_year, direction) values('Kendrick', 1987, 'hip-hop'), 
('Drake', 1986, 'rap'),
('6i9ine', 1996, 'rap-trap'),
('The Weeknd', 1990, 'R&B-pop'),
('Billie Eilish', 2001, 'pop-electronic'),
('J. Cole', 1985, 'hip-hop'),
('Lil Baby', 1994, 'rap-trap'),
('SZA', 1989, 'R&B-soul'),
('Travis Scott', 1992, 'rap-trap'),
('21 Savage', 1992, 'rap-trap'),
('Metro Boomin', 1993, 'hip-hop-beats'),
('Kanye West', 1977, 'hip-hop'),
('Eminem', 1972, 'rap'),
('Tyler, The Creator', 1991, 'hip-hop-alternative'),
('Lil Uzi Vert', 1994, 'rap-trap'),
('A$AP Rocky', 1988, 'rap-trap'),
('Juice WRLD', 1998, 'rap-emotional'),
('Playboi Carti', 1996, 'rap-trap');

select subscribers
from "singer"
where direction = 'rap-trap';

select name, birth_year
from "singer"
where birth_year between '1990' and '2000' 
order by birth_year asc
limit 5
offset 2;

select distinct direction
from "singer"
order by direction desc;
select count(*) as total_singers
from "singer"
where direction = 'hip-hop';
select avg(birth_year::int) as average_birth_year
from "singer";
select min(birth_year::int) as youngest_birth_year
from "singer";
select max(birth_year::int) as oldest_birth_year
from "singer";
select sum(birth_year::int) as total_birth_years
from "singer";
select direction, count(*) as singer_count
from "singer"
group by direction
having count(*) > 2
order by singer_count desc;
select direction, count(*) as singer_count
from "singer"
group by direction
order by singer_count desc;
drop table "singer";
drop database playlist;