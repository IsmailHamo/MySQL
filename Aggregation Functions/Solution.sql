create database movies_db;
use movies_db;

create table movie_metadata (
movie_id int primary key,
title varchar(100),
budget bigint
);
select * from movie_metadata;

create table credit(
movie_id int ,
cast_id int ,
characters VARCHAR(100),
credit_id VARCHAR(100)
);
select * from credit;

create table rating (
user_id int ,
movie_id int ,
rating decimal(3,2),
timestamp_date date);

select * from rating;
alter table rating
ADD CONSTRAINT fk_movie_id
foreign KEY (movie_id)
references movie_metadata(movie_id);

alter table credit
ADD CONSTRAINT fk_credit_movie_id
foreign KEY (movie_id)
references movie_metadata(movie_id);

-- 1- Display all movies.
select title from movie_metadata;

-- 2- Display all movie IDs that appear in the ratings table.
  select distinct movie_id from rating;
  
-- 3- Display movie titles and their budgets for movies that have ratings.
     select title ,m.budget
     from movie_metadata m
     inner join rating r on r.movie_id = m.movie_id
     group by title ,budget;
-- 4- Display movies that appear in both Movies and Credits tables.
 select title 
 from  movie_metadata m
 inner join credit c on c.movie_id=m.movie_id ; 
 
 -- 5- Display movies that have no ratings.
 SELECT m.title
FROM movie_metadata m
left join rating r
    on m.movie_id = r.movie_id
WHERE r.movie_id is null;

-- 6- Display movie title and average rating
 -- (include movies with no ratings).
 
select title, avg(r.rating) rating_avg
from movie_metadata m
 join rating r on r.movie_id= m.movie_id
 group by title;
 
 -- 7- Display all movie IDs from Movies and Ratings, matched where possible.
  select m.movie_id ,rating 
  from movie_metadata m
  inner join rating r on r.movie_id= m.movie_id
  group by m.movie_id,rating;
  
  -- 8- Identify movies that exist in Movies but not in Ratings, and movies that exist in Ratings but not in Movies.
  

select m.title
FROM movie_metadata m
left join rating r
    ON r.movie_id = m.movie_id
where r.movie_id is null  
union
SELECT m.title
FROM rating AS r
RIGHT JOIN movie_metadata AS m
    ON r.movie_id = m.movie_id;
    
-- 9- Display a list of all movie IDs from Movies and Ratings without duplicates.
select  m.movie_id , rating
from movie_metadata m 
join rating r on r.movie_id= m.movie_id
union 
select r.movie_id ,rating 
from rating r;

-- 10- Display a list of all movie IDs from Movies and Ratings including duplicates.
select  m.movie_id , rating
from movie_metadata m 
join rating r on r.movie_id= m.movie_id
union all
select r.movie_id ,rating 
from rating r;

-- 11- Display all movie titles and all user IDsin a single column.
  select title as 'title&user_id'
  from movie_metadata
  union all 
  select user_id 
  from rating;
  
  -- 12 Display movies that appear in Credits but have no ratings.
   select title 
   from movie_metadata m 
   join credit c on c.movie_id= m.movie_id 
   left join rating r on r.movie_id = m.movie_id
    where r.movie_id is null;
