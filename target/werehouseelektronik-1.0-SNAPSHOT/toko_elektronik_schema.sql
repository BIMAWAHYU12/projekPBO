--
-- PostgreSQL database dump
--

\restrict rkvD7aJzRwjVnVWnDmXwc5I6ahu1av6vexybjVmphcJYVjFyNVrfXfoflP5X44s

-- Dumped from database version 18.1
-- Dumped by pg_dump version 18.0

-- Started on 2026-01-13 10:13:05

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
-- TOC entry 224 (class 1259 OID 16530)
-- Name: barang; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.barang (
    id_barang integer NOT NULL,
    nama character varying(100) NOT NULL,
    kategori_id integer,
    stok integer DEFAULT 0,
    lokasi character varying(100),
    gambar character varying(255)
);


ALTER TABLE public.barang OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16529)
-- Name: barang_id_barang_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.barang_id_barang_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.barang_id_barang_seq OWNER TO postgres;

--
-- TOC entry 5051 (class 0 OID 0)
-- Dependencies: 223
-- Name: barang_id_barang_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.barang_id_barang_seq OWNED BY public.barang.id_barang;


--
-- TOC entry 222 (class 1259 OID 16521)
-- Name: kategori; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.kategori (
    id_kategori integer NOT NULL,
    nama character varying(100) NOT NULL
);


ALTER TABLE public.kategori OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16520)
-- Name: kategori_id_kategori_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.kategori_id_kategori_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.kategori_id_kategori_seq OWNER TO postgres;

--
-- TOC entry 5052 (class 0 OID 0)
-- Dependencies: 221
-- Name: kategori_id_kategori_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.kategori_id_kategori_seq OWNED BY public.kategori.id_kategori;


--
-- TOC entry 226 (class 1259 OID 16545)
-- Name: stok_transaksi; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.stok_transaksi (
    id integer NOT NULL,
    id_barang integer,
    tipe character varying(10),
    jumlah integer NOT NULL,
    tanggal timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    keterangan text,
    CONSTRAINT stok_transaksi_tipe_check CHECK (((tipe)::text = ANY ((ARRAY['IN'::character varying, 'OUT'::character varying])::text[])))
);


ALTER TABLE public.stok_transaksi OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 16544)
-- Name: stok_transaksi_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.stok_transaksi_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.stok_transaksi_id_seq OWNER TO postgres;

--
-- TOC entry 5053 (class 0 OID 0)
-- Dependencies: 225
-- Name: stok_transaksi_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.stok_transaksi_id_seq OWNED BY public.stok_transaksi.id;


--
-- TOC entry 220 (class 1259 OID 16508)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id_user integer NOT NULL,
    username character varying(50) NOT NULL,
    password character varying(255) NOT NULL,
    role character varying(20),
    CONSTRAINT users_role_check CHECK (((role)::text = ANY ((ARRAY['admin'::character varying, 'staff'::character varying])::text[])))
);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16507)
-- Name: users_id_user_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_user_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_user_seq OWNER TO postgres;

--
-- TOC entry 5054 (class 0 OID 0)
-- Dependencies: 219
-- Name: users_id_user_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_user_seq OWNED BY public.users.id_user;


--
-- TOC entry 4873 (class 2604 OID 16533)
-- Name: barang id_barang; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.barang ALTER COLUMN id_barang SET DEFAULT nextval('public.barang_id_barang_seq'::regclass);


--
-- TOC entry 4872 (class 2604 OID 16524)
-- Name: kategori id_kategori; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.kategori ALTER COLUMN id_kategori SET DEFAULT nextval('public.kategori_id_kategori_seq'::regclass);


--
-- TOC entry 4875 (class 2604 OID 16548)
-- Name: stok_transaksi id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stok_transaksi ALTER COLUMN id SET DEFAULT nextval('public.stok_transaksi_id_seq'::regclass);


--
-- TOC entry 4871 (class 2604 OID 16511)
-- Name: users id_user; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id_user SET DEFAULT nextval('public.users_id_user_seq'::regclass);


--
-- TOC entry 5043 (class 0 OID 16530)
-- Dependencies: 224
-- Data for Name: barang; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.barang (id_barang, nama, kategori_id, stok, lokasi, gambar) FROM stdin;
1	Hype R 5 Touch	1	6	b1	05cf792d-7c1b-4ed8-9bc2-c0a5a639114f_619d45ef-8610-4e25-9457-13ad0fa9f07e.png
2	Hype 7 AMD X9	1	6	b1	24bc2959-3a88-40c9-ab23-7fdfe9365cce_7defe910-12d8-4578-b85e-148d491c1c73.png
3	Galaxy A17	2	11	a1	dc286723-7a65-4cde-8220-ab1b94bb6e6e_id-galaxy-a17-5g-sm-a176-sm-a176bzkkxid-thumb-548563060 (1).avif
4	OPPO Find X9 Pro	2	7	a1	70ff868b-9f67-4eb0-a27c-76f01e0d6f80_480-600-white-v2.png
9	JBL Charge 6	4	0	d1	47a96128-68b2-4bc1-a1fd-3b5cfe6bb8cd_LS_JBL_CHARGE_6_BLACK_HERO_071_x1.jpg
12	Charger Kepala Charger 18W Fast Charging 3.0 CWQ103	5	3	E1	1d2767aa-0fd4-4e32-9722-2cdd632703c5_CWQ103-1.webp
10	JBL PartyBox 520	4	1	d1	f6e2472b-83bf-443f-a9f4-b976c5cd18b0_JBL_PARTYBOX_520_HERO_0031_x1.jpg
11	Powerbank JETE B7 25000mah	5	8	e1	80ad455c-13cf-408e-bd6a-3420c79a22b1_Desc-Powerbank-JETE-B7-25000-mAh-1-new-299x300.jpg
7	POLYTRON Smart Lite Digital TV 32 Inch - PLD 32CV1869	3	6	c1	1b7ee296-79c2-41f9-a1fe-09338733c295_NEW-ECOM-SKU-PLD-32CV1869-1-400x400.jpg
8	POLYTRON Smart Cinemax Google TV 32 Inch - PLD 32TG9055	3	3	c1	2c2632c5-86d6-4d08-94fe-d865bfcb4ddb_NEW-ECOM-SKU-PLD-32TG9055-1-400x400.jpg
13	axio	1	10	B1	e1692856-e877-4ab3-bbe9-78f58680449f_619d45ef-8610-4e25-9457-13ad0fa9f07e.png
14	ip 17	2	9	b1	da4e9a94-cf50-4c31-bb75-a945bb071b10_ic-mbl-ct-104230203420403210420003333.png
\.


--
-- TOC entry 5041 (class 0 OID 16521)
-- Dependencies: 222
-- Data for Name: kategori; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.kategori (id_kategori, nama) FROM stdin;
1	Laptop
2	Smartphone
3	Televisi
4	Audio
5	Aksesoris
\.


--
-- TOC entry 5045 (class 0 OID 16545)
-- Dependencies: 226
-- Data for Name: stok_transaksi; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.stok_transaksi (id, id_barang, tipe, jumlah, tanggal, keterangan) FROM stdin;
1	1	IN	3	2025-12-20 13:52:07.140502	
2	1	IN	3	2025-12-20 18:48:46.567937	
3	1	OUT	3	2025-12-20 19:09:35.365741	ini
4	1	IN	3	2025-12-20 19:15:01.003585	
5	1	OUT	3	2025-12-20 19:16:31.408192	
6	1	OUT	3	2025-12-20 19:24:40.733382	
7	1	IN	3	2025-12-20 19:27:51.48598	
8	1	IN	3	2025-12-20 19:30:45.421426	
9	2	IN	3	2025-12-20 19:34:03.915985	
10	2	IN	3	2025-12-21 11:45:51.194789	
11	3	IN	8	2025-12-21 13:40:56.481122	
12	4	IN	4	2025-12-21 13:44:31.191984	
13	4	IN	3	2025-12-22 08:38:12.653345	
14	3	IN	3	2025-12-25 09:21:31.596272	
15	12	IN	3	2026-01-07 13:33:37.557835	
16	10	IN	1	2026-01-07 13:33:50.379413	
17	11	IN	8	2026-01-07 13:33:59.343918	
18	7	IN	6	2026-01-07 13:34:23.880349	
19	8	IN	3	2026-01-07 13:34:35.20924	
20	13	IN	10	2026-01-07 13:38:50.242046	
21	14	IN	12	2026-01-07 21:24:14.900783	
22	14	OUT	3	2026-01-07 21:46:12.684004	kontan
\.


--
-- TOC entry 5039 (class 0 OID 16508)
-- Dependencies: 220
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id_user, username, password, role) FROM stdin;
1	admin	admin123	admin
2	staff	staff123	staff
\.


--
-- TOC entry 5055 (class 0 OID 0)
-- Dependencies: 223
-- Name: barang_id_barang_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.barang_id_barang_seq', 14, true);


--
-- TOC entry 5056 (class 0 OID 0)
-- Dependencies: 221
-- Name: kategori_id_kategori_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.kategori_id_kategori_seq', 5, true);


--
-- TOC entry 5057 (class 0 OID 0)
-- Dependencies: 225
-- Name: stok_transaksi_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.stok_transaksi_id_seq', 22, true);


--
-- TOC entry 5058 (class 0 OID 0)
-- Dependencies: 219
-- Name: users_id_user_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_user_seq', 2, true);


--
-- TOC entry 4886 (class 2606 OID 16538)
-- Name: barang barang_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.barang
    ADD CONSTRAINT barang_pkey PRIMARY KEY (id_barang);


--
-- TOC entry 4884 (class 2606 OID 16528)
-- Name: kategori kategori_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.kategori
    ADD CONSTRAINT kategori_pkey PRIMARY KEY (id_kategori);


--
-- TOC entry 4888 (class 2606 OID 16556)
-- Name: stok_transaksi stok_transaksi_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stok_transaksi
    ADD CONSTRAINT stok_transaksi_pkey PRIMARY KEY (id);


--
-- TOC entry 4880 (class 2606 OID 16517)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id_user);


--
-- TOC entry 4882 (class 2606 OID 16519)
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- TOC entry 4889 (class 2606 OID 16539)
-- Name: barang barang_kategori_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.barang
    ADD CONSTRAINT barang_kategori_id_fkey FOREIGN KEY (kategori_id) REFERENCES public.kategori(id_kategori);


--
-- TOC entry 4890 (class 2606 OID 16557)
-- Name: stok_transaksi stok_transaksi_id_barang_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stok_transaksi
    ADD CONSTRAINT stok_transaksi_id_barang_fkey FOREIGN KEY (id_barang) REFERENCES public.barang(id_barang);


-- Completed on 2026-01-13 10:13:05

--
-- PostgreSQL database dump complete
--

\unrestrict rkvD7aJzRwjVnVWnDmXwc5I6ahu1av6vexybjVmphcJYVjFyNVrfXfoflP5X44s

