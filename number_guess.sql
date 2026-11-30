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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL,
    games_played integer,
    best_game integer
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'user_1795976873522', NULL, NULL);
INSERT INTO public.users VALUES (3, 'user_1795976873521', NULL, NULL);
INSERT INTO public.users VALUES (8, 'user_1795976894416', NULL, NULL);
INSERT INTO public.users VALUES (10, 'user_1795976894415', NULL, NULL);
INSERT INTO public.users VALUES (66, 'user_1795984599318', 2, 90);
INSERT INTO public.users VALUES (15, 'Anneka', NULL, NULL);
INSERT INTO public.users VALUES (17, 'levi', NULL, NULL);
INSERT INTO public.users VALUES (18, 'user_1795977073019', NULL, NULL);
INSERT INTO public.users VALUES (65, 'user_1795984599319', 5, 89);
INSERT INTO public.users VALUES (20, 'user_1795977073018', NULL, NULL);
INSERT INTO public.users VALUES (79, 'user_1795985733648', 2, 250);
INSERT INTO public.users VALUES (25, 'user_1795977140259', NULL, NULL);
INSERT INTO public.users VALUES (27, 'user_1795977140258', NULL, NULL);
INSERT INTO public.users VALUES (78, 'user_1795985733649', 5, 388);
INSERT INTO public.users VALUES (68, 'user_1795984689500', 2, 679);
INSERT INTO public.users VALUES (32, 'user_1795977374825', NULL, NULL);
INSERT INTO public.users VALUES (33, 'user_1795977374824', NULL, NULL);
INSERT INTO public.users VALUES (34, 'user_1795977402392', NULL, NULL);
INSERT INTO public.users VALUES (35, 'user_1795977402391', NULL, NULL);
INSERT INTO public.users VALUES (36, 'user_1795977827003', NULL, NULL);
INSERT INTO public.users VALUES (37, 'user_1795977827002', NULL, NULL);
INSERT INTO public.users VALUES (38, 'asdfjkloiuytrewqasdfre', NULL, NULL);
INSERT INTO public.users VALUES (39, 'aaaaaaaaaaaaaaaaaaaaaa', NULL, NULL);
INSERT INTO public.users VALUES (40, 'user_1795978791475', NULL, NULL);
INSERT INTO public.users VALUES (41, 'user_1795978791474', NULL, NULL);
INSERT INTO public.users VALUES (42, 'user_1795978872213', NULL, NULL);
INSERT INTO public.users VALUES (43, 'user_1795978872212', NULL, NULL);
INSERT INTO public.users VALUES (44, 'user_1795978945895', NULL, NULL);
INSERT INTO public.users VALUES (45, 'user_1795978945894', NULL, NULL);
INSERT INTO public.users VALUES (46, 'user_1795978954676', NULL, NULL);
INSERT INTO public.users VALUES (47, 'user_1795978954675', NULL, NULL);
INSERT INTO public.users VALUES (48, 'user_1795979335569', NULL, NULL);
INSERT INTO public.users VALUES (49, 'user_1795979335568', NULL, NULL);
INSERT INTO public.users VALUES (50, 'lee', NULL, NULL);
INSERT INTO public.users VALUES (51, 'sarah', NULL, NULL);
INSERT INTO public.users VALUES (52, 'hello', NULL, NULL);
INSERT INTO public.users VALUES (53, 'chester', NULL, 5);
INSERT INTO public.users VALUES (67, 'user_1795984689501', 5, 5);
INSERT INTO public.users VALUES (55, 'user_1795983317452', NULL, 83);
INSERT INTO public.users VALUES (81, 'user_1795985916978', 2, 499);
INSERT INTO public.users VALUES (54, 'user_1795983317453', NULL, 53);
INSERT INTO public.users VALUES (56, 'marie', 1, 3);
INSERT INTO public.users VALUES (70, 'user_1795984766599', 2, 112);
INSERT INTO public.users VALUES (69, 'user_1795984766600', 5, 190);
INSERT INTO public.users VALUES (80, 'user_1795985916979', 5, 26);
INSERT INTO public.users VALUES (58, 'user_1795984226927', 2, 393);
INSERT INTO public.users VALUES (57, 'user_1795984226928', 5, 716);
INSERT INTO public.users VALUES (72, 'user_1795984954201', 2, 492);
INSERT INTO public.users VALUES (60, 'user_1795984448899', 2, 432);
INSERT INTO public.users VALUES (83, 'user_1795985968625', 2, 307);
INSERT INTO public.users VALUES (71, 'user_1795984954202', 5, 54);
INSERT INTO public.users VALUES (59, 'user_1795984448900', 5, 9);
INSERT INTO public.users VALUES (73, 'maria', 0, NULL);
INSERT INTO public.users VALUES (82, 'user_1795985968626', 5, 120);
INSERT INTO public.users VALUES (62, 'user_1795984481069', 2, 578);
INSERT INTO public.users VALUES (61, 'user_1795984481070', 5, 231);
INSERT INTO public.users VALUES (75, 'user_1795985324468', 2, 444);
INSERT INTO public.users VALUES (64, 'user_1795984529556', 2, 330);
INSERT INTO public.users VALUES (74, 'user_1795985324469', 5, 203);
INSERT INTO public.users VALUES (63, 'user_1795984529557', 5, 24);
INSERT INTO public.users VALUES (77, 'user_1795985530201', 2, 159);
INSERT INTO public.users VALUES (76, 'user_1795985530202', 5, 203);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 83, true);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- PostgreSQL database dump complete
--

