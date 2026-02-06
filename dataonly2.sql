--
-- PostgreSQL database dump
--

-- Dumped from database version 17.4
-- Dumped by pg_dump version 17.4

-- Started on 2026-02-05 11:27:02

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
-- TOC entry 239 (class 1259 OID 92033)
-- Name: addon; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.addon (
    addonid integer NOT NULL,
    name character varying(50) NOT NULL,
    price numeric(10,2) NOT NULL
);


ALTER TABLE public.addon OWNER TO postgres;

--
-- TOC entry 238 (class 1259 OID 92032)
-- Name: addon_addonid_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.addon_addonid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.addon_addonid_seq OWNER TO postgres;

--
-- TOC entry 5088 (class 0 OID 0)
-- Dependencies: 238
-- Name: addon_addonid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.addon_addonid_seq OWNED BY public.addon.addonid;


--
-- TOC entry 228 (class 1259 OID 91773)
-- Name: booking; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.booking (
    bookingid integer NOT NULL,
    customerid integer NOT NULL,
    date date NOT NULL
);


ALTER TABLE public.booking OWNER TO postgres;

--
-- TOC entry 240 (class 1259 OID 92039)
-- Name: booking_addon; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.booking_addon (
    bookingid integer NOT NULL,
    addonid integer NOT NULL
);


ALTER TABLE public.booking_addon OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 91772)
-- Name: booking_bookingid_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.booking_bookingid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.booking_bookingid_seq OWNER TO postgres;

--
-- TOC entry 5090 (class 0 OID 0)
-- Dependencies: 227
-- Name: booking_bookingid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.booking_bookingid_seq OWNED BY public.booking.bookingid;


--
-- TOC entry 241 (class 1259 OID 93599)
-- Name: booking_flight; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.booking_flight (
    bookingid integer NOT NULL,
    flightid integer NOT NULL
);


ALTER TABLE public.booking_flight OWNER TO postgres;

--
-- TOC entry 242 (class 1259 OID 93614)
-- Name: booking_hotel; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.booking_hotel (
    bookingid integer NOT NULL,
    hotelid integer NOT NULL
);


ALTER TABLE public.booking_hotel OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 91740)
-- Name: customer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.customer (
    customerid integer NOT NULL,
    name character varying(50) NOT NULL,
    email character varying(50) NOT NULL,
    phone character varying(20)
);


ALTER TABLE public.customer OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 91756)
-- Name: flight; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.flight (
    flightid integer NOT NULL,
    flightnumber character varying(10) NOT NULL,
    departure character varying(50) NOT NULL,
    arrival character varying(50) NOT NULL,
    destinationid integer
);


ALTER TABLE public.flight OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 91765)
-- Name: hotel; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.hotel (
    hotelid integer NOT NULL,
    name character varying(50) NOT NULL,
    city character varying(50) NOT NULL,
    rating integer,
    destinationid integer,
    CONSTRAINT hotel_rating_check CHECK (((rating >= 1) AND (rating <= 5)))
);


ALTER TABLE public.hotel OWNER TO postgres;

--
-- TOC entry 245 (class 1259 OID 93658)
-- Name: bookingdetails; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.bookingdetails AS
 SELECT b.bookingid,
    c.name AS customer,
    b.date,
    f.flightnumber,
    h.name AS hotel
   FROM (((((public.booking b
     JOIN public.customer c ON ((b.customerid = c.customerid)))
     JOIN public.booking_flight bf ON ((b.bookingid = bf.bookingid)))
     JOIN public.flight f ON ((bf.flightid = f.flightid)))
     JOIN public.booking_hotel bh ON ((b.bookingid = bh.bookingid)))
     JOIN public.hotel h ON ((bh.hotelid = h.hotelid)));


ALTER VIEW public.bookingdetails OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 91749)
-- Name: campaign; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.campaign (
    campaignid integer NOT NULL,
    name character varying(50) NOT NULL,
    startdate date NOT NULL,
    enddate date NOT NULL
);


ALTER TABLE public.campaign OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 91748)
-- Name: campaign_campaignid_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.campaign_campaignid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.campaign_campaignid_seq OWNER TO postgres;

--
-- TOC entry 5096 (class 0 OID 0)
-- Dependencies: 221
-- Name: campaign_campaignid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.campaign_campaignid_seq OWNED BY public.campaign.campaignid;


--
-- TOC entry 219 (class 1259 OID 91739)
-- Name: customer_customerid_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.customer_customerid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.customer_customerid_seq OWNER TO postgres;

--
-- TOC entry 5098 (class 0 OID 0)
-- Dependencies: 219
-- Name: customer_customerid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.customer_customerid_seq OWNED BY public.customer.customerid;


--
-- TOC entry 229 (class 1259 OID 91794)
-- Name: customercampaign; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.customercampaign (
    customerid integer NOT NULL,
    campaignid integer NOT NULL
);


ALTER TABLE public.customercampaign OWNER TO postgres;

--
-- TOC entry 244 (class 1259 OID 93635)
-- Name: destination; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.destination (
    destinationid integer NOT NULL,
    name character varying(50) NOT NULL,
    country character varying(50) NOT NULL,
    type character varying(20),
    CONSTRAINT destination_type_check CHECK (((type)::text = ANY ((ARRAY['city'::character varying, 'beach'::character varying, 'mountain'::character varying])::text[])))
);


ALTER TABLE public.destination OWNER TO postgres;

--
-- TOC entry 243 (class 1259 OID 93634)
-- Name: destination_destinationid_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.destination_destinationid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.destination_destinationid_seq OWNER TO postgres;

--
-- TOC entry 5101 (class 0 OID 0)
-- Dependencies: 243
-- Name: destination_destinationid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.destination_destinationid_seq OWNED BY public.destination.destinationid;


--
-- TOC entry 231 (class 1259 OID 91969)
-- Name: feedback; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.feedback (
    feedbackid integer NOT NULL,
    bookingid integer NOT NULL,
    customerid integer NOT NULL,
    rating integer,
    comment text,
    feedback_date date DEFAULT CURRENT_DATE,
    CONSTRAINT feedback_rating_check CHECK (((rating >= 1) AND (rating <= 5)))
);


ALTER TABLE public.feedback OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 91968)
-- Name: feedback_feedbackid_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.feedback_feedbackid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.feedback_feedbackid_seq OWNER TO postgres;

--
-- TOC entry 5102 (class 0 OID 0)
-- Dependencies: 230
-- Name: feedback_feedbackid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.feedback_feedbackid_seq OWNED BY public.feedback.feedbackid;


--
-- TOC entry 223 (class 1259 OID 91755)
-- Name: flight_flightid_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.flight_flightid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.flight_flightid_seq OWNER TO postgres;

--
-- TOC entry 5103 (class 0 OID 0)
-- Dependencies: 223
-- Name: flight_flightid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.flight_flightid_seq OWNED BY public.flight.flightid;


--
-- TOC entry 225 (class 1259 OID 91764)
-- Name: hotel_hotelid_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.hotel_hotelid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.hotel_hotelid_seq OWNER TO postgres;

--
-- TOC entry 5104 (class 0 OID 0)
-- Dependencies: 225
-- Name: hotel_hotelid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.hotel_hotelid_seq OWNED BY public.hotel.hotelid;


--
-- TOC entry 237 (class 1259 OID 92018)
-- Name: loyalty; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.loyalty (
    loyaltyid integer NOT NULL,
    customerid integer NOT NULL,
    points integer DEFAULT 0 NOT NULL,
    tier character varying(20) NOT NULL
);


ALTER TABLE public.loyalty OWNER TO postgres;

--
-- TOC entry 236 (class 1259 OID 92017)
-- Name: loyalty_loyaltyid_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.loyalty_loyaltyid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.loyalty_loyaltyid_seq OWNER TO postgres;

--
-- TOC entry 5105 (class 0 OID 0)
-- Dependencies: 236
-- Name: loyalty_loyaltyid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.loyalty_loyaltyid_seq OWNED BY public.loyalty.loyaltyid;


--
-- TOC entry 233 (class 1259 OID 91990)
-- Name: payment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payment (
    paymentid integer NOT NULL,
    bookingid integer NOT NULL,
    amount numeric(10,2) NOT NULL,
    payment_method character varying(30) NOT NULL,
    payment_date date NOT NULL,
    status character varying(20) NOT NULL
);


ALTER TABLE public.payment OWNER TO postgres;

--
-- TOC entry 232 (class 1259 OID 91989)
-- Name: payment_paymentid_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.payment_paymentid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.payment_paymentid_seq OWNER TO postgres;

--
-- TOC entry 5106 (class 0 OID 0)
-- Dependencies: 232
-- Name: payment_paymentid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.payment_paymentid_seq OWNED BY public.payment.paymentid;


--
-- TOC entry 235 (class 1259 OID 92004)
-- Name: refund; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.refund (
    refundid integer NOT NULL,
    paymentid integer NOT NULL,
    refund_amount numeric(10,2) NOT NULL,
    refund_date date NOT NULL,
    reason character varying(100)
);


ALTER TABLE public.refund OWNER TO postgres;

--
-- TOC entry 234 (class 1259 OID 92003)
-- Name: refund_refundid_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.refund_refundid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.refund_refundid_seq OWNER TO postgres;

--
-- TOC entry 5107 (class 0 OID 0)
-- Dependencies: 234
-- Name: refund_refundid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.refund_refundid_seq OWNED BY public.refund.refundid;


--
-- TOC entry 4825 (class 2604 OID 92036)
-- Name: addon addonid; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.addon ALTER COLUMN addonid SET DEFAULT nextval('public.addon_addonid_seq'::regclass);


--
-- TOC entry 4818 (class 2604 OID 91776)
-- Name: booking bookingid; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.booking ALTER COLUMN bookingid SET DEFAULT nextval('public.booking_bookingid_seq'::regclass);


--
-- TOC entry 4815 (class 2604 OID 91752)
-- Name: campaign campaignid; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.campaign ALTER COLUMN campaignid SET DEFAULT nextval('public.campaign_campaignid_seq'::regclass);


--
-- TOC entry 4814 (class 2604 OID 91743)
-- Name: customer customerid; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer ALTER COLUMN customerid SET DEFAULT nextval('public.customer_customerid_seq'::regclass);


--
-- TOC entry 4826 (class 2604 OID 93638)
-- Name: destination destinationid; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.destination ALTER COLUMN destinationid SET DEFAULT nextval('public.destination_destinationid_seq'::regclass);


--
-- TOC entry 4819 (class 2604 OID 91972)
-- Name: feedback feedbackid; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.feedback ALTER COLUMN feedbackid SET DEFAULT nextval('public.feedback_feedbackid_seq'::regclass);


--
-- TOC entry 4816 (class 2604 OID 91759)
-- Name: flight flightid; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.flight ALTER COLUMN flightid SET DEFAULT nextval('public.flight_flightid_seq'::regclass);


--
-- TOC entry 4817 (class 2604 OID 91768)
-- Name: hotel hotelid; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.hotel ALTER COLUMN hotelid SET DEFAULT nextval('public.hotel_hotelid_seq'::regclass);


--
-- TOC entry 4823 (class 2604 OID 92021)
-- Name: loyalty loyaltyid; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.loyalty ALTER COLUMN loyaltyid SET DEFAULT nextval('public.loyalty_loyaltyid_seq'::regclass);


--
-- TOC entry 4821 (class 2604 OID 91993)
-- Name: payment paymentid; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment ALTER COLUMN paymentid SET DEFAULT nextval('public.payment_paymentid_seq'::regclass);


--
-- TOC entry 4822 (class 2604 OID 92007)
-- Name: refund refundid; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.refund ALTER COLUMN refundid SET DEFAULT nextval('public.refund_refundid_seq'::regclass);


--
-- TOC entry 5077 (class 0 OID 92033)
-- Dependencies: 239
-- Data for Name: addon; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.addon (addonid, name, price) FROM stdin;
1	Extra Baggage	30.00
2	In-flight Meal	15.00
3	Airport Taxi	40.00
4	Private Transfer	80.00
5	Breakfast	20.00
6	Guided Tour	60.00
7	Adventure Activity	120.00
8	Child Seat Taxi	10.00
9	Wheelchair Assistance	0.00
10	Priority Boarding	25.00
\.


--
-- TOC entry 5066 (class 0 OID 91773)
-- Dependencies: 228
-- Data for Name: booking; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.booking (bookingid, customerid, date) FROM stdin;
1	1	2026-07-10
2	2	2026-07-11
3	3	2026-07-12
4	4	2026-07-13
5	5	2026-07-14
6	6	2026-07-15
7	7	2026-07-16
8	8	2026-07-17
9	9	2026-07-18
10	10	2026-07-19
11	11	2026-07-20
12	12	2026-07-21
13	13	2026-07-22
14	14	2026-07-23
15	15	2026-07-24
16	16	2026-07-25
17	17	2026-07-26
18	18	2026-07-27
19	19	2026-07-28
20	20	2026-07-29
31	21	2026-08-01
32	22	2026-08-02
33	23	2026-08-03
34	24	2026-08-04
35	25	2026-08-05
36	26	2026-08-06
37	27	2026-08-07
38	28	2026-08-08
39	29	2026-08-09
40	30	2026-08-10
\.


--
-- TOC entry 5078 (class 0 OID 92039)
-- Dependencies: 240
-- Data for Name: booking_addon; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.booking_addon (bookingid, addonid) FROM stdin;
1	1
2	2
3	3
4	4
5	5
6	6
7	7
8	8
9	9
10	10
\.


--
-- TOC entry 5079 (class 0 OID 93599)
-- Dependencies: 241
-- Data for Name: booking_flight; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.booking_flight (bookingid, flightid) FROM stdin;
1	1
2	2
3	3
4	4
5	5
6	6
7	7
8	8
9	9
10	10
11	11
12	12
13	13
14	14
15	15
16	16
17	17
18	18
19	19
20	20
31	1
32	2
33	3
34	4
35	5
36	6
37	7
38	8
39	9
40	10
\.


--
-- TOC entry 5080 (class 0 OID 93614)
-- Dependencies: 242
-- Data for Name: booking_hotel; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.booking_hotel (bookingid, hotelid) FROM stdin;
1	1
2	2
3	3
4	4
5	5
6	6
7	7
8	8
9	9
10	10
11	11
12	12
13	13
14	14
15	15
16	16
17	17
18	18
19	19
20	20
31	1
32	2
33	3
34	4
35	5
36	6
37	7
38	8
39	9
40	10
\.


--
-- TOC entry 5060 (class 0 OID 91749)
-- Dependencies: 222
-- Data for Name: campaign; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.campaign (campaignid, name, startdate, enddate) FROM stdin;
1	Summer Promo	2026-06-01	2026-08-31
2	Winter Sale	2026-12-01	2026-12-31
3	Spring Offer	2026-03-01	2026-05-31
4	Autumn Discount	2026-09-01	2026-11-30
5	City Breaks	2026-01-01	2026-12-31
6	Beach Holidays	2026-05-01	2026-09-30
7	Mountain Adventure	2026-06-01	2026-10-31
8	Luxury Travel	2026-01-01	2026-12-31
9	Family Fun	2026-04-01	2026-08-31
10	Romantic Getaway	2026-02-01	2026-12-31
11	Winter Escape	2026-01-01	2026-02-15
12	Spring Break Special	2026-03-01	2026-04-10
13	Summer Sun Deals	2026-06-01	2026-08-31
14	Autumn Adventure	2026-09-01	2026-10-15
15	Christmas Market Tours	2026-12-01	2026-12-24
16	New Year Getaway	2026-12-26	2027-01-05
17	City Break Promo	2026-05-01	2026-05-31
18	Luxury Travel Week	2026-07-10	2026-07-20
19	Family Holiday Deals	2026-04-01	2026-04-30
20	Last Minute Offers	2026-08-01	2026-08-15
21	Adventure Seekers	2026-02-20	2026-03-20
22	Romantic Escapes	2026-02-01	2026-02-28
23	Eco Travel Promo	2026-06-05	2026-06-25
24	Business Travel Deals	2026-01-10	2026-02-10
25	Student Travel Discount	2026-05-10	2026-06-10
26	Island Hopping Offer	2026-07-01	2026-07-31
27	Mountain Retreats	2026-09-10	2026-10-10
28	Wellness & Spa Tours	2026-11-01	2026-11-20
29	Cultural Discovery	2026-03-15	2026-04-15
30	Exclusive VIP Trips	2026-08-20	2026-09-10
\.


--
-- TOC entry 5058 (class 0 OID 91740)
-- Dependencies: 220
-- Data for Name: customer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.customer (customerid, name, email, phone) FROM stdin;
1	Amir	amir1@email.com	600000001
2	Sara	sara2@email.com	600000002
3	John	john3@email.com	600000003
4	Alice	alice4@email.com	600000004
5	Bob	bob5@email.com	600000005
6	Eva	eva6@email.com	600000006
7	Liam	liam7@email.com	600000007
8	Mia	mia8@email.com	600000008
9	Noah	noah9@email.com	600000009
10	Emma	emma10@email.com	600000010
11	Oliver	oliver11@email.com	600000011
12	Sophia	sophia12@email.com	600000012
13	Lucas	lucas13@email.com	600000013
14	Amelia	amelia14@email.com	600000014
15	Ethan	ethan15@email.com	600000015
16	Isabella	isabella16@email.com	600000016
17	Mason	mason17@email.com	600000017
18	Lily	lily18@email.com	600000018
19	Logan	logan19@email.com	600000019
20	Chloe	chloe20@email.com	600000020
21	Test Worker	worker@test.com	600001111
22	Adam	adam21@email.com	600000021
23	Nina	nina22@email.com	600000022
24	Leo	leo23@email.com	600000023
25	Yara	yara24@email.com	600000024
26	Sam	sam25@email.com	600000025
27	Lina	lina26@email.com	600000026
28	Omar	omar27@email.com	600000027
29	Maya	maya28@email.com	600000028
30	Ryan	ryan29@email.com	600000029
\.


--
-- TOC entry 5067 (class 0 OID 91794)
-- Dependencies: 229
-- Data for Name: customercampaign; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.customercampaign (customerid, campaignid) FROM stdin;
1	1
2	2
3	3
4	4
5	5
6	6
7	7
8	8
9	9
10	10
11	1
12	2
13	3
14	4
15	5
16	6
17	7
18	8
19	9
20	10
\.


--
-- TOC entry 5082 (class 0 OID 93635)
-- Dependencies: 244
-- Data for Name: destination; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.destination (destinationid, name, country, type) FROM stdin;
1	Paris	France	city
2	London	UK	city
3	Rome	Italy	city
4	Berlin	Germany	city
5	Madrid	Spain	city
6	Nice	France	beach
7	Zurich	Switzerland	mountain
9	Paris	France	city
10	London	UK	city
11	Rome	Italy	city
12	Berlin	Germany	city
13	Madrid	Spain	city
14	Barcelona	Spain	city
15	Vienna	Austria	city
16	Amsterdam	Netherlands	city
17	Prague	Czech Republic	city
18	Lisbon	Portugal	city
\.


--
-- TOC entry 5069 (class 0 OID 91969)
-- Dependencies: 231
-- Data for Name: feedback; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.feedback (feedbackid, bookingid, customerid, rating, comment, feedback_date) FROM stdin;
1	1	1	5	Amazing trip	2026-01-16
2	2	2	4	Very good experience	2026-01-16
3	3	3	3	Average service	2026-01-16
4	4	4	5	Perfect holiday	2026-01-16
5	5	5	2	Hotel could be better	2026-01-16
6	6	6	4	Good value	2026-01-16
7	7	7	5	Loved everything	2026-01-16
8	8	8	3	Flight was delayed	2026-01-16
9	9	9	4	Nice destination	2026-01-16
10	10	10	5	Excellent service	2026-01-16
11	11	11	4	Comfortable stay	2026-01-16
12	12	12	3	Okay experience	2026-01-16
13	13	13	5	Fantastic	2026-01-16
14	14	14	4	Very nice	2026-01-16
15	15	15	2	Not satisfied	2026-01-16
16	16	16	5	Best trip ever	2026-01-16
17	17	17	4	Good service	2026-01-16
18	18	18	3	Average	2026-01-16
19	19	19	5	Perfect	2026-01-16
20	20	20	4	Happy with booking	2026-01-16
61	1	1	4	Good experience	2026-01-16
62	2	2	5	Excellent service	2026-01-16
63	3	3	3	Average trip	2026-01-16
64	4	4	4	Nice hotel	2026-01-16
65	5	5	2	Could be better	2026-01-16
66	6	6	5	Perfect holiday	2026-01-16
67	7	7	4	Very satisfied	2026-01-16
68	8	8	3	Okay service	2026-01-16
69	9	9	5	Loved everything	2026-01-16
70	10	10	4	Good value for money	2026-01-16
\.


--
-- TOC entry 5062 (class 0 OID 91756)
-- Dependencies: 224
-- Data for Name: flight; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.flight (flightid, flightnumber, departure, arrival, destinationid) FROM stdin;
24	FR124	Lisbon	Paris	1
16	FR116	Madrid	Paris	1
10	FR110	Berlin	Paris	1
6	FR106	Rome	Paris	1
1	FR101	London	Paris	1
22	FR122	Amsterdam	London	2
14	FR114	Madrid	London	2
8	FR108	Berlin	London	2
4	FR104	Rome	London	2
2	FR102	Paris	London	2
26	FR126	Vienna	Rome	3
18	FR118	Madrid	Rome	3
12	FR112	Berlin	Rome	3
5	FR105	Paris	Rome	3
3	FR103	London	Rome	3
28	FR128	Prague	Berlin	4
20	FR120	Madrid	Berlin	4
11	FR111	Rome	Berlin	4
9	FR109	Paris	Berlin	4
7	FR107	London	Berlin	4
30	FR130	Barcelona	Madrid	5
19	FR119	Berlin	Madrid	5
17	FR117	Rome	Madrid	5
15	FR115	Paris	Madrid	5
13	FR113	London	Madrid	5
29	FR129	Madrid	Barcelona	14
25	FR125	Rome	Vienna	15
21	FR121	London	Amsterdam	16
27	FR127	Berlin	Prague	17
23	FR123	Paris	Lisbon	18
\.


--
-- TOC entry 5064 (class 0 OID 91765)
-- Dependencies: 226
-- Data for Name: hotel; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.hotel (hotelid, name, city, rating, destinationid) FROM stdin;
22	Ocean View Hotel	Nice	5	\N
23	Mountain Lodge	Zurich	4	\N
24	City Central Hotel	Vienna	3	\N
25	Sunset Resort	Malaga	5	\N
26	Skyline Hotel	New York	4	\N
27	River Side Inn	Budapest	3	\N
28	Desert Rose Hotel	Dubai	5	\N
29	Nordic Stay	Oslo	4	\N
30	Old Town Hotel	Prague	3	\N
31	Seaside Escape	Split	5	\N
1	Grand Hotel	Paris	5	1
2	City Inn	Paris	4	1
11	Hotel Central	Paris	3	1
16	Paris Chic	Paris	5	1
3	Royal Palace	London	5	2
4	Comfort Stay	London	3	2
12	Hotel Metro	London	4	2
17	London Bridge Hotel	London	4	2
5	Sunrise Resort	Rome	4	3
6	City Lodge	Rome	3	3
13	Roma Palace	Rome	5	3
18	Rome Relax	Rome	3	3
7	Berlin Tower	Berlin	5	4
8	Budget Inn	Berlin	2	4
14	Berlin Park	Berlin	3	4
19	Berlin Central	Berlin	4	4
9	Madrid Suites	Madrid	4	5
10	Plaza Hotel	Madrid	5	5
15	Madrid Comfort	Madrid	4	5
20	Madrid Elite	Madrid	5	5
\.


--
-- TOC entry 5075 (class 0 OID 92018)
-- Dependencies: 237
-- Data for Name: loyalty; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.loyalty (loyaltyid, customerid, points, tier) FROM stdin;
2	2	250	Silver
3	3	350	Silver
4	4	450	Silver
5	5	550	Silver
6	6	650	Silver
7	7	750	Silver
8	8	850	Silver
9	9	950	Silver
10	10	1050	Silver
11	11	1150	Gold
12	12	1250	Gold
13	13	1350	Gold
14	14	1450	Gold
15	15	1550	Gold
16	16	1650	Gold
17	17	1750	Gold
18	18	1850	Gold
19	19	1950	Gold
20	20	2050	Gold
21	21	2150	Platinum
22	22	2250	Platinum
23	23	2350	Platinum
24	24	2450	Platinum
25	25	2550	Platinum
26	26	2650	Platinum
27	27	2750	Platinum
28	28	2850	Platinum
29	29	2950	Platinum
30	30	3050	Platinum
1	1	250	Silver
\.


--
-- TOC entry 5071 (class 0 OID 91990)
-- Dependencies: 233
-- Data for Name: payment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payment (paymentid, bookingid, amount, payment_method, payment_date, status) FROM stdin;
2	2	520.00	Loyalty Points	2026-08-01	PAID
3	3	530.00	Credit Card	2026-08-01	PAID
4	4	540.00	Bank Transfer	2026-08-01	PAID
5	5	550.00	Loyalty Points	2026-08-01	PAID
6	6	560.00	Credit Card	2026-08-01	PAID
7	7	570.00	Bank Transfer	2026-08-01	PAID
8	8	580.00	Loyalty Points	2026-08-01	PAID
9	9	590.00	Credit Card	2026-08-01	PAID
10	10	600.00	Bank Transfer	2026-08-01	PAID
11	11	610.00	Loyalty Points	2026-08-01	PAID
12	12	620.00	Credit Card	2026-08-01	PAID
13	13	630.00	Bank Transfer	2026-08-01	PAID
14	14	640.00	Loyalty Points	2026-08-01	PAID
15	15	650.00	Credit Card	2026-08-01	PAID
16	16	660.00	Bank Transfer	2026-08-01	PAID
17	17	670.00	Loyalty Points	2026-08-01	PAID
18	18	680.00	Credit Card	2026-08-01	PAID
19	19	690.00	Bank Transfer	2026-08-01	PAID
20	20	700.00	Loyalty Points	2026-08-01	PAID
21	31	810.00	Credit Card	2026-08-10	PAID
22	32	820.00	Credit Card	2026-08-10	PAID
23	33	830.00	Credit Card	2026-08-10	PAID
24	34	840.00	Credit Card	2026-08-10	PAID
25	35	850.00	Credit Card	2026-08-10	PAID
26	36	860.00	Credit Card	2026-08-10	PAID
27	37	870.00	Credit Card	2026-08-10	PAID
28	38	880.00	Credit Card	2026-08-10	PAID
29	39	890.00	Credit Card	2026-08-10	PAID
30	40	900.00	Credit Card	2026-08-10	PAID
37	1	900.00	Credit Card	2026-01-29	PAID
\.


--
-- TOC entry 5073 (class 0 OID 92004)
-- Dependencies: 235
-- Data for Name: refund; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.refund (refundid, paymentid, refund_amount, refund_date, reason) FROM stdin;
1	2	200.00	2026-08-05	Booking cancelled
2	5	150.00	2026-08-06	Flight cancelled
3	9	300.00	2026-08-07	Customer complaint
4	12	250.00	2026-08-08	Hotel issue
5	18	400.00	2026-08-09	Medical reason
\.


--
-- TOC entry 5108 (class 0 OID 0)
-- Dependencies: 238
-- Name: addon_addonid_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.addon_addonid_seq', 10, true);


--
-- TOC entry 5109 (class 0 OID 0)
-- Dependencies: 227
-- Name: booking_bookingid_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.booking_bookingid_seq', 40, true);


--
-- TOC entry 5110 (class 0 OID 0)
-- Dependencies: 221
-- Name: campaign_campaignid_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.campaign_campaignid_seq', 30, true);


--
-- TOC entry 5111 (class 0 OID 0)
-- Dependencies: 219
-- Name: customer_customerid_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.customer_customerid_seq', 31, true);


--
-- TOC entry 5112 (class 0 OID 0)
-- Dependencies: 243
-- Name: destination_destinationid_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.destination_destinationid_seq', 18, true);


--
-- TOC entry 5113 (class 0 OID 0)
-- Dependencies: 230
-- Name: feedback_feedbackid_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.feedback_feedbackid_seq', 70, true);


--
-- TOC entry 5114 (class 0 OID 0)
-- Dependencies: 223
-- Name: flight_flightid_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.flight_flightid_seq', 30, true);


--
-- TOC entry 5115 (class 0 OID 0)
-- Dependencies: 225
-- Name: hotel_hotelid_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.hotel_hotelid_seq', 31, true);


--
-- TOC entry 5116 (class 0 OID 0)
-- Dependencies: 236
-- Name: loyalty_loyaltyid_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.loyalty_loyaltyid_seq', 30, true);


--
-- TOC entry 5117 (class 0 OID 0)
-- Dependencies: 232
-- Name: payment_paymentid_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.payment_paymentid_seq', 37, true);


--
-- TOC entry 5118 (class 0 OID 0)
-- Dependencies: 234
-- Name: refund_refundid_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.refund_refundid_seq', 5, true);


--
-- TOC entry 4861 (class 2606 OID 92038)
-- Name: addon addon_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.addon
    ADD CONSTRAINT addon_pkey PRIMARY KEY (addonid);


--
-- TOC entry 4863 (class 2606 OID 92043)
-- Name: booking_addon booking_addon_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.booking_addon
    ADD CONSTRAINT booking_addon_pkey PRIMARY KEY (bookingid, addonid);


--
-- TOC entry 4865 (class 2606 OID 93603)
-- Name: booking_flight booking_flight_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.booking_flight
    ADD CONSTRAINT booking_flight_pkey PRIMARY KEY (bookingid, flightid);


--
-- TOC entry 4867 (class 2606 OID 93618)
-- Name: booking_hotel booking_hotel_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.booking_hotel
    ADD CONSTRAINT booking_hotel_pkey PRIMARY KEY (bookingid, hotelid);


--
-- TOC entry 4843 (class 2606 OID 91778)
-- Name: booking booking_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.booking
    ADD CONSTRAINT booking_pkey PRIMARY KEY (bookingid);


--
-- TOC entry 4835 (class 2606 OID 91754)
-- Name: campaign campaign_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.campaign
    ADD CONSTRAINT campaign_pkey PRIMARY KEY (campaignid);


--
-- TOC entry 4831 (class 2606 OID 91747)
-- Name: customer customer_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer
    ADD CONSTRAINT customer_email_key UNIQUE (email);


--
-- TOC entry 4833 (class 2606 OID 91745)
-- Name: customer customer_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer
    ADD CONSTRAINT customer_pkey PRIMARY KEY (customerid);


--
-- TOC entry 4845 (class 2606 OID 91798)
-- Name: customercampaign customercampaign_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customercampaign
    ADD CONSTRAINT customercampaign_pkey PRIMARY KEY (customerid, campaignid);


--
-- TOC entry 4869 (class 2606 OID 93641)
-- Name: destination destination_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.destination
    ADD CONSTRAINT destination_pkey PRIMARY KEY (destinationid);


--
-- TOC entry 4847 (class 2606 OID 91978)
-- Name: feedback feedback_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.feedback
    ADD CONSTRAINT feedback_pkey PRIMARY KEY (feedbackid);


--
-- TOC entry 4837 (class 2606 OID 91763)
-- Name: flight flight_flightnumber_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.flight
    ADD CONSTRAINT flight_flightnumber_key UNIQUE (flightnumber);


--
-- TOC entry 4839 (class 2606 OID 91761)
-- Name: flight flight_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.flight
    ADD CONSTRAINT flight_pkey PRIMARY KEY (flightid);


--
-- TOC entry 4841 (class 2606 OID 91771)
-- Name: hotel hotel_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.hotel
    ADD CONSTRAINT hotel_pkey PRIMARY KEY (hotelid);


--
-- TOC entry 4857 (class 2606 OID 92026)
-- Name: loyalty loyalty_customerid_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.loyalty
    ADD CONSTRAINT loyalty_customerid_key UNIQUE (customerid);


--
-- TOC entry 4859 (class 2606 OID 92024)
-- Name: loyalty loyalty_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.loyalty
    ADD CONSTRAINT loyalty_pkey PRIMARY KEY (loyaltyid);


--
-- TOC entry 4849 (class 2606 OID 91997)
-- Name: payment payment_bookingid_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment
    ADD CONSTRAINT payment_bookingid_key UNIQUE (bookingid);


--
-- TOC entry 4851 (class 2606 OID 91995)
-- Name: payment payment_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment
    ADD CONSTRAINT payment_pkey PRIMARY KEY (paymentid);


--
-- TOC entry 4853 (class 2606 OID 92011)
-- Name: refund refund_paymentid_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.refund
    ADD CONSTRAINT refund_paymentid_key UNIQUE (paymentid);


--
-- TOC entry 4855 (class 2606 OID 92009)
-- Name: refund refund_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.refund
    ADD CONSTRAINT refund_pkey PRIMARY KEY (refundid);


--
-- TOC entry 4883 (class 2606 OID 92049)
-- Name: booking_addon booking_addon_addonid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.booking_addon
    ADD CONSTRAINT booking_addon_addonid_fkey FOREIGN KEY (addonid) REFERENCES public.addon(addonid);


--
-- TOC entry 4884 (class 2606 OID 92044)
-- Name: booking_addon booking_addon_bookingid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.booking_addon
    ADD CONSTRAINT booking_addon_bookingid_fkey FOREIGN KEY (bookingid) REFERENCES public.booking(bookingid);


--
-- TOC entry 4872 (class 2606 OID 91779)
-- Name: booking booking_customerid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.booking
    ADD CONSTRAINT booking_customerid_fkey FOREIGN KEY (customerid) REFERENCES public.customer(customerid);


--
-- TOC entry 4885 (class 2606 OID 93604)
-- Name: booking_flight booking_flight_bookingid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.booking_flight
    ADD CONSTRAINT booking_flight_bookingid_fkey FOREIGN KEY (bookingid) REFERENCES public.booking(bookingid);


--
-- TOC entry 4886 (class 2606 OID 93609)
-- Name: booking_flight booking_flight_flightid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.booking_flight
    ADD CONSTRAINT booking_flight_flightid_fkey FOREIGN KEY (flightid) REFERENCES public.flight(flightid);


--
-- TOC entry 4887 (class 2606 OID 93619)
-- Name: booking_hotel booking_hotel_bookingid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.booking_hotel
    ADD CONSTRAINT booking_hotel_bookingid_fkey FOREIGN KEY (bookingid) REFERENCES public.booking(bookingid);


--
-- TOC entry 4888 (class 2606 OID 93624)
-- Name: booking_hotel booking_hotel_hotelid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.booking_hotel
    ADD CONSTRAINT booking_hotel_hotelid_fkey FOREIGN KEY (hotelid) REFERENCES public.hotel(hotelid);


--
-- TOC entry 4874 (class 2606 OID 91804)
-- Name: customercampaign customercampaign_campaignid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customercampaign
    ADD CONSTRAINT customercampaign_campaignid_fkey FOREIGN KEY (campaignid) REFERENCES public.campaign(campaignid);


--
-- TOC entry 4875 (class 2606 OID 91799)
-- Name: customercampaign customercampaign_customerid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customercampaign
    ADD CONSTRAINT customercampaign_customerid_fkey FOREIGN KEY (customerid) REFERENCES public.customer(customerid);


--
-- TOC entry 4873 (class 2606 OID 91901)
-- Name: booking fk_booking_customer; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.booking
    ADD CONSTRAINT fk_booking_customer FOREIGN KEY (customerid) REFERENCES public.customer(customerid);


--
-- TOC entry 4876 (class 2606 OID 91921)
-- Name: customercampaign fk_cc_campaign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customercampaign
    ADD CONSTRAINT fk_cc_campaign FOREIGN KEY (campaignid) REFERENCES public.campaign(campaignid);


--
-- TOC entry 4877 (class 2606 OID 91916)
-- Name: customercampaign fk_cc_customer; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customercampaign
    ADD CONSTRAINT fk_cc_customer FOREIGN KEY (customerid) REFERENCES public.customer(customerid);


--
-- TOC entry 4878 (class 2606 OID 91979)
-- Name: feedback fk_feedback_booking; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.feedback
    ADD CONSTRAINT fk_feedback_booking FOREIGN KEY (bookingid) REFERENCES public.booking(bookingid);


--
-- TOC entry 4879 (class 2606 OID 91984)
-- Name: feedback fk_feedback_customer; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.feedback
    ADD CONSTRAINT fk_feedback_customer FOREIGN KEY (customerid) REFERENCES public.customer(customerid);


--
-- TOC entry 4870 (class 2606 OID 93642)
-- Name: flight fk_flight_destination; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.flight
    ADD CONSTRAINT fk_flight_destination FOREIGN KEY (destinationid) REFERENCES public.destination(destinationid);


--
-- TOC entry 4871 (class 2606 OID 93647)
-- Name: hotel fk_hotel_destination; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.hotel
    ADD CONSTRAINT fk_hotel_destination FOREIGN KEY (destinationid) REFERENCES public.destination(destinationid);


--
-- TOC entry 4882 (class 2606 OID 92027)
-- Name: loyalty fk_loyalty_customer; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.loyalty
    ADD CONSTRAINT fk_loyalty_customer FOREIGN KEY (customerid) REFERENCES public.customer(customerid);


--
-- TOC entry 4880 (class 2606 OID 91998)
-- Name: payment fk_payment_booking; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment
    ADD CONSTRAINT fk_payment_booking FOREIGN KEY (bookingid) REFERENCES public.booking(bookingid);


--
-- TOC entry 4881 (class 2606 OID 92012)
-- Name: refund fk_refund_payment; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.refund
    ADD CONSTRAINT fk_refund_payment FOREIGN KEY (paymentid) REFERENCES public.payment(paymentid);


--
-- TOC entry 5035 (class 0 OID 91773)
-- Dependencies: 228
-- Name: booking; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.booking ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5046 (class 3256 OID 91956)
-- Name: booking cust_10_booking_policy; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY cust_10_booking_policy ON public.booking FOR SELECT TO cust_10 USING ((customerid = 10));


--
-- TOC entry 5047 (class 3256 OID 91957)
-- Name: booking cust_11_booking_policy; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY cust_11_booking_policy ON public.booking FOR SELECT TO cust_11 USING ((customerid = 11));


--
-- TOC entry 5048 (class 3256 OID 91958)
-- Name: booking cust_12_booking_policy; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY cust_12_booking_policy ON public.booking FOR SELECT TO cust_12 USING ((customerid = 12));


--
-- TOC entry 5049 (class 3256 OID 91959)
-- Name: booking cust_13_booking_policy; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY cust_13_booking_policy ON public.booking FOR SELECT TO cust_13 USING ((customerid = 13));


--
-- TOC entry 5050 (class 3256 OID 91960)
-- Name: booking cust_14_booking_policy; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY cust_14_booking_policy ON public.booking FOR SELECT TO cust_14 USING ((customerid = 14));


--
-- TOC entry 5051 (class 3256 OID 91961)
-- Name: booking cust_15_booking_policy; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY cust_15_booking_policy ON public.booking FOR SELECT TO cust_15 USING ((customerid = 15));


--
-- TOC entry 5052 (class 3256 OID 91962)
-- Name: booking cust_16_booking_policy; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY cust_16_booking_policy ON public.booking FOR SELECT TO cust_16 USING ((customerid = 16));


--
-- TOC entry 5053 (class 3256 OID 91963)
-- Name: booking cust_17_booking_policy; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY cust_17_booking_policy ON public.booking FOR SELECT TO cust_17 USING ((customerid = 17));


--
-- TOC entry 5054 (class 3256 OID 91964)
-- Name: booking cust_18_booking_policy; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY cust_18_booking_policy ON public.booking FOR SELECT TO cust_18 USING ((customerid = 18));


--
-- TOC entry 5055 (class 3256 OID 91965)
-- Name: booking cust_19_booking_policy; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY cust_19_booking_policy ON public.booking FOR SELECT TO cust_19 USING ((customerid = 19));


--
-- TOC entry 5037 (class 3256 OID 91947)
-- Name: booking cust_1_booking_policy; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY cust_1_booking_policy ON public.booking FOR SELECT TO cust_1 USING ((customerid = 1));


--
-- TOC entry 5056 (class 3256 OID 91966)
-- Name: booking cust_20_booking_policy; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY cust_20_booking_policy ON public.booking FOR SELECT TO cust_20 USING ((customerid = 20));


--
-- TOC entry 5038 (class 3256 OID 91948)
-- Name: booking cust_2_booking_policy; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY cust_2_booking_policy ON public.booking FOR SELECT TO cust_2 USING ((customerid = 2));


--
-- TOC entry 5039 (class 3256 OID 91949)
-- Name: booking cust_3_booking_policy; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY cust_3_booking_policy ON public.booking FOR SELECT TO cust_3 USING ((customerid = 3));


--
-- TOC entry 5040 (class 3256 OID 91950)
-- Name: booking cust_4_booking_policy; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY cust_4_booking_policy ON public.booking FOR SELECT TO cust_4 USING ((customerid = 4));


--
-- TOC entry 5041 (class 3256 OID 91951)
-- Name: booking cust_5_booking_policy; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY cust_5_booking_policy ON public.booking FOR SELECT TO cust_5 USING ((customerid = 5));


--
-- TOC entry 5042 (class 3256 OID 91952)
-- Name: booking cust_6_booking_policy; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY cust_6_booking_policy ON public.booking FOR SELECT TO cust_6 USING ((customerid = 6));


--
-- TOC entry 5043 (class 3256 OID 91953)
-- Name: booking cust_7_booking_policy; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY cust_7_booking_policy ON public.booking FOR SELECT TO cust_7 USING ((customerid = 7));


--
-- TOC entry 5044 (class 3256 OID 91954)
-- Name: booking cust_8_booking_policy; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY cust_8_booking_policy ON public.booking FOR SELECT TO cust_8 USING ((customerid = 8));


--
-- TOC entry 5045 (class 3256 OID 91955)
-- Name: booking cust_9_booking_policy; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY cust_9_booking_policy ON public.booking FOR SELECT TO cust_9 USING ((customerid = 9));


--
-- TOC entry 5036 (class 3256 OID 91835)
-- Name: booking customer_booking_policy; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY customer_booking_policy ON public.booking FOR SELECT TO customer_user USING ((customerid = (current_setting('app.current_customer_id'::text))::integer));


--
-- TOC entry 5089 (class 0 OID 0)
-- Dependencies: 228
-- Name: TABLE booking; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.booking TO admin_user;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.booking TO worker_user;
GRANT SELECT ON TABLE public.booking TO customer_user;
GRANT SELECT ON TABLE public.booking TO PUBLIC;


--
-- TOC entry 5091 (class 0 OID 0)
-- Dependencies: 227
-- Name: SEQUENCE booking_bookingid_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,USAGE ON SEQUENCE public.booking_bookingid_seq TO worker_user;


--
-- TOC entry 5092 (class 0 OID 0)
-- Dependencies: 220
-- Name: TABLE customer; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.customer TO admin_user;
GRANT SELECT,INSERT,UPDATE ON TABLE public.customer TO worker_user;


--
-- TOC entry 5093 (class 0 OID 0)
-- Dependencies: 224
-- Name: TABLE flight; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.flight TO admin_user;
GRANT SELECT,INSERT,UPDATE ON TABLE public.flight TO worker_user;
GRANT SELECT ON TABLE public.flight TO customer_user;
GRANT SELECT ON TABLE public.flight TO PUBLIC;


--
-- TOC entry 5094 (class 0 OID 0)
-- Dependencies: 226
-- Name: TABLE hotel; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.hotel TO admin_user;
GRANT SELECT,INSERT,UPDATE ON TABLE public.hotel TO worker_user;
GRANT SELECT ON TABLE public.hotel TO customer_user;
GRANT SELECT ON TABLE public.hotel TO PUBLIC;


--
-- TOC entry 5095 (class 0 OID 0)
-- Dependencies: 222
-- Name: TABLE campaign; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.campaign TO admin_user;
GRANT SELECT,INSERT,UPDATE ON TABLE public.campaign TO worker_user;


--
-- TOC entry 5097 (class 0 OID 0)
-- Dependencies: 221
-- Name: SEQUENCE campaign_campaignid_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,USAGE ON SEQUENCE public.campaign_campaignid_seq TO worker_user;


--
-- TOC entry 5099 (class 0 OID 0)
-- Dependencies: 219
-- Name: SEQUENCE customer_customerid_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,USAGE ON SEQUENCE public.customer_customerid_seq TO worker_user;


--
-- TOC entry 5100 (class 0 OID 0)
-- Dependencies: 229
-- Name: TABLE customercampaign; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.customercampaign TO admin_user;


-- Completed on 2026-02-05 11:27:03

--
-- PostgreSQL database dump complete
--

