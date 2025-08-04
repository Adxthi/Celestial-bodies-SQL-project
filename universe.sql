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
-- Name: astronauts; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.astronauts (
    astronauts_id integer NOT NULL,
    name character varying(60) NOT NULL,
    astro_weight numeric NOT NULL,
    astro_height integer,
    astro_description text,
    is_active boolean DEFAULT true,
    is_alive boolean DEFAULT true,
    astro_age integer,
    astro_code character varying(10)
);


ALTER TABLE public.astronauts OWNER TO freecodecamp;

--
-- Name: astronauts_astro_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.astronauts_astro_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.astronauts_astro_id_seq OWNER TO freecodecamp;

--
-- Name: astronauts_astro_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.astronauts_astro_id_seq OWNED BY public.astronauts.astronauts_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(60) NOT NULL,
    galaxy_weight numeric(10,2) NOT NULL,
    galaxy_height integer,
    galaxy_description text,
    is_active boolean DEFAULT true,
    is_visible boolean DEFAULT true,
    galaxy_age integer,
    galaxy_code character varying(10)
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
    name character varying(60) NOT NULL,
    moon_weight numeric(2,1) NOT NULL,
    moon_height integer,
    moon_description text,
    is_active boolean DEFAULT true,
    is_visible boolean DEFAULT true,
    moon_age integer,
    moon_code character varying(10),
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
    name character varying(60) NOT NULL,
    planet_weight numeric(2,1) NOT NULL,
    planet_height integer,
    planet_description text,
    is_active boolean DEFAULT true,
    is_visible boolean DEFAULT true,
    planet_age integer,
    planet_code character varying(10),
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
    name character varying(60) NOT NULL,
    star_weight numeric(2,1) NOT NULL,
    star_height integer,
    star_description text,
    is_active boolean DEFAULT true,
    is_visible boolean DEFAULT true,
    star_age integer,
    star_code character varying(10),
    galaxy_id integer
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
-- Name: astronauts astronauts_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.astronauts ALTER COLUMN astronauts_id SET DEFAULT nextval('public.astronauts_astro_id_seq'::regclass);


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
-- Data for Name: astronauts; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.astronauts VALUES (1, 'NEI AMSTRONG', 80, 178, 'first man to land on moon', true, true, 86, '1');
INSERT INTO public.astronauts VALUES (2, 'Buzz Aldrin', 75.5, 178, 'Second person to walk on the Moon', false, true, 93, 'A001');
INSERT INTO public.astronauts VALUES (3, 'Yuri Gagarin', 68.0, 157, 'First human to travel into space', false, false, 34, 'A002');
INSERT INTO public.astronauts VALUES (4, 'Sally Ride', 61.2, 165, 'First American woman in space', false, false, 61, 'A003');
INSERT INTO public.astronauts VALUES (5, 'Sunita Williams', 63.0, 170, 'Held record for longest spaceflight by a woman', true, true, 58, 'A004');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 140000.25, 3500000, 'Largest galaxy where the solar system is present', true, true, 500000000, '001');
INSERT INTO public.galaxy VALUES (3, 'Andromeda', 123456.78, 4100000, 'Nearest spiral galaxy to the Milky Way', true, true, 1000000000, '002');
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 80000.50, 2500000, 'Bright galaxy with a large central bulge', true, false, 900000000, '003');
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 67500.90, 2900000, 'Interacting grand-design spiral galaxy', true, true, 950000000, '004');
INSERT INTO public.galaxy VALUES (6, 'Triangulum', 43210.10, 2200000, 'Third-largest member of the Local Group', false, true, 700000000, '005');
INSERT INTO public.galaxy VALUES (7, 'Messier 87', 150000.00, 5000000, 'Massive elliptical galaxy with a black hole', true, true, 1200000000, '006');
INSERT INTO public.galaxy VALUES (8, 'Cartwheel', 95000.25, 3200000, 'Galaxy shaped like a wheel due to collision', true, true, 1100000000, '007');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 5.2, 1737, 'Earth’s only natural satellite', true, true, 450000000, 'M001', 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 2.3, 11, 'Larger moon of Mars', true, true, 440000000, 'M002', 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 1.8, 6, 'Smaller moon of Mars', true, true, 440000000, 'M003', 4);
INSERT INTO public.moon VALUES (4, 'Io', 4.5, 1821, 'Volcanically active moon of Jupiter', true, true, 450000000, 'M004', 5);
INSERT INTO public.moon VALUES (5, 'Europa', 4.8, 1560, 'Icy moon with subsurface ocean', true, true, 450000000, 'M005', 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 6.9, 2634, 'Largest moon in the solar system', true, true, 450000000, 'M006', 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 6.7, 2410, 'Heavily cratered moon of Jupiter', true, true, 450000000, 'M007', 5);
INSERT INTO public.moon VALUES (8, 'Titan', 6.3, 2575, 'Thick atmosphere and lakes of methane', true, true, 450000000, 'M008', 6);
INSERT INTO public.moon VALUES (9, 'Enceladus', 2.6, 252, 'Icy moon with geysers', true, true, 450000000, 'M009', 6);
INSERT INTO public.moon VALUES (10, 'Mimas', 2.1, 198, 'Looks like the Death Star', true, true, 450000000, 'M010', 6);
INSERT INTO public.moon VALUES (11, 'Miranda', 1.9, 236, 'Moon of Uranus with strange surface', true, true, 450000000, 'M011', 7);
INSERT INTO public.moon VALUES (12, 'Ariel', 2.5, 578, 'Brightest of Uranus’ moons', true, true, 450000000, 'M012', 7);
INSERT INTO public.moon VALUES (13, 'Umbriel', 2.4, 585, 'Dark moon of Uranus', true, true, 450000000, 'M013', 7);
INSERT INTO public.moon VALUES (14, 'Triton', 5.1, 1353, 'Retrograde moon of Neptune', true, true, 450000000, 'M014', 8);
INSERT INTO public.moon VALUES (15, 'Nereid', 1.7, 170, 'Irregular moon of Neptune', true, true, 450000000, 'M015', 8);
INSERT INTO public.moon VALUES (16, 'Kepler Moon 1', 3.2, 800, 'Hypothetical moon around Kepler-22b', true, true, 2000000000, 'M016', 9);
INSERT INTO public.moon VALUES (17, 'Kepler Moon 2', 3.1, 820, 'Possible moon around Kepler-22b', true, true, 2000000000, 'M017', 9);
INSERT INTO public.moon VALUES (18, 'Trappist Moon', 2.8, 750, 'Simulated moon for Trappist-1d', true, true, 1800000000, 'M018', 10);
INSERT INTO public.moon VALUES (19, 'Gliese Moon', 2.7, 720, 'Moon orbiting Gliese 581g (hypothetical)', true, true, 1900000000, 'M019', 11);
INSERT INTO public.moon VALUES (20, 'HD Moon', 3.0, 760, 'Moon orbiting hot Jupiter HD 209458 b', true, true, 1000000000, 'M020', 12);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 3.3, 2440, 'Smallest planet, closest to Sun', true, true, 450000000, 'P001', 1);
INSERT INTO public.planet VALUES (2, 'Venus', 4.9, 6052, 'Second planet, thick toxic atmosphere', true, true, 460000000, 'P002', 1);
INSERT INTO public.planet VALUES (3, 'Earth', 5.9, 6371, 'Our home planet', true, true, 470000000, 'P003', 1);
INSERT INTO public.planet VALUES (4, 'Mars', 6.4, 3390, 'The Red Planet', true, true, 460000000, 'P004', 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 8.9, 69911, 'Largest planet in the Solar System', true, true, 460000000, 'P005', 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 8.6, 58232, 'Planet with prominent rings', true, true, 460000000, 'P006', 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 8.7, 25362, 'Ice giant with a tilt', true, true, 450000000, 'P007', 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 8.8, 24622, 'Furthest major planet', true, true, 450000000, 'P008', 1);
INSERT INTO public.planet VALUES (9, 'Kepler-22b', 7.4, 15000, 'Exoplanet in habitable zone', true, true, 2000000000, 'P009', 2);
INSERT INTO public.planet VALUES (10, 'TRAPPIST-1d', 6.8, 11800, 'Exoplanet with possible water', true, true, 1800000000, 'P010', 2);
INSERT INTO public.planet VALUES (11, 'Gliese 581g', 7.9, 15000, 'Potentially habitable planet', true, true, 1900000000, 'P011', 3);
INSERT INTO public.planet VALUES (12, 'HD 209458 b', 9.1, 140000, 'Hot Jupiter-like exoplanet', true, true, 1000000000, 'P012', 3);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 8.5, 1500000, 'The star at the center of the Solar System', true, true, 2000000000, 'S001', 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 3.2, 200000, 'The closest star to the Sun', true, true, 1500000000, 'S002', 3);
INSERT INTO public.star VALUES (3, 'Sirius', 6.9, 1700000, 'The brightest star in the night sky', true, true, 250000000, 'S003', 4);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 9.1, 900000, 'A red supergiant in Orion constellation', false, true, 10000000, 'S004', 5);
INSERT INTO public.star VALUES (5, 'Rigel', 8.7, 1200000, 'A blue supergiant also in Orion', true, false, 8000000, 'S005', 6);
INSERT INTO public.star VALUES (6, 'Vega', 5.5, 1000000, 'The fifth-brightest star in the night sky', true, true, 300000000, 'S006', 7);


--
-- Name: astronauts_astro_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.astronauts_astro_id_seq', 5, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 8, true);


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

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: astronauts astronauts_astro_code_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.astronauts
    ADD CONSTRAINT astronauts_astro_code_key UNIQUE (astro_code);


--
-- Name: astronauts astronauts_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.astronauts
    ADD CONSTRAINT astronauts_pkey PRIMARY KEY (astronauts_id);


--
-- Name: galaxy galaxy_galaxy_code_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_code_key UNIQUE (galaxy_code);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_moon_code_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_moon_code_key UNIQUE (moon_code);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: planet planet_planet_code_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_code_key UNIQUE (planet_code);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star star_star_code_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_star_code_key UNIQUE (star_code);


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

