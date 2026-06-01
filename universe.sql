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
-- Name: comet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.comet (
    comet_id integer NOT NULL,
    name character varying(100) NOT NULL,
    looks_tasty boolean NOT NULL,
    visible_from_earth boolean,
    description text,
    year_discovered integer,
    gravity numeric,
    diameter_km integer,
    star_id integer
);


ALTER TABLE public.comet OWNER TO freecodecamp;

--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    looks_tasty boolean,
    visible_from_earth boolean,
    description text,
    year_discovered integer,
    gravity numeric,
    diameter_km integer NOT NULL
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
    name character varying(100) NOT NULL,
    looks_tasty boolean,
    visible_from_earth boolean,
    description text,
    year_discovered integer,
    gravity numeric,
    diameter_km integer NOT NULL,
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
    name character varying(100) NOT NULL,
    looks_tasty boolean,
    visible_from_earth boolean,
    description text,
    year_discovered integer,
    gravity numeric,
    diameter_km integer NOT NULL,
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
    name character varying(100) NOT NULL,
    looks_tasty boolean,
    visible_from_earth boolean,
    description text,
    year_discovered integer,
    gravity numeric,
    diameter_km integer NOT NULL,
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
-- Data for Name: comet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.comet VALUES (1, 'Halley''s Comet', true, true, 'Most famous periodic comet, visible every ~75 years', 240, 0.00, 15, 1);
INSERT INTO public.comet VALUES (2, 'Hale-Bopp', false, true, 'One of the brightest comets of the 20th century', 1995, 0.00, 60, 1);
INSERT INTO public.comet VALUES (3, 'Shoemaker-Levy 9', false, false, 'Broke apart and crashed spectacularly into Jupiter', 1993, 0.00, 2, 1);
INSERT INTO public.comet VALUES (4, 'Comet Encke', false, false, 'Shortest known orbital period of any named comet', 1786, 0.00, 5, 1);
INSERT INTO public.comet VALUES (5, 'Comet Hyakutake', true, true, 'Passed extremely close to Earth in 1996', 1996, 0.00, 4, 1);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', true, true, 'The barred spiral galaxy we call home', 1610, 0.00, 105000);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', true, true, 'Nearest large galaxy, on collision course with us', 1917, 0.00, 220000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', false, true, 'Third largest in the Local Group', 1654, 0.00, 60000);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', true, false, 'Classic grand-design spiral with a companion galaxy', 1773, 0.00, 76000);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', true, false, 'Distinctive bright nucleus and wide dust lane', 1781, 0.00, 50000);
INSERT INTO public.galaxy VALUES (6, 'Cartwheel', false, false, 'Ring galaxy formed by a high-speed collision', 1941, 0.00, 150000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', true, true, 'Earth''s only natural satellite', -1, 1.6, 3474, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', false, false, 'Larger of Mars'' two moons, slowly spiraling in', 1877, 0.0, 22, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', false, false, 'Smaller, smoother moon of Mars', 1877, 0.0, 12, 4);
INSERT INTO public.moon VALUES (4, 'Io', true, false, 'Most volcanically active body in the solar system', 1610, 1.8, 3643, 5);
INSERT INTO public.moon VALUES (5, 'Europa', true, false, 'Ice-covered moon with subsurface ocean', 1610, 1.3, 3122, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', false, false, 'Largest moon in the solar system', 1610, 1.4, 5268, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', false, false, 'Most heavily cratered object in the solar system', 1610, 1.2, 4821, 5);
INSERT INTO public.moon VALUES (8, 'Titan', true, false, 'Only moon with a dense atmosphere and rivers', 1655, 1.4, 5150, 6);
INSERT INTO public.moon VALUES (9, 'Enceladus', true, false, 'Shoots water geysers from its south pole', 1789, 0.1, 504, 6);
INSERT INTO public.moon VALUES (10, 'Mimas', false, false, 'Resembles the Death Star, heavily cratered', 1789, 0.1, 396, 6);
INSERT INTO public.moon VALUES (11, 'Rhea', false, false, 'Saturn''s second largest moon', 1672, 0.3, 1527, 6);
INSERT INTO public.moon VALUES (12, 'Dione', true, false, 'Has ice cliffs and a possible subsurface ocean', 1684, 0.2, 1123, 6);
INSERT INTO public.moon VALUES (13, 'Tethys', true, false, 'Almost entirely water ice', 1684, 0.1, 1062, 6);
INSERT INTO public.moon VALUES (14, 'Miranda', false, false, 'Has the tallest known cliff in the solar system', 1948, 0.1, 472, 7);
INSERT INTO public.moon VALUES (15, 'Ariel', false, false, 'Brightest of Uranus'' moons', 1851, 0.3, 1158, 7);
INSERT INTO public.moon VALUES (16, 'Umbriel', false, false, 'Darkest and most heavily cratered Uranian moon', 1851, 0.2, 1169, 7);
INSERT INTO public.moon VALUES (17, 'Titania', false, false, 'Largest moon of Uranus', 1787, 0.4, 1578, 7);
INSERT INTO public.moon VALUES (18, 'Oberon', false, false, 'Outermost large moon of Uranus', 1787, 0.3, 1523, 7);
INSERT INTO public.moon VALUES (19, 'Triton', true, false, 'Orbits Neptune backwards, likely a captured KBO', 1846, 0.8, 2707, 8);
INSERT INTO public.moon VALUES (20, 'Nereid', false, false, 'Has one of the most eccentric orbits of any moon', 1949, 0.1, 340, 8);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', false, true, 'Smallest planet, extreme temperature swings', -1, 3.7, 4879, 1);
INSERT INTO public.planet VALUES (2, 'Venus', true, true, 'Hottest planet, thick toxic atmosphere', -1, 8.9, 12104, 1);
INSERT INTO public.planet VALUES (3, 'Earth', true, true, 'Only known planet harboring life', -1, 9.8, 12756, 1);
INSERT INTO public.planet VALUES (4, 'Mars', true, true, 'The red planet with the tallest volcano', -1, 3.7, 6792, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', false, true, 'Largest planet, iconic Great Red Spot', -1, 24.8, 142984, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', true, true, 'Famous for its spectacular ring system', -1, 10.4, 120536, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', false, true, 'Ice giant that rotates on its side', 1781, 8.9, 51118, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', false, true, 'Windiest planet in the solar system', 1846, 11.2, 49528, 1);
INSERT INTO public.planet VALUES (9, 'Kepler-22b', true, false, 'Super-Earth in the habitable zone', 2011, 9.1, 19960, 2);
INSERT INTO public.planet VALUES (10, 'Kepler-62f', false, false, 'Water-world candidate orbiting a K-star', 2013, 8.3, 22000, 2);
INSERT INTO public.planet VALUES (11, 'Proxima b', false, false, 'Rocky planet in Proxima Centauri habitable zone', 2016, 11.4, 14000, 4);
INSERT INTO public.planet VALUES (12, 'Proxima d', false, false, 'Lightweight planet very close to Proxima Cen', 2022, 4.2, 8200, 4);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', false, true, 'The star at the center of our solar system', -1, 274.0, 1392000, 1);
INSERT INTO public.star VALUES (2, 'Sirius', false, true, 'Brightest star in the night sky', 1844, 294.0, 2380000, 1);
INSERT INTO public.star VALUES (3, 'Betelgeuse', true, true, 'Red supergiant nearing supernova', 1603, 4.5, 1400000000, 1);
INSERT INTO public.star VALUES (4, 'Proxima Cen', false, true, 'Closest known star to the Sun', 1915, 542.0, 215000, 1);
INSERT INTO public.star VALUES (5, 'Alpheratz', false, true, 'Brightest star in the Andromeda constellation', 1902, 130.0, 5800000, 2);
INSERT INTO public.star VALUES (6, 'Mirach', true, true, 'Red giant used as a guide star to Andromeda', 1801, 90.0, 80000000, 2);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 1, false);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 1, false);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 1, false);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 1, false);


--
-- Name: comet comet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_name_key UNIQUE (name);


--
-- Name: comet comet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_pkey PRIMARY KEY (comet_id);


--
-- Name: galaxy galaxy_description_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_description_key UNIQUE (description);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_description_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_description_key UNIQUE (description);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_description_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_description_key UNIQUE (description);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_description_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_description_key UNIQUE (description);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: comet comet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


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

