use movie_db;
select * from  denormalized ;

select distinct movie_id ,title,ranking,rating,year,votes,duration,oscars,budget
from denormalized;
insert into movies
select distinct movie_id ,title,ranking,rating,year,votes,duration,oscars,budget
from denormalized;

select *from movies;


SET GLOBAL local_infile = 1;
show variables like "local_infile";

LOAD DATA LOCAL INFILE "/Users/sevgideniz/Downloads/denormalized.csv"
into table denormalized
fields terminated by";"
lines terminated by "\n"
ignore 1 lines;









