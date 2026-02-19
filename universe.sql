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
    galaxy_type character varying(30) NOT NULL,
    distance_from_earth numeric(12,2) NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    has_life boolean NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.galaxy ALTER COLUMN galaxy_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.galaxy_galaxy_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(60) NOT NULL,
    has_atmosphere boolean NOT NULL,
    is_spherical boolean NOT NULL,
    crater_count integer NOT NULL,
    fun_fact text NOT NULL,
    planet_id integer NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.moon ALTER COLUMN moon_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.moon_moon_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: observatory; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.observatory (
    observatory_id integer NOT NULL,
    name character varying(60) NOT NULL,
    location text NOT NULL,
    founded_year integer NOT NULL,
    is_public boolean NOT NULL
);


ALTER TABLE public.observatory OWNER TO freecodecamp;

--
-- Name: observatory_observatory_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.observatory ALTER COLUMN observatory_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.observatory_observatory_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(60) NOT NULL,
    planet_type character varying(30) NOT NULL,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    description text,
    star_id integer NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.planet ALTER COLUMN planet_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.planet_planet_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(60) NOT NULL,
    star_type character varying(30) NOT NULL,
    temperature_k integer NOT NULL,
    is_visible boolean NOT NULL,
    galaxy_id integer NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.star ALTER COLUMN star_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.star_star_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (1, 'Milky Way', 'Spiral', 0.00, 13600, true);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (2, 'Andromeda', 'Spiral', 2537000.00, 10000, false);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (3, 'Triangulum', 'Spiral', 3000000.00, 12000, false);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (4, 'Sombrero', 'Spiral', 29000000.00, 13000, false);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (5, 'Whirlpool', 'Spiral', 23000000.00, 11000, false);
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (6, 'Messier 87', 'Elliptical', 53000000.00, 13000, false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (1, 'Luna', false, true, 30000, 'The original night-light.', 3);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (2, 'Phobos', false, false, 5000, 'Looks like a potato, moves like a threat.', 4);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (3, 'Deimos', false, false, 2000, 'Small but still showed up.', 4);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (4, 'Io', true, true, 9000, 'Volcanoes stay employed.', 5);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (5, 'Europa', true, true, 12000, 'Ice shell, ocean rumors.', 5);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (6, 'Ganymede', true, true, 15000, 'Bigger than Mercury. Loud fact.', 5);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (7, 'Callisto', false, true, 20000, 'Cratered like it lost a fight.', 5);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (8, 'Titan', true, true, 8000, 'Thick atmosphere, main character energy.', 6);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (9, 'Enceladus', true, true, 6000, 'Ice geysers said “surprise.”', 6);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (10, 'Mimas', false, true, 7000, 'Looks like the Death Star’s cousin.', 6);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (11, 'Rhea', false, true, 9000, 'Low drama, high craters.', 6);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (12, 'Iapetus', false, true, 4000, 'Two-tone face card.', 6);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (13, 'Miranda', false, true, 5000, 'Wild cliffs for no reason.', 7);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (14, 'Ariel', false, true, 6500, 'Bright surface, quiet flex.', 7);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (15, 'Umbriel', false, true, 7200, 'Dark mood, cratered heart.', 7);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (16, 'Titania', false, true, 8800, 'Biggest of Uranus’ crew.', 7);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (17, 'Oberon', false, true, 9100, 'Older sibling energy.', 7);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (18, 'Triton', true, true, 10000, 'Retrograde rebel.', 8);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (19, 'Nereid', false, false, 1500, 'Eccentric orbit, eccentric personality.', 8);
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (20, 'Proteus', false, true, 3000, 'Quiet but cratered up.', 8);


--
-- Data for Name: observatory; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.observatory OVERRIDING SYSTEM VALUE VALUES (1, 'Ras Rooftop Lab', 'Chicago vibes, but pointed at the stars', 2019, true);
INSERT INTO public.observatory OVERRIDING SYSTEM VALUE VALUES (2, 'Late Night Telescope Club', 'Campus courtyard energy', 2008, true);
INSERT INTO public.observatory OVERRIDING SYSTEM VALUE VALUES (3, 'Quiet Storm Observatory', 'Somewhere calm with loud science', 1997, false);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (1, 'Mercury', 'Terrestrial', false, true, 4500, 'Fast, small, and unbothered.', 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (2, 'Venus', 'Terrestrial', false, true, 4500, 'Hotter than a group chat argument.', 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (3, 'Earth', 'Terrestrial', true, true, 4500, 'Home. Period.', 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (4, 'Mars', 'Terrestrial', false, true, 4500, 'Red planet with big “maybe one day” energy.', 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (5, 'Jupiter', 'Gas Giant', false, true, 4500, 'Big boss of the block.', 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (6, 'Saturn', 'Gas Giant', false, true, 4500, 'Rings so clean it’s disrespectful.', 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (7, 'Uranus', 'Ice Giant', false, true, 4500, 'Spins different, minds its business.', 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (8, 'Neptune', 'Ice Giant', false, true, 4500, 'Deep blue and dramatic storms.', 1);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (9, 'Proxima b', 'Terrestrial', false, true, 4800, 'Closest exoplanet neighbor.', 2);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (10, 'Sirius I', 'Gas Giant', false, true, 900, 'Bright star, bold planet.', 3);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (11, 'Andro Terra', 'Terrestrial', false, true, 8200, 'Andromeda’s “Earth-adjacent” cousin.', 4);
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (12, 'Tri World', 'Terrestrial', false, true, 7600, 'Triangulum’s quiet contender.', 5);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (1, 'Sun', 'G-type', 5778, true, 1);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (2, 'Proxima Centauri', 'Red Dwarf', 3042, true, 1);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (3, 'Sirius', 'A-type', 9940, true, 1);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (4, 'Andro Prime', 'Blue Giant', 20000, false, 2);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (5, 'Tri Spark', 'White Dwarf', 12000, false, 3);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (6, 'M87 Blaze', 'Neutron Star', 600000, false, 6);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: observatory_observatory_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.observatory_observatory_id_seq', 3, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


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
-- Name: observatory observatory_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.observatory
    ADD CONSTRAINT observatory_name_key UNIQUE (name);


--
-- Name: observatory observatory_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.observatory
    ADD CONSTRAINT observatory_pkey PRIMARY KEY (observatory_id);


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

