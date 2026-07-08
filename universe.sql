camper@codespaces-d52567:/workspace/project$ psql --username=freecodecamp --dbname=postgres
Border style is 2.
Pager usage is off.
psql (12.22 (Ubuntu 12.22-0ubuntu0.20.04.4))
Type "help" for help.

postgres=> CREATE DATABASE universe;
CREATE DATABASE
postgres=> \c universe
You are now connected to database "universe" as user "freecodecamp".
universe=> CREATE TABLE galaxy (
universe(>   galaxy_id SERIAL PRIMARY KEY,
universe(>   name VARCHAR(50) UNIQUE NOT NULL,
universe(>   description TEXT NOT NULL,
universe(>   age_in_millions_of_years INT NOT NULL,
universe(>   distance_from_earth NUMERIC,
universe(>   has_life BOOLEAN NOT NULL
universe(> );
CREATE TABLE
universe=> 
universe=> CREATE TABLE star (
universe(>   star_id SERIAL PRIMARY KEY,
universe(>   name VARCHAR(50) UNIQUE NOT NULL,
universe(>   galaxy_id INT NOT NULL REFERENCES galaxy(galaxy_id),
universe(>   age_in_millions_of_years INT NOT NULL,
universe(>   mass NUMERIC,
universe(>   is_spherical BOOLEAN NOT NULL
universe(> );
CREATE TABLE
universe=> 
universe=> CREATE TABLE planet (
universe(>   planet_id SERIAL PRIMARY KEY,
universe(>   name VARCHAR(50) UNIQUE NOT NULL,
universe(>   star_id INT NOT NULL REFERENCES star(star_id),
universe(>   age_in_millions_of_years INT NOT NULL,
universe(>   has_life BOOLEAN NOT NULL,
universe(>   planet_type TEXT
universe(> );
CREATE TABLE
universe=> 
universe=> CREATE TABLE moon (
universe(>   moon_id SERIAL PRIMARY KEY,
universe(>   name VARCHAR(50) UNIQUE NOT NULL,
universe(>   planet_id INT NOT NULL REFERENCES planet(planet_id),
universe(>   diameter INT NOT NULL,
universe(>   is_spherical BOOLEAN NOT NULL
universe(> );
CREATE TABLE
universe=> 
universe=> CREATE TABLE comet (
universe(>   comet_id SERIAL PRIMARY KEY,
universe(>   name VARCHAR(50) UNIQUE NOT NULL,
universe(>   speed INT NOT NULL,
universe(>   is_periodic BOOLEAN NOT NULL
universe(> );
CREATE TABLE
universe=> INSERT INTO galaxy(name, description, age_in_millions_of_years, distance_from_earth, has_life) VALUES
universe-> ('Milky Way','Home galaxy',13600,0,true),
universe-> ('Andromeda','Nearest large galaxy',10000,2537000,false),
universe-> ('Triangulum','Spiral galaxy',12000,3000000,false),
universe-> ('Whirlpool','Face-on spiral',13000,23000000,false),
universe-> ('Sombrero','Bright galaxy',9000,29000000,false),
universe-> ('Black Eye','Dark band galaxy',11000,17000000,false);
INSERT 0 6
universe=> INSERT INTO star(name, galaxy_id, age_in_millions_of_years, mass, is_spherical) VALUES
universe-> ('Sun',1,4600,1.0,true),
universe-> ('Sirius',1,242,2.02,true),
universe-> ('Betelgeuse',2,10,20.0,true),
universe-> ('Rigel',3,8,21.0,true),
universe-> ('Polaris',4,70,5.4,true),
universe-> ('Vega',5,455,2.1,true);
INSERT 0 6
universe=> INSERT INTO planet(name, star_id, age_in_millions_of_years, has_life, planet_type) VALUES
universe-> ('Mercury',1,4500,false,'Rocky'),
universe-> ('Venus',1,4500,false,'Rocky'),
universe-> ('Earth',1,4500,true,'Rocky'),
universe-> ('Mars',1,4500,false,'Rocky'),
universe-> ('Jupiter',1,4500,false,'Gas Giant'),
universe-> ('Saturn',1,4500,false,'Gas Giant'),
universe-> ('Uranus',1,4500,false,'Ice Giant'),
universe-> ('Neptune',1,4500,false,'Ice Giant'),
universe-> ('Kepler-22b',2,4000,false,'Exoplanet'),
universe-> ('Proxima b',3,4800,false,'Exoplanet'),
universe-> ('HD 209458 b',4,5000,false,'Gas Giant'),
universe-> ('Gliese 581g',5,6000,false,'Super Earth');
INSERT 0 12
universe=> INSERT INTO moon(name, planet_id, diameter, is_spherical) VALUES
universe-> ('Moon',3,3474,true),
universe-> ('Phobos',4,22,false),
universe-> ('Deimos',4,12,false),
universe-> ('Io',5,3643,true),
universe-> ('Europa',5,3122,true),
universe-> ('Ganymede',5,5268,true),
universe-> ('Callisto',5,4821,true),
universe-> ('Titan',6,5150,true),
universe-> ('Enceladus',6,504,true),
universe-> ('Mimas',6,396,true),
universe-> ('Rhea',6,1528,true),
universe-> ('Dione',6,1123,true),
universe-> ('Tethys',6,1062,true),
universe-> ('Hyperion',6,270,false),
universe-> ('Iapetus',6,1469,true),
universe-> ('Miranda',7,472,true),
universe-> ('Ariel',7,1158,true),
universe-> ('Umbriel',7,1169,true),
universe-> ('Titania',7,1578,true),
universe-> ('Oberon',7,1523,true);
INSERT 0 20
universe=> INSERT INTO comet(name, speed, is_periodic) VALUES
universe-> ('Halley',70,true),
universe-> ('Hale-Bopp',44,false),
universe-> ('Encke',69,true);
INSERT 0 3
universe=> SELECT * FROM galaxy;
+-----------+------------+----------------------+--------------------------+---------------------+----------+
| galaxy_id |    name    |     description      | age_in_millions_of_years | distance_from_earth | has_life |
+-----------+------------+----------------------+--------------------------+---------------------+----------+
|         1 | Milky Way  | Home galaxy          |                    13600 |                   0 | t        |
|         2 | Andromeda  | Nearest large galaxy |                    10000 |             2537000 | f        |
|         3 | Triangulum | Spiral galaxy        |                    12000 |             3000000 | f        |
|         4 | Whirlpool  | Face-on spiral       |                    13000 |            23000000 | f        |
|         5 | Sombrero   | Bright galaxy        |                     9000 |            29000000 | f        |
|         6 | Black Eye  | Dark band galaxy     |                    11000 |            17000000 | f        |
+-----------+------------+----------------------+--------------------------+---------------------+----------+
(6 rows)

universe=> SELECT * FROM star;
+---------+------------+-----------+--------------------------+------+--------------+
| star_id |    name    | galaxy_id | age_in_millions_of_years | mass | is_spherical |
+---------+------------+-----------+--------------------------+------+--------------+
|       1 | Sun        |         1 |                     4600 |  1.0 | t            |
|       2 | Sirius     |         1 |                      242 | 2.02 | t            |
|       3 | Betelgeuse |         2 |                       10 | 20.0 | t            |
|       4 | Rigel      |         3 |                        8 | 21.0 | t            |
|       5 | Polaris    |         4 |                       70 |  5.4 | t            |
|       6 | Vega       |         5 |                      455 |  2.1 | t            |
+---------+------------+-----------+--------------------------+------+--------------+
(6 rows)

universe=> SELECT * FROM planet;
+-----------+-------------+---------+--------------------------+----------+-------------+
| planet_id |    name     | star_id | age_in_millions_of_years | has_life | planet_type |
+-----------+-------------+---------+--------------------------+----------+-------------+
|         1 | Mercury     |       1 |                     4500 | f        | Rocky       |
|         2 | Venus       |       1 |                     4500 | f        | Rocky       |
|         3 | Earth       |       1 |                     4500 | t        | Rocky       |
|         4 | Mars        |       1 |                     4500 | f        | Rocky       |
|         5 | Jupiter     |       1 |                     4500 | f        | Gas Giant   |
|         6 | Saturn      |       1 |                     4500 | f        | Gas Giant   |
|         7 | Uranus      |       1 |                     4500 | f        | Ice Giant   |
|         8 | Neptune     |       1 |                     4500 | f        | Ice Giant   |
|         9 | Kepler-22b  |       2 |                     4000 | f        | Exoplanet   |
|        10 | Proxima b   |       3 |                     4800 | f        | Exoplanet   |
|        11 | HD 209458 b |       4 |                     5000 | f        | Gas Giant   |
|        12 | Gliese 581g |       5 |                     6000 | f        | Super Earth |
+-----------+-------------+---------+--------------------------+----------+-------------+
(12 rows)

universe=> SELECT * FROM moon;
+---------+-----------+-----------+----------+--------------+
| moon_id |   name    | planet_id | diameter | is_spherical |
+---------+-----------+-----------+----------+--------------+
|       1 | Moon      |         3 |     3474 | t            |
|       2 | Phobos    |         4 |       22 | f            |
|       3 | Deimos    |         4 |       12 | f            |
|       4 | Io        |         5 |     3643 | t            |
|       5 | Europa    |         5 |     3122 | t            |
|       6 | Ganymede  |         5 |     5268 | t            |
|       7 | Callisto  |         5 |     4821 | t            |
|       8 | Titan     |         6 |     5150 | t            |
|       9 | Enceladus |         6 |      504 | t            |
|      10 | Mimas     |         6 |      396 | t            |
|      11 | Rhea      |         6 |     1528 | t            |
|      12 | Dione     |         6 |     1123 | t            |
|      13 | Tethys    |         6 |     1062 | t            |
|      14 | Hyperion  |         6 |      270 | f            |
|      15 | Iapetus   |         6 |     1469 | t            |
|      16 | Miranda   |         7 |      472 | t            |
|      17 | Ariel     |         7 |     1158 | t            |
|      18 | Umbriel   |         7 |     1169 | t            |
|      19 | Titania   |         7 |     1578 | t            |
|      20 | Oberon    |         7 |     1523 | t            |
+---------+-----------+-----------+----------+--------------+
(20 rows)

universe=> SELECT * FROM comet;
+----------+-----------+-------+-------------+
| comet_id |   name    | speed | is_periodic |
+----------+-----------+-------+-------------+
|        1 | Halley    |    70 | t           |
|        2 | Hale-Bopp |    44 | f           |
|        3 | Encke     |    69 | t           |
+----------+-----------+-------+-------------+
(3 rows)

universe=> \q
camper@codespaces-d52567:/workspace/project$ pg_dump -cC --inserts -U freecodecamp universe > universe.sql
camper@codespaces-d52567:/workspace/project$ 
