--
-- PostgreSQL database cluster dump
--

-- Started on 2026-07-04 21:17:48

\restrict 1K2wG4DtioWpjhgNdahKFUA3VQ1S3i55OJUaawoGUlQcaPVUhR97haSsNJlCg1o

SET default_transaction_read_only = off;

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;

--
-- Roles
--

CREATE ROLE postgres;
ALTER ROLE postgres WITH SUPERUSER INHERIT CREATEROLE CREATEDB LOGIN REPLICATION BYPASSRLS PASSWORD 'SCRAM-SHA-256$4096:7QQCc6GmbDVH+ChPqb672g==$nhYSkM/rLt30Tj7T2eduS1zkk6ulWGs4U7ihwgKbQqM=:KhZgXk5LPaZmtuKOVs1tBkephHX2cL/eJq2OMC3co7g=';

--
-- User Configurations
--








\unrestrict 1K2wG4DtioWpjhgNdahKFUA3VQ1S3i55OJUaawoGUlQcaPVUhR97haSsNJlCg1o

--
-- Databases
--

--
-- Database "template1" dump
--

\connect template1

--
-- PostgreSQL database dump
--

\restrict 98a3jdeqDugeBj1Qy9iinFPMrXIJTMVTGV8va7ez249Q4Kgz1kvyGUzlcSzdrZ7

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.1

-- Started on 2026-07-04 21:17:48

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

-- Completed on 2026-07-04 21:17:48

--
-- PostgreSQL database dump complete
--

\unrestrict 98a3jdeqDugeBj1Qy9iinFPMrXIJTMVTGV8va7ez249Q4Kgz1kvyGUzlcSzdrZ7

--
-- Database "cadastro" dump
--

--
-- PostgreSQL database dump
--

\restrict naVh0hgKSj2wlQdwqjEplV7eJlym7dW2J2XlEo4UrQEubN6MqAcBPWNBsArdfcf

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.1

-- Started on 2026-07-04 21:17:48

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

--
-- TOC entry 4902 (class 1262 OID 1081581)
-- Name: cadastro; Type: DATABASE; Schema: -; Owner: postgres
--

CREATE DATABASE cadastro WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'Portuguese_Brazil.1252';


ALTER DATABASE cadastro OWNER TO postgres;

\unrestrict naVh0hgKSj2wlQdwqjEplV7eJlym7dW2J2XlEo4UrQEubN6MqAcBPWNBsArdfcf
\connect cadastro
\restrict naVh0hgKSj2wlQdwqjEplV7eJlym7dW2J2XlEo4UrQEubN6MqAcBPWNBsArdfcf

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

-- Completed on 2026-07-04 21:17:48

--
-- PostgreSQL database dump complete
--

\unrestrict naVh0hgKSj2wlQdwqjEplV7eJlym7dW2J2XlEo4UrQEubN6MqAcBPWNBsArdfcf

--
-- Database "postgres" dump
--

\connect postgres

--
-- PostgreSQL database dump
--

\restrict ealoGYLnafydOXAMSMLGftPf3vLqIJ86FkNzhvRx6QtKUZVSS4wkySeoMXtDG0x

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.1

-- Started on 2026-07-04 21:17:48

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

--
-- TOC entry 7 (class 2615 OID 16388)
-- Name: pgagent; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA pgagent;


ALTER SCHEMA pgagent OWNER TO postgres;

--
-- TOC entry 5071 (class 0 OID 0)
-- Dependencies: 7
-- Name: SCHEMA pgagent; Type: COMMENT; Schema: -; Owner: postgres
--

COMMENT ON SCHEMA pgagent IS 'pgAgent system tables';


--
-- TOC entry 2 (class 3079 OID 16389)
-- Name: pgagent; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pgagent WITH SCHEMA pgagent;


--
-- TOC entry 5072 (class 0 OID 0)
-- Dependencies: 2
-- Name: EXTENSION pgagent; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pgagent IS 'A PostgreSQL job scheduler';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 241 (class 1259 OID 401628)
-- Name: clientes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.clientes (
    id_cliente integer NOT NULL,
    nome character varying(100) NOT NULL,
    telefone character varying(20) NOT NULL,
    email character varying(100)
);


ALTER TABLE public.clientes OWNER TO postgres;

--
-- TOC entry 240 (class 1259 OID 401627)
-- Name: clientes_id_cliente_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.clientes_id_cliente_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.clientes_id_cliente_seq OWNER TO postgres;

--
-- TOC entry 5073 (class 0 OID 0)
-- Dependencies: 240
-- Name: clientes_id_cliente_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.clientes_id_cliente_seq OWNED BY public.clientes.id_cliente;


--
-- TOC entry 245 (class 1259 OID 401655)
-- Name: pedidos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pedidos (
    id_pedido integer NOT NULL,
    id_cliente integer NOT NULL,
    id_produto integer NOT NULL,
    quantidade integer NOT NULL,
    data_pedido date NOT NULL,
    CONSTRAINT pedidos_quantidade_check CHECK ((quantidade > 0))
);


ALTER TABLE public.pedidos OWNER TO postgres;

--
-- TOC entry 244 (class 1259 OID 401654)
-- Name: pedidos_id_pedido_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.pedidos_id_pedido_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.pedidos_id_pedido_seq OWNER TO postgres;

--
-- TOC entry 5074 (class 0 OID 0)
-- Dependencies: 244
-- Name: pedidos_id_pedido_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.pedidos_id_pedido_seq OWNED BY public.pedidos.id_pedido;


--
-- TOC entry 248 (class 1259 OID 1081583)
-- Name: pessoa; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pessoa (
    id integer NOT NULL,
    nome character varying(100) NOT NULL,
    cpf character varying(14) NOT NULL,
    email character varying(100),
    telefone character varying(20)
);


ALTER TABLE public.pessoa OWNER TO postgres;

--
-- TOC entry 247 (class 1259 OID 1081582)
-- Name: pessoa_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.pessoa_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.pessoa_id_seq OWNER TO postgres;

--
-- TOC entry 5075 (class 0 OID 0)
-- Dependencies: 247
-- Name: pessoa_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.pessoa_id_seq OWNED BY public.pessoa.id;


--
-- TOC entry 243 (class 1259 OID 401642)
-- Name: produtos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.produtos (
    id_produto integer NOT NULL,
    nome_produto character varying(100) NOT NULL,
    preco numeric(10,2) NOT NULL,
    estoque integer NOT NULL,
    CONSTRAINT produtos_estoque_check CHECK ((estoque >= 0)),
    CONSTRAINT produtos_preco_check CHECK ((preco > (0)::numeric))
);


ALTER TABLE public.produtos OWNER TO postgres;

--
-- TOC entry 242 (class 1259 OID 401641)
-- Name: produtos_id_produto_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.produtos_id_produto_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.produtos_id_produto_seq OWNER TO postgres;

--
-- TOC entry 5076 (class 0 OID 0)
-- Dependencies: 242
-- Name: produtos_id_produto_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.produtos_id_produto_seq OWNED BY public.produtos.id_produto;


--
-- TOC entry 246 (class 1259 OID 401677)
-- Name: vw_pedidos_clientes; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.vw_pedidos_clientes AS
 SELECT p.id_pedido,
    c.nome AS cliente,
    pr.nome_produto AS produto,
    p.quantidade,
    p.data_pedido
   FROM ((public.pedidos p
     JOIN public.clientes c ON ((p.id_cliente = c.id_cliente)))
     JOIN public.produtos pr ON ((p.id_produto = pr.id_produto)));


ALTER VIEW public.vw_pedidos_clientes OWNER TO postgres;

--
-- TOC entry 4855 (class 2604 OID 401631)
-- Name: clientes id_cliente; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clientes ALTER COLUMN id_cliente SET DEFAULT nextval('public.clientes_id_cliente_seq'::regclass);


--
-- TOC entry 4857 (class 2604 OID 401658)
-- Name: pedidos id_pedido; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pedidos ALTER COLUMN id_pedido SET DEFAULT nextval('public.pedidos_id_pedido_seq'::regclass);


--
-- TOC entry 4858 (class 2604 OID 1081586)
-- Name: pessoa id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pessoa ALTER COLUMN id SET DEFAULT nextval('public.pessoa_id_seq'::regclass);


--
-- TOC entry 4856 (class 2604 OID 401645)
-- Name: produtos id_produto; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.produtos ALTER COLUMN id_produto SET DEFAULT nextval('public.produtos_id_produto_seq'::regclass);


--
-- TOC entry 4817 (class 0 OID 16390)
-- Dependencies: 225
-- Data for Name: pga_jobagent; Type: TABLE DATA; Schema: pgagent; Owner: postgres
--

COPY pgagent.pga_jobagent (jagpid, jaglogintime, jagstation) FROM stdin;
10180	2026-07-04 15:37:47.267919-03	DESKTOP-L7FT1QO
\.


--
-- TOC entry 4818 (class 0 OID 16402)
-- Dependencies: 227
-- Data for Name: pga_jobclass; Type: TABLE DATA; Schema: pgagent; Owner: postgres
--

COPY pgagent.pga_jobclass (jclid, jclname) FROM stdin;
\.


--
-- TOC entry 4819 (class 0 OID 16414)
-- Dependencies: 229
-- Data for Name: pga_job; Type: TABLE DATA; Schema: pgagent; Owner: postgres
--

COPY pgagent.pga_job (jobid, jobjclid, jobname, jobdesc, jobhostagent, jobenabled, jobcreated, jobchanged, jobagentid, jobnextrun, joblastrun) FROM stdin;
\.


--
-- TOC entry 4821 (class 0 OID 16480)
-- Dependencies: 233
-- Data for Name: pga_schedule; Type: TABLE DATA; Schema: pgagent; Owner: postgres
--

COPY pgagent.pga_schedule (jscid, jscjobid, jscname, jscdesc, jscenabled, jscstart, jscend, jscminutes, jschours, jscweekdays, jscmonthdays, jscmonths) FROM stdin;
\.


--
-- TOC entry 4822 (class 0 OID 16519)
-- Dependencies: 235
-- Data for Name: pga_exception; Type: TABLE DATA; Schema: pgagent; Owner: postgres
--

COPY pgagent.pga_exception (jexid, jexscid, jexdate, jextime) FROM stdin;
\.


--
-- TOC entry 4823 (class 0 OID 16535)
-- Dependencies: 237
-- Data for Name: pga_joblog; Type: TABLE DATA; Schema: pgagent; Owner: postgres
--

COPY pgagent.pga_joblog (jlgid, jlgjobid, jlgstatus, jlgstart, jlgduration) FROM stdin;
\.


--
-- TOC entry 4820 (class 0 OID 16446)
-- Dependencies: 231
-- Data for Name: pga_jobstep; Type: TABLE DATA; Schema: pgagent; Owner: postgres
--

COPY pgagent.pga_jobstep (jstid, jstjobid, jstname, jstdesc, jstenabled, jstkind, jstcode, jstconnstr, jstdbname, jstonerror, jscnextrun) FROM stdin;
\.


--
-- TOC entry 4824 (class 0 OID 16555)
-- Dependencies: 239
-- Data for Name: pga_jobsteplog; Type: TABLE DATA; Schema: pgagent; Owner: postgres
--

COPY pgagent.pga_jobsteplog (jslid, jsljlgid, jsljstid, jslstatus, jslresult, jslstart, jslduration, jsloutput) FROM stdin;
\.


--
-- TOC entry 5059 (class 0 OID 401628)
-- Dependencies: 241
-- Data for Name: clientes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.clientes (id_cliente, nome, telefone, email) FROM stdin;
1	João Silva	64999668956	joao@gmail.com
2	Maria Souza	64987452632	maria@gmail.com
3	Carlos Lima	64996523020	carlos@gmail.com
4	Ana Paula	64999998562	ana@gmail.com
5	Fernanda Alves	64999988452	fernanda@gmail.com
\.


--
-- TOC entry 5063 (class 0 OID 401655)
-- Dependencies: 245
-- Data for Name: pedidos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pedidos (id_pedido, id_cliente, id_produto, quantidade, data_pedido) FROM stdin;
1	1	1	10	2026-05-10
2	2	3	2	2026-05-11
3	3	2	1	2026-05-11
4	4	5	4	2026-05-12
5	5	4	3	2026-05-12
\.


--
-- TOC entry 5065 (class 0 OID 1081583)
-- Dependencies: 248
-- Data for Name: pessoa; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pessoa (id, nome, cpf, email, telefone) FROM stdin;
1	Luan Lima	123.456.789-00	luan@gmail.com	(64)9999-0000
\.


--
-- TOC entry 5061 (class 0 OID 401642)
-- Dependencies: 243
-- Data for Name: produtos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.produtos (id_produto, nome_produto, preco, estoque) FROM stdin;
1	Pão Francês	1.00	100
2	Bolo de Chocolate	20.00	15
3	Coxinha	6.00	30
4	Café	4.00	50
5	Sonho	6.00	20
\.


--
-- TOC entry 5077 (class 0 OID 0)
-- Dependencies: 240
-- Name: clientes_id_cliente_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.clientes_id_cliente_seq', 5, true);


--
-- TOC entry 5078 (class 0 OID 0)
-- Dependencies: 244
-- Name: pedidos_id_pedido_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.pedidos_id_pedido_seq', 5, true);


--
-- TOC entry 5079 (class 0 OID 0)
-- Dependencies: 247
-- Name: pessoa_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.pessoa_id_seq', 1, true);


--
-- TOC entry 5080 (class 0 OID 0)
-- Dependencies: 242
-- Name: produtos_id_produto_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.produtos_id_produto_seq', 5, true);


--
-- TOC entry 4897 (class 2606 OID 401640)
-- Name: clientes clientes_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clientes
    ADD CONSTRAINT clientes_email_key UNIQUE (email);


--
-- TOC entry 4899 (class 2606 OID 401636)
-- Name: clientes clientes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clientes
    ADD CONSTRAINT clientes_pkey PRIMARY KEY (id_cliente);


--
-- TOC entry 4901 (class 2606 OID 401638)
-- Name: clientes clientes_telefone_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clientes
    ADD CONSTRAINT clientes_telefone_key UNIQUE (telefone);


--
-- TOC entry 4905 (class 2606 OID 401666)
-- Name: pedidos pedidos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pedidos
    ADD CONSTRAINT pedidos_pkey PRIMARY KEY (id_pedido);


--
-- TOC entry 4907 (class 2606 OID 1081591)
-- Name: pessoa pessoa_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pessoa
    ADD CONSTRAINT pessoa_pkey PRIMARY KEY (id);


--
-- TOC entry 4903 (class 2606 OID 401653)
-- Name: produtos produtos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.produtos
    ADD CONSTRAINT produtos_pkey PRIMARY KEY (id_produto);


--
-- TOC entry 4908 (class 2606 OID 401667)
-- Name: pedidos fk_cliente; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pedidos
    ADD CONSTRAINT fk_cliente FOREIGN KEY (id_cliente) REFERENCES public.clientes(id_cliente);


--
-- TOC entry 4909 (class 2606 OID 401672)
-- Name: pedidos fk_produto; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pedidos
    ADD CONSTRAINT fk_produto FOREIGN KEY (id_produto) REFERENCES public.produtos(id_produto);


-- Completed on 2026-07-04 21:17:49

--
-- PostgreSQL database dump complete
--

\unrestrict ealoGYLnafydOXAMSMLGftPf3vLqIJ86FkNzhvRx6QtKUZVSS4wkySeoMXtDG0x

-- Completed on 2026-07-04 21:17:49

--
-- PostgreSQL database cluster dump complete
--

