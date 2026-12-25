--
-- PostgreSQL database dump
--

\restrict S0yGdso2R9AcAwDbXibxSVKfS8fJhG5ISOzNAfzsYweXZNUilLzveqazYN4geQF

-- Dumped from database version 16.16 (Debian 16.16-1.pgdg13+1)
-- Dumped by pg_dump version 16.16 (Debian 16.16-1.pgdg13+1)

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
-- Name: order_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.order_items (
    id integer NOT NULL,
    order_id integer,
    product character varying(50),
    price numeric(10,2),
    quantity integer
);


ALTER TABLE public.order_items OWNER TO postgres;

--
-- Name: order_items_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.order_items_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.order_items_id_seq OWNER TO postgres;

--
-- Name: order_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.order_items_id_seq OWNED BY public.order_items.id;


--
-- Name: orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orders (
    order_id integer NOT NULL,
    customer character varying(50)
);


ALTER TABLE public.orders OWNER TO postgres;

--
-- Name: order_items id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items ALTER COLUMN id SET DEFAULT nextval('public.order_items_id_seq'::regclass);


--
-- Data for Name: order_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.order_items (id, order_id, product, price, quantity) FROM stdin;
1	1	Product_1	11.00	2
2	2	Product_1	12.00	2
3	3	Product_1	13.00	2
4	4	Product_1	14.00	2
5	5	Product_1	15.00	2
6	6	Product_1	16.00	2
7	7	Product_1	17.00	2
8	8	Product_1	18.00	2
9	9	Product_1	19.00	2
10	10	Product_1	20.00	2
11	11	Product_1	21.00	2
12	12	Product_1	22.00	2
13	13	Product_1	23.00	2
14	14	Product_1	24.00	2
15	15	Product_1	25.00	2
16	16	Product_1	26.00	2
17	17	Product_1	27.00	2
18	18	Product_1	28.00	2
19	19	Product_1	29.00	2
20	20	Product_1	30.00	2
21	21	Product_1	31.00	2
22	22	Product_1	32.00	2
23	23	Product_1	33.00	2
24	24	Product_1	34.00	2
25	25	Product_1	35.00	2
26	26	Product_1	36.00	2
27	27	Product_1	37.00	2
28	28	Product_1	38.00	2
29	29	Product_1	39.00	2
30	30	Product_1	40.00	2
31	31	Product_1	41.00	2
32	32	Product_1	42.00	2
33	33	Product_1	43.00	2
34	34	Product_1	44.00	2
35	35	Product_1	45.00	2
36	36	Product_1	46.00	2
37	37	Product_1	47.00	2
38	38	Product_1	48.00	2
39	39	Product_1	49.00	2
40	40	Product_1	50.00	2
41	41	Product_1	51.00	2
42	42	Product_1	52.00	2
43	43	Product_1	53.00	2
44	44	Product_1	54.00	2
45	45	Product_1	55.00	2
46	46	Product_1	56.00	2
47	47	Product_1	57.00	2
48	48	Product_1	58.00	2
49	49	Product_1	59.00	2
50	50	Product_1	60.00	2
51	51	Product_1	61.00	2
52	52	Product_1	62.00	2
53	53	Product_1	63.00	2
54	54	Product_1	64.00	2
55	55	Product_1	65.00	2
56	56	Product_1	66.00	2
57	57	Product_1	67.00	2
58	58	Product_1	68.00	2
59	59	Product_1	69.00	2
60	60	Product_1	70.00	2
61	61	Product_1	71.00	2
62	62	Product_1	72.00	2
63	63	Product_1	73.00	2
64	64	Product_1	74.00	2
65	65	Product_1	75.00	2
66	66	Product_1	76.00	2
67	67	Product_1	77.00	2
68	68	Product_1	78.00	2
69	69	Product_1	79.00	2
70	70	Product_1	80.00	2
71	71	Product_1	81.00	2
72	72	Product_1	82.00	2
73	73	Product_1	83.00	2
74	74	Product_1	84.00	2
75	75	Product_1	85.00	2
76	76	Product_1	86.00	2
77	77	Product_1	87.00	2
78	78	Product_1	88.00	2
79	79	Product_1	89.00	2
80	80	Product_1	90.00	2
81	81	Product_1	91.00	2
82	82	Product_1	92.00	2
83	83	Product_1	93.00	2
84	84	Product_1	94.00	2
85	85	Product_1	95.00	2
86	86	Product_1	96.00	2
87	87	Product_1	97.00	2
88	88	Product_1	98.00	2
89	89	Product_1	99.00	2
90	90	Product_1	10.00	2
91	91	Product_1	11.00	2
92	92	Product_1	12.00	2
93	93	Product_1	13.00	2
94	94	Product_1	14.00	2
95	95	Product_1	15.00	2
96	96	Product_1	16.00	2
97	97	Product_1	17.00	2
98	98	Product_1	18.00	2
99	99	Product_1	19.00	2
100	100	Product_1	20.00	2
101	1	Product_2	11.00	3
102	2	Product_2	12.00	3
103	3	Product_2	13.00	3
104	4	Product_2	14.00	3
105	5	Product_2	15.00	3
106	6	Product_2	16.00	3
107	7	Product_2	17.00	3
108	8	Product_2	18.00	3
109	9	Product_2	19.00	3
110	10	Product_2	20.00	3
111	11	Product_2	21.00	3
112	12	Product_2	22.00	3
113	13	Product_2	23.00	3
114	14	Product_2	24.00	3
115	15	Product_2	25.00	3
116	16	Product_2	26.00	3
117	17	Product_2	27.00	3
118	18	Product_2	28.00	3
119	19	Product_2	29.00	3
120	20	Product_2	30.00	3
121	21	Product_2	31.00	3
122	22	Product_2	32.00	3
123	23	Product_2	33.00	3
124	24	Product_2	34.00	3
125	25	Product_2	35.00	3
126	26	Product_2	36.00	3
127	27	Product_2	37.00	3
128	28	Product_2	38.00	3
129	29	Product_2	39.00	3
130	30	Product_2	40.00	3
131	31	Product_2	41.00	3
132	32	Product_2	42.00	3
133	33	Product_2	43.00	3
134	34	Product_2	44.00	3
135	35	Product_2	45.00	3
136	36	Product_2	46.00	3
137	37	Product_2	47.00	3
138	38	Product_2	48.00	3
139	39	Product_2	49.00	3
140	40	Product_2	50.00	3
141	41	Product_2	51.00	3
142	42	Product_2	52.00	3
143	43	Product_2	53.00	3
144	44	Product_2	54.00	3
145	45	Product_2	55.00	3
146	46	Product_2	56.00	3
147	47	Product_2	57.00	3
148	48	Product_2	58.00	3
149	49	Product_2	59.00	3
150	50	Product_2	60.00	3
151	51	Product_2	61.00	3
152	52	Product_2	62.00	3
153	53	Product_2	63.00	3
154	54	Product_2	64.00	3
155	55	Product_2	65.00	3
156	56	Product_2	66.00	3
157	57	Product_2	67.00	3
158	58	Product_2	68.00	3
159	59	Product_2	69.00	3
160	60	Product_2	70.00	3
161	61	Product_2	71.00	3
162	62	Product_2	72.00	3
163	63	Product_2	73.00	3
164	64	Product_2	74.00	3
165	65	Product_2	75.00	3
166	66	Product_2	76.00	3
167	67	Product_2	77.00	3
168	68	Product_2	78.00	3
169	69	Product_2	79.00	3
170	70	Product_2	80.00	3
171	71	Product_2	81.00	3
172	72	Product_2	82.00	3
173	73	Product_2	83.00	3
174	74	Product_2	84.00	3
175	75	Product_2	85.00	3
176	76	Product_2	86.00	3
177	77	Product_2	87.00	3
178	78	Product_2	88.00	3
179	79	Product_2	89.00	3
180	80	Product_2	90.00	3
181	81	Product_2	91.00	3
182	82	Product_2	92.00	3
183	83	Product_2	93.00	3
184	84	Product_2	94.00	3
185	85	Product_2	95.00	3
186	86	Product_2	96.00	3
187	87	Product_2	97.00	3
188	88	Product_2	98.00	3
189	89	Product_2	99.00	3
190	90	Product_2	10.00	3
191	91	Product_2	11.00	3
192	92	Product_2	12.00	3
193	93	Product_2	13.00	3
194	94	Product_2	14.00	3
195	95	Product_2	15.00	3
196	96	Product_2	16.00	3
197	97	Product_2	17.00	3
198	98	Product_2	18.00	3
199	99	Product_2	19.00	3
200	100	Product_2	20.00	3
\.


--
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.orders (order_id, customer) FROM stdin;
1	Customer_1
2	Customer_2
3	Customer_3
4	Customer_4
5	Customer_5
6	Customer_6
7	Customer_7
8	Customer_8
9	Customer_9
10	Customer_10
11	Customer_11
12	Customer_12
13	Customer_13
14	Customer_14
15	Customer_15
16	Customer_16
17	Customer_17
18	Customer_18
19	Customer_19
20	Customer_20
21	Customer_21
22	Customer_22
23	Customer_23
24	Customer_24
25	Customer_25
26	Customer_26
27	Customer_27
28	Customer_28
29	Customer_29
30	Customer_30
31	Customer_31
32	Customer_32
33	Customer_33
34	Customer_34
35	Customer_35
36	Customer_36
37	Customer_37
38	Customer_38
39	Customer_39
40	Customer_40
41	Customer_41
42	Customer_42
43	Customer_43
44	Customer_44
45	Customer_45
46	Customer_46
47	Customer_47
48	Customer_48
49	Customer_49
50	Customer_50
51	Customer_51
52	Customer_52
53	Customer_53
54	Customer_54
55	Customer_55
56	Customer_56
57	Customer_57
58	Customer_58
59	Customer_59
60	Customer_60
61	Customer_61
62	Customer_62
63	Customer_63
64	Customer_64
65	Customer_65
66	Customer_66
67	Customer_67
68	Customer_68
69	Customer_69
70	Customer_70
71	Customer_71
72	Customer_72
73	Customer_73
74	Customer_74
75	Customer_75
76	Customer_76
77	Customer_77
78	Customer_78
79	Customer_79
80	Customer_80
81	Customer_81
82	Customer_82
83	Customer_83
84	Customer_84
85	Customer_85
86	Customer_86
87	Customer_87
88	Customer_88
89	Customer_89
90	Customer_90
91	Customer_91
92	Customer_92
93	Customer_93
94	Customer_94
95	Customer_95
96	Customer_96
97	Customer_97
98	Customer_98
99	Customer_99
100	Customer_100
\.


--
-- Name: order_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.order_items_id_seq', 200, true);


--
-- Name: order_items order_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_pkey PRIMARY KEY (id);


--
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (order_id);


--
-- Name: order_items order_items_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(order_id);


--
-- PostgreSQL database dump complete
--

\unrestrict S0yGdso2R9AcAwDbXibxSVKfS8fJhG5ISOzNAfzsYweXZNUilLzveqazYN4geQF

