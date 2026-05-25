--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: earth; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.earth (
    earth_id integer NOT NULL,
    name character varying(50) NOT NULL,
    number1 integer,
    number2 integer,
    number3 numeric,
    test1 boolean,
    test2 boolean,
    test3 text
);


ALTER TABLE public.earth OWNER TO freecodecamp;

--
-- Name: earth_earth_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.earth_earth_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.earth_earth_id_seq OWNER TO freecodecamp;

--
-- Name: earth_earth_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.earth_earth_id_seq OWNED BY public.earth.earth_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    number1 integer,
    number2 integer,
    number3 numeric,
    test1 boolean,
    test2 boolean,
    test3 text
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(50) NOT NULL,
    number1 integer,
    number2 integer,
    number3 numeric,
    test1 boolean,
    test2 boolean,
    test3 text,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(50) NOT NULL,
    number1 integer,
    number2 integer,
    number3 numeric,
    test1 boolean,
    test2 boolean,
    test3 text,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(50) NOT NULL,
    galaxy_id integer,
    number2 integer,
    number3 numeric,
    test1 boolean,
    test2 boolean,
    test3 text
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: earth earth_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.earth ALTER COLUMN earth_id SET DEFAULT nextval('public.earth_earth_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: earth; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.earth VALUES (1, 'a', 1, 1, 1, true, true, 'a');
INSERT INTO public.earth VALUES (2, 'b', 2, 2, 2, true, true, 'b');
INSERT INTO public.earth VALUES (3, 'c', 3, 3, 3, true, true, 'c');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'a', 1, 1, 1, true, true, 'a');
INSERT INTO public.galaxy VALUES (2, 'b', 2, 2, 2, true, true, 'b');
INSERT INTO public.galaxy VALUES (3, 'c', 3, 3, 3, true, true, 'c');
INSERT INTO public.galaxy VALUES (4, 'd', 4, 4, 4, true, true, 'd');
INSERT INTO public.galaxy VALUES (5, 'e', 5, 5, 5, true, true, 'e');
INSERT INTO public.galaxy VALUES (6, 'f', 6, 6, 6, true, true, 'f');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'm1', 1, 101, NULL, true, true, 'm1', 13);
INSERT INTO public.moon VALUES (2, 'm2', 2, 102, NULL, true, true, 'm2', 13);
INSERT INTO public.moon VALUES (3, 'm3', 3, 103, NULL, true, true, 'm3', 14);
INSERT INTO public.moon VALUES (4, 'm4', 4, 104, NULL, true, true, 'm4', 14);
INSERT INTO public.moon VALUES (5, 'm5', 5, 105, NULL, true, true, 'm5', 15);
INSERT INTO public.moon VALUES (6, 'm6', 6, 106, NULL, true, true, 'm6', 15);
INSERT INTO public.moon VALUES (7, 'm7', 7, 107, NULL, true, true, 'm7', 16);
INSERT INTO public.moon VALUES (8, 'm8', 8, 108, NULL, true, true, 'm8', 16);
INSERT INTO public.moon VALUES (9, 'm9', 9, 109, NULL, true, true, 'm9', 17);
INSERT INTO public.moon VALUES (10, 'm10', 10, 110, NULL, true, true, 'm10', 17);
INSERT INTO public.moon VALUES (11, 'm11', 11, 111, NULL, true, true, 'm11', 18);
INSERT INTO public.moon VALUES (12, 'm12', 12, 112, NULL, true, true, 'm12', 18);
INSERT INTO public.moon VALUES (13, 'm13', 13, 113, NULL, true, true, 'm13', 19);
INSERT INTO public.moon VALUES (14, 'm14', 14, 114, NULL, true, true, 'm14', 19);
INSERT INTO public.moon VALUES (15, 'm15', 15, 115, NULL, true, true, 'm15', 20);
INSERT INTO public.moon VALUES (16, 'm16', 16, 116, NULL, true, true, 'm16', 20);
INSERT INTO public.moon VALUES (17, 'm17', 17, 117, NULL, true, true, 'm17', 21);
INSERT INTO public.moon VALUES (18, 'm18', 18, 118, NULL, true, true, 'm18', 21);
INSERT INTO public.moon VALUES (19, 'm19', 19, 119, NULL, true, true, 'm19', 22);
INSERT INTO public.moon VALUES (20, 'm20', 20, 120, NULL, true, true, 'm20', 22);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (19, 'g', 7, 25, NULL, true, true, 'g', 19);
INSERT INTO public.planet VALUES (20, 'h', 8, 26, NULL, true, true, 'h', 20);
INSERT INTO public.planet VALUES (21, 'i', 9, 27, NULL, true, true, 'i', 21);
INSERT INTO public.planet VALUES (22, 'j', 10, 28, NULL, true, true, 'j', 22);
INSERT INTO public.planet VALUES (23, 'k', 11, 29, NULL, true, true, 'k', 23);
INSERT INTO public.planet VALUES (24, 'l', 12, 30, NULL, true, true, 'l', 24);
INSERT INTO public.planet VALUES (13, 'a', 1, 19, 1, true, true, 'a', 19);
INSERT INTO public.planet VALUES (14, 'b', 2, 20, 2, true, true, 'b', 20);
INSERT INTO public.planet VALUES (15, 'c', 3, 21, 3, true, true, 'c', 21);
INSERT INTO public.planet VALUES (16, 'd', 4, 22, 4, true, true, 'd', 22);
INSERT INTO public.planet VALUES (17, 'e', 5, 23, 5, true, true, 'e', 23);
INSERT INTO public.planet VALUES (18, 'f', 6, 24, 6, true, true, 'f', 24);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (19, 'a', 1, 1, 1, true, true, 'a');
INSERT INTO public.star VALUES (20, 'b', 2, 2, 2, true, true, 'b');
INSERT INTO public.star VALUES (21, 'c', 3, 3, 3, true, true, 'c');
INSERT INTO public.star VALUES (22, 'd', 4, 4, 4, true, true, 'd');
INSERT INTO public.star VALUES (23, 'e', 5, 5, 5, true, true, 'e');
INSERT INTO public.star VALUES (24, 'f', 6, 6, 6, true, true, 'f');


--
-- Name: earth_earth_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.earth_earth_id_seq', 1, false);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 7, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 1, false);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 25, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 24, true);


--
-- Name: earth earth_number1_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.earth
    ADD CONSTRAINT earth_number1_key UNIQUE (number1);


--
-- Name: earth earth_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.earth
    ADD CONSTRAINT earth_pkey PRIMARY KEY (earth_id);


--
-- Name: galaxy galaxy_number1_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_number1_key UNIQUE (number1);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_number1_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_number1_key UNIQUE (number1);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_number1_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_number1_key UNIQUE (number1);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_number1_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_number1_key UNIQUE (galaxy_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon fk_moon_planet; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT fk_moon_planet FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet fk_planet_star; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_planet_star FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star fk_star_galaxy; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_star_galaxy FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

