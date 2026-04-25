--
-- PostgreSQL database dump
--

\restrict geHgfNBIej2bCHmVcCsDWqPfYcAhd3e7HWCOUMcT9MqmUzk1cXn6JsQw6CS1cJe

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.3

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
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
-- Name: comentarios; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.comentarios (
    id integer NOT NULL,
    user_id integer,
    foto_id integer,
    texto text,
    fecha timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.comentarios OWNER TO postgres;

--
-- Name: comentarios_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.comentarios_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.comentarios_id_seq OWNER TO postgres;

--
-- Name: comentarios_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.comentarios_id_seq OWNED BY public.comentarios.id;


--
-- Name: fotos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.fotos (
    id integer NOT NULL,
    user_id integer,
    url text NOT NULL,
    tipo character varying(50),
    categoria character varying(100),
    descripcion text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.fotos OWNER TO postgres;

--
-- Name: fotos_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.fotos_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.fotos_id_seq OWNER TO postgres;

--
-- Name: fotos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.fotos_id_seq OWNED BY public.fotos.id;


--
-- Name: integrantes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.integrantes (
    id integer NOT NULL,
    nombre character varying(100),
    apellido character varying(100),
    apodo character varying(100),
    fecha_nacimiento date,
    compania character varying(100),
    arma character varying(100),
    grado_egreso character varying(100),
    grado_actual character varying(100),
    email character varying(150) NOT NULL,
    celular character varying(20),
    ciudad character varying(100),
    estado_vital character varying(50) DEFAULT 'Activo'::character varying,
    aprobado boolean DEFAULT false,
    foto_cadete text,
    foto_actual text,
    password text NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    rol character varying(20) DEFAULT 'usuario'::character varying
);


ALTER TABLE public.integrantes OWNER TO postgres;

--
-- Name: integrantes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.integrantes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.integrantes_id_seq OWNER TO postgres;

--
-- Name: integrantes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.integrantes_id_seq OWNED BY public.integrantes.id;


--
-- Name: likes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.likes (
    id integer NOT NULL,
    user_id integer,
    foto_id integer
);


ALTER TABLE public.likes OWNER TO postgres;

--
-- Name: likes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.likes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.likes_id_seq OWNER TO postgres;

--
-- Name: likes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.likes_id_seq OWNED BY public.likes.id;


--
-- Name: logs_emails; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.logs_emails (
    id integer NOT NULL,
    user_id integer,
    tipo_evento character varying(100),
    fecha_envio timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    fecha date
);


ALTER TABLE public.logs_emails OWNER TO postgres;

--
-- Name: logs_emails_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.logs_emails_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.logs_emails_id_seq OWNER TO postgres;

--
-- Name: logs_emails_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.logs_emails_id_seq OWNED BY public.logs_emails.id;


--
-- Name: notificaciones; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.notificaciones (
    id integer NOT NULL,
    user_id integer,
    mensaje text,
    leido boolean DEFAULT false,
    fecha timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.notificaciones OWNER TO postgres;

--
-- Name: notificaciones_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.notificaciones_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.notificaciones_id_seq OWNER TO postgres;

--
-- Name: notificaciones_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.notificaciones_id_seq OWNED BY public.notificaciones.id;


--
-- Name: comentarios id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comentarios ALTER COLUMN id SET DEFAULT nextval('public.comentarios_id_seq'::regclass);


--
-- Name: fotos id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fotos ALTER COLUMN id SET DEFAULT nextval('public.fotos_id_seq'::regclass);


--
-- Name: integrantes id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.integrantes ALTER COLUMN id SET DEFAULT nextval('public.integrantes_id_seq'::regclass);


--
-- Name: likes id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.likes ALTER COLUMN id SET DEFAULT nextval('public.likes_id_seq'::regclass);


--
-- Name: logs_emails id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.logs_emails ALTER COLUMN id SET DEFAULT nextval('public.logs_emails_id_seq'::regclass);


--
-- Name: notificaciones id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notificaciones ALTER COLUMN id SET DEFAULT nextval('public.notificaciones_id_seq'::regclass);


--
-- Data for Name: comentarios; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.comentarios (id, user_id, foto_id, texto, fecha) FROM stdin;
1	1	2	guau	2026-04-24 12:44:11.622626
2	1	8	hola gente	2026-04-24 15:06:54.963844
3	1	8	hola	2026-04-24 15:21:03.242194
\.


--
-- Data for Name: fotos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.fotos (id, user_id, url, tipo, categoria, descripcion, created_at) FROM stdin;
8	9	http://localhost:3000/uploads/1777056813954-4TO GRADO.jpg	\N	Cadete	\N	2026-04-24 13:53:33.961315
9	9	http://localhost:3000/uploads/1777062765532-SAN MATEO.jpg	\N	Familia	\N	2026-04-24 15:32:45.612023
\.


--
-- Data for Name: integrantes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.integrantes (id, nombre, apellido, apodo, fecha_nacimiento, compania, arma, grado_egreso, grado_actual, email, celular, ciudad, estado_vital, aprobado, foto_cadete, foto_actual, password, created_at, rol) FROM stdin;
1	karl said	aiquipa murillo	el pepe	2026-04-23	no se	Infantería	\N	\N	ksaidam777@gmail.com	\N	\N	Activo	t	\N	\N	$2b$10$HiRNWsGFM4.VAKmkIlJdHufCrxIWIabjMsQF4O284pWghRVW8FT66	2026-04-15 11:30:36.953864	admin
8		aiquipa murillo	el pepe	2026-04-20	no se	francotirador	hoy	mañana	ksaidam@gmail.com	953118862	arequipa	Activo	t	\N	http://localhost:3000/uploads/1776872949855-4TO GRADO.jpg	$2b$10$cPVdcq86k/NSG1LxUAO7POzBcfSkOtY4FIvXxquzrnZt7ECOE79bG	2026-04-16 10:32:46.003878	usuario
2	Sray	Valencia	el pepe	2026-04-20	no se	francotirador	hoy	mañana	silviamv2920@gmail.com	95311890	ksaidam777@gmail.com	Activo	t	\N	\N	$2b$10$jU/o31xLgDUnldnSzA0auODHtLsVeEOyEXIZlcYrhTJqpSL2vlbim	2026-04-15 11:40:59.87007	usuario
4	Sray	Valencia	el pepe	2026-04-20	no se	francotirador	hoy	mañana	silviamv292@gmail.com	95311890	arequipa	Activo	t	\N	\N	$2b$10$y2uDiHy11fkOVZrJE74S0uSb9cvbTjFpWUfxXhGEpguL42xdJaRCa	2026-04-15 11:49:06.273636	usuario
9	bray	alberto	\N	2008-04-20	no se	francotirador	hoy	mañana	bray321@gmail.com	98364872	arequipa	Fallecido	t	\N	http://localhost:3000/uploads/1777045765068-4TO GRADO.jpg	$2b$10$h1Xqi7UqVCmvVN0ZH9Z5W.47ZO/zB.cdKtSYgMU6K.ZAkPDoQ8F/W	2026-04-24 10:31:10.009857	user
5	pepe	bro	el pepe	2026-04-20	no se	francotirador	hoy	mañana	ksaidam77@gmail.com	95311890	arequipa	Activo	t	\N	http://localhost:3000/uploads/1776716378751-4TO GRADO.jpg	$2b$10$yWO6t6VilU6r8a4jRceUKuWiBh/gDLD8B5Jkft8UWWYcmeAhnJWhu	2026-04-15 12:02:55.513189	usuario
\.


--
-- Data for Name: likes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.likes (id, user_id, foto_id) FROM stdin;
\.


--
-- Data for Name: logs_emails; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.logs_emails (id, user_id, tipo_evento, fecha_envio, fecha) FROM stdin;
\.


--
-- Data for Name: notificaciones; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.notificaciones (id, user_id, mensaje, leido, fecha) FROM stdin;
\.


--
-- Name: comentarios_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.comentarios_id_seq', 3, true);


--
-- Name: fotos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.fotos_id_seq', 9, true);


--
-- Name: integrantes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.integrantes_id_seq', 9, true);


--
-- Name: likes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.likes_id_seq', 9, true);


--
-- Name: logs_emails_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.logs_emails_id_seq', 1, false);


--
-- Name: notificaciones_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.notificaciones_id_seq', 1, false);


--
-- Name: comentarios comentarios_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comentarios
    ADD CONSTRAINT comentarios_pkey PRIMARY KEY (id);


--
-- Name: fotos fotos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fotos
    ADD CONSTRAINT fotos_pkey PRIMARY KEY (id);


--
-- Name: integrantes integrantes_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.integrantes
    ADD CONSTRAINT integrantes_email_key UNIQUE (email);


--
-- Name: integrantes integrantes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.integrantes
    ADD CONSTRAINT integrantes_pkey PRIMARY KEY (id);


--
-- Name: likes likes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.likes
    ADD CONSTRAINT likes_pkey PRIMARY KEY (id);


--
-- Name: logs_emails logs_emails_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.logs_emails
    ADD CONSTRAINT logs_emails_pkey PRIMARY KEY (id);


--
-- Name: notificaciones notificaciones_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notificaciones
    ADD CONSTRAINT notificaciones_pkey PRIMARY KEY (id);


--
-- Name: fotos fotos_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fotos
    ADD CONSTRAINT fotos_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.integrantes(id) ON DELETE CASCADE;


--
-- Name: logs_emails logs_emails_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.logs_emails
    ADD CONSTRAINT logs_emails_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.integrantes(id);


--
-- PostgreSQL database dump complete
--

\unrestrict geHgfNBIej2bCHmVcCsDWqPfYcAhd3e7HWCOUMcT9MqmUzk1cXn6JsQw6CS1cJe

