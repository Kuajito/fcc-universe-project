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
-- Name: constellation; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.constellation (
    constellation_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text,
    area_in_sq_desgrees numeric NOT NULL,
    num_stars_in_catalog integer NOT NULL
);


ALTER TABLE public.constellation OWNER TO freecodecamp;

--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.constellation_constellation_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.constellation_constellation_id_seq OWNER TO freecodecamp;

--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.constellation_constellation_id_seq OWNED BY public.constellation.constellation_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    has_spiral_arms boolean NOT NULL,
    age_in_millions_of_years integer,
    description text,
    distance_in_kpc numeric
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
    planet_id integer NOT NULL,
    name character varying(50) NOT NULL,
    is_tidally_locked boolean NOT NULL,
    surface_gravity numeric,
    discovery_year integer NOT NULL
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
    star_id integer NOT NULL,
    name character varying(50) NOT NULL,
    orbital_period numeric NOT NULL,
    has_rings boolean NOT NULL,
    planet_type character varying(50) NOT NULL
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
    galaxy_id integer NOT NULL,
    name character varying(40) NOT NULL,
    mass_in_suns numeric NOT NULL,
    is_main_sequence boolean NOT NULL,
    temperature_in_kelvin integer NOT NULL,
    constellation_id integer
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
-- Name: constellation constellation_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation ALTER COLUMN constellation_id SET DEFAULT nextval('public.constellation_constellation_id_seq'::regclass);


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
-- Data for Name: constellation; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.constellation VALUES (1, 'Orion', 'Constelación prominente que representa un cazador, conocida por su cinturón de tres estrellas.', 594.12, 209);
INSERT INTO public.constellation VALUES (2, 'Ursa Major', 'La "Osa Mayor", famosa por contener el asterismo del Carro Mayor.', 1280.25, 227);
INSERT INTO public.constellation VALUES (3, 'Crux', 'La "Cruz del Sur", la más pequeña de las 88 constelaciones, importante para la navegación en el hemisferio sur.', 68.46, 49);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Vía Láctea', true, 13600, 'Nuestra galaxia, una galaxia espiral barrada, sede del Sistema Solar.', 0.0);
INSERT INTO public.galaxy VALUES (2, 'Andrómeda', true, 10000, 'La galaxia espiral más grande en nuestro Grupo Local, en curso de colisión con la Vía Láctea.', 765.0);
INSERT INTO public.galaxy VALUES (3, 'Triángulo', true, 12000, 'Una galaxia espiral más pequeña que Andrómeda y la Vía Láctea, también miembro del Grupo Local.', 960.0);
INSERT INTO public.galaxy VALUES (4, 'Bode', true, 13300, 'Una galaxia espiral grande y brillante, conocida por su núcleo luminoso y polvo oscuro.', 3700.0);
INSERT INTO public.galaxy VALUES (5, 'Cigarro', false, 13300, 'Una galaxia con brote estelar, conocida por la formación intensa de estrellas, de forma irregular.', 3700.0);
INSERT INTO public.galaxy VALUES (6, 'Remolino', true, 13400, 'Una galaxia espiral clásica, famosa por sus brazos bien definidos y estructura simétrica.', 7600.0);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 3, 'Luna', true, 1.62, 0);
INSERT INTO public.moon VALUES (2, 4, 'Fobos', true, 0.0057, 1877);
INSERT INTO public.moon VALUES (3, 4, 'Deimos', true, 0.003, 1877);
INSERT INTO public.moon VALUES (4, 5, 'Ío', true, 1.796, 1610);
INSERT INTO public.moon VALUES (5, 5, 'Europa', true, 1.314, 1610);
INSERT INTO public.moon VALUES (6, 5, 'Ganímedes', true, 1.428, 1610);
INSERT INTO public.moon VALUES (7, 5, 'Calisto', true, 1.235, 1610);
INSERT INTO public.moon VALUES (8, 5, 'Amaltea', true, 0.02, 1892);
INSERT INTO public.moon VALUES (9, 5, 'Himalia', false, 0.06, 1904);
INSERT INTO public.moon VALUES (10, 5, 'Elara', false, 0.03, 1905);
INSERT INTO public.moon VALUES (11, 5, 'Pasífae', false, 0.02, 1908);
INSERT INTO public.moon VALUES (12, 5, 'Sinope', false, 0.02, 1914);
INSERT INTO public.moon VALUES (13, 5, 'Lisitea', false, 0.02, 1938);
INSERT INTO public.moon VALUES (14, 5, 'Carme', false, 0.02, 1938);
INSERT INTO public.moon VALUES (15, 6, 'Titán', true, 1.35, 1655);
INSERT INTO public.moon VALUES (16, 6, 'Rea', true, 0.264, 1672);
INSERT INTO public.moon VALUES (17, 6, 'Jápeto', false, 0.223, 1671);
INSERT INTO public.moon VALUES (18, 6, 'Dione', true, 0.232, 1684);
INSERT INTO public.moon VALUES (19, 6, 'Tetis', true, 0.146, 1684);
INSERT INTO public.moon VALUES (20, 6, 'Encélado', true, 0.113, 1789);
INSERT INTO public.moon VALUES (21, 6, 'Mimas', true, 0.064, 1789);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 1, 'Mercurio', 0.24, false, 'Rocoso');
INSERT INTO public.planet VALUES (2, 1, 'Venus', 0.62, false, 'Rocoso');
INSERT INTO public.planet VALUES (3, 1, 'Tierra', 1.00, false, 'Rocoso');
INSERT INTO public.planet VALUES (4, 1, 'Marte', 1.88, false, 'Rocoso');
INSERT INTO public.planet VALUES (5, 1, 'Júpiter', 11.86, true, 'Gigante Gaseoso');
INSERT INTO public.planet VALUES (6, 1, 'Saturno', 29.46, true, 'Gigante Gaseoso');
INSERT INTO public.planet VALUES (7, 1, 'Urano', 84.01, true, 'Gigante de Hielo');
INSERT INTO public.planet VALUES (8, 1, 'Neptuno', 164.79, true, 'Gigante de Hielo');
INSERT INTO public.planet VALUES (9, 3, 'Próxima b', 0.03, false, 'Exoplaneta Rocoso');
INSERT INTO public.planet VALUES (10, 3, 'Próxima c', 5.28, false, 'Exoplaneta Gaseoso');
INSERT INTO public.planet VALUES (11, 2, 'Sirio-A b', 2.50, false, 'Gigante Gaseoso');
INSERT INTO public.planet VALUES (12, 2, 'Sirio-A c', 10.0, false, 'Supertierra');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (4, 1, 'Betelgeuse', 15.0, false, 3500, NULL);
INSERT INTO public.star VALUES (5, 2, 'Alpheratz', 3.6, true, 13800, NULL);
INSERT INTO public.star VALUES (6, 3, 'Mirach', 3.0, true, 4200, NULL);
INSERT INTO public.star VALUES (1, 1, 'Sol', 1.0, true, 5778, 1);
INSERT INTO public.star VALUES (2, 1, 'Sirio', 2.02, true, 9940, 2);
INSERT INTO public.star VALUES (3, 1, 'Próxima Centauri', 0.12, true, 3042, 2);


--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.constellation_constellation_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 21, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: constellation constellation_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_name_key UNIQUE (name);


--
-- Name: constellation constellation_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_pkey PRIMARY KEY (constellation_id);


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
-- Name: star star_constellation_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_constellation_id_fkey FOREIGN KEY (constellation_id) REFERENCES public.constellation(constellation_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

