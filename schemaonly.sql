--
-- PostgreSQL database dump
--

-- Dumped from database version 17.4
-- Dumped by pg_dump version 17.4

-- Started on 2026-02-05 11:12:20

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
-- TOC entry 5062 (class 0 OID 0)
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
-- TOC entry 5064 (class 0 OID 0)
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
-- TOC entry 5070 (class 0 OID 0)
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
-- TOC entry 5072 (class 0 OID 0)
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
-- TOC entry 5075 (class 0 OID 0)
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
-- TOC entry 5076 (class 0 OID 0)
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
-- TOC entry 5077 (class 0 OID 0)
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
-- TOC entry 5078 (class 0 OID 0)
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
-- TOC entry 5079 (class 0 OID 0)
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
-- TOC entry 5080 (class 0 OID 0)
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
-- TOC entry 5081 (class 0 OID 0)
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
-- TOC entry 5063 (class 0 OID 0)
-- Dependencies: 228
-- Name: TABLE booking; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.booking TO admin_user;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.booking TO worker_user;
GRANT SELECT ON TABLE public.booking TO customer_user;
GRANT SELECT ON TABLE public.booking TO PUBLIC;


--
-- TOC entry 5065 (class 0 OID 0)
-- Dependencies: 227
-- Name: SEQUENCE booking_bookingid_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,USAGE ON SEQUENCE public.booking_bookingid_seq TO worker_user;


--
-- TOC entry 5066 (class 0 OID 0)
-- Dependencies: 220
-- Name: TABLE customer; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.customer TO admin_user;
GRANT SELECT,INSERT,UPDATE ON TABLE public.customer TO worker_user;


--
-- TOC entry 5067 (class 0 OID 0)
-- Dependencies: 224
-- Name: TABLE flight; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.flight TO admin_user;
GRANT SELECT,INSERT,UPDATE ON TABLE public.flight TO worker_user;
GRANT SELECT ON TABLE public.flight TO customer_user;
GRANT SELECT ON TABLE public.flight TO PUBLIC;


--
-- TOC entry 5068 (class 0 OID 0)
-- Dependencies: 226
-- Name: TABLE hotel; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.hotel TO admin_user;
GRANT SELECT,INSERT,UPDATE ON TABLE public.hotel TO worker_user;
GRANT SELECT ON TABLE public.hotel TO customer_user;
GRANT SELECT ON TABLE public.hotel TO PUBLIC;


--
-- TOC entry 5069 (class 0 OID 0)
-- Dependencies: 222
-- Name: TABLE campaign; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.campaign TO admin_user;
GRANT SELECT,INSERT,UPDATE ON TABLE public.campaign TO worker_user;


--
-- TOC entry 5071 (class 0 OID 0)
-- Dependencies: 221
-- Name: SEQUENCE campaign_campaignid_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,USAGE ON SEQUENCE public.campaign_campaignid_seq TO worker_user;


--
-- TOC entry 5073 (class 0 OID 0)
-- Dependencies: 219
-- Name: SEQUENCE customer_customerid_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,USAGE ON SEQUENCE public.customer_customerid_seq TO worker_user;


--
-- TOC entry 5074 (class 0 OID 0)
-- Dependencies: 229
-- Name: TABLE customercampaign; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.customercampaign TO admin_user;


-- Completed on 2026-02-05 11:12:21

--
-- PostgreSQL database dump complete
--

