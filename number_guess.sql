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
    player_id integer NOT NULL,
    number_guesses integer NOT NULL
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
-- Name: players; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.players (
    player_id integer NOT NULL,
    username character varying(22) NOT NULL
);


ALTER TABLE public.players OWNER TO freecodecamp;

--
-- Name: players_player_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.players_player_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.players_player_id_seq OWNER TO freecodecamp;

--
-- Name: players_player_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.players_player_id_seq OWNED BY public.players.player_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: players player_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.players ALTER COLUMN player_id SET DEFAULT nextval('public.players_player_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (4, 22, 4);
INSERT INTO public.games VALUES (5, 22, 1);
INSERT INTO public.games VALUES (6, 23, 14);
INSERT INTO public.games VALUES (7, 24, 98);
INSERT INTO public.games VALUES (8, 24, 442);
INSERT INTO public.games VALUES (9, 25, 765);
INSERT INTO public.games VALUES (10, 25, 467);
INSERT INTO public.games VALUES (11, 24, 514);
INSERT INTO public.games VALUES (12, 24, 820);
INSERT INTO public.games VALUES (13, 24, 976);
INSERT INTO public.games VALUES (14, 23, 9);
INSERT INTO public.games VALUES (15, 26, 84);
INSERT INTO public.games VALUES (16, 26, 647);
INSERT INTO public.games VALUES (17, 27, 348);
INSERT INTO public.games VALUES (18, 27, 707);
INSERT INTO public.games VALUES (19, 26, 62);
INSERT INTO public.games VALUES (20, 26, 358);
INSERT INTO public.games VALUES (21, 26, 442);
INSERT INTO public.games VALUES (22, 28, 416);
INSERT INTO public.games VALUES (23, 28, 602);
INSERT INTO public.games VALUES (24, 29, 865);
INSERT INTO public.games VALUES (25, 29, 211);
INSERT INTO public.games VALUES (26, 28, 734);
INSERT INTO public.games VALUES (27, 28, 619);
INSERT INTO public.games VALUES (28, 28, 993);
INSERT INTO public.games VALUES (29, 31, 985);
INSERT INTO public.games VALUES (30, 31, 911);
INSERT INTO public.games VALUES (31, 32, 790);
INSERT INTO public.games VALUES (32, 32, 940);
INSERT INTO public.games VALUES (33, 31, 707);
INSERT INTO public.games VALUES (34, 31, 833);
INSERT INTO public.games VALUES (35, 31, 450);


--
-- Data for Name: players; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.players VALUES (22, 'juan');
INSERT INTO public.players VALUES (23, 'Yair');
INSERT INTO public.players VALUES (24, 'user_1780442194184');
INSERT INTO public.players VALUES (25, 'user_1780442194183');
INSERT INTO public.players VALUES (26, 'user_1780442225357');
INSERT INTO public.players VALUES (27, 'user_1780442225356');
INSERT INTO public.players VALUES (28, 'user_1780442263896');
INSERT INTO public.players VALUES (29, 'user_1780442263895');
INSERT INTO public.players VALUES (30, 'pedrito');
INSERT INTO public.players VALUES (31, 'user_1780442295847');
INSERT INTO public.players VALUES (32, 'user_1780442295846');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 35, true);


--
-- Name: players_player_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.players_player_id_seq', 32, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: players players_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.players
    ADD CONSTRAINT players_pkey PRIMARY KEY (player_id);


--
-- Name: players players_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.players
    ADD CONSTRAINT players_username_key UNIQUE (username);


--
-- Name: games games_player_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_player_id_fkey FOREIGN KEY (player_id) REFERENCES public.players(player_id);


--
-- PostgreSQL database dump complete
--

