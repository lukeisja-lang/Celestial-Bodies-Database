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
    name character varying(30) NOT NULL,
    shape character varying(30),
    size_in_lg integer,
    stelar_population bigint,
    has_black_hole boolean,
    description text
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
-- Name: mission; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.mission (
    mission_id integer NOT NULL,
    name character varying(30) NOT NULL,
    launch_year integer NOT NULL,
    is_crewed boolean DEFAULT false NOT NULL
);


ALTER TABLE public.mission OWNER TO freecodecamp;

--
-- Name: mission_mission_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.mission_mission_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.mission_mission_id_seq OWNER TO freecodecamp;

--
-- Name: mission_mission_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.mission_mission_id_seq OWNED BY public.mission.mission_id;


--
-- Name: mission_planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.mission_planet (
    mission_planet_id integer NOT NULL,
    name character varying(40) NOT NULL,
    mission_id integer NOT NULL,
    planet_id integer NOT NULL
);


ALTER TABLE public.mission_planet OWNER TO freecodecamp;

--
-- Name: mission_planet_mission_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.mission_planet_mission_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.mission_planet_mission_planet_id_seq OWNER TO freecodecamp;

--
-- Name: mission_planet_mission_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.mission_planet_mission_planet_id_seq OWNED BY public.mission_planet.mission_planet_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30) NOT NULL,
    planet_id integer NOT NULL,
    diameter_km integer,
    gravity_ms2 numeric(6,4),
    climate character varying(80)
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
    star_id integer NOT NULL,
    age_million_years integer,
    planet_type character varying(30),
    has_life boolean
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
    name character varying(30) NOT NULL,
    galaxy_id integer NOT NULL,
    mass_solar numeric(6,2),
    color character varying(20),
    size_solar_radii numeric(7,2)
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
-- Name: mission mission_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission ALTER COLUMN mission_id SET DEFAULT nextval('public.mission_mission_id_seq'::regclass);


--
-- Name: mission_planet mission_planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission_planet ALTER COLUMN mission_planet_id SET DEFAULT nextval('public.mission_planet_mission_planet_id_seq'::regclass);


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

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Barred spiral', 100000, 200000000000, true, 'Our home galaxy, which contains the solar system.');
INSERT INTO public.galaxy VALUES (2, 'Andromeda (M31)', 'Spiral', 220000, 1000000000000, true, 'The nearest large galaxy to the Milky Way.');
INSERT INTO public.galaxy VALUES (3, 'Triangulum (M33)', 'Spiral', 60000, 40000000000, false, 'A small spiral galaxy in the Local Group with active star formation.');
INSERT INTO public.galaxy VALUES (4, 'Large Magellanic Cloud', 'Irregular', 32000, 25000000000, NULL, 'A satellite galaxy of the Milky Way, visible from the Southern Hemisphere.');
INSERT INTO public.galaxy VALUES (5, 'M87', 'Giant elliptical', 120000, 2000000000000, true, 'A giant elliptical galaxy whose black hole was the first ever imaged.');
INSERT INTO public.galaxy VALUES (6, 'Sombrero (M104)', 'Spiral/lenticular', 50000, 100000000000, true, 'Known for its bright bulge and prominent dust lane.');


--
-- Data for Name: mission; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.mission VALUES (1, 'Mariner 10', 1973, false);
INSERT INTO public.mission VALUES (2, 'Voyager 1', 1977, false);
INSERT INTO public.mission VALUES (3, 'Voyager 2', 1977, false);
INSERT INTO public.mission VALUES (4, 'Galileo', 1989, false);
INSERT INTO public.mission VALUES (5, 'Cassini', 1997, false);


--
-- Data for Name: mission_planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.mission_planet VALUES (1, 'Mariner 10 - Venus', 1, 2);
INSERT INTO public.mission_planet VALUES (2, 'Mariner 10 - Mercury', 1, 1);
INSERT INTO public.mission_planet VALUES (3, 'Voyager 1 - Saturn', 2, 7);
INSERT INTO public.mission_planet VALUES (4, 'Voyager 1 - Jupiter', 2, 5);
INSERT INTO public.mission_planet VALUES (5, 'Voyager 2 - Uranus', 3, 8);
INSERT INTO public.mission_planet VALUES (6, 'Voyager 2 - Saturn', 3, 7);
INSERT INTO public.mission_planet VALUES (7, 'Voyager 2 - Neptune', 3, 6);
INSERT INTO public.mission_planet VALUES (8, 'Voyager 2 - Jupiter', 3, 5);
INSERT INTO public.mission_planet VALUES (9, 'Galileo - Jupiter', 4, 5);
INSERT INTO public.mission_planet VALUES (10, 'Galileo - Venus', 4, 2);
INSERT INTO public.mission_planet VALUES (11, 'Cassini - Saturn', 5, 7);
INSERT INTO public.mission_planet VALUES (12, 'Cassini - Jupiter', 5, 5);
INSERT INTO public.mission_planet VALUES (13, 'Cassini - Venus', 5, 2);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 3475, 1.6200, 'Airless, extreme temperature swings');
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 22, 0.0057, 'Airless, cold');
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 12, 0.0030, 'Airless, cold');
INSERT INTO public.moon VALUES (4, 'Io', 5, 3643, 1.7960, 'Very thin sulfur dioxide atmosphere, volcanic');
INSERT INTO public.moon VALUES (5, 'Europa', 5, 3122, 1.3150, 'Frigid, icy surface, tenuous oxygen');
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 5268, 1.4280, 'Frigid, tenuous oxygen');
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 4821, 1.2360, 'Frigid, very thin atmosphere');
INSERT INTO public.moon VALUES (8, 'Titan', 7, 5150, 1.3520, 'Dense nitrogen atmosphere, methane rain');
INSERT INTO public.moon VALUES (9, 'Enceladus', 7, 504, 0.1130, 'Frigid, icy, water vapor geysers');
INSERT INTO public.moon VALUES (10, 'Titania', 8, 1577, 0.3650, 'Frigid, icy surface');
INSERT INTO public.moon VALUES (11, 'Oberon', 8, 1523, 0.3540, 'Frigid, icy surface');
INSERT INTO public.moon VALUES (12, 'Triton', 6, 2707, 0.7790, 'Extremely cold, thin nitrogen atmosphere');
INSERT INTO public.moon VALUES (13, 'Rhea', 7, 1527, 0.2640, 'Frigid, icy, tenuous oxygen and CO2');
INSERT INTO public.moon VALUES (14, 'Iapetus', 7, 1469, 0.2230, 'Airless, frigid, dark and bright hemispheres');
INSERT INTO public.moon VALUES (15, 'Dione', 7, 1123, 0.2320, 'Frigid, icy, very tenuous oxygen');
INSERT INTO public.moon VALUES (16, 'Tethys', 7, 1062, 0.1460, 'Airless, frigid, icy surface');
INSERT INTO public.moon VALUES (17, 'Mimas', 7, 396, 0.0640, 'Airless, frigid, heavily cratered');
INSERT INTO public.moon VALUES (18, 'Miranda', 8, 472, 0.0790, 'Airless, frigid, rugged icy terrain');
INSERT INTO public.moon VALUES (19, 'Ariel', 8, 1158, 0.2490, 'Airless, frigid, icy surface');
INSERT INTO public.moon VALUES (20, 'Umbriel', 8, 1169, 0.2500, 'Airless, frigid, dark icy surface');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 4500, 'Terrestrial', false);
INSERT INTO public.planet VALUES (2, 'Venus', 1, 4500, 'Terrestrial', false);
INSERT INTO public.planet VALUES (3, 'Earth', 1, 4540, 'Terrestrial', true);
INSERT INTO public.planet VALUES (4, 'Mars', 1, 4500, 'Terrestrial', NULL);
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 4500, 'Gas giant', false);
INSERT INTO public.planet VALUES (6, 'Neptune', 1, 4500, 'Ice giant', false);
INSERT INTO public.planet VALUES (7, 'Saturn', 1, 4500, 'Gas giant', false);
INSERT INTO public.planet VALUES (8, 'Uranus', 1, 4500, 'Ice giant', false);
INSERT INTO public.planet VALUES (9, 'Proxima b', 8, 4850, 'Terrestrial', NULL);
INSERT INTO public.planet VALUES (10, 'TRAPPIST-1d', 9, 7600, 'Terrestrial', NULL);
INSERT INTO public.planet VALUES (11, 'TRAPPIST-1e', 9, 7600, 'Terrestrial', NULL);
INSERT INTO public.planet VALUES (12, '51 Pegasi b', 7, 4000, 'Hot Jupiter', false);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 1.00, 'Yellow-white', 1.00);
INSERT INTO public.star VALUES (2, 'Sirius A', 1, 2.06, 'White', 1.71);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 1, 17.00, 'Red', 760.00);
INSERT INTO public.star VALUES (4, 'R136a1', 4, 200.00, 'Blue', 40.00);
INSERT INTO public.star VALUES (5, 'HD 269810', 4, 130.00, 'Blue', 18.00);
INSERT INTO public.star VALUES (6, 'M33 X-7 companion', 3, 70.00, 'Blue', 19.60);
INSERT INTO public.star VALUES (7, '51 Pegasi', 1, 1.11, 'Yellow', 1.24);
INSERT INTO public.star VALUES (8, 'Proxima Centauri', 1, 0.12, 'Red', 0.15);
INSERT INTO public.star VALUES (9, 'TRAPPIST-1', 1, 0.09, 'Red', 0.12);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: mission_mission_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.mission_mission_id_seq', 5, true);


--
-- Name: mission_planet_mission_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.mission_planet_mission_planet_id_seq', 13, true);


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

SELECT pg_catalog.setval('public.star_star_id_seq', 9, true);


--
-- Name: galaxy galaxy_galaxy_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_id_key UNIQUE (galaxy_id);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: mission mission_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission
    ADD CONSTRAINT mission_name_key UNIQUE (name);


--
-- Name: mission mission_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission
    ADD CONSTRAINT mission_pkey PRIMARY KEY (mission_id);


--
-- Name: mission_planet mission_planet_mission_id_planet_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission_planet
    ADD CONSTRAINT mission_planet_mission_id_planet_id_key UNIQUE (mission_id, planet_id);


--
-- Name: mission_planet mission_planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission_planet
    ADD CONSTRAINT mission_planet_name_key UNIQUE (name);


--
-- Name: mission_planet mission_planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission_planet
    ADD CONSTRAINT mission_planet_pkey PRIMARY KEY (mission_planet_id);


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
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star star_star_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_star_id_key UNIQUE (star_id);


--
-- Name: mission_planet mission_planet_mission_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission_planet
    ADD CONSTRAINT mission_planet_mission_id_fkey FOREIGN KEY (mission_id) REFERENCES public.mission(mission_id);


--
-- Name: mission_planet mission_planet_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission_planet
    ADD CONSTRAINT mission_planet_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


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

