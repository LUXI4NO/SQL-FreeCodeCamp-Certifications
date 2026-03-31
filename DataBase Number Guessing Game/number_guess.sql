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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    user_id integer,
    guesses integer NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL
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
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 1, 62);
INSERT INTO public.games VALUES (2, 1, 760);
INSERT INTO public.games VALUES (3, 2, 201);
INSERT INTO public.games VALUES (4, 2, 243);
INSERT INTO public.games VALUES (5, 1, 845);
INSERT INTO public.games VALUES (6, 1, 682);
INSERT INTO public.games VALUES (7, 1, 163);
INSERT INTO public.games VALUES (8, 3, 901);
INSERT INTO public.games VALUES (9, 3, 219);
INSERT INTO public.games VALUES (10, 4, 202);
INSERT INTO public.games VALUES (11, 4, 912);
INSERT INTO public.games VALUES (12, 3, 950);
INSERT INTO public.games VALUES (13, 3, 332);
INSERT INTO public.games VALUES (14, 3, 175);
INSERT INTO public.games VALUES (15, 6, 712);
INSERT INTO public.games VALUES (16, 6, 848);
INSERT INTO public.games VALUES (17, 7, 818);
INSERT INTO public.games VALUES (18, 7, 117);
INSERT INTO public.games VALUES (19, 6, 405);
INSERT INTO public.games VALUES (20, 6, 574);
INSERT INTO public.games VALUES (21, 6, 495);
INSERT INTO public.games VALUES (22, 8, 648);
INSERT INTO public.games VALUES (23, 8, 170);
INSERT INTO public.games VALUES (24, 9, 196);
INSERT INTO public.games VALUES (25, 9, 480);
INSERT INTO public.games VALUES (26, 8, 434);
INSERT INTO public.games VALUES (27, 8, 576);
INSERT INTO public.games VALUES (28, 8, 221);
INSERT INTO public.games VALUES (29, 10, 854);
INSERT INTO public.games VALUES (30, 10, 722);
INSERT INTO public.games VALUES (31, 11, 185);
INSERT INTO public.games VALUES (32, 11, 677);
INSERT INTO public.games VALUES (33, 10, 423);
INSERT INTO public.games VALUES (34, 10, 926);
INSERT INTO public.games VALUES (35, 10, 473);
INSERT INTO public.games VALUES (36, 12, 166);
INSERT INTO public.games VALUES (37, 12, 961);
INSERT INTO public.games VALUES (38, 13, 376);
INSERT INTO public.games VALUES (39, 13, 374);
INSERT INTO public.games VALUES (40, 12, 663);
INSERT INTO public.games VALUES (41, 12, 240);
INSERT INTO public.games VALUES (42, 12, 405);
INSERT INTO public.games VALUES (43, 14, 618);
INSERT INTO public.games VALUES (44, 14, 366);
INSERT INTO public.games VALUES (45, 15, 693);
INSERT INTO public.games VALUES (46, 15, 154);
INSERT INTO public.games VALUES (47, 14, 143);
INSERT INTO public.games VALUES (48, 14, 675);
INSERT INTO public.games VALUES (49, 14, 298);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'user_1774974701243');
INSERT INTO public.users VALUES (2, 'user_1774974701242');
INSERT INTO public.users VALUES (3, 'user_1774974714860');
INSERT INTO public.users VALUES (4, 'user_1774974714859');
INSERT INTO public.users VALUES (5, 'not an integer');
INSERT INTO public.users VALUES (6, 'user_1774974881012');
INSERT INTO public.users VALUES (7, 'user_1774974881011');
INSERT INTO public.users VALUES (8, 'user_1774975004229');
INSERT INTO public.users VALUES (9, 'user_1774975004228');
INSERT INTO public.users VALUES (10, 'user_1774975079520');
INSERT INTO public.users VALUES (11, 'user_1774975079519');
INSERT INTO public.users VALUES (12, 'user_1774975113988');
INSERT INTO public.users VALUES (13, 'user_1774975113987');
INSERT INTO public.users VALUES (14, 'user_1774975353055');
INSERT INTO public.users VALUES (15, 'user_1774975353054');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 49, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 15, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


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
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

