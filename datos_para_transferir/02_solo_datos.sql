--
-- PostgreSQL database dump
--

\restrict DhOk9wOxdm2YhNOtNcieob8iFEYCB2hFo5t1h5ftwV0gEwytIOsN4UWtstpvSaS

-- Dumped from database version 15.14 (Debian 15.14-1.pgdg13+1)
-- Dumped by pg_dump version 15.14 (Debian 15.14-1.pgdg13+1)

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

--
-- Data for Name: auth_group; Type: TABLE DATA; Schema: public; Owner: inventario_user
--

COPY public.auth_group (id, name) FROM stdin;
\.


--
-- Data for Name: django_content_type; Type: TABLE DATA; Schema: public; Owner: inventario_user
--

COPY public.django_content_type (id, app_label, model) FROM stdin;
1	admin	logentry
2	auth	permission
3	auth	group
4	auth	user
5	contenttypes	contenttype
6	sessions	session
7	inventario	categoria
8	inventario	producto
9	inventario	movimiento
10	inventario	subcategoria
11	inventario	factura
12	inventario	detallefactura
13	inventario	proveedor
14	inventario	ordencompra
15	inventario	detalleordencompra
16	inventario	recepcionmercaderia
17	inventario	detallerecepcion
18	inventario	productoproveedor
\.


--
-- Data for Name: auth_permission; Type: TABLE DATA; Schema: public; Owner: inventario_user
--

COPY public.auth_permission (id, name, content_type_id, codename) FROM stdin;
1	Can add log entry	1	add_logentry
2	Can change log entry	1	change_logentry
3	Can delete log entry	1	delete_logentry
4	Can view log entry	1	view_logentry
5	Can add permission	2	add_permission
6	Can change permission	2	change_permission
7	Can delete permission	2	delete_permission
8	Can view permission	2	view_permission
9	Can add group	3	add_group
10	Can change group	3	change_group
11	Can delete group	3	delete_group
12	Can view group	3	view_group
13	Can add user	4	add_user
14	Can change user	4	change_user
15	Can delete user	4	delete_user
16	Can view user	4	view_user
17	Can add content type	5	add_contenttype
18	Can change content type	5	change_contenttype
19	Can delete content type	5	delete_contenttype
20	Can view content type	5	view_contenttype
21	Can add session	6	add_session
22	Can change session	6	change_session
23	Can delete session	6	delete_session
24	Can view session	6	view_session
25	Can add categoria	7	add_categoria
26	Can change categoria	7	change_categoria
27	Can delete categoria	7	delete_categoria
28	Can view categoria	7	view_categoria
29	Can add producto	8	add_producto
30	Can change producto	8	change_producto
31	Can delete producto	8	delete_producto
32	Can view producto	8	view_producto
33	Can add movimiento	9	add_movimiento
34	Can change movimiento	9	change_movimiento
35	Can delete movimiento	9	delete_movimiento
36	Can view movimiento	9	view_movimiento
37	Can add subcategoria	10	add_subcategoria
38	Can change subcategoria	10	change_subcategoria
39	Can delete subcategoria	10	delete_subcategoria
40	Can view subcategoria	10	view_subcategoria
41	Can add factura	11	add_factura
42	Can change factura	11	change_factura
43	Can delete factura	11	delete_factura
44	Can view factura	11	view_factura
45	Can add detalle factura	12	add_detallefactura
46	Can change detalle factura	12	change_detallefactura
47	Can delete detalle factura	12	delete_detallefactura
48	Can view detalle factura	12	view_detallefactura
49	Can add proveedor	13	add_proveedor
50	Can change proveedor	13	change_proveedor
51	Can delete proveedor	13	delete_proveedor
52	Can view proveedor	13	view_proveedor
53	Can add orden compra	14	add_ordencompra
54	Can change orden compra	14	change_ordencompra
55	Can delete orden compra	14	delete_ordencompra
56	Can view orden compra	14	view_ordencompra
57	Can add detalle orden compra	15	add_detalleordencompra
58	Can change detalle orden compra	15	change_detalleordencompra
59	Can delete detalle orden compra	15	delete_detalleordencompra
60	Can view detalle orden compra	15	view_detalleordencompra
61	Can add recepcion mercaderia	16	add_recepcionmercaderia
62	Can change recepcion mercaderia	16	change_recepcionmercaderia
63	Can delete recepcion mercaderia	16	delete_recepcionmercaderia
64	Can view recepcion mercaderia	16	view_recepcionmercaderia
65	Can add detalle recepcion	17	add_detallerecepcion
66	Can change detalle recepcion	17	change_detallerecepcion
67	Can delete detalle recepcion	17	delete_detallerecepcion
68	Can view detalle recepcion	17	view_detallerecepcion
69	Can add producto proveedor	18	add_productoproveedor
70	Can change producto proveedor	18	change_productoproveedor
71	Can delete producto proveedor	18	delete_productoproveedor
72	Can view producto proveedor	18	view_productoproveedor
\.


--
-- Data for Name: auth_group_permissions; Type: TABLE DATA; Schema: public; Owner: inventario_user
--

COPY public.auth_group_permissions (id, group_id, permission_id) FROM stdin;
\.


--
-- Data for Name: auth_user; Type: TABLE DATA; Schema: public; Owner: inventario_user
--

COPY public.auth_user (id, password, last_login, is_superuser, username, first_name, last_name, email, is_staff, is_active, date_joined) FROM stdin;
2	pbkdf2_sha256$720000$2ThA11IgYeEuN3wxBsEFcY$jioemdVQIqzZwi8KQom9lRDWsg+P7qS4wz+hmMWv2Ms=	\N	t	admin			admin@example.com	t	t	2025-10-02 02:12:49.059264+00
\.


--
-- Data for Name: auth_user_groups; Type: TABLE DATA; Schema: public; Owner: inventario_user
--

COPY public.auth_user_groups (id, user_id, group_id) FROM stdin;
\.


--
-- Data for Name: auth_user_user_permissions; Type: TABLE DATA; Schema: public; Owner: inventario_user
--

COPY public.auth_user_user_permissions (id, user_id, permission_id) FROM stdin;
\.


--
-- Data for Name: django_admin_log; Type: TABLE DATA; Schema: public; Owner: inventario_user
--

COPY public.django_admin_log (id, action_time, object_id, object_repr, action_flag, change_message, content_type_id, user_id) FROM stdin;
\.


--
-- Data for Name: django_migrations; Type: TABLE DATA; Schema: public; Owner: inventario_user
--

COPY public.django_migrations (id, app, name, applied) FROM stdin;
1	contenttypes	0001_initial	2025-10-02 01:33:50.547334+00
2	auth	0001_initial	2025-10-02 01:33:50.722878+00
3	admin	0001_initial	2025-10-02 01:33:50.767354+00
4	admin	0002_logentry_remove_auto_add	2025-10-02 01:33:50.778107+00
5	admin	0003_logentry_add_action_flag_choices	2025-10-02 01:33:50.788775+00
6	contenttypes	0002_remove_content_type_name	2025-10-02 01:33:50.808324+00
7	auth	0002_alter_permission_name_max_length	2025-10-02 01:33:50.818753+00
8	auth	0003_alter_user_email_max_length	2025-10-02 01:33:50.829656+00
9	auth	0004_alter_user_username_opts	2025-10-02 01:33:50.839345+00
10	auth	0005_alter_user_last_login_null	2025-10-02 01:33:50.849779+00
11	auth	0006_require_contenttypes_0002	2025-10-02 01:33:50.853489+00
12	auth	0007_alter_validators_add_error_messages	2025-10-02 01:33:50.863154+00
13	auth	0008_alter_user_username_max_length	2025-10-02 01:33:50.880349+00
14	auth	0009_alter_user_last_name_max_length	2025-10-02 01:33:50.891077+00
15	auth	0010_alter_group_name_max_length	2025-10-02 01:33:50.903426+00
16	auth	0011_update_proxy_permissions	2025-10-02 01:33:50.917198+00
17	auth	0012_alter_user_first_name_max_length	2025-10-02 01:33:50.930202+00
18	inventario	0001_initial	2025-10-02 01:33:51.078138+00
19	inventario	0002_producto_stock_minimo	2025-10-02 01:33:51.089556+00
20	inventario	0003_producto_modelo_compatible_producto_ubicacion_fisica	2025-10-02 01:33:51.105938+00
21	inventario	0004_producto_precio_costo	2025-10-02 01:33:51.117192+00
22	inventario	0005_factura_detallefactura	2025-10-02 01:33:51.191112+00
23	inventario	0006_movimiento_usuario_producto_activo	2025-10-02 01:33:51.231034+00
24	inventario	0007_proveedor_ordencompra_detalleordencompra_and_more	2025-10-02 01:33:51.457623+00
25	inventario	0008_remove_producto_proveedor_and_more	2025-10-02 01:33:51.547308+00
26	inventario	0009_remove_factura_cliente_factura_descuento_total_and_more	2025-10-02 01:33:51.739563+00
27	sessions	0001_initial	2025-10-02 01:33:51.780166+00
\.


--
-- Data for Name: django_session; Type: TABLE DATA; Schema: public; Owner: inventario_user
--

COPY public.django_session (session_key, session_data, expire_date) FROM stdin;
\.


--
-- Data for Name: inventario_categoria; Type: TABLE DATA; Schema: public; Owner: inventario_user
--

COPY public.inventario_categoria (id, nombre) FROM stdin;
1	MASA
2	PARTE ELECTRICA
3	FRENO
4	MOTOR
5	General
6	REPARO SIN FIN
7	DIFERENCIAL
8	EMBRAGUE
\.


--
-- Data for Name: inventario_factura; Type: TABLE DATA; Schema: public; Owner: inventario_user
--

COPY public.inventario_factura (id, fecha, total, usuario_id, descuento_total, direccion_cliente, email_cliente, impuesto_total, nombre_cliente, numero_documento, numero_factura, observaciones, subtotal, telefono_cliente, tipo_documento) FROM stdin;
1	2025-10-02 02:28:17.995338+00	22400.00	2	0.00	Don bosco c/ san ignacion de loyola	santimiranda02@gmail.com	2400.00	santiago miranda	5381081	FAC-000001		20000.00	0985325172	cedula
\.


--
-- Data for Name: inventario_proveedor; Type: TABLE DATA; Schema: public; Owner: inventario_user
--

COPY public.inventario_proveedor (id, nombre, telefono, email, direccion, contacto, activo, fecha_creacion) FROM stdin;
\.


--
-- Data for Name: inventario_subcategoria; Type: TABLE DATA; Schema: public; Owner: inventario_user
--

COPY public.inventario_subcategoria (id, nombre, categoria_id) FROM stdin;
\.


--
-- Data for Name: inventario_producto; Type: TABLE DATA; Schema: public; Owner: inventario_user
--

COPY public.inventario_producto (id, codigo, nombre, descripcion, marca, unidad_medida, stock_disponible, precio_unitario, impuesto, descuento, fecha_actualizacion, categoria_id, subcategoria_id, stock_minimo, modelo_compatible, ubicacion_fisica, precio_costo, activo, proveedor_principal_id, proveedor_texto) FROM stdin;
1	ZM-2902204	TUERCA 22-1,5*32MM ALTO	TUERCA PRISIONERO DE RUEDA ALTO	ZM	UND	30	12000.00	0.00	0.00	2025-10-02 01:59:42.358948+00	1	\N	5	MERCEDES BENZ	PASILLO 2 13	8010.00	t	\N	KA AGUY RORY S.A
2	ZM-4002229	PRISIONERO DELANTERO. MB 1313/1318 22*77/32	TUERCA PRISIONERO DE RUEDA DEL.	ZM	UND	30	24000.00	0.00	0.00	2025-10-02 01:59:42.365407+00	1	\N	5	MERCEDES BENZ	PASILLO 2 13	14670.00	t	\N	KA AGUY RORY S.A
3	ZM-4002224	PRISIONERO TRASERO. MB. MOD. NOV PICUDO 22X98	TUERCA PRISIONERO TRAS.	ZM	UND	48	25000.00	0.00	0.00	2025-10-02 01:59:42.368547+00	1	\N	5	MERCEDES BENZ	PASILLO 2 13	16200.00	t	\N	KA AGUY RORY S.A
4	104-0105	BENDIX BZM MB	BENDIX DE ARRANQUE	ZM	UND	2	75000.00	0.00	0.00	2025-10-02 01:59:42.373951+00	2	\N	1	MERCEDES BENZ	PASILLO 1 1	52365.00	t	\N	ELECTRODIESEL
5	25-531	AUTOMATICO ZM 12V MB	AUTOMATICO DE ARRANQUE	ZM	UND	2	180000.00	0.00	0.00	2025-10-02 01:59:42.377323+00	2	\N	1	MERCEDES BENZ	PASILLO 1 1	139215.00	t	\N	ELECTRODIESEL
6	25-536	AUTOMATICO ZM 24V MB	AUTOMATICO DE ARRANQUE	ZM	UND	2	180000.00	0.00	0.00	2025-10-02 01:59:42.380391+00	2	\N	1	MERCEDES BENZ	PASILLO 1 1	139215.00	t	\N	ELECTRODIESEL
7	C3844231410	MB/185X FIBRA	FIBRA 185X	FRASLE	UND	5	380000.00	0.00	0.00	2025-10-02 01:59:42.384808+00	3	\N	1	MERCEDES BENZ	PASILLO 1 4	263250.00	t	\N	CONDOR SACI
8	88233	(MHAA0420010-STD) ARO COMPRESOR	ARO COMPRESOR	MAHLE	UND	5	90000.00	0.00	0.00	2025-10-02 01:59:42.389431+00	4	\N	1	MERCEDES BENZ	PASILLO 1 8	62381.00	t	\N	SUPPLY SA
9	AT078	(EATVS1814) VALVULA	VALVULA	EATON	UND	2	56348.00	0.00	0.00	2025-10-02 01:59:42.39217+00	4	\N	1	MERCEDES BENZ	PASILLO 3 20	34444.00	t	\N	SUPPLY SA
10	AT063	(EATVS2535) VALVULA	VALVULA	EATON	UND	2	61470.00	0.00	0.00	2025-10-02 01:59:42.395783+00	4	\N	1	MERCEDES BENZ	PASILLO 3 20	43029.00	t	\N	SUPPLY SA
11	12909-QA-2035C	REPARO SECADOR DE AIRE VALVULA APU	REPARO VALVULA APU	QUINELATO	UND	10	136500.00	0.00	0.00	2025-10-02 01:59:42.400631+00	5	\N	1	MERCEDES BENZ	PASILLO 2 7	105000.00	t	\N	IMP. SCABENZ SRL
12	38125-CX-33810	REPARO SINFÍN DIRECCIÓN HIDRAULICA	REPARO SINFÍN	APC	UND	4	286000.00	0.00	0.00	2025-10-02 01:59:42.406013+00	6	\N	1	MERCEDES BENZ	PASILLO 1 12	220000.00	t	\N	TOYO-BENZ SRL
13	38126-CX-33811	REPARO SINFÍN DIRECCIÓN HIDRAULICA	REPARO SINFÍN	APC	UND	2	279500.00	0.00	0.00	2025-10-02 01:59:42.40915+00	6	\N	1	MERCEDES BENZ	PASILLO 1 12	215000.00	t	\N	TOYO-BENZ SRL
14	11276-SE-1584	PALIER 1113 (BRAS.) 38 EST. 16F	EJE PALIER	MSPAR	UND	2	587600.00	0.00	0.00	2025-10-02 01:59:42.414573+00	7	\N	1	MERCEDES BENZ	\N	452000.00	t	\N	TOYO-BENZ SRL
15	13666-MX-427	PLANETARIO DIFERENCIAL MB1313-2013	PLANETARIO DIFERENCIAL	MAXGEAR	UND	4	299000.00	0.00	0.00	2025-10-02 01:59:42.417687+00	7	\N	1	MERCEDES BENZ	PASILLO 1 8	230000.00	t	\N	TOYO-BENZ SRL
16	49-214810X100	FUSIBLE FICHA 10A	FUSIBLE 10A	Sin marca	UND	50	2000.00	0.00	0.00	2025-10-02 01:59:42.420164+00	2	\N	3	MERCEDES BENZ	PASILLO 3 8	1456.00	t	\N	ELECTRODIESEL
18	49-8255/43X10	FOCO H4 24V 75/70W P43T BASE ESTRELLA	FOCO 24V BASE ESTRELLA	Sin marca	UND	1	345355.00	0.00	0.00	2025-10-02 01:59:42.424526+00	2	\N	1	MERCEDES BENZ	PASILLO 1 2	265658.00	t	\N	ELECTRODIESEL
19	C3640300360	JUEGO. CASQUILLO BIELA	CASQUILLO BIELA	MAHLE	UND	1	302814.00	0.00	0.00	2025-10-02 01:59:42.426965+00	4	\N	1	MERCEDES BENZ	PASILLO 3 19	242251.00	t	\N	CONDOR SACI
20	C3844231310	MB/185 STD	FIBRA 185 STD	FRASLE	UND	2	307500.00	0.00	0.00	2025-10-02 01:59:42.42977+00	3	\N	1	MERCEDES BENZ	\N	246000.00	t	\N	CONDOR SACI
21	C3844231510	MB/185XX	FIBRA 185XX	FRASLE	UND	2	363750.00	0.00	0.00	2025-10-02 01:59:42.43195+00	3	\N	1	MERCEDES BENZ	\N	291000.00	t	\N	CONDOR SACI
22	C0004306260	JUEGO. REP. VALV. PEDAL	REP. VALVULA PEDAL	WABCO	UND	5	213750.00	0.00	0.00	2025-10-02 01:59:42.435197+00	8	\N	1	MERCEDES BENZ	PASILLO 1 10	267188.00	t	\N	CONDOR SACI
23	C0012955607	SERVO EMBRAGUE	SERVO DE EMBRAGUE	WABCO	UND	2	865512.00	0.00	0.00	2025-10-02 01:59:42.437129+00	8	\N	1	MERCEDES BENZ	\N	1081875.00	t	\N	CONDOR SACI
24	C3764233810	MB/183XXX FIBRA	FIBRA 183XXX	FRASLE	UND	2	253500.00	0.00	0.00	2025-10-02 01:59:42.439251+00	3	\N	1	MERCEDES BENZ	\N	316875.00	t	\N	CONDOR SACI
17	49-214815X100	FUSIBLE FICHA 15A	FUSIBLE 15A	Sin marca	UND	30	2000.00	0.00	0.00	2025-10-02 01:59:42.422523+00	2	\N	3	MERCEDES BENZ	PASILLO 1 1	1456.00	t	\N	ELECTRODIESEL
\.


--
-- Data for Name: inventario_detallefactura; Type: TABLE DATA; Schema: public; Owner: inventario_user
--

COPY public.inventario_detallefactura (id, cantidad, precio_unitario, subtotal, producto_id, factura_id) FROM stdin;
1	10	2000.00	20000.00	17	1
\.


--
-- Data for Name: inventario_ordencompra; Type: TABLE DATA; Schema: public; Owner: inventario_user
--

COPY public.inventario_ordencompra (id, numero_orden, fecha_orden, fecha_esperada, estado, total_estimado, observaciones, usuario_id, proveedor_id) FROM stdin;
\.


--
-- Data for Name: inventario_detalleordencompra; Type: TABLE DATA; Schema: public; Owner: inventario_user
--

COPY public.inventario_detalleordencompra (id, cantidad_solicitada, cantidad_recibida, precio_unitario, subtotal, producto_id, orden_compra_id) FROM stdin;
\.


--
-- Data for Name: inventario_recepcionmercaderia; Type: TABLE DATA; Schema: public; Owner: inventario_user
--

COPY public.inventario_recepcionmercaderia (id, numero_recepcion, fecha_recepcion, numero_remito, observaciones, orden_compra_id, proveedor_id, usuario_recepcion_id) FROM stdin;
\.


--
-- Data for Name: inventario_detallerecepcion; Type: TABLE DATA; Schema: public; Owner: inventario_user
--

COPY public.inventario_detallerecepcion (id, cantidad_recibida, precio_unitario, lote, fecha_vencimiento, producto_id, recepcion_id) FROM stdin;
\.


--
-- Data for Name: inventario_movimiento; Type: TABLE DATA; Schema: public; Owner: inventario_user
--

COPY public.inventario_movimiento (id, tipo, cantidad, fecha, descripcion, producto_id, usuario_id) FROM stdin;
1	salida	10	2025-10-02 02:28:18.008887+00	Venta (Factura #FAC-000001)	17	2
\.


--
-- Data for Name: inventario_productoproveedor; Type: TABLE DATA; Schema: public; Owner: inventario_user
--

COPY public.inventario_productoproveedor (id, precio_compra, es_principal, tiempo_entrega_dias, activo, fecha_creacion, producto_id, proveedor_id) FROM stdin;
\.


--
-- Name: auth_group_id_seq; Type: SEQUENCE SET; Schema: public; Owner: inventario_user
--

SELECT pg_catalog.setval('public.auth_group_id_seq', 1, false);


--
-- Name: auth_group_permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: inventario_user
--

SELECT pg_catalog.setval('public.auth_group_permissions_id_seq', 1, false);


--
-- Name: auth_permission_id_seq; Type: SEQUENCE SET; Schema: public; Owner: inventario_user
--

SELECT pg_catalog.setval('public.auth_permission_id_seq', 72, true);


--
-- Name: auth_user_groups_id_seq; Type: SEQUENCE SET; Schema: public; Owner: inventario_user
--

SELECT pg_catalog.setval('public.auth_user_groups_id_seq', 1, false);


--
-- Name: auth_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: inventario_user
--

SELECT pg_catalog.setval('public.auth_user_id_seq', 2, true);


--
-- Name: auth_user_user_permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: inventario_user
--

SELECT pg_catalog.setval('public.auth_user_user_permissions_id_seq', 1, false);


--
-- Name: django_admin_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: inventario_user
--

SELECT pg_catalog.setval('public.django_admin_log_id_seq', 1, false);


--
-- Name: django_content_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: inventario_user
--

SELECT pg_catalog.setval('public.django_content_type_id_seq', 18, true);


--
-- Name: django_migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: inventario_user
--

SELECT pg_catalog.setval('public.django_migrations_id_seq', 27, true);


--
-- Name: inventario_categoria_id_seq; Type: SEQUENCE SET; Schema: public; Owner: inventario_user
--

SELECT pg_catalog.setval('public.inventario_categoria_id_seq', 8, true);


--
-- Name: inventario_detallefactura_id_seq; Type: SEQUENCE SET; Schema: public; Owner: inventario_user
--

SELECT pg_catalog.setval('public.inventario_detallefactura_id_seq', 1, true);


--
-- Name: inventario_detalleordencompra_id_seq; Type: SEQUENCE SET; Schema: public; Owner: inventario_user
--

SELECT pg_catalog.setval('public.inventario_detalleordencompra_id_seq', 1, false);


--
-- Name: inventario_detallerecepcion_id_seq; Type: SEQUENCE SET; Schema: public; Owner: inventario_user
--

SELECT pg_catalog.setval('public.inventario_detallerecepcion_id_seq', 1, false);


--
-- Name: inventario_factura_id_seq; Type: SEQUENCE SET; Schema: public; Owner: inventario_user
--

SELECT pg_catalog.setval('public.inventario_factura_id_seq', 1, true);


--
-- Name: inventario_movimiento_id_seq; Type: SEQUENCE SET; Schema: public; Owner: inventario_user
--

SELECT pg_catalog.setval('public.inventario_movimiento_id_seq', 1, true);


--
-- Name: inventario_ordencompra_id_seq; Type: SEQUENCE SET; Schema: public; Owner: inventario_user
--

SELECT pg_catalog.setval('public.inventario_ordencompra_id_seq', 1, false);


--
-- Name: inventario_producto_id_seq; Type: SEQUENCE SET; Schema: public; Owner: inventario_user
--

SELECT pg_catalog.setval('public.inventario_producto_id_seq', 24, true);


--
-- Name: inventario_productoproveedor_id_seq; Type: SEQUENCE SET; Schema: public; Owner: inventario_user
--

SELECT pg_catalog.setval('public.inventario_productoproveedor_id_seq', 1, false);


--
-- Name: inventario_proveedor_id_seq; Type: SEQUENCE SET; Schema: public; Owner: inventario_user
--

SELECT pg_catalog.setval('public.inventario_proveedor_id_seq', 1, false);


--
-- Name: inventario_recepcionmercaderia_id_seq; Type: SEQUENCE SET; Schema: public; Owner: inventario_user
--

SELECT pg_catalog.setval('public.inventario_recepcionmercaderia_id_seq', 1, false);


--
-- Name: inventario_subcategoria_id_seq; Type: SEQUENCE SET; Schema: public; Owner: inventario_user
--

SELECT pg_catalog.setval('public.inventario_subcategoria_id_seq', 1, false);


--
-- PostgreSQL database dump complete
--

\unrestrict DhOk9wOxdm2YhNOtNcieob8iFEYCB2hFo5t1h5ftwV0gEwytIOsN4UWtstpvSaS

