--
-- PostgreSQL database dump
--

-- Dumped from database version 16.6
-- Dumped by pg_dump version 16.6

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
-- Data for Name: reagent; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.reagent (id, name, formula, hazard, weight, expiry) VALUES (1, 'Кальций хлориді', 'CaCl2', '3', 400, '2027-11-13');
INSERT INTO public.reagent (id, name, formula, hazard, weight, expiry) VALUES (2, 'Тұз қышқылы', 'HCl', '2', 350, '2027-06-10');
INSERT INTO public.reagent (id, name, formula, hazard, weight, expiry) VALUES (3, 'Глюкоза', 'C6H12O6', '4', 150, '2026-09-01');
INSERT INTO public.reagent (id, name, formula, hazard, weight, expiry) VALUES (4, 'Магний оксиді', 'MgO', '4', 300, '2028-05-15');
INSERT INTO public.reagent (id, name, formula, hazard, weight, expiry) VALUES (5, 'Ацетон', 'C3H6O', '3', 250, '2027-09-25');
INSERT INTO public.reagent (id, name, formula, hazard, weight, expiry) VALUES (6, 'Темір хлориді', 'FeCl3', '2', 160, '2028-02-17');
INSERT INTO public.reagent (id, name, formula, hazard, weight, expiry) VALUES (7, 'Фосфор қышқылы', 'H3PO4', '2', 350, '2028-01-20');
INSERT INTO public.reagent (id, name, formula, hazard, weight, expiry) VALUES (8, 'Сірке қышқылы', 'CH3COOH', '3', 200, '2027-08-12');
INSERT INTO public.reagent (id, name, formula, hazard, weight, expiry) VALUES (9, 'Калий гидроксиді', 'KOH', '2', 220, '2026-08-15');
INSERT INTO public.reagent (id, name, formula, hazard, weight, expiry) VALUES (10, 'Крахмал', '(C6H10O5)n', '4', 750, '2027-12-12');
INSERT INTO public.reagent (id, name, formula, hazard, weight, expiry) VALUES (11, 'Алюминий оксиді', 'Al2O3', '4', 450, '2028-05-25');
INSERT INTO public.reagent (id, name, formula, hazard, weight, expiry) VALUES (12, 'Кальций карбонаты', 'CaCO3', '4', 400, '2027-12-25');
INSERT INTO public.reagent (id, name, formula, hazard, weight, expiry) VALUES (13, 'Сахароза', 'C12H22O11', '4', 600, '2026-08-20');
INSERT INTO public.reagent (id, name, formula, hazard, weight, expiry) VALUES (14, 'Лимон қышқылы', 'C6H8O7', '4', 350, '2027-12-15');
INSERT INTO public.reagent (id, name, formula, hazard, weight, expiry) VALUES (15, 'Күкірт қышқылы', 'H2SO4', '2', 300, '2027-09-15');
INSERT INTO public.reagent (id, name, formula, hazard, weight, expiry) VALUES (16, 'Натрий карбонаты', 'Na2CO3', '3', 600, '2028-05-20');
INSERT INTO public.reagent (id, name, formula, hazard, weight, expiry) VALUES (17, 'Натрий сульфаты', 'Na2SO4', '4', 550, '2027-06-15');
INSERT INTO public.reagent (id, name, formula, hazard, weight, expiry) VALUES (18, 'Этанол', 'C2H5OH', '3', 500, '2028-04-30');
INSERT INTO public.reagent (id, name, formula, hazard, weight, expiry) VALUES (19, 'Натрий хлориді', 'NaCl', '4', 500, '2027-12-31');
INSERT INTO public.reagent (id, name, formula, hazard, weight, expiry) VALUES (20, 'Кремний диоксиді', 'SiO2', '4', 800, '2028-12-25');
INSERT INTO public.reagent (id, name, formula, hazard, weight, expiry) VALUES (21, 'Магний сульфаты', 'MgSO4', '4', 320, '2027-07-25');
INSERT INTO public.reagent (id, name, formula, hazard, weight, expiry) VALUES (22, 'Калий хлориді', 'KCl', '3', 450, '2028-03-15');
INSERT INTO public.reagent (id, name, formula, hazard, weight, expiry) VALUES (23, 'Мырыш сульфаты', 'ZnSO4', '3', 200, '2026-10-15');
INSERT INTO public.reagent (id, name, formula, hazard, weight, expiry) VALUES (24, 'Натрий бикарбонаты', 'NaHCO3', '4', 700, '2028-06-20');
INSERT INTO public.reagent (id, name, formula, hazard, weight, expiry) VALUES (25, 'Аммоний хлориді', 'NH4Cl', '3', 280, '2027-07-15');
INSERT INTO public.reagent (id, name, formula, hazard, weight, expiry) VALUES (26, 'Бор қышқылы', 'H3BO3', '3', 300, '2027-11-18');
INSERT INTO public.reagent (id, name, formula, hazard, weight, expiry) VALUES (27, 'Натрий гидроксиді', 'NaOH', '2', 250, '2027-08-20');
INSERT INTO public.reagent (id, name, formula, hazard, weight, expiry) VALUES (28, 'Мыс сульфаты', 'CuSO4', '2', 180, '2027-10-10');
INSERT INTO public.reagent (id, name, formula, hazard, weight, expiry) VALUES (29, 'Калий сульфаты', 'K2SO4', '4', 250, '2028-04-10');
INSERT INTO public.reagent (id, name, formula, hazard, weight, expiry) VALUES (30, 'Глицерин', 'C3H8O3', '4', 400, '2028-09-25');


--
-- Name: reagent_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.reagent_id_seq', 30, true);


--
-- PostgreSQL database dump complete
--

