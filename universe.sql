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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(40),
    description text,
    is_spherical boolean,
    age_in_billions_of_years numeric,
    size_in_km integer NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(40),
    description text,
    has_life boolean,
    age_in_billions_of_years numeric,
    size_in_km integer NOT NULL,
    distance_from_earth integer,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(40),
    description text,
    has_life boolean,
    age_in_billions_of_years numeric,
    size_in_km integer NOT NULL,
    distance_from_earth integer,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(40),
    description text,
    has_life boolean,
    age_in_billions_of_years numeric,
    size_in_km integer NOT NULL,
    distance_from_earth integer,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_id_seq OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_id_seq OWNED BY public.star.star_id;


--
-- Name: visitor; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.visitor (
    visitor_id integer NOT NULL,
    name character varying(50) NOT NULL,
    id_number integer
);


ALTER TABLE public.visitor OWNER TO freecodecamp;

--
-- Name: visitor_visitor_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.visitor_visitor_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.visitor_visitor_id_seq OWNER TO freecodecamp;

--
-- Name: visitor_visitor_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.visitor_visitor_id_seq OWNED BY public.visitor.visitor_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_id_seq'::regclass);


--
-- Name: visitor visitor_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.visitor ALTER COLUMN visitor_id SET DEFAULT nextval('public.visitor_visitor_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'g1', 'desc', NULL, NULL, 3204);
INSERT INTO public.galaxy VALUES (2, 'g2', 'desc', NULL, NULL, 3204);
INSERT INTO public.galaxy VALUES (3, 'g3', 'desc', NULL, NULL, 3204);
INSERT INTO public.galaxy VALUES (4, 'g4', 'desc', NULL, NULL, 3204);
INSERT INTO public.galaxy VALUES (5, 'g5', 'desc', NULL, NULL, 3204);
INSERT INTO public.galaxy VALUES (6, 'g6', 'desc', NULL, NULL, 3204);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (4, 'm2', 'desc', NULL, NULL, 322, NULL, 1);
INSERT INTO public.moon VALUES (5, 'm3', 'desc', NULL, NULL, 322, NULL, 1);
INSERT INTO public.moon VALUES (6, 'm4', 'desc', NULL, NULL, 322, NULL, 1);
INSERT INTO public.moon VALUES (7, 'm5', 'desc', NULL, NULL, 322, NULL, 1);
INSERT INTO public.moon VALUES (8, 'm6', 'desc', NULL, NULL, 322, NULL, 1);
INSERT INTO public.moon VALUES (9, 'm7', 'desc', NULL, NULL, 322, NULL, 1);
INSERT INTO public.moon VALUES (10, 'm8', 'desc', NULL, NULL, 322, NULL, 1);
INSERT INTO public.moon VALUES (11, 'm9', 'desc', NULL, NULL, 322, NULL, 1);
INSERT INTO public.moon VALUES (12, 'm10', 'desc', NULL, NULL, 322, NULL, 1);
INSERT INTO public.moon VALUES (13, 'm11', 'desc', NULL, NULL, 322, NULL, 1);
INSERT INTO public.moon VALUES (14, 'm12', 'desc', NULL, NULL, 322, NULL, 1);
INSERT INTO public.moon VALUES (15, 'm13', 'desc', NULL, NULL, 322, NULL, 1);
INSERT INTO public.moon VALUES (16, 'm14', 'desc', NULL, NULL, 322, NULL, 1);
INSERT INTO public.moon VALUES (17, 'm15', 'desc', NULL, NULL, 322, NULL, 1);
INSERT INTO public.moon VALUES (18, 'm16', 'desc', NULL, NULL, 322, NULL, 1);
INSERT INTO public.moon VALUES (19, 'm17', 'desc', NULL, NULL, 322, NULL, 1);
INSERT INTO public.moon VALUES (20, 'm18', 'desc', NULL, NULL, 322, NULL, 1);
INSERT INTO public.moon VALUES (21, 'm19', 'desc', NULL, NULL, 322, NULL, 1);
INSERT INTO public.moon VALUES (22, 'm20', 'desc', NULL, NULL, 322, NULL, 1);
INSERT INTO public.moon VALUES (3, 'm1', 'desc', NULL, NULL, 322, NULL, 1);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (2, 'venera', 'something', false, NULL, 5, NULL, 1);
INSERT INTO public.planet VALUES (3, 'zemlja', 'something', true, NULL, 5, NULL, 1);
INSERT INTO public.planet VALUES (4, 'mars', 'something', true, NULL, 5, NULL, 1);
INSERT INTO public.planet VALUES (5, 'jupiter', 'something', false, NULL, 5, NULL, 1);
INSERT INTO public.planet VALUES (6, 'saturn', 'something', false, NULL, 5, NULL, 1);
INSERT INTO public.planet VALUES (7, 'uran', 'something', false, NULL, 5, NULL, 1);
INSERT INTO public.planet VALUES (8, 'neptun', 'something', false, NULL, 5, NULL, 1);
INSERT INTO public.planet VALUES (9, 'pluton', 'something', false, NULL, 5, NULL, 1);
INSERT INTO public.planet VALUES (10, 'nekidrugi', 'something', false, NULL, 5, NULL, 1);
INSERT INTO public.planet VALUES (11, 'novi', 'something', true, NULL, 5, NULL, 1);
INSERT INTO public.planet VALUES (12, 'mm1', 'something', false, NULL, 5, NULL, 1);
INSERT INTO public.planet VALUES (1, 'merkur', 'something', false, NULL, 5, NULL, 1);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (2, 'g2', 'desc', NULL, NULL, 3204, NULL, 1);
INSERT INTO public.star VALUES (3, 'g3', 'desc', NULL, NULL, 3204, NULL, 1);
INSERT INTO public.star VALUES (4, 'g4', 'desc', NULL, NULL, 3204, NULL, 1);
INSERT INTO public.star VALUES (5, 'g5', 'desc', NULL, NULL, 3204, NULL, 1);
INSERT INTO public.star VALUES (6, 'g6', 'desc', NULL, NULL, 3204, NULL, 1);
INSERT INTO public.star VALUES (1, 's1', 'desc', NULL, NULL, 3204, NULL, 1);


--
-- Data for Name: visitor; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.visitor VALUES (1, 'jack', NULL);
INSERT INTO public.visitor VALUES (2, 'joe', NULL);
INSERT INTO public.visitor VALUES (3, 'jones', NULL);


--
-- Name: galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_id_seq', 6, true);


--
-- Name: moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_id_seq', 22, true);


--
-- Name: planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_id_seq', 12, true);


--
-- Name: star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_id_seq', 6, true);


--
-- Name: visitor_visitor_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.visitor_visitor_id_seq', 3, true);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: visitor visitor_id_number_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.visitor
    ADD CONSTRAINT visitor_id_number_key UNIQUE (id_number);


--
-- Name: visitor visitor_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.visitor
    ADD CONSTRAINT visitor_pkey PRIMARY KEY (visitor_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

