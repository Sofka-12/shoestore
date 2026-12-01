--
-- shoe_userQL database dump
--


-- Dumped from database version 18.0
-- Dumped by pg_dump version 18.0

-- Started on 2026-11-14 12:13:03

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
-- TOC entry 224 (class 1259 OID 25210)
-- Name: delivery_points; Type: TABLE; Schema: public; Owner: shoe_user
--

CREATE TABLE public.delivery_points (
    point_id integer NOT NULL,
    address text NOT NULL,
    city character varying(100) DEFAULT 'Лесной'::character varying,
    phone character varying(20),
    work_hours character varying(50),
    is_active boolean DEFAULT true,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.delivery_points OWNER TO shoe_user;

--
-- TOC entry 223 (class 1259 OID 25209)
-- Name: delivery_points_point_id_seq; Type: SEQUENCE; Schema: public; Owner: shoe_user
--

CREATE SEQUENCE public.delivery_points_point_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.delivery_points_point_id_seq OWNER TO shoe_user;

--
-- TOC entry 5089 (class 0 OID 0)
-- Dependencies: 223
-- Name: delivery_points_point_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: shoe_user
--

ALTER SEQUENCE public.delivery_points_point_id_seq OWNED BY public.delivery_points.point_id;


--
-- TOC entry 228 (class 1259 OID 25250)
-- Name: order_items; Type: TABLE; Schema: public; Owner: shoe_user
--

CREATE TABLE public.order_items (
    item_id integer NOT NULL,
    order_id integer,
    product_id integer,
    quantity integer NOT NULL,
    unit_price numeric(10,2) NOT NULL,
    discount integer DEFAULT 0,
    total_price numeric(10,2) GENERATED ALWAYS AS ((((quantity)::numeric * unit_price) * ((1)::numeric - ((discount)::numeric / 100.0)))) STORED,
    CONSTRAINT order_items_quantity_check CHECK ((quantity > 0))
);


ALTER TABLE public.order_items OWNER TO shoe_user;

--
-- TOC entry 227 (class 1259 OID 25249)
-- Name: order_items_item_id_seq; Type: SEQUENCE; Schema: public; Owner: shoe_user
--

CREATE SEQUENCE public.order_items_item_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.order_items_item_id_seq OWNER TO shoe_user;

--
-- TOC entry 5090 (class 0 OID 0)
-- Dependencies: 227
-- Name: order_items_item_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: shoe_user
--

ALTER SEQUENCE public.order_items_item_id_seq OWNED BY public.order_items.item_id;


--
-- TOC entry 226 (class 1259 OID 25224)
-- Name: orders; Type: TABLE; Schema: public; Owner: shoe_user
--

CREATE TABLE public.orders (
    order_id integer NOT NULL,
    order_number character varying(50) NOT NULL,
    user_id integer,
    order_date timestamp without time zone DEFAULT now() NOT NULL,
    delivery_date timestamp without time zone,
    delivery_point_id integer,
    pickup_code character varying(20),
    status character varying(50) DEFAULT 'Новый'::character varying,
    total_amount numeric(10,2) DEFAULT 0,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.orders OWNER TO shoe_user;

--
-- TOC entry 225 (class 1259 OID 25223)
-- Name: orders_order_id_seq; Type: SEQUENCE; Schema: public; Owner: shoe_user
--

CREATE SEQUENCE public.orders_order_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.orders_order_id_seq OWNER TO shoe_user;

--
-- TOC entry 5091 (class 0 OID 0)
-- Dependencies: 225
-- Name: orders_order_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: shoe_user
--

ALTER SEQUENCE public.orders_order_id_seq OWNED BY public.orders.order_id;


--
-- TOC entry 220 (class 1259 OID 25168)
-- Name: products; Type: TABLE; Schema: public; Owner: shoe_user
--

CREATE TABLE public.products (
    product_id integer NOT NULL,
    article character varying(20) NOT NULL,
    name character varying(200) NOT NULL,
    unit character varying(20) DEFAULT 'шт.'::character varying,
    price numeric(10,2) NOT NULL,
    supplier character varying(100),
    manufacturer character varying(100),
    category character varying(50) NOT NULL,
    discount integer DEFAULT 0,
    quantity integer DEFAULT 0,
    description text,
    photo_path character varying(255),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_discount_check CHECK (((discount >= 0) AND (discount <= 100))),
    CONSTRAINT products_price_check CHECK ((price >= (0)::numeric)),
    CONSTRAINT products_quantity_check CHECK ((quantity >= 0))
);


ALTER TABLE public.products OWNER TO shoe_user;

--
-- TOC entry 219 (class 1259 OID 25167)
-- Name: products_product_id_seq; Type: SEQUENCE; Schema: public; Owner: shoe_user
--

CREATE SEQUENCE public.products_product_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.products_product_id_seq OWNER TO shoe_user;

--
-- TOC entry 5092 (class 0 OID 0)
-- Dependencies: 219
-- Name: products_product_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: shoe_user
--

ALTER SEQUENCE public.products_product_id_seq OWNED BY public.products.product_id;


--
-- TOC entry 222 (class 1259 OID 25192)
-- Name: users; Type: TABLE; Schema: public; Owner: shoe_user
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    role character varying(50) NOT NULL,
    full_name character varying(200) NOT NULL,
    email character varying(100) NOT NULL,
    password_hash character varying(255) NOT NULL,
    is_active boolean DEFAULT true,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.users OWNER TO shoe_user;

--
-- TOC entry 221 (class 1259 OID 25191)
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: shoe_user
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_user_id_seq OWNER TO shoe_user;

--
-- TOC entry 5093 (class 0 OID 0)
-- Dependencies: 221
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: shoe_user
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- TOC entry 4885 (class 2604 OID 25213)
-- Name: delivery_points point_id; Type: DEFAULT; Schema: public; Owner: shoe_user
--

ALTER TABLE ONLY public.delivery_points ALTER COLUMN point_id SET DEFAULT nextval('public.delivery_points_point_id_seq'::regclass);


--
-- TOC entry 4895 (class 2604 OID 25253)
-- Name: order_items item_id; Type: DEFAULT; Schema: public; Owner: shoe_user
--

ALTER TABLE ONLY public.order_items ALTER COLUMN item_id SET DEFAULT nextval('public.order_items_item_id_seq'::regclass);


--
-- TOC entry 4889 (class 2604 OID 25227)
-- Name: orders order_id; Type: DEFAULT; Schema: public; Owner: shoe_user
--

ALTER TABLE ONLY public.orders ALTER COLUMN order_id SET DEFAULT nextval('public.orders_order_id_seq'::regclass);


--
-- TOC entry 4876 (class 2604 OID 25171)
-- Name: products product_id; Type: DEFAULT; Schema: public; Owner: shoe_user
--

ALTER TABLE ONLY public.products ALTER COLUMN product_id SET DEFAULT nextval('public.products_product_id_seq'::regclass);


--
-- TOC entry 4882 (class 2604 OID 25195)
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: shoe_user
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- TOC entry 5079 (class 0 OID 25210)
-- Dependencies: 224
-- Data for Name: delivery_points; Type: TABLE DATA; Schema: public; Owner: shoe_user
--

COPY public.delivery_points (point_id, address, city, phone, work_hours, is_active, created_at) FROM stdin;
1	420151, г. Лесной, ул. Вишневая, 32	Лесной	+7 (123) 456-78-90	9:00-18:00	t	2025-12-01 12:50:42.462529
2	125061, г. Лесной, ул. Подгорная, 8	Лесной	+7 (123) 456-78-91	9:00-18:00	t	2025-12-01 12:50:42.462529
3	630370, г. Лесной, ул. Шоссейная, 24	Лесной	+7 (123) 456-78-92	9:00-18:00	t	2025-12-01 12:50:42.462529
4	400562, г. Лесной, ул. Зеленая, 32	Лесной	+7 (123) 456-78-93	9:00-18:00	t	2025-12-01 12:50:42.462529
5	614510, г. Лесной, ул. Маяковского, 47	Лесной	+7 (123) 456-78-94	9:00-18:00	t	2025-12-01 12:50:42.462529
6	410542, г. Лесной, ул. Светлая, 46	Лесной	+7 (123) 456-78-95	9:00-18:00	t	2025-12-01 12:50:42.462529
7	620839, г. Лесной, ул. Цветочная, 8	Лесной	+7 (123) 456-78-96	9:00-18:00	t	2025-12-01 12:50:42.462529
8	443890, г. Лесной, ул. Коммунистическая, 1	Лесной	+7 (123) 456-78-97	9:00-18:00	t	2025-12-01 12:50:42.462529
9	603379, г. Лесной, ул. Спортивная, 46	Лесной	+7 (123) 456-78-98	9:00-18:00	t	2025-12-01 12:50:42.462529
10	603721, г. Лесной, ул. Гоголя, 41	Лесной	+7 (123) 456-78-99	9:00-18:00	t	2025-12-01 12:50:42.462529
11	410172, г. Лесной, ул. Северная, 13	Лесной	+7 (123) 456-79-00	9:00-18:00	t	2025-12-01 12:50:42.462529
12	614611, г. Лесной, ул. Молодежная, 50	Лесной	+7 (123) 456-79-01	9:00-18:00	t	2025-12-01 12:50:42.462529
13	454311, г.Лесной, ул. Новая, 19	Лесной	+7 (123) 456-79-02	9:00-18:00	t	2025-12-01 12:50:42.462529
14	660007, г.Лесной, ул. Октябрьская, 19	Лесной	+7 (123) 456-79-03	9:00-18:00	t	2025-12-01 12:50:42.462529
15	603036, г. Лесной, ул. Садовая, 4	Лесной	+7 (123) 456-79-04	9:00-18:00	t	2025-12-01 12:50:42.462529
16	394060, г.Лесной, ул. Фрунзе, 43	Лесной	+7 (123) 456-79-05	9:00-18:00	t	2025-12-01 12:50:42.462529
17	410661, г. Лесной, ул. Школьная, 50	Лесной	+7 (123) 456-79-06	9:00-18:00	t	2025-12-01 12:50:42.462529
18	625590, г. Лесной, ул. Коммунистическая, 20	Лесной	+7 (123) 456-79-07	9:00-18:00	t	2025-12-01 12:50:42.462529
19	625683, г. Лесной, ул. 8 Марта	Лесной	+7 (123) 456-79-08	9:00-18:00	t	2025-12-01 12:50:42.462529
20	450983, г.Лесной, ул. Комсомольская, 26	Лесной	+7 (123) 456-79-09	9:00-18:00	t	2025-12-01 12:50:42.462529
21	394782, г. Лесной, ул. Чехова, 3	Лесной	+7 (123) 456-79-10	9:00-18:00	t	2025-12-01 12:50:42.462529
22	603002, г. Лесной, ул. Дзержинского, 28	Лесной	+7 (123) 456-79-11	9:00-18:00	t	2025-12-01 12:50:42.462529
23	450558, г. Лесной, ул. Набережная, 30	Лесной	+7 (123) 456-79-12	9:00-18:00	t	2025-12-01 12:50:42.462529
24	344288, г. Лесной, ул. Чехова, 1	Лесной	+7 (123) 456-79-13	9:00-18:00	t	2025-12-01 12:50:42.462529
25	614164, г.Лесной, ул. Степная, 30	Лесной	+7 (123) 456-79-14	9:00-18:00	t	2025-12-01 12:50:42.462529
26	394242, г. Лесной, ул. Коммунистическая, 43	Лесной	+7 (123) 456-79-15	9:00-18:00	t	2025-12-01 12:50:42.462529
27	660540, г. Лесной, ул. Солнечная, 25	Лесной	+7 (123) 456-79-16	9:00-18:00	t	2025-12-01 12:50:42.462529
28	125837, г. Лесной, ул. Шоссейная, 40	Лесной	+7 (123) 456-79-17	9:00-18:00	t	2025-12-01 12:50:42.462529
29	125703, г. Лесной, ул. Партизанская, 49	Лесной	+7 (123) 456-79-18	9:00-18:00	t	2025-12-01 12:50:42.462529
30	625283, г. Лесной, ул. Победы, 46	Лесной	+7 (123) 456-79-19	9:00-18:00	t	2025-12-01 12:50:42.462529
31	614753, г. Лесной, ул. Полевая, 35	Лесной	+7 (123) 456-79-20	9:00-18:00	t	2025-12-01 12:50:42.462529
32	426030, г. Лесной, ул. Маяковского, 44	Лесной	+7 (123) 456-79-21	9:00-18:00	t	2025-12-01 12:50:42.462529
33	450375, г. Лесной ул. Клубная, 44	Лесной	+7 (123) 456-79-22	9:00-18:00	t	2025-12-01 12:50:42.462529
34	625560, г. Лесной, ул. Некрасова, 12	Лесной	+7 (123) 456-79-23	9:00-18:00	t	2025-12-01 12:50:42.462529
35	630201, г. Лесной, ул. Комсомольская, 17	Лесной	+7 (123) 456-79-24	9:00-18:00	t	2025-12-01 12:50:42.462529
36	190949, г. Лесной, ул. Мичурина, 26	Лесной	+7 (123) 456-79-25	9:00-18:00	t	2025-12-01 12:50:42.462529
\.


--
-- TOC entry 5083 (class 0 OID 25250)
-- Dependencies: 228
-- Data for Name: order_items; Type: TABLE DATA; Schema: public; Owner: shoe_user
--

COPY public.order_items (item_id, order_id, product_id, quantity, unit_price, discount) FROM stdin;
1	1	1	2	4990.00	3
2	1	2	2	3244.00	2
5	3	5	10	3800.00	2
6	3	6	10	4100.00	3
7	4	7	5	2700.00	2
8	4	8	4	1890.00	4
9	5	1	2	4990.00	3
10	5	2	2	3244.00	2
11	6	3	1	4499.00	4
12	6	4	1	5900.00	2
13	7	5	10	3800.00	2
14	7	6	10	4100.00	3
15	8	7	5	2700.00	2
16	8	8	4	1890.00	4
17	9	9	5	4300.00	2
18	9	10	1	2800.00	3
19	10	11	5	2156.00	3
20	10	12	5	1800.00	2
\.


--
-- TOC entry 5081 (class 0 OID 25224)
-- Dependencies: 226
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: shoe_user
--

COPY public.orders (order_id, order_number, user_id, order_date, delivery_date, delivery_point_id, pickup_code, status, total_amount, created_at, updated_at) FROM stdin;
1	ORD-001	4	2025-02-27 00:00:00	2025-04-20 00:00:00	1	901	Завершен	16038.84	2025-12-01 12:50:42.519653	2025-12-01 12:50:42.519653
3	ORD-003	3	2025-03-21 00:00:00	2025-04-22 00:00:00	2	903	Завершен	77010.00	2025-12-01 12:50:42.519653	2025-12-01 12:50:42.519653
4	ORD-004	1	2025-02-20 00:00:00	2025-04-23 00:00:00	11	904	Завершен	20487.60	2025-12-01 12:50:42.519653	2025-12-01 12:50:42.519653
5	ORD-005	4	2025-03-17 00:00:00	2025-04-24 00:00:00	2	905	Завершен	16038.84	2025-12-01 12:50:42.519653	2025-12-01 12:50:42.519653
6	ORD-006	2	2025-03-01 00:00:00	2025-04-25 00:00:00	15	906	Завершен	10101.04	2025-12-01 12:50:42.519653	2025-12-01 12:50:42.519653
7	ORD-007	3	2025-03-02 00:00:00	2025-04-26 00:00:00	3	907	Завершен	77010.00	2025-12-01 12:50:42.519653	2025-12-01 12:50:42.519653
8	ORD-008	1	2025-03-31 00:00:00	2025-04-27 00:00:00	19	908	Новый	20487.60	2025-12-01 12:50:42.519653	2025-12-01 12:50:42.519653
9	ORD-009	4	2025-04-02 00:00:00	2025-04-28 00:00:00	5	909	Новый	23786.00	2025-12-01 12:50:42.519653	2025-12-01 12:50:42.519653
10	ORD-010	4	2025-04-03 00:00:00	2025-04-29 00:00:00	19	910	Новый	19276.60	2025-12-01 12:50:42.519653	2025-12-08 11:27:11.591529
23	ORD-123	7	2025-12-08 00:00:00	2025-12-15 00:00:00	28	145	Новый	12345.00	2025-12-08 11:37:07.450068	2025-12-08 11:37:07.450068
24	`1234567890-	8	2025-12-09 00:00:00	2025-12-16 00:00:00	34	123	Отменен	23000.00	2025-12-09 12:02:07.655465	2025-12-09 12:04:38.049416
\.


--
-- TOC entry 5075 (class 0 OID 25168)
-- Dependencies: 220
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: shoe_user
--

COPY public.products (product_id, article, name, unit, price, supplier, manufacturer, category, discount, quantity, description, photo_path, created_at, updated_at) FROM stdin;
11	S213E3	Полуботинки	шт.	2156.00	Обувь для вас	CROSBY	Мужская обувь	3	6	407700/01-01 Полуботинки мужские CROSBY	\N	2025-12-01 12:50:42.498012	2025-12-01 12:50:42.498012
12	E482R4	Полуботинки	шт.	1800.00	Kari	Kari	Женская обувь	2	14	Полуботинки kari женские MYZ20S-149, размер 41, цвет: черный	\N	2025-12-01 12:50:42.498012	2025-12-01 12:50:42.498012
13	S634B5	Кеды	шт.	5500.00	Обувь для вас	CROSBY	Мужская обувь	3	0	Кеды Caprice мужские демисезонные, размер 42, цвет черный	\N	2025-12-01 12:50:42.498012	2025-12-01 12:50:42.498012
14	K345R4	Полуботинки	шт.	2100.00	Обувь для вас	CROSBY	Мужская обувь	2	3	407700/01-02 Полуботинки мужские CROSBY	\N	2025-12-01 12:50:42.498012	2025-12-01 12:50:42.498012
15	O754F4	Туфли	шт.	5400.00	Обувь для вас	Rieker	Женская обувь	4	18	Туфли женские демисезонные Rieker артикул 55073-68/37	\N	2025-12-01 12:50:42.498012	2025-12-01 12:50:42.498012
16	G531F4	Ботинки	шт.	6600.00	Kari	Kari	Женская обувь	12	9	Ботинки женские зимние ROMER арт. 893167-01 Черный	\N	2025-12-01 12:50:42.498012	2025-12-01 12:50:42.498012
17	J542F5	Тапочки	шт.	500.00	Kari	Kari	Мужская обувь	13	0	Тапочки мужские Арт.70701-55-67син р.41	\N	2025-12-01 12:50:42.498012	2025-12-01 12:50:42.498012
19	P764G4	Туфли	шт.	6800.00	Kari	CROSBY	Женская обувь	15	15	Туфли женские, ARGO, размер 38	\N	2025-12-01 12:50:42.498012	2025-12-01 12:50:42.498012
20	C436G5	Ботинки	шт.	10200.00	Kari	Alessio Nesca	Женская обувь	15	9	Ботинки женские, ARGO, размер 40	\N	2025-12-01 12:50:42.498012	2025-12-01 12:50:42.498012
21	F427R5	Ботинки	шт.	11800.00	Обувь для вас	Rieker	Женская обувь	15	11	Ботинки на молнии с декоративной пряжкой FRAU	\N	2025-12-01 12:50:42.498012	2025-12-01 12:50:42.498012
22	N457T5	Полуботинки	шт.	4600.00	Kari	CROSBY	Женская обувь	3	13	Полуботинки Ботинки черные зимние, мех	\N	2025-12-01 12:50:42.498012	2025-12-01 12:50:42.498012
23	D364R4	Туфли	шт.	12400.00	Kari	Kari	Женская обувь	16	5	Туфли Luiza Belly женские Kate-lazo черные из натуральной замши	\N	2025-12-01 12:50:42.498012	2025-12-01 12:50:42.498012
24	S326R5	Тапочки	шт.	9900.00	Обувь для вас	CROSBY	Мужская обувь	17	15	Мужские кожаные тапочки "Профиль С.Дали"	\N	2025-12-01 12:50:42.498012	2025-12-01 12:50:42.498012
25	L754R4	Полуботинки	шт.	1700.00	Kari	Kari	Женская обувь	2	7	Полуботинки kari женские WB2020SS-26, размер 38, цвет: черный	\N	2025-12-01 12:50:42.498012	2025-12-01 12:50:42.498012
26	M542T5	Кроссовки	шт.	2800.00	Обувь для вас	Rieker	Мужская обувь	18	3	Кроссовки мужские TOFA	\N	2025-12-01 12:50:42.498012	2025-12-01 12:50:42.498012
27	D268G5	Туфли	шт.	4399.00	Обувь для вас	Rieker	Женская обувь	3	12	Туфли Rieker женские демисезонные, размер 36, цвет коричневый	\N	2025-12-01 12:50:42.498012	2025-12-01 12:50:42.498012
28	T324F5	Сапоги	шт.	4699.00	Kari	CROSBY	Женская обувь	2	5	Сапоги замша Цвет: синий	\N	2025-12-01 12:50:42.498012	2025-12-01 12:50:42.498012
29	K358H6	Тапочки	шт.	599.00	Kari	Rieker	Мужская обувь	20	2	Тапочки мужские син р.41	\N	2025-12-01 12:50:42.498012	2025-12-01 12:50:42.498012
30	H535R5	Ботинки	шт.	2300.00	Обувь для вас	Rieker	Женская обувь	2	7	Женские Ботинки демисезонные	\N	2025-12-01 12:50:42.498012	2025-12-01 12:50:42.498012
1	А112Т4	Ботинки	шт.	4990.00	Kari	Kari	Женская обувь	3	6	Женские Ботинки демисезонные kari	images/1.jpg	2025-12-01 12:50:42.498012	2025-12-01 12:50:42.498012
2	F635R4	Ботинки	шт.	3244.00	Обувь для вас	Marco Tozzi	Женская обувь	2	13	Ботинки Marco Tozzi женские демисезонные, размер 39, цвет бежевый	images/2.jpg	2025-12-01 12:50:42.498012	2025-12-01 12:50:42.498012
3	H782T5	Туфли	шт.	4499.00	Kari	Kari	Мужская обувь	4	5	Туфли kari мужские классика MYZ21AW-450A, размер 43, цвет: черный	images/3.jpg	2025-12-01 12:50:42.498012	2025-12-01 12:50:42.498012
4	G783F5	Ботинки	шт.	5900.00	Kari	Рос	Мужская обувь	2	8	Мужские ботинки Рос-Обувь кожаные с натуральным мехом	images/4.jpg	2025-12-01 12:50:42.498012	2025-12-01 12:50:42.498012
5	J384T6	Ботинки	шт.	3800.00	Обувь для вас	Rieker	Мужская обувь	2	16	B3430/14 Полуботинки мужские Rieker	images/5.jpg	2025-12-01 12:50:42.498012	2025-12-01 12:50:42.498012
18	B431R5	Ботинки	шт.	2700.00	Обувь для вас	Rieker	Мужская обувь	2	5	Мужские кожаные ботинки/мужские ботинки	\N	2025-12-01 12:50:42.498012	2025-12-08 09:21:53.043852
6	D572U8	Кроссовки	шт.	4100.00	Обувь для вас	Рос	Мужская обувь	3	6	129615-4 Кроссовки мужские	images/6.jpg	2025-12-01 12:50:42.498012	2025-12-01 12:50:42.498012
7	F572H7	Туфли	шт.	2700.00	Kari	Marco Tozzi	Женская обувь	2	14	Туфли Marco Tozzi женские летние, размер 39, цвет черный	images/7.jpg	2025-12-01 12:50:42.498012	2025-12-01 12:50:42.498012
8	D329H3	Полуботинки	шт.	1890.00	Обувь для вас	Alessio Nesca	Женская обувь	4	4	Полуботинки Alessio Nesca женские 3-30797-47, размер 37, цвет: бордовый	images/8.jpg	2025-12-01 12:50:42.498012	2025-12-01 12:50:42.498012
9	B320R5	Туфли	шт.	4300.00	Kari	Rieker	Женская обувь	2	6	Туфли Rieker женские демисезонные, размер 41, цвет коричневый	images/9.jpg	2025-12-01 12:50:42.498012	2025-12-01 12:50:42.498012
10	G432E4	Туфли	шт.	2800.00	Kari	Kari	Женская обувь	3	15	Туфли kari женские TR-YR-413017, размер 37, цвет: черный	images/10.jpg	2025-12-01 12:50:42.498012	2025-12-01 12:50:42.498012
46	1	ОБ	шт.	0.00		Alessio Nesca	Женская обувь	0	0		\N	2026-01-28 19:51:02.508447	2026-01-28 19:51:02.508447
47	12345	в	шт.	0.00		Alessio Nesca	Женская обувь	0	0		\N	2026-01-28 19:53:00.943191	2026-01-28 19:53:00.943191
49	g	fg	шт.	0.00		Alessio Nesca	Женская обувь	0	0		\N	2026-01-28 20:01:37.273978	2026-01-28 20:01:37.273978
51	34	hr	шт.	0.00		Alessio Nesca	Женская обувь	0	0		\N	2026-01-28 20:02:21.648426	2026-01-28 20:02:21.648426
53	89	test	шт.	0.00		Alessio Nesca	Женская обувь	0	0		\N	2026-01-29 09:38:10.703445	2026-01-29 09:38:10.703445
54	вва	акка	шт.	0.00		Alessio Nesca	Женская обувь	0	0		\N	2026-09-14 21:56:57.951188	2026-09-14 21:56:57.951188
\.


--
-- TOC entry 5077 (class 0 OID 25192)
-- Dependencies: 222
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: shoe_user
--

COPY public.users (user_id, role, full_name, email, password_hash, is_active, created_at) FROM stdin;
1	Администратор	Никифорова Весения Николаевна	94d5ous@gmail.com	uzWC67	t	2025-12-01 12:50:42.422633
2	Администратор	Сазонов Руслан Германович	uth4iz@mail.com	2L6KZG	t	2025-12-01 12:50:42.422633
3	Администратор	Одинцов Серафим Артёмович	yzls62@outlook.com	JlFRCZ	t	2025-12-01 12:50:42.422633
4	Менеджер	Степанов Михаил Артёмович	1diph5e@tutanota.com	8ntwUp	t	2025-12-01 12:50:42.422633
5	Менеджер	Ворсин Петр Евгеньевич	tjde7c@yahoo.com	YOyhfR	t	2025-12-01 12:50:42.422633
6	Менеджер	Старикова Елена Павловна	wpmrc3do@tutanota.com	RSbvHv	t	2025-12-01 12:50:42.422633
7	Авторизированный клиент	Михайлюк Анна Вячеславовна	5d4zbu@tutanota.com	rwVDh9	t	2025-12-01 12:50:42.422633
8	Авторизированный клиент	Ситдикова Елена Анатольевна	ptec8ym@yahoo.com	LdNyos	t	2025-12-01 12:50:42.422633
9	Авторизированный клиент	Ворсин Петр Евгеньевич	1qz4kw@mail.com	gynQMT	t	2025-12-01 12:50:42.422633
10	Авторизированный клиент	Старикова Елена Павловна	4np6se@mail.com	AtnDjr	t	2025-12-01 12:50:42.422633
\.


--
-- TOC entry 5094 (class 0 OID 0)
-- Dependencies: 223
-- Name: delivery_points_point_id_seq; Type: SEQUENCE SET; Schema: public; Owner: shoe_user
--

SELECT pg_catalog.setval('public.delivery_points_point_id_seq', 36, true);


--
-- TOC entry 5095 (class 0 OID 0)
-- Dependencies: 227
-- Name: order_items_item_id_seq; Type: SEQUENCE SET; Schema: public; Owner: shoe_user
--

SELECT pg_catalog.setval('public.order_items_item_id_seq', 20, true);


--
-- TOC entry 5096 (class 0 OID 0)
-- Dependencies: 225
-- Name: orders_order_id_seq; Type: SEQUENCE SET; Schema: public; Owner: shoe_user
--

SELECT pg_catalog.setval('public.orders_order_id_seq', 26, true);


--
-- TOC entry 5097 (class 0 OID 0)
-- Dependencies: 219
-- Name: products_product_id_seq; Type: SEQUENCE SET; Schema: public; Owner: shoe_user
--

SELECT pg_catalog.setval('public.products_product_id_seq', 55, true);


--
-- TOC entry 5098 (class 0 OID 0)
-- Dependencies: 221
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: shoe_user
--

SELECT pg_catalog.setval('public.users_user_id_seq', 10, true);


--
-- TOC entry 4914 (class 2606 OID 25222)
-- Name: delivery_points delivery_points_pkey; Type: CONSTRAINT; Schema: public; Owner: shoe_user
--

ALTER TABLE ONLY public.delivery_points
    ADD CONSTRAINT delivery_points_pkey PRIMARY KEY (point_id);


--
-- TOC entry 4922 (class 2606 OID 25261)
-- Name: order_items order_items_pkey; Type: CONSTRAINT; Schema: public; Owner: shoe_user
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_pkey PRIMARY KEY (item_id);


--
-- TOC entry 4918 (class 2606 OID 25238)
-- Name: orders orders_order_number_key; Type: CONSTRAINT; Schema: public; Owner: shoe_user
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_order_number_key UNIQUE (order_number);


--
-- TOC entry 4920 (class 2606 OID 25236)
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: shoe_user
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (order_id);


--
-- TOC entry 4905 (class 2606 OID 25190)
-- Name: products products_article_key; Type: CONSTRAINT; Schema: public; Owner: shoe_user
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_article_key UNIQUE (article);


--
-- TOC entry 4907 (class 2606 OID 25188)
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: shoe_user
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (product_id);


--
-- TOC entry 4910 (class 2606 OID 25208)
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: shoe_user
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- TOC entry 4912 (class 2606 OID 25206)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: shoe_user
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- TOC entry 4915 (class 1259 OID 25274)
-- Name: idx_orders_status; Type: INDEX; Schema: public; Owner: shoe_user
--

CREATE INDEX idx_orders_status ON public.orders USING btree (status);


--
-- TOC entry 4916 (class 1259 OID 25275)
-- Name: idx_orders_user_id; Type: INDEX; Schema: public; Owner: shoe_user
--

CREATE INDEX idx_orders_user_id ON public.orders USING btree (user_id);


--
-- TOC entry 4902 (class 1259 OID 25272)
-- Name: idx_products_category; Type: INDEX; Schema: public; Owner: shoe_user
--

CREATE INDEX idx_products_category ON public.products USING btree (category);


--
-- TOC entry 4903 (class 1259 OID 25273)
-- Name: idx_products_discount; Type: INDEX; Schema: public; Owner: shoe_user
--

CREATE INDEX idx_products_discount ON public.products USING btree (discount);


--
-- TOC entry 4908 (class 1259 OID 25276)
-- Name: idx_users_email; Type: INDEX; Schema: public; Owner: shoe_user
--

CREATE INDEX idx_users_email ON public.users USING btree (email);


--
-- TOC entry 4925 (class 2606 OID 25262)
-- Name: order_items order_items_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: shoe_user
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(order_id) ON DELETE CASCADE;


--
-- TOC entry 4926 (class 2606 OID 25267)
-- Name: order_items order_items_product_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: shoe_user
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.products(product_id);


--
-- TOC entry 4923 (class 2606 OID 25244)
-- Name: orders orders_delivery_point_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: shoe_user
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_delivery_point_id_fkey FOREIGN KEY (delivery_point_id) REFERENCES public.delivery_points(point_id);


--
-- TOC entry 4924 (class 2606 OID 25239)
-- Name: orders orders_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: shoe_user
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


-- Completed on 2026-11-14 12:13:04

--
-- shoe_userQL database dump complete
--


