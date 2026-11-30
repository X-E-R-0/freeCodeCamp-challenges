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
    name character varying(60) NOT NULL,
    age_in_b_yrs integer NOT NULL,
    dst_from_earth_in_m_yrs integer NOT NULL,
    no_of_stars_in_b integer NOT NULL,
    no_of_black_holes integer,
    catalog_code character varying(20)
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
-- Name: just_to_pass; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.just_to_pass (
    name character varying(30) NOT NULL,
    just_to_pass_id integer NOT NULL,
    garbage integer
);


ALTER TABLE public.just_to_pass OWNER TO freecodecamp;

--
-- Name: just_to_pass_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.just_to_pass_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.just_to_pass_id_seq OWNER TO freecodecamp;

--
-- Name: just_to_pass_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.just_to_pass_id_seq OWNED BY public.just_to_pass.just_to_pass_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    planet_id integer,
    name character varying(30) NOT NULL,
    shape text,
    is_geo_lock boolean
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
    name character varying(30) NOT NULL,
    no_of_moons integer,
    gasseous_or_rocky text,
    has_life boolean,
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
    galaxy_id integer,
    name character varying(30) NOT NULL,
    is_twin boolean,
    x_times_the_sun numeric(6,2)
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
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: just_to_pass just_to_pass_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.just_to_pass ALTER COLUMN just_to_pass_id SET DEFAULT nextval('public.just_to_pass_id_seq'::regclass);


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
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 200, 0, 300, 50000, NULL);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 500, 10, 500, 490343, 'M31');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 483, 600, 534, 54433, 'M33');
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 435, 785, 348, 34985, 'M51');
INSERT INTO public.galaxy VALUES (5, 'Galaxy', 743, 1000, 543, 54643, 'M63');
INSERT INTO public.galaxy VALUES (6, 'Large Magellanic Cloud', 478, 545, 754, 64244, NULL);
INSERT INTO public.galaxy VALUES (7, 'Small Magellanic Cloud', 3434, 465, 674, 23466, NULL);
INSERT INTO public.galaxy VALUES (8, 'Cartwheel Galaxy', 15, 832, 6544, 364555, NULL);
INSERT INTO public.galaxy VALUES (9, 'Centaurus', 13, 184, 6423, 65332, NULL);
INSERT INTO public.galaxy VALUES (10, 'Antennae Galaxies', 438, 544, 346, 64233, NULL);


--
-- Data for Name: just_to_pass; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.just_to_pass VALUES ('HI', 1, 8);
INSERT INTO public.just_to_pass VALUES ('JDS', 2, 3);
INSERT INTO public.just_to_pass VALUES ('DS', 3, 5);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 3, 'Moon', 'Spherical', true);
INSERT INTO public.moon VALUES (2, 4, 'Phobos', 'Lumpy, potato-shaped', false);
INSERT INTO public.moon VALUES (3, 4, 'Deimos', 'Irregular', false);
INSERT INTO public.moon VALUES (4, 5, 'Io', 'Spherical', false);
INSERT INTO public.moon VALUES (5, 5, 'Europa', 'Spherical', false);
INSERT INTO public.moon VALUES (6, 5, 'Ganymede', 'Spherical', false);
INSERT INTO public.moon VALUES (7, 5, 'Callisto', 'Spherical', false);
INSERT INTO public.moon VALUES (8, 6, 'Titan', 'Spherical', false);
INSERT INTO public.moon VALUES (9, 6, 'Enceladus', 'Spherical', false);
INSERT INTO public.moon VALUES (10, 6, 'Mimas', 'Shperical', false);
INSERT INTO public.moon VALUES (11, 6, 'Rhea', 'Spherical', false);
INSERT INTO public.moon VALUES (12, 6, 'Tethys', 'Shperical', false);
INSERT INTO public.moon VALUES (13, 8, 'Titania', 'Spherical', false);
INSERT INTO public.moon VALUES (14, 8, 'Oberon', 'Spherical', false);
INSERT INTO public.moon VALUES (15, 8, 'Miranda', 'Shperical', false);
INSERT INTO public.moon VALUES (16, 8, 'Ariel', 'Spherical', false);
INSERT INTO public.moon VALUES (17, 7, 'Triton', 'Spherical', false);
INSERT INTO public.moon VALUES (18, 7, 'Proteus', 'Irregular', false);
INSERT INTO public.moon VALUES (19, 7, 'Nereid', 'Irregular', false);
INSERT INTO public.moon VALUES (20, 7, 'Larissa', 'Irregular', false);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 0, 'rocky', false, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 0, 'rocky', false, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 1, 'rocky', true, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 2, 'rocky', false, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 92, 'gas', false, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 108, 'gas', false, 1);
INSERT INTO public.planet VALUES (8, 'Uranus', 29, 'gas', false, 1);
INSERT INTO public.planet VALUES (9, 'Proxima Centauri b', NULL, 'rocky', false, 2);
INSERT INTO public.planet VALUES (10, 'Proxima Centauri d', NULL, 'rocky', false, 2);
INSERT INTO public.planet VALUES (11, 'Proxima Centauri c', NULL, 'rocky', false, 2);
INSERT INTO public.planet VALUES (12, 'Pluto (Dwarf)', 5, 'rocky', false, 1);
INSERT INTO public.planet VALUES (7, 'Neptune', 16, 'gas', false, 1);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 1, 'Sun', false, 1.00);
INSERT INTO public.star VALUES (3, 1, 'Betelgeuse', false, 5.00);
INSERT INTO public.star VALUES (2, 1, 'Proxima Centauri', false, 0.96);
INSERT INTO public.star VALUES (4, 1, 'Polaris', false, 7.36);
INSERT INTO public.star VALUES (5, 1, 'Vega', true, 14.60);
INSERT INTO public.star VALUES (6, 2, 'Alpheratz', true, 6.70);
INSERT INTO public.star VALUES (7, 2, 'Titawin', true, 15.30);
INSERT INTO public.star VALUES (8, 2, 'Mirach', false, 34.64);
INSERT INTO public.star VALUES (9, 2, 'Almach', false, 56.00);
INSERT INTO public.star VALUES (10, 2, 'Delta Andromeda', false, 60.40);
INSERT INTO public.star VALUES (11, 3, 'Var B', false, 64.60);
INSERT INTO public.star VALUES (12, 3, 'VAR C', false, 34.00);
INSERT INTO public.star VALUES (13, 3, 'VAR A', false, 124.00);
INSERT INTO public.star VALUES (14, 3, 'VAR 2', true, 76.00);
INSERT INTO public.star VALUES (15, 3, 'M33 X-7', false, 177.00);
INSERT INTO public.star VALUES (16, 4, 'M51-ULS-1 A', false, 694.60);
INSERT INTO public.star VALUES (17, 4, 'M51-ULS-1 B', false, 45.00);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 10, true);


--
-- Name: just_to_pass_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.just_to_pass_id_seq', 3, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 17, true);


--
-- Name: galaxy galaxy_catalog_code_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_catalog_code_key UNIQUE (catalog_code);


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
-- Name: just_to_pass just_to_pass_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.just_to_pass
    ADD CONSTRAINT just_to_pass_name_key UNIQUE (name);


--
-- Name: just_to_pass just_to_pass_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.just_to_pass
    ADD CONSTRAINT just_to_pass_pkey PRIMARY KEY (just_to_pass_id);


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

