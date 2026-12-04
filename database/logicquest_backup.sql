--
-- PostgreSQL database dump
--

\restrict 9gnszgwMlUUvu1gVXv3Cy6L7riJEliph9BDzmeCU4ZErY3T1a9fOJHc4zWlW5zp

-- Dumped from database version 19.0
-- Dumped by pg_dump version 19.0

-- Started on 2026-12-04 13:24:18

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
-- TOC entry 234 (class 1259 OID 16489)
-- Name: challenge_examples; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.challenge_examples (
    example_id integer NOT NULL,
    challenge_id integer NOT NULL,
    example_number integer NOT NULL,
    sample_input text,
    expected_output text NOT NULL,
    explanation text
);


ALTER TABLE public.challenge_examples OWNER TO postgres;

--
-- TOC entry 233 (class 1259 OID 16488)
-- Name: challenge_examples_example_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.challenge_examples_example_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.challenge_examples_example_id_seq OWNER TO postgres;

--
-- TOC entry 5149 (class 0 OID 0)
-- Dependencies: 233
-- Name: challenge_examples_example_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.challenge_examples_example_id_seq OWNED BY public.challenge_examples.example_id;


--
-- TOC entry 232 (class 1259 OID 16464)
-- Name: challenges; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.challenges (
    challenge_id integer NOT NULL,
    level_id integer NOT NULL,
    question_number integer NOT NULL,
    title character varying(200) NOT NULL,
    description text NOT NULL,
    instructions text,
    difficulty character varying(20),
    source_page integer,
    status character varying(20) DEFAULT 'draft'::character varying,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT check_challenge_status CHECK (((status)::text = ANY ((ARRAY['draft'::character varying, 'review'::character varying, 'published'::character varying])::text[]))),
    CONSTRAINT check_difficulty CHECK ((((difficulty)::text = ANY ((ARRAY['Easy'::character varying, 'Medium'::character varying, 'Hard'::character varying])::text[])) OR (difficulty IS NULL)))
);


ALTER TABLE public.challenges OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 16463)
-- Name: challenges_challenge_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.challenges_challenge_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.challenges_challenge_id_seq OWNER TO postgres;

--
-- TOC entry 5150 (class 0 OID 0)
-- Dependencies: 231
-- Name: challenges_challenge_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.challenges_challenge_id_seq OWNED BY public.challenges.challenge_id;


--
-- TOC entry 238 (class 1259 OID 16530)
-- Name: hints; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.hints (
    hint_id integer NOT NULL,
    challenge_id integer NOT NULL,
    hint_number integer NOT NULL,
    hint_text text NOT NULL
);


ALTER TABLE public.hints OWNER TO postgres;

--
-- TOC entry 237 (class 1259 OID 16529)
-- Name: hints_hint_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.hints_hint_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.hints_hint_id_seq OWNER TO postgres;

--
-- TOC entry 5151 (class 0 OID 0)
-- Dependencies: 237
-- Name: hints_hint_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.hints_hint_id_seq OWNED BY public.hints.hint_id;


--
-- TOC entry 230 (class 1259 OID 16444)
-- Name: levels; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.levels (
    level_id integer NOT NULL,
    phase_id integer NOT NULL,
    level_number integer NOT NULL,
    level_name character varying(150) NOT NULL,
    description text
);


ALTER TABLE public.levels OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 16443)
-- Name: levels_level_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.levels_level_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.levels_level_id_seq OWNER TO postgres;

--
-- TOC entry 5152 (class 0 OID 0)
-- Dependencies: 229
-- Name: levels_level_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.levels_level_id_seq OWNED BY public.levels.level_id;


--
-- TOC entry 228 (class 1259 OID 16424)
-- Name: phases; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.phases (
    phase_id integer NOT NULL,
    subject_id integer NOT NULL,
    phase_number integer NOT NULL,
    phase_name character varying(150) NOT NULL,
    description text
);


ALTER TABLE public.phases OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 16423)
-- Name: phases_phase_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.phases_phase_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.phases_phase_id_seq OWNER TO postgres;

--
-- TOC entry 5153 (class 0 OID 0)
-- Dependencies: 227
-- Name: phases_phase_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.phases_phase_id_seq OWNED BY public.phases.phase_id;


--
-- TOC entry 226 (class 1259 OID 16411)
-- Name: subjects; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.subjects (
    subject_id integer NOT NULL,
    subject_name character varying(100) NOT NULL,
    description text
);


ALTER TABLE public.subjects OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 16410)
-- Name: subjects_subject_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.subjects_subject_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.subjects_subject_id_seq OWNER TO postgres;

--
-- TOC entry 5154 (class 0 OID 0)
-- Dependencies: 225
-- Name: subjects_subject_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.subjects_subject_id_seq OWNED BY public.subjects.subject_id;


--
-- TOC entry 236 (class 1259 OID 16509)
-- Name: test_cases; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.test_cases (
    test_case_id integer NOT NULL,
    challenge_id integer NOT NULL,
    test_case_number integer NOT NULL,
    input_data text,
    expected_output text NOT NULL,
    is_hidden boolean DEFAULT false
);


ALTER TABLE public.test_cases OWNER TO postgres;

--
-- TOC entry 235 (class 1259 OID 16508)
-- Name: test_cases_test_case_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.test_cases_test_case_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.test_cases_test_case_id_seq OWNER TO postgres;

--
-- TOC entry 5155 (class 0 OID 0)
-- Dependencies: 235
-- Name: test_cases_test_case_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.test_cases_test_case_id_seq OWNED BY public.test_cases.test_case_id;


--
-- TOC entry 4937 (class 2604 OID 16492)
-- Name: challenge_examples example_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.challenge_examples ALTER COLUMN example_id SET DEFAULT nextval('public.challenge_examples_example_id_seq'::regclass);


--
-- TOC entry 4934 (class 2604 OID 16467)
-- Name: challenges challenge_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.challenges ALTER COLUMN challenge_id SET DEFAULT nextval('public.challenges_challenge_id_seq'::regclass);


--
-- TOC entry 4940 (class 2604 OID 16533)
-- Name: hints hint_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.hints ALTER COLUMN hint_id SET DEFAULT nextval('public.hints_hint_id_seq'::regclass);


--
-- TOC entry 4933 (class 2604 OID 16447)
-- Name: levels level_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.levels ALTER COLUMN level_id SET DEFAULT nextval('public.levels_level_id_seq'::regclass);


--
-- TOC entry 4932 (class 2604 OID 16427)
-- Name: phases phase_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.phases ALTER COLUMN phase_id SET DEFAULT nextval('public.phases_phase_id_seq'::regclass);


--
-- TOC entry 4931 (class 2604 OID 16414)
-- Name: subjects subject_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.subjects ALTER COLUMN subject_id SET DEFAULT nextval('public.subjects_subject_id_seq'::regclass);


--
-- TOC entry 4938 (class 2604 OID 16512)
-- Name: test_cases test_case_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.test_cases ALTER COLUMN test_case_id SET DEFAULT nextval('public.test_cases_test_case_id_seq'::regclass);


--
-- TOC entry 5139 (class 0 OID 16489)
-- Dependencies: 234
-- Data for Name: challenge_examples; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.challenge_examples (example_id, challenge_id, example_number, sample_input, expected_output, explanation) FROM stdin;
1	1	1	5	Positive	The number 5 is greater than zero, so the output is Positive.
2	2	1	4	Even	The number 4 is divisible by 2, so it is Even.
3	3	1	10	Divisible by 5	The remainder when 10 is divided by 5 is zero.
4	4	1	15	Divisible by both 3 and 5	15 is exactly divisible by both 3 and 5.
5	5	1	2024	Leap Year	The year 2024 is divisible by 4 and is a leap year.
6	6	1	12\n8	12	12 is greater than 8, so the output is 12.
7	7	1	12\n25\n8	25	25 is the largest among 12, 25 and 8.
8	8	1	25	Warm	25 falls within the proposed Warm range of 20 to 30.
9	9	1	a	Vowel	The character a is a vowel.
10	10	1	A	Uppercase	The character A is an uppercase alphabet character.
11	11	1	3\n4\n5	Valid Triangle	The sides 3, 4 and 5 satisfy all three triangle inequality conditions.
12	12	1	5\n5\n5	Equilateral	All three sides are equal, so the triangle is Equilateral.
13	14	1	12\n4	12 is a multiple of 4	12 is divisible by 4 without a remainder.
14	15	1	9	Good Morning	Hour 9 is classified as morning in this proposed example.
15	16	1	20	Eligible to Vote	The age 20 is greater than or equal to 18, so the person is eligible to vote.
16	17	1	8\n5	One Even and One Odd	8 is even and 5 is odd, so one number is even and the other is odd.
17	18	1	c	a-m	The character c belongs to the alphabet range a to m.
18	19	1	1	Monday	Using the proposed mapping, day number 1 represents Monday.
19	20	1	2	28	February has 28 days when leap years are ignored.
20	13	1	95	A	95 falls within the proposed A-grade range of 90 to 100.
21	21	1	123	All digits are distinct	The digits 1, 2 and 3 are all different.
22	22	1	583	Middle digit is largest	The middle digit 8 is greater than both 5 and 3.
23	23	1	1221	First and last digits are equal	The first digit and last digit are both 1.
24	24	1	123	Multi-digit	The number 123 contains three digits, so it is multi-digit.
25	25	1	14	Multiple of 7	14 is divisible by 7 without a remainder.
26	26	1	3\n4	First Quadrant	Both x and y coordinates are positive, so the point lies in the first quadrant.
27	27	1	2600	Can be divided	2600 can be represented using one 2000 note, one 500 note and one 100 note.
28	28	1	500	Within range	500 is within the inclusive range of 100 to 999.
29	29	1	60\n80	40	The third angle is 180 - 60 - 80 = 40 degrees.
30	30	1	49	Perfect Square	49 equals 7 multiplied by 7, so it is a perfect square.
31	31	1	A	Letter	A is an alphabetic character.
32	32	1	15	FizzBuzz	15 is divisible by both 3 and 5.
33	33	1	10\n5\n8	8	5 is the smallest and 10 is the largest, so 8 is the median.
34	34	1	14\n30	PM	14:30 is after 12:00 noon, so it is PM.
35	35	1	25\n600000	Eligible for Tax	Age is greater than 18 and income is greater than 500000, so both conditions are satisfied.
36	36	1	20\n30	Both are positive and sum is less than 100	Both numbers are positive and their sum is 50, which is less than 100.
37	37	1	5	Five	The digit 5 is represented by the word Five.
38	38	1	6	Weekend	Day 6 represents Saturday when 1 is Monday and 7 is Sunday.
39	39	1	150	275	Using the proposed sample slabs: 100 units at 1.5 and 50 units at 2.5 gives a total bill of 275.
40	40	1	hello123	Valid Password	The password has 8 characters and contains at least one digit.
45	41	1	0\n0	Origin	Both x and y coordinates are zero, so the point is at the origin.
46	42	1	3\n4\n5	Pythagorean Triplet	3 squared plus 4 squared equals 5 squared, so these numbers form a Pythagorean triplet.
47	43	1	15\n8	Valid Date	August has 31 days, so August 15 is a valid calendar date.
48	44	1	3\n0	90	At 3:00, the smaller angle between the hour and minute hands is 90 degrees.
50	45	1	2\n4\n6	Arithmetic Progression	The consecutive differences are equal: 4 - 2 = 2 and 6 - 4 = 2.
51	46	1	2\n4\n8	Geometric Progression	The consecutive ratios are equal: 4 / 2 = 2 and 8 / 4 = 2.
52	47	1	123	Not Equal	The first and last digits sum to 4, which is not equal to the middle digit 2.
53	48	1	123	Not Greater	The digit sum is 6 and the digit product is 6, so the sum is not greater than the product.
54	49	1	15\n8\n20\n10	15/08 comes first	August comes before October in the calendar, so 15 August comes first.
55	50	1	2026	21st century	The year 2026 falls between 2001 and 2100, so it belongs to the 21st century.
56	51	1	No input	1 2 3 4 5 6 7 8 9 10	A loop prints each number from 1 through 10.
57	52	1	No input	2 4 6 8 10 ... 98 100	A loop prints all even numbers from 1 to 100.
58	53	1	No input	1 3 5 7 9 ... 97 99	A loop prints all odd numbers from 1 to 100.
59	54	1	No input	10 9 8 7 6 5 4 3 2 1	A loop prints numbers in descending order from 10 to 1.
60	55	1	5	5 x 1 = 5\n5 x 2 = 10\n5 x 3 = 15\n5 x 4 = 20\n5 x 5 = 25\n5 x 6 = 30\n5 x 7 = 35\n5 x 8 = 40\n5 x 9 = 45\n5 x 10 = 50	A loop multiplies the given number by each integer from 1 to 10.
61	56	1	5	15	The sum of the first 5 natural numbers is 1 + 2 + 3 + 4 + 5 = 15.
62	57	1	10	30	The sum of even numbers from 1 to 10 is 2 + 4 + 6 + 8 + 10 = 30.
63	58	1	10	25	The sum of odd numbers from 1 to 10 is 1 + 3 + 5 + 7 + 9 = 25.
64	59	1	5	120	The factorial of 5 is 5 × 4 × 3 × 2 × 1 = 120.
65	60	1	234	24	The product of the digits is 2 × 3 × 4 = 24.
66	61	1	12345	5	The number 12345 contains 5 digits.
67	62	1	1234	4321	Reversing the digits of 1234 gives 4321.
68	63	1	121	Palindrome	The reverse of 121 is 121, so it is a palindrome.
69	64	1	1234	10	The sum of the digits is 1 + 2 + 3 + 4 = 10.
70	65	1	153	Armstrong Number	The sum of the cubes of its digits is 1³ + 5³ + 3³ = 153.
71	66	1	6	Perfect Number	The proper divisors of 6 are 1, 2, and 3. Their sum is 1 + 2 + 3 = 6.
72	67	1	No input	2 3 5 7 11 13 17 19 23 29 31 37 41 43 47 53 59 61 67 71 73 79 83 89 97	Print numbers between 1 and 100 that have exactly two factors: 1 and themselves. The number 1 is not prime.
73	68	1	17	Prime Number	17 has exactly two factors: 1 and 17, so it is prime.
74	69	1	7	0 1 1 2 3 5 8	The first 7 Fibonacci terms are 0, 1, 1, 2, 3, 5, and 8. Each new term is the sum of the previous two terms.
75	70	1	7	20	The first 7 Fibonacci terms are 0, 1, 1, 2, 3, 5, and 8. Their sum is 20.
76	71	1	5	1 4 9 16 25	The squares of numbers from 1 to 5 are 1, 4, 9, 16, and 25.
77	72	1	4	1 8 27 64	The cubes of numbers from 1 to 4 are 1, 8, 27, and 64.
78	73	1	10 30	14 21 28	The numbers 14, 21, and 28 are divisible by 7 between 10 and 30.
79	74	1	12 18	6	The common factors of 12 and 18 are 1, 2, 3, and 6. The greatest is 6.
80	75	1	4 6	12	12 is the smallest positive number divisible by both 4 and 6.
81	76	1	12	1 2 3 4 6 12	The factors of 12 are numbers that divide it without a remainder: 1, 2, 3, 4, 6, and 12.
82	77	1	6	12	The factors of 6 are 1, 2, 3, and 6. Their sum is 1 + 2 + 3 + 6 = 12.
83	78	1	145	Strong Number	The sum of the factorials of its digits is 1! + 4! + 5! = 1 + 24 + 120 = 145.
84	79	1	2 3 5	2 5 8 11 14	Starting from 2, add the common difference 3 to generate 5 terms: 2, 5, 8, 11, and 14.
85	80	1	2 3 5	2 6 18 54 162	Starting from 2, multiply each term by the common ratio 3 to generate 5 terms: 2, 6, 18, 54, and 162.
86	91	1	No input	*	Print one star character.
87	92	1	No input	****	Print four star characters on the same line.
88	93	1	5	*****	Print 5 star characters on the same line.
89	94	1	3	***\n***\n***	Print 3 rows with 3 stars in each row.
90	95	1	4	*\n**\n***\n****	Print an increasing triangle with 4 rows.
91	96	1	4	   *\n  **\n ***\n****	Print a right-aligned triangle with 4 rows.
92	97	1	No input	**\n****\n******\n********\n**********	Print 5 rows containing 2, 4, 6, 8 and 10 stars respectively.
93	98	1	No input	*\n***\n*****\n*******\n*********	Print 5 rows containing 1, 3, 5, 7 and 9 stars respectively.
94	99	1	4	   *\n  ***\n *****\n*******	Print a centered pyramid with 4 rows.
95	100	1	5	* * * * *	Print 5 stars with one blank space between adjacent stars.
96	81	1	No input	2 4 6 8 11 13 15 17 19 20 22 24 26 28 31 33 35 37 39 40 42 44 46 48 51 53 55 57 59 60 62 64 66 68 71 73 75 77 79 80 82 84 86 88 91 93 95 97 99 100	Print numbers from 1 to 100 whose digit sum is even.
97	82	1	No input	58	Count numbers from 1 to 500 that are divisible by 7 but not by 5.
98	83	1	No input	1 2 3 4 5 6 7 8 9 11 22 33 44 55 66 77 88 99 101 111 121 131 141 151 161 171 181 191 202 212 222 232 242 252 262 272 282 292 303 313 323 333 343 353 363 373 383 393 404 414 424 434 444 454 464 474 484 494	Print all numbers from 1 to 500 that are equal to their reversed form.
99	84	1	No input	3 6 9 12 15 18 21 24 27 30 33 36 39 42 45 48 51 54 57 60 63 66 69 72 75 78 81 84 87 90 93 96 99	Print numbers from 1 to 100 whose digit sum is divisible by 3.
100	85	1	58321	Smallest digit: 1\nLargest digit: 8	Find and print the smallest and largest digits in the given number.
101	86	1	10	3 5 6 9 10	Print numbers from 1 to 10 whose binary representation contains an even number of 1s.
102	87	1	4	1\n4\n9\n16	Print the square of each number from 1 to 4, with each result on a new line.
103	88	1	5	1\n2\n6\n24\n120	Print the factorial of each number from 1 to 5, with each result on a new line.
104	89	1	123456	Odd digit sum: 9\nEven digit sum: 12	Calculate and print the sum of odd digits and the sum of even digits separately.
105	90	1	10\n0\n20\n5\n0	35	Skip zero values using continue and add the remaining numbers.
106	101	1	5	1 2 3 4 5	Print numbers from 1 to 5 in ascending order using recursion.
107	102	1	5	5 4 3 2 1	Print numbers from 5 down to 1 using recursion.
108	103	1	10	2 4 6 8 10	Print even numbers from 1 to 10 using recursion.
109	104	1	10	1 3 5 7 9	Print odd numbers from 1 to 10 using recursion.
110	105	1	5	15	Calculate 1 + 2 + 3 + 4 + 5 recursively.
111	106	1	5	120	Calculate 5 factorial recursively: 5 × 4 × 3 × 2 × 1 = 120.
112	107	1	2 5	32	Calculate 2 raised to the power of 5 recursively.
113	108	1	7	8	Find the 7th Fibonacci number using the sequence starting with 0 and 1.
114	109	1	7	0 1 1 2 3 5 8	Print the first 7 Fibonacci terms using recursion.
115	110	1	1234	10	Calculate the sum of digits recursively: 1 + 2 + 3 + 4 = 10.
116	111	1	12345	5	Count the digits in 12345 using recursion.
117	112	1	1234	4321	Reverse the digits of 1234 using recursion.
118	113	1	121	Palindrome	Check whether 121 is equal to its reverse using recursion.
119	114	1	234	24	Calculate the product of digits recursively: 2 × 3 × 4 = 24.
120	115	1	48 18	6	Find the GCD of 48 and 18 using recursive Euclidean algorithm.
121	116	1	10	1010	Convert decimal number 10 into binary using recursion.
122	117	1	123	one two three	Convert each digit of 123 into its corresponding word using recursion.
123	118	1	5	30	Calculate the sum of the first 5 even numbers using recursion.
124	119	1	5	25	Calculate the sum of the first 5 odd numbers using recursion.
125	120	1	5 2	10	Calculate 5C2 using the recursive combination formula.
126	121	1	5	*****	Print five stars in a single line using recursion.
127	122	1	3	***\n***\n***	Print a 3 by 3 square of stars using recursion.
128	123	1	4	*\n**\n***\n****	Print an increasing triangle of stars recursively from top to bottom.
129	124	1	4	****\n***\n**\n*	Print a decreasing triangle of stars recursively from top to bottom.
130	125	1	4	1\n12\n123\n1234	Print an increasing number pattern recursively, with each row containing numbers from 1 to the row number.
131	126	1	4	****\n***\n**\n*	Print a reverse triangle of stars recursively, decreasing the number of stars in each row.
132	127	1	5	5 x 1 = 5\n5 x 2 = 10\n5 x 3 = 15\n5 x 4 = 20\n5 x 5 = 25\n5 x 6 = 30\n5 x 7 = 35\n5 x 8 = 40\n5 x 9 = 45\n5 x 10 = 50	Print the multiplication table of 5 from 1 to 10 using recursion.
133	128	1	5	1 2 3 4 5\n5 4 3 2 1	Print numbers from 1 to 5 in increasing order and then from 5 to 1 in decreasing order using recursion.
134	129	1	4	1\n3\n6\n10	Calculate the running sum of the series from 1 to 4 recursively and display the sum at each step.
135	130	1	4	A\nAB\nABC\nABCD	Print an increasing character pattern recursively, starting from A in each row.
136	131	1	hello	olleh	Reverse the string hello using recursion.
137	132	1	madam	Palindrome	Check whether the string madam reads the same forward and backward using recursion.
139	133	1	education	5	Count the vowels (a, e, i, o, u) in the string education using recursion.
140	134	1	hello world python	helloworldpython	Remove all spaces from the input string using recursion.
141	135	1	banana a x	bxnxnx	Replace every occurrence of character a with x in banana using recursion.
142	136	1	banana a	bnn	Remove every occurrence of character a from banana using recursion.
143	137	1	hello	h\ne\nl\nl\no	Print each character of hello on a separate line using recursion.
144	138	1	python	nohtyp	Print the characters of python in reverse order using recursion without loops.
145	139	1	hello	HELLO	Convert every character in hello to uppercase using recursion.
146	140	1	education	Vowels: 5\nConsonants: 4	Count vowels and consonants separately in education using recursion.
147	141	1	5\n10 20 30 40 50	10 20 30 40 50	Read five integers into a Python list and print all elements.
148	142	1	5\n10 20 30 40 50	150	Calculate the sum of all five elements in the array.
149	143	1	5\n10 20 30 40 50	30	Calculate the average by dividing the sum of all array elements by the number of elements.
150	144	1	5\n10 45 30 80 20	80	Find the maximum value among the five array elements.
151	145	1	5\n10 45 30 80 20	10	Find the minimum value among the five array elements.
152	146	1	6\n10 -5 0 20 -3 0	Positive: 2\nNegative: 2\nZero: 2	Count positive, negative, and zero values separately in the array.
153	147	1	6\n10 15 22 7 8 3	Even: 3\nOdd: 3	Count the even and odd values in the array separately.
154	148	1	5\n10 45 30 80 20	3	Find the index of the maximum element using zero-based Python indexing.
155	149	1	5\n10 45 30 80 20	0	Find the index of the minimum element using zero-based Python indexing.
156	150	1	5\n10 25 40 15 50\n20	25 40 50	Print only the elements whose values are greater than k.
157	151	1	5\n10 20 30 40 50\n30	Element Found	Check whether the given element exists in the array.
158	152	1	7\n10 20 10 30 10 40 20\n10	3	Count how many times the given element appears in the array.
159	153	1	7\n10 20 30 20 40 20 50\n20	1	Find the index of the first occurrence of the given number using zero-based indexing.
160	154	1	7\n10 20 30 20 40 20 50\n20	5	Find the index of the last occurrence of the given number using zero-based indexing.
161	155	1	5\n10 20 30 40 50	All elements are unique	Check whether every element appears only once in the array.
162	156	1	6\n10 15 20 25 30 35	60	Identify the even elements in the array and calculate their sum.
163	157	1	6\n10 15 20 25 30 35	75	Identify the odd elements in the array and calculate their sum.
164	158	1	7\n2 4 5 8 11 15 17	4	Identify the prime numbers in the array and count them.
165	159	1	7\n15 30 9 10 45 20 60	4	Count the array elements that are divisible by both 3 and 5.
166	160	1	7\n1 4 8 9 15 16 20	4	Identify and count the elements that are perfect squares.
167	161	1	5\n1 2 3 4 5	1 4 9 16 25	Create a new array containing the square of each original element.
168	162	1	7\n10 15 20 25 30 35 40	10 20 30 40	Create a new array containing only the even elements from the original array.
169	163	1	6\n10 -5 20 -3 0 -8	10 0 20 0 0 0	Replace each negative array element with zero while keeping other elements unchanged.
170	164	1	6\n10 15 20 25 30 35	1 0 1 0 1 0	Replace each even element with 1 and each odd element with 0.
171	165	1	5\n10 20 30 40 50	50 20 30 40 10	Swap the first and last elements while keeping the middle elements unchanged.
172	166	1	5\n10 20 30 40 50	50 40 30 20 10	Reverse the array manually without using the built-in reverse method.
173	167	1	5\n10 20 30 40 50	20 30 40 50 10	Rotate the array left by one position by moving the first element to the end.
174	168	1	5\n10 20 30 40 50	50 10 20 30 40	Rotate the array right by one position by moving the last element to the beginning.
175	169	1	6\n10 20 30 40 50 60	20 10 40 30 60 50	Swap each adjacent pair of elements in the array.
176	170	1	5\n10 20 30 40 50	10 20 30 40 50	Create a separate array and manually copy every element from the original array.
178	171	1	5\n1 2 3 4 5\n1 2 3 4 5	Arrays are equal	Compare corresponding elements of both arrays. The arrays are equal because they have the same elements in the same order.
179	172	1	5\n1 2 3 4 5\n5 3 1 4 2	Arrays contain the same elements	Compare the elements without considering their order. Both arrays contain the same elements.
180	173	1	3\n1 2 3\n3\n4 5 6	1 2 3 4 5 6	Copy all elements of the first array followed by all elements of the second array into a third array.
181	174	1	5\n1 2 3 4 5\n5\n3 4 5 6 7	3 4 5	Compare both arrays and print the elements that are present in both arrays.
182	175	1	5\n1 2 3 4 5\n5\n3 4 5 6 7	Only in first array: 1 2\nOnly in second array: 6 7	Compare both arrays and print elements that appear in one array but not in the other.
183	176	1	5\n1 2 3 4 5\n5\n3 4 5 6 7	3	Find the elements present in both arrays and count the common elements.
184	177	1	3\n10 20 30\n1 2 3	11 22 33	Add corresponding elements of both arrays and store each sum in the result array.
185	178	1	3\n2 3 4\n5 6 7	10 18 28	Multiply corresponding elements of both arrays and store each product in the result array.
186	179	1	6\n1 2 2 3 1 2	1: 2\n2: 3\n3: 1	Count how many times each distinct number appears in the array and display its frequency.
187	180	1	7\n1 2 3 2 4 1 5	1 2	Identify and print each distinct element that occurs more than once in the array.
188	181	1	5\n1 2 3 4 5	Array is sorted in ascending order	Compare each element with the next element. The array is in ascending order because every element is less than or equal to the next element.
189	182	1	5\n9 7 5 3 1	Array is sorted in descending order	Compare each element with the next element. The array is in descending order because every element is greater than or equal to the next element.
190	183	1	5\n10 25 40 15 30	30	Find the largest element and then find the greatest element smaller than it.
191	184	1	5\n10 25 40 15 30	15	Find the smallest element and then find the smallest element greater than it.
192	185	1	5\n10 20 30 40 50	40	Find the maximum and minimum elements, then subtract the minimum from the maximum.
193	186	1	5\n10 20 30 40 50	90	Find the largest and smallest elements, exclude them, and calculate the sum of the remaining elements.
194	187	1	5\n1 2 3 4 5\n6	2	Check pairs of distinct array elements and count each pair whose sum equals the given target value.
195	188	1	5\n10 20 30 40 50	2	Calculate the average of the array elements, then count how many elements are strictly greater than the average.
196	189	1	6\n1 2 2 3 1 2	1: 2\n2: 3\n3: 1	Count and print the frequency of each distinct element in the array.
197	190	1	7\n1 2 3 2 4 1 5	3 4 5	Count the occurrences of each element and print only those that appear exactly once.
\.


--
-- TOC entry 5137 (class 0 OID 16464)
-- Dependencies: 232
-- Data for Name: challenges; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.challenges (challenge_id, level_id, question_number, title, description, instructions, difficulty, source_page, status, created_at) FROM stdin;
100	9	10	Print Stars and Spaces Alternating	Print a pattern of alternating stars and blank spaces.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: an integer n.\nOutput: an n x n checkerboard of stars and spaces; odd rows start with *, even rows start with a space. No trailing spaces.	\N	6	draft	2026-12-03 10:45:41.445982
155	16	5	Check Whether Array Elements Are Unique	Check if all elements in an array are unique.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: Unique or Not Unique.	\N	6	draft	2026-12-03 10:49:40.487176
156	16	6	Sum of Even Array Elements	Find the sum of even elements only.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the sum of the even elements.	\N	6	draft	2026-12-03 10:49:40.487176
157	16	7	Sum of Odd Array Elements	Find the sum of odd elements only.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the sum of the odd elements (negative odd numbers count).	\N	6	draft	2026-12-03 10:49:40.487176
158	16	8	Count Prime Numbers in an Array	Find the count of prime numbers in the array.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the count of prime numbers (0, 1 and negatives are not prime).	\N	6	draft	2026-12-03 10:49:40.487176
165	17	5	Swap First and Last Array Elements	Swap the first and last elements of the array.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the array with the first and last elements swapped, on one line.	\N	6	draft	2026-12-03 10:51:50.476891
166	17	6	Reverse an Array Without Built-in Reverse	Reverse an array without using built-in reverse.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the reversed array, on one line.	\N	6	draft	2026-12-03 10:51:50.476891
167	17	7	Rotate an Array Left by One Position	Rotate an array by one position to the left.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the array rotated left by one position, on one line.	\N	6	draft	2026-12-03 10:51:50.476891
168	17	8	Rotate an Array Right by One Position	Rotate an array by one position to the right.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the array rotated right by one position, on one line.	\N	6	draft	2026-12-03 10:51:50.476891
169	17	9	Swap Alternate Array Elements	Swap alternate elements (1st ↔ 2nd, 3rd ↔ 4th, etc.).	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the array with each pair swapped (1st with 2nd, 3rd with 4th, ...); for odd length the last element stays.	\N	6	draft	2026-12-03 10:51:50.476891
149	15	9	Index of Minimum Element	Find the index of the minimum element.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the 0-based index of the minimum element (the first one if tied).	\N	6	draft	2026-12-03 10:49:10.979376
251	26	1	Check Whether Two Strings Are Anagrams	Check if two strings are anagrams without using collections.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: two strings, one per line.\nOutput: Anagrams or Not Anagrams (ignore case and spaces).	\N	9	draft	2026-12-03 10:58:05.718347
252	26	2	Count Vowels in Each Word	Count vowels in each word of a sentence.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: a string on one line.\nOutput: one line per word, as word: vowel count.	\N	9	draft	2026-12-03 10:58:05.718347
227	23	7	Keep First Occurrence of Each Character	Keep only the first occurrence of each character.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: the string keeping only the first occurrence of each character, e.g. hello -> helo (case-sensitive).	\N	8	draft	2026-12-03 10:55:38.144465
228	23	8	Remove Consecutive Duplicate Characters	Remove consecutive duplicate characters (e.g., aaabb → ab).	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: the string with consecutive repeated characters collapsed, e.g. aaabb -> ab.	\N	8	draft	2026-12-03 10:55:38.144465
159	16	9	Count Numbers Divisible by 3 and 5	Count how many numbers are divisible by 3 and 5 both.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the count of elements divisible by both 3 and 5 (0 counts).	\N	6	draft	2026-12-03 10:49:40.487176
160	16	10	Count Perfect Squares in an Array	Count how many elements are perfect squares.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the count of perfect squares (0 counts).	\N	6	draft	2026-12-03 10:49:40.487176
161	17	1	Create an Array of Squares	Create a new array containing squares of all numbers.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the squares of the elements, on one line separated by spaces.	\N	6	draft	2026-12-03 10:51:50.476891
162	17	2	Create an Array of Even Elements	Create a new array containing only even elements.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the even elements, on one line separated by spaces.	\N	6	draft	2026-12-03 10:51:50.476891
163	17	3	Replace Negative Numbers with Zero	Replace every negative number with 0.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the array with every negative number replaced by 0, on one line.	\N	6	draft	2026-12-03 10:51:50.476891
164	17	4	Replace Even and Odd Numbers	Replace all even numbers with 1 and all odd numbers with 0.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the array with every even number replaced by 1 and every odd number by 0, on one line.	\N	6	draft	2026-12-03 10:51:50.476891
146	15	6	Count Positive Negative and Zero Elements	Count how many elements are positive, negative, or zero.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: three lines, Positive: x, Negative: y and Zero: z.	\N	6	draft	2026-12-03 10:49:10.979376
147	15	7	Count Even and Odd Elements	Count how many elements are even and odd.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: two lines, Even: x and Odd: y (0 is even).	\N	6	draft	2026-12-03 10:49:10.979376
148	15	8	Index of Maximum Element	Find the index of the maximum element.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the 0-based index of the maximum element (the first one if tied).	\N	6	draft	2026-12-03 10:49:10.979376
39	4	9	Electricity Bill	Take electricity units consumed and calculate the bill using these slabs (using if-else): first 100 units at Rs. 5 per unit, units 101-200 at Rs. 7 per unit, and every unit above 200 at Rs. 10 per unit.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: a single integer (units consumed).\nOutput: the total bill as an integer.\nExample: 150 -> 850	\N	2	draft	2026-12-03 10:33:33.778317
11	2	1	Valid Triangle	Take three sides and check if they form a valid triangle.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: three integers (sides) on one line, separated by spaces.\nOutput: Valid or Invalid.	\N	1	draft	2026-12-03 10:30:28.127887
12	2	2	Triangle Type	If the sides form a valid triangle, determine whether it is equilateral, isosceles, or scalene.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: three integers (sides) on one line.\nOutput: Equilateral, Isosceles, or Scalene.	\N	1	draft	2026-12-03 10:30:28.127887
13	2	3	Grade Calculator	Take marks (0–100) and print the corresponding grade (A/B/C/D/F).	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: an integer from 0 to 100.\nOutput: A (90-100), B (80-89), C (70-79), D (60-69), or F (below 60).	\N	1	draft	2026-12-03 10:30:28.127887
14	2	4	Multiple Relationship	Check if one of two given numbers is a multiple of the other.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: two integers on one line.\nOutput: Multiple or Not Multiple.	\N	1	draft	2026-12-03 10:30:28.127887
15	2	5	Time Greeting	Take the hour of the day (0–23) and print “Good Morning”, “Good Afternoon”, “Good Evening”, or “Good Night”.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: an hour from 0 to 23.\nOutput: Good Morning (5-11), Good Afternoon (12-16), Good Evening (17-20), or Good Night (21-4).	\N	2	draft	2026-12-03 10:30:28.127887
16	2	6	Voting Eligibility	Check voting eligibility for a given age (18+).	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: an integer age.\nOutput: Eligible (18 or above) or Not Eligible.	\N	2	draft	2026-12-03 10:30:28.127887
17	2	7	Even and Odd Comparison	Take two numbers and determine whether both are even, both are odd, or one is even and one is odd.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: two integers on one line.\nOutput: Both Even, Both Odd, or One Even One Odd.	\N	2	draft	2026-12-03 10:30:28.127887
18	2	8	Alphabet Range	Take an alphabet character and check if it lies between ‘a’ and ‘m’ or ‘n’ and ‘z’.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: a lowercase letter.\nOutput: Between a and m, or Between n and z.	\N	2	draft	2026-12-03 10:30:28.127887
19	2	9	Day Name	Take a day number (1–7) and print the corresponding day name.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: an integer from 1 to 7 (1 = Monday).\nOutput: the day name, e.g. Monday.	\N	2	draft	2026-12-03 10:30:28.127887
20	2	10	Days in a Month	Take a month number (1–12) and print the number of days in that month (ignore leap years).	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: a month number from 1 to 12.\nOutput: the number of days (February = 28).	\N	2	draft	2026-12-03 10:30:28.127887
21	3	1	Distinct Digits	Take a 3-digit number and check if all digits are distinct.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: a 3-digit integer.\nOutput: Distinct or Not Distinct.	\N	2	draft	2026-12-03 10:31:38.552125
22	3	2	Middle Digit Comparison	Take a 3-digit number and determine if the middle digit is the largest, smallest, or neither.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: a 3-digit integer.\nOutput: Largest, Smallest, or Neither.	\N	2	draft	2026-12-03 10:31:38.552125
23	3	3	First and Last Digit	Take a 4-digit number and check if the first and last digits are equal.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: a 4-digit integer.\nOutput: Equal or Not Equal.	\N	2	draft	2026-12-03 10:31:38.552125
24	3	4	Digit Count Classification	Check whether a given integer is single-digit, double-digit, or multi-digit.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: an integer.\nOutput: Single-digit, Double-digit, or Multi-digit.	\N	2	draft	2026-12-03 10:31:38.552125
25	3	5	Multiple of 7 or Ends with 7	Check if a number is a multiple of 7 or ends with 7.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: an integer.\nOutput: Yes or No.	\N	2	draft	2026-12-03 10:31:38.552125
26	3	6	Coordinate Quadrant	Take coordinates (x, y) and determine which quadrant the point lies in.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: two non-zero integers x y on one line.\nOutput: First Quadrant, Second Quadrant, Third Quadrant, or Fourth Quadrant.	\N	2	draft	2026-12-03 10:31:38.552125
27	3	7	Currency Note Division	Check if an amount can be evenly divided into 2000, 500, and 100 currency notes.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: an integer amount.\nOutput: Yes if it can be paid exactly using 2000, 500 and 100 notes, otherwise No.	\N	2	draft	2026-12-03 10:31:38.552125
10	1	10	Character Type	Take a character and check whether it’s uppercase, lowercase, a digit, or a special character.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: a single character.\nOutput: Uppercase, Lowercase, Digit, or Special Character.	\N	1	draft	2026-12-03 10:29:15.383471
28	3	8	Number Range Check	Check if a number lies within the range [100, 999].	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: an integer.\nOutput: In Range (100 to 999 inclusive) or Out of Range.	\N	2	draft	2026-12-03 10:31:38.552125
29	3	9	Third Triangle Angle	Take two angles of a triangle and compute the third angle.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: two angles on one line.\nOutput: the third angle as an integer.	\N	2	draft	2026-12-03 10:31:38.552125
30	3	10	Perfect Square Check	Check whether a number is a perfect square without using the square root function.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: a non-negative integer.\nOutput: Perfect Square or Not Perfect Square.	\N	2	draft	2026-12-03 10:31:38.552125
31	4	1	Character Classification	Take a character and check if it is a letter, a digit, or neither.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: a single character.\nOutput: Letter, Digit, or Neither.	\N	2	draft	2026-12-03 10:33:33.778317
32	4	2	FizzBuzz	Take a number and print “Fizz” if divisible by 3, “Buzz” if divisible by 5, and “FizzBuzz” if divisible by both.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: an integer.\nOutput: Fizz, Buzz, or FizzBuzz. If divisible by neither 3 nor 5, print the number itself.	\N	2	draft	2026-12-03 10:33:33.778317
34	4	4	AM or PM	Take 24-hour time (hours and minutes) and print whether it is AM or PM.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: hours and minutes in 24-hour format on one line, e.g. 14 15.\nOutput: AM or PM (12:00 onwards is PM).	\N	2	draft	2026-12-03 10:33:33.778317
35	4	5	Tax Eligibility	Take income and age, and check if eligible for tax (age > 18 and income > 5 L).	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: income in rupees and age on one line, e.g. 600000 30.\nOutput: Eligible (age > 18 and income > 500000) or Not Eligible.	\N	2	draft	2026-12-03 10:33:33.778317
51	6	1	Print Numbers 1 to 10	Print numbers from 1 to 10.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: none.\nOutput: the numbers 1 to 10, one per line.	\N	3	draft	2026-12-03 10:35:46.671939
52	6	2	Even Numbers 1 to 100	Print all even numbers between 1 and 100.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: none.\nOutput: the even numbers from 2 to 100, one per line.	\N	3	draft	2026-12-03 10:35:46.671939
1	1	1	Positive, Negative or Zero	Take a number and print whether it’s positive, negative, or zero.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: an integer.\nOutput: Positive, Negative, or Zero.	\N	1	draft	2026-12-03 10:29:15.383471
150	15	10	Print Elements Greater Than k	Take n elements and print only those greater than a given value k.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces; line 3 is k.\nOutput: the elements strictly greater than k, on one line separated by spaces.	\N	6	draft	2026-12-03 10:49:10.979376
151	16	1	Search for an Element in an Array	Input an element x and check if it exists in the array.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces; line 3 is x.\nOutput: Found or Not Found.	\N	6	draft	2026-12-03 10:49:40.487176
152	16	2	Count Occurrences of an Element	Count how many times a given element appears.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces; line 3 is x.\nOutput: the number of times x appears.	\N	6	draft	2026-12-03 10:49:40.487176
153	16	3	Find First Occurrence of a Number	Find the first occurrence of a given number.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces; line 3 is x.\nOutput: the 0-based index of the first occurrence of x, or -1 if absent.	\N	6	draft	2026-12-03 10:49:40.487176
154	16	4	Find Last Occurrence of a Number	Find the last occurrence of a given number.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces; line 3 is x.\nOutput: the 0-based index of the last occurrence of x, or -1 if absent.	\N	6	draft	2026-12-03 10:49:40.487176
175	18	5	Find Elements Present in One Array Only	Find elements that are in one array but not in the other.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n1; line 2 is array A; line 3 is n2; line 4 is array B.\nOutput: the elements only in A, then the elements only in B, each printed once, on one line.	\N	7	draft	2026-12-03 10:52:17.019333
176	18	6	Count Common Elements Between Two Arrays	Count how many elements are common between two arrays.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n1; line 2 is array A; line 3 is n2; line 4 is array B.\nOutput: the number of distinct common elements.	\N	7	draft	2026-12-03 10:52:17.019333
177	18	7	Find Element-wise Sum of Two Arrays	Find element-wise sum of two arrays (A[i] + B[i]).	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n1; line 2 is array A; line 3 is n2; line 4 is array B.\nOutput: the element-wise sums A[i] + B[i], on one line (both arrays have the same length).	\N	7	draft	2026-12-03 10:52:17.019333
178	18	8	Find Element-wise Product of Two Arrays	Find element-wise product of two arrays.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n1; line 2 is array A; line 3 is n2; line 4 is array B.\nOutput: the element-wise products A[i] * B[i], on one line (both arrays have the same length).	\N	7	draft	2026-12-03 10:52:17.019333
179	18	9	Create a Frequency Array	Create a frequency array of numbers (count occurrence of each number).	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: one line per distinct value, as value: count, in order of first appearance.	\N	7	draft	2026-12-03 10:52:17.019333
180	18	10	Print Elements That Appear More Than Once	Print all elements that appear more than once.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the values that appear more than once, each printed once, in order of first appearance, on one line.	\N	7	draft	2026-12-03 10:52:17.019333
181	19	1	Check Array Sorted in Ascending Order	Check if the array is sorted in ascending order.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: Sorted (non-decreasing; equal neighbours allowed) or Not Sorted.	\N	7	draft	2026-12-03 10:52:59.056568
182	19	2	Check Array Sorted in Descending Order	Check if the array is sorted in descending order.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: Sorted (non-increasing; equal neighbours allowed) or Not Sorted.	\N	7	draft	2026-12-03 10:52:59.056568
183	19	3	Find Second Largest Element	Find the second largest element in an array.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the second largest distinct value.	\N	7	draft	2026-12-03 10:52:59.056568
184	19	4	Find Second Smallest Element	Find the second smallest element in an array.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the second smallest distinct value.	\N	7	draft	2026-12-03 10:52:59.056568
185	19	5	Find Difference Between Largest and Smallest	Find the difference between the largest and smallest element.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the difference between the largest and smallest elements.	\N	7	draft	2026-12-03 10:52:59.056568
191	20	1	Find Length of a String	Take a string input and print its length.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: the length of the string (spaces count).	\N	7	draft	2026-12-03 10:54:27.814246
192	20	2	Print First and Last Character	Print the first and last character of a string.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: two lines, First: x and Last: y.	\N	7	draft	2026-12-03 10:54:27.814246
193	20	3	Convert String to Uppercase	Convert all characters of a string to uppercase.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: the string in uppercase.	\N	7	draft	2026-12-03 10:54:27.814246
194	20	4	Convert String to Lowercase	Convert all characters of a string to lowercase.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: the string in lowercase.	\N	7	draft	2026-12-03 10:54:27.814246
195	20	5	Count Characters Excluding Spaces	Count how many characters (excluding spaces) are in the string.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: the number of characters, not counting spaces.	\N	7	draft	2026-12-03 10:54:27.814246
196	20	6	Count Words in a Sentence	Count how many words are in a sentence.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: the number of words.	\N	7	draft	2026-12-03 10:54:27.814246
197	20	7	Concatenate Two Strings	Take two strings and print them concatenated.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: two strings, one per line.\nOutput: the two strings joined together with no space between them.	\N	7	draft	2026-12-03 10:54:27.814246
198	20	8	Compare Two Strings Lexicographically	Compare two strings lexicographically (like dictionary order).	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: two strings, one per line.\nOutput: First if string 1 comes first in dictionary (ASCII) order, Second if string 2 does, or Equal if they are the same.	\N	7	draft	2026-12-03 10:54:27.814246
199	20	9	Print ASCII Values of Characters	Print the ASCII value of each character in a string.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: one line per character, as character: ASCII value, e.g. a: 97.	\N	7	draft	2026-12-03 10:54:27.814246
200	20	10	Check Whether a String Is Empty	Check whether the string is empty or not.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: Empty or Not Empty (the input line may be empty).	\N	7	draft	2026-12-03 10:54:27.814246
201	21	1	Count Vowels and Consonants	Count how many vowels and consonants are in a string.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: two lines, Vowels: x and Consonants: y (letters only, case-insensitive).	\N	8	draft	2026-12-03 10:54:50.772338
202	21	2	Count Digits Letters and Special Characters	Count the number of digits, letters, and special characters in a string.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: three lines, Digits: x, Letters: y and Special: z (spaces are not counted).	\N	8	draft	2026-12-03 10:54:50.772338
203	21	3	Count Uppercase and Lowercase Letters	Count how many uppercase and lowercase letters a string has.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: two lines, Uppercase: x and Lowercase: y.	\N	8	draft	2026-12-03 10:54:50.772338
207	21	7	Count Alphabets Before and After m	Count how many alphabets are before m and after m in a given string.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: two lines, Before m: x and After m: y (a-l is before, n-z is after, m itself is not counted; case-insensitive).	\N	8	draft	2026-12-03 10:54:50.772338
208	21	8	Count Substrings with Same Starting and Ending Character	Count how many substrings start and end with the same character (simple logic).	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: the number of substrings that start and end with the same character, including single characters.	\N	8	draft	2026-12-03 10:54:50.772338
209	21	9	Count Words Starting with a Vowel	Print how many words start with a vowel in a sentence.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: the number of words starting with a vowel (case-insensitive).	\N	8	draft	2026-12-03 10:54:50.772338
210	21	10	Count Words Ending with s	Count how many words end with s.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: the number of words ending with s or S.	\N	8	draft	2026-12-03 10:54:50.772338
33	4	3	Median of Three Numbers	Take three numbers and print the median value (neither maximum nor minimum).	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: three integers on one line.\nOutput: the median value.	\N	2	draft	2026-12-03 10:33:33.778317
36	4	6	Positive Numbers and Sum	Take two numbers and check if both are positive and their sum is less than 100.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: two integers on one line.\nOutput: Yes if both are positive and their sum is less than 100, otherwise No.	\N	2	draft	2026-12-03 10:33:33.778317
37	4	7	Digit to Word	Take a single digit (0–9) and print its word form (“Zero” to “Nine”).	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: a single digit from 0 to 9.\nOutput: its word form, from Zero to Nine.	\N	2	draft	2026-12-03 10:33:33.778317
211	22	1	Reverse a String Without Built-in Reverse	Reverse a string without using built-in reverse.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: the string reversed.	\N	8	draft	2026-12-03 10:55:14.425136
212	22	2	Reverse Each Word in a Sentence	Reverse each word in a sentence.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: each word reversed, keeping the word order.	\N	8	draft	2026-12-03 10:55:14.425136
213	22	3	Reverse the Order of Words	Reverse the order of words in a sentence.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: the words in reverse order.	\N	8	draft	2026-12-03 10:55:14.425136
214	22	4	Check String Palindrome	Check whether a string is a palindrome.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: Palindrome or Not Palindrome (case-sensitive).	\N	8	draft	2026-12-03 10:55:14.425136
215	22	5	Check if Two Strings Are Reverses	Check if two strings are the reverse of each other.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: two strings, one per line.\nOutput: Yes if one string is the reverse of the other, otherwise No.	\N	8	draft	2026-12-03 10:55:14.425136
216	22	6	Print Middle Character of a String	Print the middle character(s) of a string.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: the middle character for an odd length, or the middle two characters for an even length.	\N	8	draft	2026-12-03 10:55:14.425136
217	22	7	Print Second Half in Reverse	Print the second half of the string in reverse.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: the last floor(n/2) characters in reverse (the middle character of an odd-length string is not included).	\N	8	draft	2026-12-03 10:55:14.425136
218	22	8	Remove First and Last Characters	Remove the first and last character and print the remaining string.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: the string without its first and last characters.	\N	8	draft	2026-12-03 10:55:14.425136
219	22	9	Reverse Characters While Keeping Digits in Place	Reverse only characters, keeping digits in place.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: the string with the non-digit characters reversed and the digits kept in their positions, e.g. a1b2c -> c1b2a.	\N	8	draft	2026-12-03 10:55:14.425136
220	22	10	Reverse String While Skipping Spaces	Reverse string but skip spaces.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: the string with the non-space characters reversed and the spaces kept in their positions, e.g. I love it -> t ievo lI.	\N	8	draft	2026-12-03 10:55:14.425136
221	23	1	Remove All Vowels from a String	Remove all vowels from a string.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: the string with all vowels (upper and lowercase) removed.	\N	8	draft	2026-12-03 10:55:38.144465
222	23	2	Remove All Spaces from a String	Remove all spaces from a string.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: the string with all spaces removed.	\N	8	draft	2026-12-03 10:55:38.144465
223	23	3	Replace All Vowels with Star	Replace all vowels with *.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: the string with every vowel (upper and lowercase) replaced by *.	\N	8	draft	2026-12-03 10:55:38.144465
224	23	4	Replace All Spaces with Underscore	Replace all spaces with _.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: the string with every space replaced by _.	\N	8	draft	2026-12-03 10:55:38.144465
66	7	6	Perfect Number	Check if a number is a perfect number.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: a positive integer.\nOutput: Perfect or Not Perfect (sum of factors excluding the number itself).	\N	3	draft	2026-12-03 10:36:12.948546
67	7	7	Prime Numbers 1 to 100	Print all prime numbers between 1 and 100.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: none.\nOutput: the prime numbers from 2 to 97, one per line.	\N	3	draft	2026-12-03 10:36:12.948546
225	23	5	Remove All Digits from a String	Print the string after removing all digits.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: the string with all digits removed.	\N	8	draft	2026-12-03 10:55:38.144465
229	23	9	Swap Character Case	Swap case: uppercase to lowercase and lowercase to uppercase.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: the string with uppercase and lowercase letters swapped.	\N	8	draft	2026-12-03 10:55:38.144465
230	23	10	Shift Each Character by One	Shift each character by 1 (e.g., abc → bcd).	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: each letter shifted by one (z -> a, Z -> A); other characters unchanged.	\N	8	draft	2026-12-03 10:55:38.144465
231	24	1	Print Each Word on a New Line	Print each word of a sentence on a new line.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: each word on its own line.	\N	8	draft	2026-12-03 10:56:32.046709
232	24	2	Count Words with Even Length	Count how many words have even length.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: the number of words with even length.	\N	8	draft	2026-12-03 10:56:32.046709
233	24	3	Find the Longest Word	Find the longest word in a sentence.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: the longest word (the first one if tied).	\N	8	draft	2026-12-03 10:56:32.046709
234	24	4	Find the Shortest Word	Find the shortest word in a sentence.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: the shortest word (the first one if tied).	\N	8	draft	2026-12-03 10:56:32.046709
235	24	5	Swap First and Last Words	Swap first and last words in a sentence.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: the sentence with the first and last words swapped.	\N	8	draft	2026-12-03 10:56:32.046709
236	24	6	Find Words with Same Starting and Ending Letter	Print all words that start and end with the same letter.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: the words that start and end with the same letter, on one line separated by spaces (case-insensitive; single-letter words count).	\N	8	draft	2026-12-03 10:56:32.046709
237	24	7	Count Words Containing the Letter a	Count how many words contain the letter a.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: the number of words containing a or A.	\N	8	draft	2026-12-03 10:56:32.046709
238	24	8	Capitalize the First Letter of Each Word	Capitalize the first letter of each word.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: the sentence with the first letter of each word capitalised and the other letters unchanged.	\N	8	draft	2026-12-03 10:56:32.046709
239	24	9	Convert Sentence to Title Case	Print the sentence in title case (first letter capital, rest lowercase).	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: the sentence with each word starting with a capital letter and the rest lowercase.	\N	8	draft	2026-12-03 10:56:32.046709
240	24	10	Normalize Spaces Between Words	Remove extra spaces between words (normalize spacing).	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: the words separated by exactly one space.	\N	8	draft	2026-12-03 10:56:32.046709
268	27	8	Find the Second Largest Element	Find the second largest element in an array.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the second largest distinct value.	\N	9	draft	2026-12-03 10:58:31.253255
106	11	6	Factorial Using Recursion	Print factorial of a number recursively.	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: a non-negative integer n.\nOutput: n! (0! = 1).	\N	4	draft	2026-12-03 10:47:05.992585
107	11	7	Calculate Power Using Recursion	Calculate power of a number (x^n) using recursion.	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: x n on one line.\nOutput: x raised to the power n.	\N	4	draft	2026-12-03 10:47:05.992585
108	11	8	Find nth Fibonacci Number	Find nth Fibonacci number recursively.	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: an integer n.\nOutput: the nth Fibonacci number, where fib(0) = 0 and fib(1) = 1.	\N	4	draft	2026-12-03 10:47:05.992585
170	17	10	Copy One Array to Another Manually	Copy one array to another manually.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the copied array, on one line.	\N	6	draft	2026-12-03 10:51:50.476891
171	18	1	Check if Two Arrays Are Equal	Compare two arrays and check if they are equal (same elements and order).	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n1; line 2 is array A; line 3 is n2; line 4 is array B.\nOutput: Equal (same elements in the same order) or Not Equal.	\N	7	draft	2026-12-03 10:52:17.019333
172	18	2	Check if Two Arrays Contain the Same Elements	Compare two arrays and check if they contain the same elements (ignore order).	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n1; line 2 is array A; line 3 is n2; line 4 is array B.\nOutput: Same Elements (same values with the same counts, in any order) or Different Elements.	\N	7	draft	2026-12-03 10:52:17.019333
173	18	3	Merge Two Arrays into a Third Array	Merge two arrays into a third array.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n1; line 2 is array A; line 3 is n2; line 4 is array B.\nOutput: array A followed by array B, on one line.	\N	7	draft	2026-12-03 10:52:17.019333
174	18	4	Find Common Elements Between Two Arrays	Find the common elements between two arrays.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n1; line 2 is array A; line 3 is n2; line 4 is array B.\nOutput: the common elements, each printed once, in the order they appear in A.	\N	7	draft	2026-12-03 10:52:17.019333
241	25	1	Find Numbers Divisible by Both 3 and 5	Print all numbers between 1 and N that are divisible by both 3 and 5.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: an integer n.\nOutput: the numbers from 1 to n divisible by both 3 and 5, one per line.	\N	9	draft	2026-12-03 10:57:33.667426
242	25	2	Find Sum of Digits	Find the sum of digits of a number using a loop.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: a non-negative integer.\nOutput: the sum of its digits.	\N	9	draft	2026-12-03 10:57:33.667426
243	25	3	Check Armstrong Number	Check if a number is an Armstrong number.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: a non-negative integer.\nOutput: Armstrong or Not Armstrong (each digit raised to the power of the number of digits).	\N	9	draft	2026-12-03 10:57:33.667426
244	25	4	Print Armstrong Numbers up to 1000	Print all Armstrong numbers between 1 and 1000.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: none.\nOutput: the Armstrong numbers from 1 to 1000, one per line.	\N	9	draft	2026-12-03 10:57:33.667426
245	25	5	Factorial Using Recursion	Find the factorial of a number using recursion.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: a non-negative integer.\nOutput: n! (0! = 1).	\N	9	draft	2026-12-03 10:57:33.667426
246	25	6	Count Even Digits	Count how many even digits a number contains.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: a non-negative integer.\nOutput: the number of even digits (0 counts as even).	\N	9	draft	2026-12-03 10:57:33.667426
186	19	6	Sum Elements Except Largest and Smallest	Find the sum of all elements except the largest and smallest.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the sum of the elements after removing one occurrence of the largest and one of the smallest.	\N	7	draft	2026-12-03 10:52:59.056568
187	19	7	Count Pairs with Given Sum	Count how many pairs of elements have a sum equal to a given number k.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces; line 3 is k.\nOutput: the number of pairs (i < j) whose sum equals k.	\N	7	draft	2026-12-03 10:52:59.056568
188	19	8	Count Elements Greater Than Average	Count how many elements are greater than the average of the array.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the count of elements strictly greater than the average.	\N	7	draft	2026-12-03 10:52:59.056568
189	19	9	Print Frequency of Distinct Elements	Print the frequency of each distinct element.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: one line per distinct value, as value: count, in order of first appearance.	\N	7	draft	2026-12-03 10:52:59.056568
190	19	10	Print Elements That Occur Exactly Once	Print all unique elements (those that occur exactly once).	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the values that occur exactly once, in order of first appearance, on one line.	\N	7	draft	2026-12-03 10:52:59.056568
204	21	4	Find Frequency of Each Character	Find the frequency of each character in a string (without using a map).	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: one line per distinct character, as character: count, in order of first appearance (case-sensitive; spaces ignored).	\N	8	draft	2026-12-03 10:54:50.772338
205	21	5	Count Spaces in a Sentence	Count how many spaces are there in a sentence.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: the number of spaces.	\N	8	draft	2026-12-03 10:54:50.772338
206	21	6	Count Occurrences of a Given Character	Count how many times a given character appears in a string.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: line 1 is the string; line 2 is a single character.\nOutput: the number of times the character appears (case-sensitive).	\N	8	draft	2026-12-03 10:54:50.772338
226	23	6	Remove Duplicate Characters	Remove duplicate characters from a string.	Read the problem carefully. Identify the string operations required. Write a Python program using appropriate string methods and looping logic. Test your solution with different strings, including empty strings and spaces where applicable.\n\nInput: a string on one line.\nOutput: the string with every character that appears more than once removed entirely, e.g. hello -> heo (case-sensitive).	\N	8	draft	2026-12-03 10:55:38.144465
280	28	10	Print Spiral-like Number Pattern	Take n and print an n x n grid filled with the numbers 1 to n*n in a clockwise spiral, starting from the top-left corner.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: a single integer n.\nOutput: n lines, numbers separated by single spaces.\nExample (n = 3):\n1 2 3\n8 9 4\n7 6 5	\N	10	draft	2026-12-03 10:58:59.551327
285	29	5	Count Coin Toss Results	Take the results of n coin tosses (H for heads, T for tails) and count how many times the coin landed on heads and how many on tails.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: line 1 is n; line 2 is the n results separated by spaces (H or T).\nOutput: two lines, "Heads: x" and "Tails: y".\nExample: 5 / H T H H T -> Heads: 3, Tails: 2	\N	10	draft	2026-12-03 10:59:24.643973
53	6	3	Odd Numbers 1 to 100	Print all odd numbers between 1 and 100.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: none.\nOutput: the odd numbers from 1 to 99, one per line.	\N	3	draft	2026-12-03 10:35:46.671939
54	6	4	Countdown 10 to 1	Print numbers from 10 down to 1.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: none.\nOutput: the numbers 10 down to 1, one per line.	\N	3	draft	2026-12-03 10:35:46.671939
55	6	5	Multiplication Table	Print the table of a given number (n × 1 to n × 10).	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: an integer n.\nOutput: 10 lines in the format n x i = result, e.g. 5 x 1 = 5.	\N	3	draft	2026-12-03 10:35:46.671939
247	25	7	Print Prime Numbers up to N	Print all prime numbers between 1 and N.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: an integer n.\nOutput: the prime numbers from 2 to n, one per line.	\N	9	draft	2026-12-03 10:57:33.667426
248	25	8	Reverse a Number	Print the reverse of a number (123 → 321).	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: a non-negative integer.\nOutput: the reversed number without leading zeros, e.g. 1200 -> 21.	\N	9	draft	2026-12-03 10:57:33.667426
56	6	6	Sum of Natural Numbers	Print the sum of first n natural numbers.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: an integer n.\nOutput: the sum 1 + 2 + ... + n.	\N	3	draft	2026-12-03 10:35:46.671939
57	6	7	Sum of Even Numbers	Print the sum of all even numbers up to n.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: an integer n.\nOutput: the sum of all even numbers from 1 to n.	\N	3	draft	2026-12-03 10:35:46.671939
58	6	8	Sum of Odd Numbers	Print the sum of all odd numbers up to n.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: an integer n.\nOutput: the sum of all odd numbers from 1 to n.	\N	3	draft	2026-12-03 10:35:46.671939
59	6	9	Factorial	Print the factorial of a given number.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: a non-negative integer n.\nOutput: n! (0! = 1).	\N	3	draft	2026-12-03 10:35:46.671939
2	1	2	Even or Odd	Check if a number is even or odd.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: an integer.\nOutput: Even or Odd (0 is Even).	\N	1	draft	2026-12-03 10:29:15.383471
3	1	3	Divisible by 5	Check if a number is divisible by 5.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: an integer.\nOutput: Divisible by 5 or Not Divisible by 5.	\N	1	draft	2026-12-03 10:29:15.383471
4	1	4	Divisible by Both 3 and 5	Check if a number is divisible by both 3 and 5.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: an integer.\nOutput: Divisible by both 3 and 5, or Not Divisible by both 3 and 5.	\N	1	draft	2026-12-03 10:29:15.383471
5	1	5	Leap Year	Check if a given year is a leap year.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: a year.\nOutput: Leap Year or Not a Leap Year.	\N	1	draft	2026-12-03 10:29:15.383471
6	1	6	Larger of Two Numbers	Take two numbers and print the larger one.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: two integers on one line, separated by a space.\nOutput: the larger number (if equal, print that number).	\N	1	draft	2026-12-03 10:29:15.383471
7	1	7	Largest of Three Numbers	Take three numbers and print the largest.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: three integers on one line, separated by spaces.\nOutput: the largest number.	\N	1	draft	2026-12-03 10:29:15.383471
8	1	8	Temperature Classification	Take a temperature value and print “Cold”, “Warm”, or “Hot” using range conditions.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: a temperature as an integer.\nOutput: Hot (30 and above), Warm (15-29), or Cold (below 15).	\N	1	draft	2026-12-03 10:29:15.383471
9	1	9	Vowel or Consonant	Take a character and check if it’s a vowel or consonant.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: a single letter (upper or lowercase).\nOutput: Vowel or Consonant.	\N	1	draft	2026-12-03 10:29:15.383471
38	4	8	Weekday or Weekend	Take a weekday number (1–7) and determine if it is a weekday or weekend.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: an integer from 1 to 7 (1 = Monday).\nOutput: Weekday (1-5) or Weekend (6-7).	\N	2	draft	2026-12-03 10:33:33.778317
40	4	10	Password Validation	Take a password string and check basic rules (length ≥ 8 and contains at least one digit).	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: a password on one line.\nOutput: Valid (length at least 8 and contains at least one digit) or Invalid.	\N	2	draft	2026-12-03 10:33:33.778317
41	5	1	Coordinate Axis Check	Take coordinates (x, y) and check if the point lies on the X-axis, Y-axis, or at the origin.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: two integers x y on one line.\nOutput: X-axis, Y-axis, or Origin (Neither if not on an axis).	\N	2	draft	2026-12-03 10:34:01.34763
42	5	2	Pythagorean Triplet	Take three numbers and check if they can form a Pythagorean triplet.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: three integers on one line, in any order.\nOutput: Yes if they form a Pythagorean triplet, otherwise No.	\N	2	draft	2026-12-03 10:34:01.34763
43	5	3	Valid Calendar Date	Take day and month and check if it forms a valid calendar date (ignoring leap years).	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: day and month on one line, e.g. 15 8.\nOutput: Valid or Invalid (February has 28 days).	\N	2	draft	2026-12-03 10:34:01.34763
44	5	4	Clock Angle	Take time (hours and minutes) and print the smaller angle between the hour and minute hands.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: hours and minutes on one line, e.g. 3 30.\nOutput: the smaller angle between the hands, in degrees.	\N	2	draft	2026-12-03 10:34:01.34763
45	5	5	Arithmetic Progression	Take three numbers and check if they are in arithmetic progression.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: three integers on one line.\nOutput: Yes or No.	\N	2	draft	2026-12-03 10:34:01.34763
46	5	6	Geometric Progression	Take three numbers and check if they are in geometric progression.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: three integers on one line.\nOutput: Yes or No.	\N	3	draft	2026-12-03 10:34:01.34763
47	5	7	Digit Sum Comparison	Take a 3-digit number and check if the sum of the first and last digit equals the middle digit.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: a 3-digit integer.\nOutput: Yes if first digit + last digit equals the middle digit, otherwise No.	\N	3	draft	2026-12-03 10:34:01.34763
48	5	8	Digit Sum and Product	Take an integer (1–9999) and check if the sum of its digits is greater than the product of its digits.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: an integer from 1 to 9999.\nOutput: Yes if the sum of digits is greater than the product of digits, otherwise No.	\N	3	draft	2026-12-03 10:34:01.34763
49	5	9	Compare Two Calendar Dates	Take two dates (day and month) and determine which one comes first in the calendar.	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: day1 month1 day2 month2 on one line, e.g. 15 3 20 5.\nOutput: First Date, Second Date, or Same Date.	\N	3	draft	2026-12-03 10:34:01.34763
50	5	10	Century Calculator	Take a year and print the corresponding century (e.g., “19th century”, “20th century”).	Read the problem carefully. Identify the required input and expected output. Write a Python program to solve the given problem. Test your solution with different inputs and check the output.\n\nInput: a year.\nOutput: the century, e.g. 20th century (years 1901-2000 are the 20th century).	\N	3	draft	2026-12-03 10:34:01.34763
60	6	10	Product of Digits	Print the product of digits of a given number.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: a non-negative integer.\nOutput: the product of its digits.	\N	3	draft	2026-12-03 10:35:46.671939
61	7	1	Count Digits	Count the number of digits in a given number.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: a non-negative integer.\nOutput: the number of digits (0 has 1 digit).	\N	3	draft	2026-12-03 10:36:12.948546
62	7	2	Reverse a Number	Print the reverse of a given number.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: a non-negative integer.\nOutput: the reversed number without leading zeros, e.g. 1200 -> 21.	\N	3	draft	2026-12-03 10:36:12.948546
63	7	3	Number Palindrome	Check if a number is a palindrome.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: a non-negative integer.\nOutput: Palindrome or Not Palindrome.	\N	3	draft	2026-12-03 10:36:12.948546
64	7	4	Sum of Digits	Find the sum of digits of a number.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: a non-negative integer.\nOutput: the sum of its digits.	\N	3	draft	2026-12-03 10:36:12.948546
65	7	5	Armstrong Number	Check if a number is an Armstrong number.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: a positive integer.\nOutput: Armstrong or Not Armstrong (each digit raised to the power of the number of digits).	\N	3	draft	2026-12-03 10:36:12.948546
91	9	1	Print a Single Star (*)	Print a single star (*) character.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: none.\nOutput: a single *	\N	1	draft	2026-12-03 10:45:41.445982
92	9	2	Print Four Stars (****)	Print four star (*) characters on the same line.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: none.\nOutput: **** on one line.	\N	1	draft	2026-12-03 10:45:41.445982
93	9	3	Print n Stars on Same Line	Print n star (*) characters on the same line.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: an integer n.\nOutput: n stars on one line, with no spaces.	\N	1	draft	2026-12-03 10:45:41.445982
94	9	4	Print Square of Stars	Print a square pattern of stars with n rows and n columns.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: an integer n.\nOutput: n lines, each with n stars.	\N	2	draft	2026-12-03 10:45:41.445982
95	9	5	Print an Increasing Triangle of Stars	Print an increasing triangle pattern of stars.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: an integer n.\nOutput: n lines; line i has i stars.	\N	2	draft	2026-12-03 10:45:41.445982
96	9	6	Print a Right-Aligned Triangle of Stars	Print a right-aligned triangle pattern of stars.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: an integer n.\nOutput: n lines; line i has (n - i) spaces followed by i stars.	\N	3	draft	2026-12-03 10:45:41.445982
97	9	7	Print Stars in Even Numbers	Print stars in rows containing 2, 4, 6, 8, and 10 stars.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: none.\nOutput: 5 lines with 2, 4, 6, 8 and 10 stars.	\N	4	draft	2026-12-03 10:45:41.445982
98	9	8	Print Stars in Odd Numbers	Print stars in rows containing 1, 3, 5, 7, and 9 stars.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: none.\nOutput: 5 lines with 1, 3, 5, 7 and 9 stars.	\N	4	draft	2026-12-03 10:45:41.445982
99	9	9	Print a Centered Pyramid of Stars	Print a centered pyramid pattern of stars.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: an integer n.\nOutput: n lines; line i has (n - i) spaces followed by (2i - 1) stars.	\N	5	draft	2026-12-03 10:45:41.445982
86	10	6	Binary Representation with Even Ones	Print all numbers from 1 to n whose binary representation has an even number of 1s.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: an integer n.\nOutput: the numbers from 1 to n with an even number of 1s in binary, one per line.	\N	4	draft	2026-12-03 10:42:03.520998
87	10	7	Square Number Pattern	Print a pattern where each row i prints i*i.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: an integer n.\nOutput: for each row i from 1 to n, the value i*i, one per line.	\N	4	draft	2026-12-03 10:42:03.520998
88	10	8	Factorials from 1 to n	Print the factorial of each number from 1 to n.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: an integer n.\nOutput: the factorials of 1 to n, one per line.	\N	4	draft	2026-12-03 10:42:03.520998
101	11	1	Print Numbers from 1 to n Using Recursion	Print numbers from 1 to n using recursion.	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: an integer n.\nOutput: the numbers 1 to n, one per line.	\N	4	draft	2026-12-03 10:47:05.992585
102	11	2	Print Numbers from n Down to 1 Using Recursion	Print numbers from n down to 1 using recursion.	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: an integer n.\nOutput: the numbers n down to 1, one per line.	\N	4	draft	2026-12-03 10:47:05.992585
103	11	3	Print Even Numbers Using Recursion	Print only even numbers from 1 to n recursively.	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: an integer n.\nOutput: the even numbers from 2 to n, one per line.	\N	4	draft	2026-12-03 10:47:05.992585
104	11	4	Print Odd Numbers Using Recursion	Print only odd numbers from 1 to n recursively.	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: an integer n.\nOutput: the odd numbers from 1 to n, one per line.	\N	4	draft	2026-12-03 10:47:05.992585
68	7	8	Prime Number Check	Check if a number is prime or not.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: a positive integer.\nOutput: Prime or Not Prime (1 is Not Prime).	\N	3	draft	2026-12-03 10:36:12.948546
69	7	9	Fibonacci Series	Print Fibonacci series up to n terms.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: an integer n.\nOutput: the first n Fibonacci terms starting 0, 1, one per line.	\N	3	draft	2026-12-03 10:36:12.948546
70	7	10	Sum of Fibonacci Series	Print sum of first n terms of Fibonacci series.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: an integer n.\nOutput: the sum of the first n Fibonacci terms (starting 0, 1).	\N	3	draft	2026-12-03 10:36:12.948546
71	8	1	Squares from 1 to n	Print the squares of numbers from 1 to n.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: an integer n.\nOutput: the squares of 1 to n, one per line.	\N	3	draft	2026-12-03 10:36:47.72181
72	8	2	Cubes from 1 to n	Print cubes of numbers from 1 to n.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: an integer n.\nOutput: the cubes of 1 to n, one per line.	\N	3	draft	2026-12-03 10:36:47.72181
73	8	3	Numbers Divisible by 7	Print all numbers between a and b divisible by 7.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: two integers a b on one line.\nOutput: the numbers from a to b (inclusive) divisible by 7, one per line.	\N	3	draft	2026-12-03 10:36:47.72181
74	8	4	HCF or GCD Using Loops	Find HCF (GCD) of two numbers using loops.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: two positive integers on one line.\nOutput: their GCD.	\N	3	draft	2026-12-03 10:36:47.72181
75	8	5	LCM Using Loops	Find LCM of two numbers using loops.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: two positive integers on one line.\nOutput: their LCM.	\N	3	draft	2026-12-03 10:36:47.72181
76	8	6	Factors of a Number	Print all factors of a given number.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: a positive integer.\nOutput: its factors in ascending order, one per line.	\N	3	draft	2026-12-03 10:36:47.72181
77	8	7	Sum of Factors	Find the sum of all factors of a number.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: a positive integer.\nOutput: the sum of all its factors, including the number itself.	\N	3	draft	2026-12-03 10:36:47.72181
78	8	8	Strong Number	Check if a number is a strong number (sum of factorials of digits = number).	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: a positive integer.\nOutput: Strong or Not Strong.	\N	3	draft	2026-12-03 10:36:47.72181
79	8	9	Arithmetic Progression Series	Print first n terms of an arithmetic progression (a, d).	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: a d n on one line (first term, common difference, number of terms).\nOutput: the n terms, one per line.	\N	3	draft	2026-12-03 10:36:47.72181
80	8	10	Geometric Progression Series	Print first n terms of a geometric progression (a, r).	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: a r n on one line (first term, common ratio, number of terms).\nOutput: the n terms, one per line.	\N	3	draft	2026-12-03 10:36:47.72181
81	10	1	Even Digit Sum Numbers	Print all numbers whose sum of digits is even (1–100).	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: none.\nOutput: the numbers from 1 to 100 whose digit sum is even, one per line.	\N	4	draft	2026-12-03 10:37:16.489301
82	10	2	Divisible by 7 but Not 5	Count how many numbers between 1–500 are divisible by 7 but not by 5.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: none.\nOutput: the count as a single integer.	\N	4	draft	2026-12-03 10:37:16.489301
83	10	3	Palindrome Numbers 1 to 500	Print all numbers that are palindromes between 1–500.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: none.\nOutput: the palindrome numbers from 1 to 500, one per line.	\N	4	draft	2026-12-03 10:37:16.489301
84	10	4	Digit Sum Multiple of 3	Print numbers between 1–100 whose digits add up to a multiple of 3.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: none.\nOutput: the numbers from 1 to 100 whose digit sum is a multiple of 3, one per line.	\N	4	draft	2026-12-03 10:37:16.489301
85	10	5	Find Smallest and Largest Digit	Find the smallest and largest digit in a given number.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: a non-negative integer.\nOutput: two lines, Smallest: x and Largest: y.	\N	4	draft	2026-12-03 10:42:03.520998
89	10	9	Separate Odd and Even Digit Sums	Print the sum of all odd digits and even digits separately in a number.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: a non-negative integer.\nOutput: two lines, Odd Sum: x and Even Sum: y.	\N	4	draft	2026-12-03 10:42:03.520998
90	10	10	Sum of Non-zero Inputs	Take 5 numbers as input. If the user enters 0, skip it using continue. At the end, print the sum of all non-zero numbers entered.	Read the problem carefully. Identify the required input and expected output. Write a Python program using appropriate looping logic to solve the problem. Test your solution with different inputs and check the output.\n\nInput: five integers on one line.\nOutput: the sum of the non-zero numbers.	\N	4	draft	2026-12-03 10:42:03.520998
105	11	5	Sum of First n Natural Numbers	Print sum of first n natural numbers recursively.	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: an integer n.\nOutput: the sum 1 + 2 + ... + n.	\N	4	draft	2026-12-03 10:47:05.992585
141	15	1	Input and Print Array Elements	Input n and take n integers into an array; print them.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the elements on one line, separated by spaces.	\N	6	draft	2026-12-03 10:49:10.979376
142	15	2	Sum of Array Elements	Find the sum of all elements in an array.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the sum of the elements.	\N	6	draft	2026-12-03 10:49:10.979376
143	15	3	Average of Array Elements	Find the average of array elements.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the average to 2 decimal places, e.g. 2.50.	\N	6	draft	2026-12-03 10:49:10.979376
144	15	4	Maximum Element in an Array	Find the maximum element in an array.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the maximum element.	\N	6	draft	2026-12-03 10:49:10.979376
145	15	5	Minimum Element in an Array	Find the minimum element in an array.	Read the problem carefully. Identify the array elements and expected output. Write a Python program using appropriate list operations and looping logic. Test your solution with different arrays, including empty and boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the minimum element.	\N	6	draft	2026-12-03 10:49:10.979376
109	11	9	Print Fibonacci Series Using Recursion	Print Fibonacci series up to n terms recursively.	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: an integer n.\nOutput: the first n Fibonacci terms starting 0, 1, one per line.	\N	4	draft	2026-12-03 10:47:05.992585
110	11	10	Sum of Digits Using Recursion	Find sum of digits of a number recursively.	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: a non-negative integer.\nOutput: the sum of its digits.	\N	4	draft	2026-12-03 10:47:05.992585
111	12	1	Count Digits Using Recursion	Count the number of digits in a number recursively.	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: a non-negative integer.\nOutput: the number of digits (0 has 1 digit).	\N	5	draft	2026-12-03 10:47:35.756203
112	12	2	Reverse a Number Using Recursion	Reverse a number recursively.	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: a non-negative integer.\nOutput: the reversed number without leading zeros, e.g. 1200 -> 21.	\N	5	draft	2026-12-03 10:47:35.756203
113	12	3	Check Number Palindrome Using Recursion	Check if a number is a palindrome using recursion.	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: a non-negative integer.\nOutput: Palindrome or Not Palindrome.	\N	5	draft	2026-12-03 10:47:35.756203
114	12	4	Product of Digits Using Recursion	Find product of digits of a number recursively.	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: a non-negative integer.\nOutput: the product of its digits.	\N	5	draft	2026-12-03 10:47:35.756203
115	12	5	Find GCD Using Euclids Algorithm	Find GCD (HCF) of two numbers using Euclid’s algorithm recursively.	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: two positive integers on one line.\nOutput: their GCD.	\N	5	draft	2026-12-03 10:47:35.756203
116	12	6	Convert Number to Binary Using Recursion	Convert a number to binary recursively.	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: a positive integer.\nOutput: its binary representation, e.g. 10 -> 1010.	\N	5	draft	2026-12-03 10:47:35.756203
117	12	7	Print Digits in Words Using Recursion	Print digits of a number in words recursively (e.g., 123 → one two three).	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: a non-negative integer.\nOutput: its digits as lowercase words separated by spaces, e.g. 123 -> one two three.	\N	5	draft	2026-12-03 10:47:35.756203
118	12	8	Sum of First n Even Numbers	Calculate the sum of first n even numbers recursively.	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: an integer n.\nOutput: the sum of the first n even numbers (2 + 4 + ... + 2n).	\N	5	draft	2026-12-03 10:47:35.756203
119	12	9	Sum of First n Odd Numbers	Calculate the sum of first n odd numbers recursively.	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: an integer n.\nOutput: the sum of the first n odd numbers (1 + 3 + ... + (2n - 1)).	\N	5	draft	2026-12-03 10:47:35.756203
120	12	10	Find nCr Using Recursion	Find nCr (Combination formula) recursively using Pascal’s relation.	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: n r on one line.\nOutput: the value of nCr.	\N	5	draft	2026-12-03 10:47:35.756203
121	13	1	Print a Line of n Stars Recursively	Print a line of n stars recursively.	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: an integer n.\nOutput: n stars on one line, with no spaces.	\N	5	draft	2026-12-03 10:48:05.386274
122	13	2	Print a Square of Stars Recursively	Print a square of stars recursively (n×n).	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: an integer n.\nOutput: n lines, each with n stars.	\N	5	draft	2026-12-03 10:48:05.386274
123	13	3	Print a Triangle of Stars Top-down	Print a triangle of stars recursively (top-down).	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: an integer n.\nOutput: n lines; line i has i stars (1, 2, ..., n).	\N	5	draft	2026-12-03 10:48:05.386274
124	13	4	Print a Triangle of Stars Bottom-up	Print a triangle of stars recursively (bottom-up).	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: an integer n.\nOutput: n lines; the first line has n stars, decreasing by one each line.	\N	5	draft	2026-12-03 10:48:05.386274
125	13	5	Print Number Pattern Recursively	Print pattern of numbers recursively (1 to n each row).	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: an integer n.\nOutput: n lines; line i has the numbers 1 to i separated by spaces.	\N	5	draft	2026-12-03 10:48:05.386274
126	13	6	Print Reverse Triangle Recursively	Print reverse triangle pattern recursively.	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: an integer n.\nOutput: n lines; the first line has n stars, decreasing by one each line.	\N	5	draft	2026-12-03 10:48:05.386274
127	13	7	Print Multiplication Table Recursively	Print multiplication table of n recursively.	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: an integer n.\nOutput: 10 lines in the format n x i = result, e.g. 3 x 1 = 3.	\N	5	draft	2026-12-03 10:48:05.386274
128	13	8	Print Increasing and Decreasing Numbers	Print numbers in increasing and decreasing order in same function.	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: an integer n.\nOutput: the numbers 1 to n, then n down to 1, one per line (n = 3 gives 1 2 3 3 2 1).	\N	5	draft	2026-12-03 10:48:05.386274
129	13	9	Print Sum of Series with Each Step	Print sum of series 1 + 2 + 3 + ... + n recursively and display each step.	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: an integer n.\nOutput: n lines; line i shows the series up to i and its sum, e.g. 1 + 2 = 3.	\N	5	draft	2026-12-03 10:48:05.386274
130	13	10	Print Character Pattern Recursively	Print pattern of characters (A, AB, ABC, ...) recursively.	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: an integer n.\nOutput: n lines; line i has the first i letters: A, AB, ABC, ...	\N	5	draft	2026-12-03 10:48:05.386274
131	14	1	Reverse a String Using Recursion	Reverse a string using recursion.	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: a string on one line.\nOutput: the string reversed.	\N	5	draft	2026-12-03 10:48:32.051181
132	14	2	Check String Palindrome Using Recursion	Check if a string is palindrome using recursion.	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: a string on one line.\nOutput: Palindrome or Not Palindrome (case-sensitive).	\N	5	draft	2026-12-03 10:48:32.051181
133	14	3	Count Vowels Using Recursion	Count vowels in a string recursively.	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: a string on one line.\nOutput: the number of vowels (upper or lowercase).	\N	5	draft	2026-12-03 10:48:32.051181
134	14	4	Remove Spaces Using Recursion	Remove all spaces from a string recursively.	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: a string on one line.\nOutput: the string with all spaces removed.	\N	5	draft	2026-12-03 10:48:32.051181
135	14	5	Replace Character Using Recursion	Replace all occurrences of a character (say a → x) recursively.	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: line 1 is the string; line 2 is the old and new characters separated by a space, e.g. a x.\nOutput: the string with every old character replaced by the new one.	\N	5	draft	2026-12-03 10:48:32.051181
136	14	6	Remove Character Using Recursion	Remove all occurrences of a character from a string recursively.	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: line 1 is the string; line 2 is the character to remove.\nOutput: the string with every occurrence of that character removed.	\N	5	draft	2026-12-03 10:48:32.051181
137	14	7	Print Characters Using Recursion	Print all characters of a string one by one recursively.	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: a string on one line.\nOutput: each character on its own line.	\N	5	draft	2026-12-03 10:48:32.051181
138	14	8	Print String in Reverse Using Recursion	Print the string in reverse order recursively (without using loops).	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: a string on one line.\nOutput: the string reversed.	\N	5	draft	2026-12-03 10:48:32.051181
139	14	9	Convert String to Uppercase Using Recursion	Convert a string to uppercase recursively.	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: a string on one line.\nOutput: the string in uppercase.	\N	5	draft	2026-12-03 10:48:32.051181
140	14	10	Count Consonants and Vowels Using Recursion	Count consonants and vowels separately using recursion.	Read the problem carefully. Identify the base case and recursive case. Write a Python recursive function to solve the problem. Test your solution with different inputs, including boundary cases.\n\nInput: a string on one line.\nOutput: two lines, Vowels: x and Consonants: y (letters only, case-insensitive).	\N	5	draft	2026-12-03 10:48:32.051181
249	25	9	Check Number Palindrome	Check if a number is palindrome (121 → true).	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: a non-negative integer.\nOutput: true if it is a palindrome, otherwise false.	\N	9	draft	2026-12-03 10:57:33.667426
250	25	10	Check Perfect Number	Check if a number is perfect (sum of factors equals number).	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: a non-negative integer.\nOutput: Perfect or Not Perfect (sum of factors excluding the number itself).	\N	9	draft	2026-12-03 10:57:33.667426
253	26	3	Reverse Words with Even Length	Reverse words in a string if their length is even.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: a string on one line.\nOutput: the sentence with every even-length word reversed and the other words unchanged.	\N	9	draft	2026-12-03 10:58:05.718347
254	26	4	Replace Vowels with Their Positions	Replace every vowel in a string with its position (a=1, e=2...).	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: a string on one line.\nOutput: the string with every vowel replaced by its position: a=1, e=2, i=3, o=4, u=5 (case-insensitive).	\N	9	draft	2026-12-03 10:58:05.718347
255	26	5	Print Repeated Characters	Print characters that appear more than once without using a map.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: a string on one line.\nOutput: the characters that appear more than once, each printed once, in order of first appearance, separated by spaces (case-sensitive; spaces ignored).	\N	9	draft	2026-12-03 10:58:05.718347
256	26	6	Count Words with Same First and Last Letter	Count words that start and end with the same letter.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: a string on one line.\nOutput: the number of words that start and end with the same letter (case-insensitive).	\N	9	draft	2026-12-03 10:58:05.718347
257	26	7	Toggle Case of Alternate Words	Toggle case for every alternate word in a sentence.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: a string on one line.\nOutput: the sentence with the case toggled in the 2nd, 4th, 6th, ... words; the other words unchanged.	\N	9	draft	2026-12-03 10:58:05.718347
258	26	8	Check Whether Two Strings Are Rotations	Check if two strings are rotations of each other.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: two strings, one per line.\nOutput: Yes if one string is a rotation of the other, otherwise No.	\N	9	draft	2026-12-03 10:58:05.718347
259	26	9	Find Word with Maximum Vowels	Find the word with maximum vowels in a sentence.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: a string on one line.\nOutput: the word with the most vowels (the first one if tied; case-insensitive).	\N	9	draft	2026-12-03 10:58:05.718347
260	26	10	Remove Duplicate Words	Remove duplicate words from a sentence.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: a string on one line.\nOutput: the sentence keeping only the first occurrence of each word (case-sensitive).	\N	9	draft	2026-12-03 10:58:05.718347
261	27	1	Find Maximum and Minimum in an Array	Find the maximum and minimum element in an array.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: two lines, Max: x and Min: y.	\N	9	draft	2026-12-03 10:58:31.253255
262	27	2	Count Positive Negative and Zero Elements	Count how many positive, negative, and zero elements are in an array.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: three lines, Positive: x, Negative: y and Zero: z.	\N	9	draft	2026-12-03 10:58:31.253255
263	27	3	Print Unique Array Elements	Print all unique elements from an array.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: each distinct value printed once, in order of first appearance, on one line.	\N	9	draft	2026-12-03 10:58:31.253255
264	27	4	Reverse an Array In-place	Reverse an array in-place.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the reversed array, on one line.	\N	9	draft	2026-12-03 10:58:31.253255
265	27	5	Move All Zeros to the End	Shift all zeros to the end of the array.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the non-zero elements in their original order, followed by all the zeros, on one line.	\N	9	draft	2026-12-03 10:58:31.253255
266	27	6	Count Even Elements at Even Indices	Count how many elements are even at an even index.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the count of even elements at even (0-based) indices.	\N	9	draft	2026-12-03 10:58:31.253255
267	27	7	Merge Two Arrays	Merge two arrays into one.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: line 1 is n1; line 2 is array A; line 3 is n2; line 4 is array B.\nOutput: array A followed by array B, on one line.	\N	9	draft	2026-12-03 10:58:31.253255
269	27	9	Rotate Array Right by One Position	Rotate an array by one position to the right.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the array rotated right by one position, on one line.	\N	9	draft	2026-12-03 10:58:31.253255
270	27	10	Sum Elements at Odd Indices	Find the sum of all elements at odd indices.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the sum of the elements at odd (0-based) indices.	\N	9	draft	2026-12-03 10:58:31.253255
271	28	1	Print a 10x10 Multiplication Grid	Print a multiplication table in a formatted grid (10x10).	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: none.\nOutput: 10 lines; line i has i x 1 to i x 10 separated by single spaces.	\N	10	draft	2026-12-03 10:58:59.551327
272	28	2	Find Array Pairs with a Given Sum	Print all pairs in an array whose sum equals a given number.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces; line 3 is k.\nOutput: each pair (i < j) whose sum equals k, as a b, one pair per line in index order.	\N	10	draft	2026-12-03 10:58:59.551327
273	28	3	Print All Subarrays	Print all subarrays of a given array.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: every subarray on its own line, elements separated by spaces, ordered by start index and then by length.	\N	10	draft	2026-12-03 10:58:59.551327
274	28	4	Check Whether an Array Is Sorted	Check if an array is sorted in ascending or descending order.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: Ascending, Descending, or Not Sorted.	\N	10	draft	2026-12-03 10:58:59.551327
275	28	5	Count Consecutive Occurrences	Count how many times a number appears consecutively in an array.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces; line 3 is x.\nOutput: the length of the longest run of consecutive x values (0 if x does not appear).	\N	10	draft	2026-12-03 10:58:59.551327
276	28	6	Find Matching Character Pairs	Find all pairs of characters in a string that are the same using nested loops.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: a string on one line.\nOutput: the number of position pairs (i < j) that hold the same character.	\N	10	draft	2026-12-03 10:58:59.551327
277	28	7	Print Increasing Character Pattern	Print pattern of increasing characters (A, AB, ABC...).	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: an integer n.\nOutput: n lines; line i has the first i letters: A, AB, ABC, ...	\N	10	draft	2026-12-03 10:58:59.551327
278	28	8	Print Pascal Triangle	Print Pascal’s triangle up to N rows.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: an integer n.\nOutput: the first n rows of Pascal's triangle, numbers separated by spaces, left-aligned.	\N	10	draft	2026-12-03 10:58:59.551327
279	28	9	Generate Fibonacci Series Using Recursion	Generate Fibonacci series up to N using recursion.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: an integer n.\nOutput: the Fibonacci numbers less than or equal to n, starting 0, 1, one per line.	\N	10	draft	2026-12-03 10:58:59.551327
281	29	1	Count Students Who Passed	Given marks of students, find how many passed (>= 40).	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the number of students with marks 40 or above.	\N	10	draft	2026-12-03 10:59:24.643973
282	29	2	Count Adults Minors and Seniors	Take age inputs and count how many are adults, minors, and seniors.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: three lines, Adults: x (18-59), Minors: y (under 18) and Seniors: z (60 and above).	\N	10	draft	2026-12-03 10:59:24.643973
283	29	3	Validate a Password	Validate a password: at least one uppercase, lowercase, digit, and special character.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: a string on one line.\nOutput: Valid (has at least one uppercase letter, lowercase letter, digit and special character) or Invalid.	\N	10	draft	2026-12-03 10:59:24.643973
284	29	4	Simulate a Simple Calculator	Simulate a simple calculator using switch-case.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: a op b on one line, e.g. 10 + 5 (op is +, -, * or /).\nOutput: the integer result (/ is integer division).	\N	10	draft	2026-12-03 10:59:24.643973
286	29	6	Find Frequency of Each Digit	Print frequency of each digit in a number.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: a non-negative integer.\nOutput: one line per digit that appears, as digit: count, in ascending order of digit.	\N	10	draft	2026-12-03 10:59:24.643973
287	29	7	Find Common Elements in Two Arrays	Find common elements between two arrays.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: line 1 is n1; line 2 is array A; line 3 is n2; line 4 is array B.\nOutput: the common elements, each printed once, in the order they appear in A.	\N	10	draft	2026-12-03 10:59:24.643973
288	29	8	Find Common Characters in Two Strings	Print characters that are common in two strings.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: two strings, one per line.\nOutput: the characters common to both strings, each printed once, in the order of string 1, separated by spaces (case-sensitive; spaces ignored).	\N	10	draft	2026-12-03 10:59:24.643973
289	29	9	Count Prime Numbers in an Array	Count how many prime numbers are there in an array.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: line 1 is n; line 2 is n integers separated by spaces.\nOutput: the count of prime numbers (0, 1 and negatives are not prime).	\N	10	draft	2026-12-03 10:59:24.643973
290	29	10	Print Palindromic Words	Print all palindromic words from a sentence.	Read the problem carefully. Identify the logical steps needed to solve it. Write a Python program using suitable conditions, loops, functions, strings or list operations. Test your solution with different inputs, including boundary cases where applicable.\n\nInput: a string on one line.\nOutput: the palindromic words in their original order, separated by spaces (case-insensitive).	\N	10	draft	2026-12-03 10:59:24.643973
\.


--
-- TOC entry 5143 (class 0 OID 16530)
-- Dependencies: 238
-- Data for Name: hints; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.hints (hint_id, challenge_id, hint_number, hint_text) FROM stdin;
\.


--
-- TOC entry 5135 (class 0 OID 16444)
-- Dependencies: 230
-- Data for Name: levels; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.levels (level_id, phase_id, level_number, level_name, description) FROM stdin;
1	1	1	Simple Conditions (Getting started)	Basic conditional statements.
2	1	2	Nested If & Multiple Conditions	Nested and multiple conditions.
3	1	3	Math and Number Logic	Mathematical and number-based logic.
4	1	4	Logical Operators & Compound Statements	Logical operators and compound conditions.
5	1	5	Creative / Tricky Logical Scenarios	Creative conditional problem solving.
6	2	1	Basic Looping (Introductory)	Fundamental loop operations.
7	2	2	Number-based Looping Logic	Number problems using loops.
8	2	3	Mathematical & Logical Patterns	Mathematical series and logical patterns.
9	2	4	Pattern Printing (Stars & Numbers)	Pattern printing practice; questions are referenced in a separate PDF.
10	2	5	Logical Loop Combinations	Combined logical and looping problems.
11	3	1	Foundation of Recursion (Base + Recursive Case)	Recursive fundamentals and base cases.
12	3	2	Number-based Recursive Thinking	Number problems using recursion.
13	3	3	Pattern & Printing Problems	Pattern generation using recursion.
14	3	4	String-based Recursion	String operations using recursion.
15	4	1	Fundamentals of Arrays	Array basics and traversal.
16	4	2	Searching & Counting Logic	Searching and counting array elements.
17	4	3	Transformation & Manipulation	Array transformation and manipulation.
18	4	4	Aggregate & Comparative Thinking	Array comparison and aggregation.
19	4	5	Logical & Applied Array Problems	Applied array logic.
20	5	1	Category 1: Basic String Handling	Basic string operations.
21	5	2	Category 2: Counting & Character Analysis	Character counting and analysis.
22	5	3	Category 3: Reversing & Palindromic Thinking	String reversal and palindrome problems.
23	5	4	Category 4: Character & Word Manipulation	Character and word manipulation.
24	5	5	Category 5: Word-level Thinking	Word-based string problems.
25	6	1	Category 1: Number-Based Logical Combinations	Combined number-based problems.
26	6	2	Category 2: String + Logic Mix	Combined string and logical problems.
27	6	3	Category 3: Array + Looping Logic	Array problems involving loops.
28	6	4	Category 4: Nested Logic & Pattern Flow	Nested logic and pattern problems.
29	6	5	Category 5: Applied Reasoning & Real-Life Logic	Applied reasoning problems.
\.


--
-- TOC entry 5133 (class 0 OID 16424)
-- Dependencies: 228
-- Data for Name: phases; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.phases (phase_id, subject_id, phase_number, phase_name, description) FROM stdin;
1	1	1	Conditional Thinking	Learn decision-making using if, else, and conditional statements.
2	1	2	Looping and Patterns	Practice loops and pattern-based logical problems.
3	1	3	Recursion	Solve problems by using recursive function calls.
4	1	4	Basic Arrays	Learn array and list-based problem solving.
5	1	5	Strings	Practice string manipulation and logical problems.
6	1	6	Mixed Logical Challenges	Solve mixed problems using different Python concepts.
\.


--
-- TOC entry 5131 (class 0 OID 16411)
-- Dependencies: 226
-- Data for Name: subjects; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.subjects (subject_id, subject_name, description) FROM stdin;
1	Python Programming	Learn Python programming through logical thinking, problem-solving, and coding challenges.
\.


--
-- TOC entry 5141 (class 0 OID 16509)
-- Dependencies: 236
-- Data for Name: test_cases; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.test_cases (test_case_id, challenge_id, test_case_number, input_data, expected_output, is_hidden) FROM stdin;
1	1	1	5	Positive	f
2	1	2	-8	Negative	f
3	1	3	0	Zero	f
4	2	1	4	Even	f
5	2	2	7	Odd	f
6	2	3	0	Even	f
7	3	1	10	Divisible by 5	f
8	3	2	12	Not Divisible by 5	f
9	3	3	0	Divisible by 5	f
10	4	1	15	Divisible by both 3 and 5	f
11	4	2	9	Not Divisible by both 3 and 5	f
12	4	3	10	Not Divisible by both 3 and 5	f
13	5	1	2024	Leap Year	f
14	5	2	2023	Not a Leap Year	f
15	5	3	1900	Not a Leap Year	f
16	6	1	10 20	20	f
17	6	2	30 15	30	f
18	6	3	15 15	15	f
19	7	1	10 25 15	25	f
20	7	2	10 15 30	30	f
21	7	3	20 20 20	20	f
22	8	1	35	Hot	f
23	8	2	25	Warm	f
24	8	3	10	Cold	f
25	9	1	a	Vowel	f
26	9	2	b	Consonant	f
27	9	3	E	Vowel	f
28	10	1	A	Uppercase	f
29	10	2	z	Lowercase	f
30	10	3	5	Digit	f
31	10	4	#	Special Character	t
32	11	1	3 4 5	Valid	f
33	11	2	1 2 3	Invalid	f
34	11	3	7 10 5	Valid	t
35	12	1	5 5 5	Equilateral	f
36	12	2	5 5 8	Isosceles	f
37	12	3	3 4 5	Scalene	t
38	13	1	95	A	f
39	13	2	72	C	f
40	13	3	59	F	t
41	14	1	5 20	Multiple	f
42	14	2	20 5	Multiple	f
43	14	3	7 3	Not Multiple	t
44	15	1	8	Good Morning	f
45	15	2	18	Good Evening	f
46	15	3	23	Good Night	t
47	16	1	20	Eligible	f
48	16	2	16	Not Eligible	f
49	16	3	18	Eligible	t
50	17	1	4 8	Both Even	f
51	17	2	3 7	Both Odd	f
52	17	3	4 7	One Even One Odd	t
53	18	1	c	Between a and m	f
54	18	2	x	Between n and z	f
55	18	3	m	Between a and m	t
56	19	1	1	Monday	f
57	19	2	5	Friday	f
58	19	3	7	Sunday	t
59	20	1	1	31	f
60	20	2	2	28	f
61	20	3	4	30	t
62	21	1	123	Distinct	f
63	21	2	121	Not Distinct	f
64	21	3	907	Distinct	t
65	22	1	192	Largest	f
66	22	2	915	Smallest	f
67	22	3	345	Neither	t
68	23	1	1231	Equal	f
69	23	2	1234	Not Equal	f
70	23	3	9009	Equal	t
71	24	1	7	Single-digit	f
72	24	2	42	Double-digit	f
73	24	3	1234	Multi-digit	t
74	25	1	14	Yes	f
75	25	2	27	Yes	f
76	25	3	23	No	t
77	26	1	3 4	First Quadrant	f
78	26	2	-3 -7	Third Quadrant	f
79	26	3	4 -6	Fourth Quadrant	t
80	27	1	2600	Yes	f
81	27	2	750	No	f
82	27	3	100	Yes	t
83	28	1	500	In Range	f
84	28	2	99	Out of Range	f
85	28	3	999	In Range	t
86	29	1	60 70	50	f
87	29	2	90 45	45	f
88	29	3	100 30	50	t
89	30	1	16	Perfect Square	f
90	30	2	20	Not Perfect Square	f
91	30	3	1	Perfect Square	t
92	31	1	g	Letter	f
93	31	2	8	Digit	f
94	31	3	$	Neither	t
95	32	1	9	Fizz	f
96	32	2	10	Buzz	f
97	32	3	15	FizzBuzz	t
98	33	1	3 9 5	5	f
99	33	2	10 2 7	7	f
100	33	3	4 4 8	4	t
101	34	1	9 30	AM	f
102	34	2	14 15	PM	f
103	34	3	12 0	PM	t
104	35	1	600000 30	Eligible	f
105	35	2	400000 30	Not Eligible	f
106	35	3	600000 17	Not Eligible	t
107	36	1	20 30	Yes	f
108	36	2	-5 30	No	f
109	36	3	60 50	No	t
110	37	1	0	Zero	f
111	37	2	7	Seven	f
112	37	3	9	Nine	t
113	38	1	3	Weekday	f
114	38	2	6	Weekend	f
115	38	3	7	Weekend	t
116	39	1	50	250	f
117	39	2	150	850	f
118	39	3	250	1700	t
119	40	1	abc12345	Valid	f
120	40	2	abcdefgh	Invalid	f
121	40	3	abc1	Invalid	t
122	41	1	5 0	X-axis	f
123	41	2	0 -3	Y-axis	f
124	41	3	0 0	Origin	t
125	42	1	3 4 5	Yes	f
126	42	2	2 3 4	No	f
127	42	3	13 5 12	Yes	t
128	43	1	15 8	Valid	f
129	43	2	31 4	Invalid	f
130	43	3	29 2	Invalid	t
131	44	1	3 0	90	f
132	44	2	3 30	75	f
133	44	3	4 20	10	t
134	45	1	2 4 6	Yes	f
135	45	2	1 3 7	No	f
136	45	3	10 7 4	Yes	t
137	46	1	2 6 18	Yes	f
138	46	2	3 6 10	No	f
139	46	3	81 27 9	Yes	t
140	47	1	253	Yes	f
141	47	2	123	No	f
142	47	3	396	Yes	t
143	48	1	105	Yes	f
144	48	2	99	No	f
145	48	3	123	No	t
146	49	1	15 3 20 5	First Date	f
147	49	2	10 12 25 6	Second Date	f
148	49	3	5 5 5 5	Same Date	t
149	50	1	1999	20th century	f
150	50	2	2024	21st century	f
151	50	3	1900	19th century	t
152	51	1		1\n2\n3\n4\n5\n6\n7\n8\n9\n10	f
153	52	1		2\n4\n6\n8\n10\n12\n14\n16\n18\n20\n22\n24\n26\n28\n30\n32\n34\n36\n38\n40\n42\n44\n46\n48\n50\n52\n54\n56\n58\n60\n62\n64\n66\n68\n70\n72\n74\n76\n78\n80\n82\n84\n86\n88\n90\n92\n94\n96\n98\n100	f
154	53	1		1\n3\n5\n7\n9\n11\n13\n15\n17\n19\n21\n23\n25\n27\n29\n31\n33\n35\n37\n39\n41\n43\n45\n47\n49\n51\n53\n55\n57\n59\n61\n63\n65\n67\n69\n71\n73\n75\n77\n79\n81\n83\n85\n87\n89\n91\n93\n95\n97\n99	f
155	54	1		10\n9\n8\n7\n6\n5\n4\n3\n2\n1	f
156	55	1	5	5 x 1 = 5\n5 x 2 = 10\n5 x 3 = 15\n5 x 4 = 20\n5 x 5 = 25\n5 x 6 = 30\n5 x 7 = 35\n5 x 8 = 40\n5 x 9 = 45\n5 x 10 = 50	f
157	55	2	9	9 x 1 = 9\n9 x 2 = 18\n9 x 3 = 27\n9 x 4 = 36\n9 x 5 = 45\n9 x 6 = 54\n9 x 7 = 63\n9 x 8 = 72\n9 x 9 = 81\n9 x 10 = 90	f
158	55	3	12	12 x 1 = 12\n12 x 2 = 24\n12 x 3 = 36\n12 x 4 = 48\n12 x 5 = 60\n12 x 6 = 72\n12 x 7 = 84\n12 x 8 = 96\n12 x 9 = 108\n12 x 10 = 120	t
159	56	1	5	15	f
160	56	2	10	55	f
161	56	3	100	5050	t
162	57	1	10	30	f
163	57	2	7	12	f
164	57	3	1	0	t
165	58	1	10	25	f
166	58	2	7	16	f
167	58	3	1	1	t
168	59	1	5	120	f
169	59	2	10	3628800	f
170	59	3	0	1	t
171	60	1	234	24	f
172	60	2	9	9	f
173	60	3	105	0	t
174	61	1	12345	5	f
175	61	2	7	1	f
176	61	3	0	1	t
177	62	1	1234	4321	f
178	62	2	5	5	f
179	62	3	1200	21	t
180	63	1	121	Palindrome	f
181	63	2	123	Not Palindrome	f
182	63	3	1221	Palindrome	t
183	64	1	123	6	f
184	64	2	9999	36	f
185	64	3	1005	6	t
186	65	1	153	Armstrong	f
187	65	2	123	Not Armstrong	f
188	65	3	9474	Armstrong	t
189	66	1	6	Perfect	f
190	66	2	12	Not Perfect	f
191	66	3	28	Perfect	t
192	67	1		2\n3\n5\n7\n11\n13\n17\n19\n23\n29\n31\n37\n41\n43\n47\n53\n59\n61\n67\n71\n73\n79\n83\n89\n97	f
193	68	1	7	Prime	f
194	68	2	10	Not Prime	f
195	68	3	1	Not Prime	t
196	69	1	5	0\n1\n1\n2\n3	f
197	69	2	8	0\n1\n1\n2\n3\n5\n8\n13	f
198	69	3	1	0	t
199	70	1	5	7	f
200	70	2	8	33	f
201	70	3	10	88	t
202	71	1	5	1\n4\n9\n16\n25	f
203	71	2	3	1\n4\n9	f
204	71	3	10	1\n4\n9\n16\n25\n36\n49\n64\n81\n100	t
205	72	1	4	1\n8\n27\n64	f
206	72	2	2	1\n8	f
207	72	3	6	1\n8\n27\n64\n125\n216	t
208	73	1	1 30	7\n14\n21\n28	f
209	73	2	14 50	14\n21\n28\n35\n42\n49	f
210	73	3	50 100	56\n63\n70\n77\n84\n91\n98	t
211	74	1	12 18	6	f
212	74	2	17 5	1	f
213	74	3	100 75	25	t
214	75	1	4 6	12	f
215	75	2	5 7	35	f
216	75	3	12 18	36	t
217	76	1	12	1\n2\n3\n4\n6\n12	f
218	76	2	7	1\n7	f
219	76	3	28	1\n2\n4\n7\n14\n28	t
220	77	1	12	28	f
221	77	2	7	8	f
222	77	3	1	1	t
223	78	1	145	Strong	f
224	78	2	123	Not Strong	f
225	78	3	40585	Strong	t
226	79	1	2 3 5	2\n5\n8\n11\n14	f
227	79	2	10 -2 4	10\n8\n6\n4	f
228	79	3	1 1 1	1	t
229	80	1	2 3 5	2\n6\n18\n54\n162	f
230	80	2	1 2 6	1\n2\n4\n8\n16\n32	f
231	80	3	5 1 3	5\n5\n5	t
232	81	1		2\n4\n6\n8\n11\n13\n15\n17\n19\n20\n22\n24\n26\n28\n31\n33\n35\n37\n39\n40\n42\n44\n46\n48\n51\n53\n55\n57\n59\n60\n62\n64\n66\n68\n71\n73\n75\n77\n79\n80\n82\n84\n86\n88\n91\n93\n95\n97\n99	f
233	82	1		57	f
234	83	1		1\n2\n3\n4\n5\n6\n7\n8\n9\n11\n22\n33\n44\n55\n66\n77\n88\n99\n101\n111\n121\n131\n141\n151\n161\n171\n181\n191\n202\n212\n222\n232\n242\n252\n262\n272\n282\n292\n303\n313\n323\n333\n343\n353\n363\n373\n383\n393\n404\n414\n424\n434\n444\n454\n464\n474\n484\n494	f
235	84	1		3\n6\n9\n12\n15\n18\n21\n24\n27\n30\n33\n36\n39\n42\n45\n48\n51\n54\n57\n60\n63\n66\n69\n72\n75\n78\n81\n84\n87\n90\n93\n96\n99	f
236	85	1	4829	Smallest: 2\nLargest: 9	f
237	85	2	7	Smallest: 7\nLargest: 7	f
238	85	3	1050	Smallest: 0\nLargest: 5	t
239	86	1	10	3\n5\n6\n9\n10	f
240	86	2	5	3\n5	f
241	86	3	20	3\n5\n6\n9\n10\n12\n15\n17\n18\n20	t
242	87	1	4	1\n4\n9\n16	f
243	87	2	2	1\n4	f
244	87	3	7	1\n4\n9\n16\n25\n36\n49	t
245	88	1	5	1\n2\n6\n24\n120	f
246	88	2	3	1\n2\n6	f
247	88	3	10	1\n2\n6\n24\n120\n720\n5040\n40320\n362880\n3628800	t
248	89	1	12345	Odd Sum: 9\nEven Sum: 6	f
249	89	2	2468	Odd Sum: 0\nEven Sum: 20	f
250	89	3	13579	Odd Sum: 25\nEven Sum: 0	t
251	90	1	1 0 2 0 3	6	f
252	90	2	5 5 5 5 5	25	f
253	90	3	0 0 0 0 0	0	t
254	91	1		*	f
255	92	1		****	f
256	93	1	3	***	f
257	93	2	5	*****	f
258	93	3	1	*	t
259	94	1	3	***\n***\n***	f
260	94	2	4	****\n****\n****\n****	f
261	94	3	1	*	t
262	95	1	3	*\n**\n***	f
263	95	2	5	*\n**\n***\n****\n*****	f
264	95	3	1	*	t
265	96	1	3	  *\n **\n***	f
266	96	2	5	    *\n   **\n  ***\n ****\n*****	f
267	96	3	4	   *\n  **\n ***\n****	t
268	97	1		**\n****\n******\n********\n**********	f
269	98	1		*\n***\n*****\n*******\n*********	f
270	99	1	3	  *\n ***\n*****	f
271	99	2	5	    *\n   ***\n  *****\n *******\n*********	f
272	99	3	4	   *\n  ***\n *****\n*******	t
273	101	1	5	1\n2\n3\n4\n5	f
274	101	2	3	1\n2\n3	f
275	101	3	1	1	t
276	102	1	5	5\n4\n3\n2\n1	f
277	102	2	3	3\n2\n1	f
278	102	3	1	1	t
279	103	1	10	2\n4\n6\n8\n10	f
280	103	2	7	2\n4\n6	f
281	103	3	15	2\n4\n6\n8\n10\n12\n14	t
282	104	1	10	1\n3\n5\n7\n9	f
283	104	2	6	1\n3\n5	f
284	104	3	1	1	t
285	105	1	5	15	f
286	105	2	10	55	f
287	105	3	1	1	t
291	106	1	5	120	f
292	106	2	6	720	f
293	106	3	0	1	t
294	107	1	2 5	32	f
295	107	2	3 4	81	f
296	107	3	7 0	1	t
297	108	1	10	55	f
298	108	2	7	13	f
299	108	3	0	0	t
300	109	1	5	0\n1\n1\n2\n3	f
301	109	2	7	0\n1\n1\n2\n3\n5\n8	f
302	109	3	1	0	t
303	110	1	123	6	f
304	110	2	9875	29	f
305	110	3	7	7	t
306	111	1	12345	5	f
307	111	2	7	1	f
308	111	3	0	1	t
309	112	1	1234	4321	f
310	112	2	5	5	f
311	112	3	1200	21	t
312	113	1	121	Palindrome	f
313	113	2	123	Not Palindrome	f
314	113	3	12321	Palindrome	t
315	114	1	234	24	f
316	114	2	9	9	f
317	114	3	105	0	t
318	115	1	48 18	6	f
319	115	2	17 5	1	f
320	115	3	270 192	6	t
321	116	1	10	1010	f
322	116	2	5	101	f
323	116	3	255	11111111	t
324	117	1	123	one two three	f
325	117	2	905	nine zero five	f
326	117	3	7	seven	t
327	118	1	5	30	f
328	118	2	3	12	f
329	118	3	1	2	t
330	119	1	5	25	f
331	119	2	3	9	f
332	119	3	1	1	t
333	120	1	5 2	10	f
334	120	2	6 3	20	f
335	120	3	4 0	1	t
336	121	1	4	****	f
337	121	2	6	******	f
338	121	3	1	*	t
339	122	1	3	***\n***\n***	f
340	122	2	4	****\n****\n****\n****	f
341	122	3	2	**\n**	t
342	123	1	3	*\n**\n***	f
343	123	2	5	*\n**\n***\n****\n*****	f
344	123	3	1	*	t
345	124	1	3	***\n**\n*	f
346	124	2	5	*****\n****\n***\n**\n*	f
347	124	3	1	*	t
348	125	1	3	1\n1 2\n1 2 3	f
349	125	2	5	1\n1 2\n1 2 3\n1 2 3 4\n1 2 3 4 5	f
350	125	3	1	1	t
351	100	1	4	* *\n * *\n* *\n * *	f
352	100	2	3	* *\n *\n* *	f
353	100	3	1	*	t
354	126	1	3	***\n**\n*	f
355	126	2	5	*****\n****\n***\n**\n*	f
356	126	3	1	*	t
357	127	1	3	3 x 1 = 3\n3 x 2 = 6\n3 x 3 = 9\n3 x 4 = 12\n3 x 5 = 15\n3 x 6 = 18\n3 x 7 = 21\n3 x 8 = 24\n3 x 9 = 27\n3 x 10 = 30	f
358	127	2	7	7 x 1 = 7\n7 x 2 = 14\n7 x 3 = 21\n7 x 4 = 28\n7 x 5 = 35\n7 x 6 = 42\n7 x 7 = 49\n7 x 8 = 56\n7 x 9 = 63\n7 x 10 = 70	f
359	127	3	10	10 x 1 = 10\n10 x 2 = 20\n10 x 3 = 30\n10 x 4 = 40\n10 x 5 = 50\n10 x 6 = 60\n10 x 7 = 70\n10 x 8 = 80\n10 x 9 = 90\n10 x 10 = 100	t
360	128	1	3	1\n2\n3\n3\n2\n1	f
361	128	2	4	1\n2\n3\n4\n4\n3\n2\n1	f
362	128	3	1	1\n1	t
363	129	1	3	1 = 1\n1 + 2 = 3\n1 + 2 + 3 = 6	f
364	129	2	4	1 = 1\n1 + 2 = 3\n1 + 2 + 3 = 6\n1 + 2 + 3 + 4 = 10	f
365	129	3	1	1 = 1	t
366	130	1	3	A\nAB\nABC	f
367	130	2	5	A\nAB\nABC\nABCD\nABCDE	f
368	130	3	1	A	t
369	131	1	hello	olleh	f
370	131	2	Recursion	noisruceR	f
371	131	3	ab cd	dc ba	t
372	132	1	madam	Palindrome	f
373	132	2	hello	Not Palindrome	f
374	132	3	racecar	Palindrome	t
375	133	1	hello	2	f
376	133	2	Programming	3	f
377	133	3	AEIOU xyz	5	t
378	134	1	hello world	helloworld	f
379	134	2	a b c d	abcd	f
380	134	3	no  double  spaces	nodoublespaces	t
381	135	1	banana\na x	bxnxnx	f
382	135	2	hello\nl L	heLLo	f
383	135	3	apple\nz y	apple	t
384	136	1	banana\na	bnn	f
385	136	2	hello world\nl	heo word	f
386	136	3	mississippi\ns	miiippi	t
387	137	1	abc	a\nb\nc	f
388	137	2	Hi!	H\ni\n!	f
389	137	3	x	x	t
390	138	1	world	dlrow	f
391	138	2	abc	cba	f
392	138	3	level	level	t
393	139	1	hello	HELLO	f
394	139	2	Hello World	HELLO WORLD	f
395	139	3	abc123	ABC123	t
396	140	1	hello	Vowels: 2\nConsonants: 3	f
397	140	2	Programming	Vowels: 3\nConsonants: 8	f
398	140	3	Hello World!	Vowels: 3\nConsonants: 7	t
399	141	1	5\n1 2 3 4 5	1 2 3 4 5	f
400	141	2	3\n-4 0 7	-4 0 7	f
401	141	3	1\n42	42	t
402	142	1	5\n1 2 3 4 5	15	f
403	142	2	3\n-4 0 7	3	f
404	142	3	4\n10 -10 5 5	10	t
405	143	1	5\n1 2 3 4 5	3.00	f
406	143	2	4\n1 2 3 4	2.50	f
407	143	3	3\n-1 0 1	0.00	t
408	144	1	5\n3 9 2 7 5	9	f
409	144	2	4\n-5 -2 -9 -1	-1	f
410	144	3	1\n42	42	t
411	145	1	5\n3 9 2 7 5	2	f
412	145	2	4\n-5 -2 -9 -1	-9	f
413	145	3	3\n7 7 7	7	t
414	146	1	6\n3 -1 0 5 -7 0	Positive: 2\nNegative: 2\nZero: 2	f
415	146	2	4\n1 2 3 4	Positive: 4\nNegative: 0\nZero: 0	f
416	146	3	3\n0 0 -5	Positive: 0\nNegative: 1\nZero: 2	t
417	147	1	5\n1 2 3 4 5	Even: 2\nOdd: 3	f
418	147	2	4\n2 4 6 8	Even: 4\nOdd: 0	f
419	147	3	4\n0 -3 -4 7	Even: 2\nOdd: 2	t
420	148	1	5\n3 9 2 7 5	1	f
421	148	2	4\n-5 -2 -9 -1	3	f
422	148	3	5\n4 8 8 1 2	1	t
423	149	1	5\n3 9 2 7 5	2	f
424	149	2	4\n-5 -2 -9 -1	2	f
425	149	3	5\n4 1 8 1 2	1	t
426	150	1	5\n1 5 8 3 10\n4	5 8 10	f
427	150	2	4\n-3 -1 0 2\n-2	-1 0 2	f
428	150	3	5\n7 7 7 8 6\n7	8	t
429	151	1	5\n1 2 3 4 5\n3	Found	f
430	151	2	5\n1 2 3 4 5\n9	Not Found	f
431	151	3	3\n-4 0 7\n-4	Found	t
432	152	1	7\n1 2 2 3 2 4 2\n2	4	f
433	152	2	4\n5 6 7 8\n9	0	f
434	152	3	5\n-1 -1 -1 -1 -1\n-1	5	t
435	153	1	6\n4 2 7 2 9 2\n2	1	f
436	153	2	4\n1 2 3 4\n9	-1	f
437	153	3	5\n5 1 1 1 5\n5	0	t
438	154	1	6\n4 2 7 2 9 2\n2	5	f
439	154	2	4\n1 2 3 4\n9	-1	f
440	154	3	5\n5 1 1 1 5\n1	3	t
441	155	1	5\n1 2 3 4 5	Unique	f
442	155	2	5\n1 2 3 2 5	Not Unique	f
443	155	3	1\n42	Unique	t
444	156	1	5\n1 2 3 4 5	6	f
445	156	2	3\n1 3 5	0	f
446	156	3	4\n-2 -4 3 10	4	t
447	157	1	5\n1 2 3 4 5	9	f
448	157	2	3\n2 4 6	0	f
449	157	3	4\n-3 -5 2 7	-1	t
450	158	1	6\n2 3 4 5 9 11	4	f
451	158	2	4\n4 6 8 9	0	f
452	158	3	5\n0 1 2 -7 13	2	t
453	159	1	6\n15 30 9 10 45 7	3	f
454	159	2	3\n1 2 4	0	f
455	159	3	4\n0 -15 60 25	3	t
456	160	1	6\n1 4 5 9 10 16	4	f
457	160	2	3\n2 3 5	0	f
458	160	3	4\n0 25 26 49	3	t
459	161	1	4\n1 2 3 4	1 4 9 16	f
460	161	2	3\n-2 0 5	4 0 25	f
461	161	3	1\n10	100	t
462	162	1	6\n1 2 3 4 5 6	2 4 6	f
463	162	2	4\n-4 -3 0 7	-4 0	f
464	162	3	5\n8 8 1 8 3	8 8 8	t
465	163	1	5\n3 -1 4 -5 0	3 0 4 0 0	f
466	163	2	3\n1 2 3	1 2 3	f
467	163	3	3\n-1 -2 -3	0 0 0	t
468	164	1	5\n1 2 3 4 5	0 1 0 1 0	f
469	164	2	3\n2 4 6	1 1 1	f
470	164	3	4\n0 -3 -4 7	1 0 1 0	t
471	165	1	5\n1 2 3 4 5	5 2 3 4 1	f
472	165	2	2\n7 9	9 7	f
473	165	3	1\n42	42	t
474	166	1	5\n1 2 3 4 5	5 4 3 2 1	f
475	166	2	4\n10 -2 7 0	0 7 -2 10	f
476	166	3	1\n42	42	t
477	167	1	5\n1 2 3 4 5	2 3 4 5 1	f
478	167	2	2\n7 9	9 7	f
479	167	3	1\n42	42	t
480	168	1	5\n1 2 3 4 5	5 1 2 3 4	f
481	168	2	3\n-1 0 1	1 -1 0	f
482	168	3	1\n42	42	t
483	169	1	6\n1 2 3 4 5 6	2 1 4 3 6 5	f
484	169	2	5\n1 2 3 4 5	2 1 4 3 5	f
485	169	3	1\n42	42	t
486	170	1	5\n1 2 3 4 5	1 2 3 4 5	f
487	170	2	3\n-4 0 7	-4 0 7	f
488	170	3	1\n42	42	t
489	171	1	3\n1 2 3\n3\n1 2 3	Equal	f
490	171	2	3\n1 2 3\n3\n3 2 1	Not Equal	f
491	171	3	3\n1 2 3\n2\n1 2	Not Equal	t
492	172	1	3\n1 2 3\n3\n3 1 2	Same Elements	f
493	172	2	3\n1 2 3\n3\n1 2 4	Different Elements	f
494	172	3	4\n1 1 2 3\n4\n3 2 1 1	Same Elements	t
495	173	1	3\n1 2 3\n2\n4 5	1 2 3 4 5	f
496	173	2	2\n9 8\n3\n7 9 6	9 8 7 9 6	f
497	173	3	1\n5\n1\n-5	5 -5	t
498	174	1	5\n1 2 3 4 5\n4\n4 5 6 7	4 5	f
499	174	2	4\n7 3 9 1\n3\n1 9 2	9 1	f
500	174	3	5\n2 2 3 4 4\n3\n4 2 2	2 4	t
501	175	1	4\n1 2 3 4\n4\n3 4 5 6	1 2 5 6	f
502	175	2	3\n7 8 9\n2\n8 10	7 9 10	f
503	175	3	3\n1 1 2\n2\n2 3	1 3	t
504	176	1	5\n1 2 3 4 5\n4\n4 5 6 7	2	f
505	176	2	3\n1 2 3\n3\n4 5 6	0	f
506	176	3	5\n2 2 3 4 4\n3\n4 2 2	2	t
507	177	1	3\n1 2 3\n3\n4 5 6	5 7 9	f
508	177	2	4\n-1 0 5 2\n4\n1 0 -5 3	0 0 0 5	f
509	177	3	1\n100\n1\n-1	99	t
510	178	1	3\n1 2 3\n3\n4 5 6	4 10 18	f
511	178	2	4\n-1 0 5 2\n4\n1 9 -5 3	-1 0 -25 6	f
512	178	3	2\n1000 -3\n2\n1000 -3	1000000 9	t
513	179	1	6\n1 2 2 3 3 3	1: 1\n2: 2\n3: 3	f
514	179	2	5\n4 1 4 1 4	4: 3\n1: 2	f
515	179	3	4\n-1 0 -1 0	-1: 2\n0: 2	t
516	180	1	7\n1 2 2 3 4 4 4	2 4	f
517	180	2	6\n5 1 5 2 1 3	5 1	f
518	180	3	4\n-3 -3 -3 -3	-3	t
519	181	1	5\n1 2 3 4 5	Sorted	f
520	181	2	5\n1 3 2 4 5	Not Sorted	f
521	181	3	4\n2 2 3 3	Sorted	t
522	182	1	5\n5 4 3 2 1	Sorted	f
523	182	2	4\n5 3 4 1	Not Sorted	f
524	182	3	4\n7 7 2 2	Sorted	t
525	183	1	5\n3 9 2 7 5	7	f
526	183	2	4\n-5 -2 -9 -1	-2	f
527	183	3	5\n9 9 8 9 1	8	t
528	184	1	5\n3 9 2 7 5	3	f
529	184	2	4\n-5 -2 -9 -1	-5	f
530	184	3	5\n1 1 4 1 9	4	t
531	185	1	5\n3 9 2 7 5	7	f
532	185	2	4\n-5 -2 -9 -1	8	f
533	185	3	3\n7 7 7	0	t
534	186	1	5\n3 9 2 7 5	15	f
535	186	2	4\n-5 -2 -9 -1	-7	f
536	186	3	5\n5 1 5 1 3	9	t
537	187	1	5\n1 2 3 4 5\n5	2	f
538	187	2	3\n1 2 3\n10	0	f
539	187	3	4\n1 1 1 1\n2	6	t
540	188	1	5\n1 2 3 4 5	2	f
541	188	2	4\n1 2 3 5	2	f
542	188	3	3\n5 5 5	0	t
543	189	1	6\n3 1 3 2 1 3	3: 3\n1: 2\n2: 1	f
544	189	2	3\n7 8 9	7: 1\n8: 1\n9: 1	f
545	189	3	5\n0 0 -1 0 -1	0: 3\n-1: 2	t
546	190	1	6\n1 2 2 3 4 4	1 3	f
547	190	2	5\n5 6 7 8 9	5 6 7 8 9	f
548	190	3	7\n4 -1 4 2 -1 9 2	9	t
549	191	1	hello	5	f
550	191	2	hello world	11	f
551	191	3	C++ is fun!	11	t
552	192	1	hello	First: h\nLast: o	f
553	192	2	Python3	First: P\nLast: 3	f
554	192	3	x	First: x\nLast: x	t
555	193	1	hello world	HELLO WORLD	f
556	193	2	MiXeD 123	MIXED 123	f
557	193	3	already UP!	ALREADY UP!	t
558	194	1	HELLO WORLD	hello world	f
559	194	2	MiXeD 123	mixed 123	f
560	194	3	abc	abc	t
561	195	1	hello world	10	f
562	195	2	a b c	3	f
563	195	3	no  space  here!	12	t
564	196	1	hello world	2	f
565	196	2	The quick brown fox	4	f
566	196	3	one   two  three	3	t
567	197	1	hello\nworld	helloworld	f
568	197	2	abc\n123	abc123	f
569	197	3	New York\nCity	New YorkCity	t
570	198	1	apple\nbanana	First	f
571	198	2	zebra\nmango	Second	f
572	198	3	test\ntest	Equal	f
573	198	4	app\napple	First	t
574	199	1	abc	a: 97\nb: 98\nc: 99	f
575	199	2	Hi!	H: 72\ni: 105\n!: 33	f
576	199	3	A 1	A: 65\n : 32\n1: 49	t
577	200	1	hello	Not Empty	f
578	200	2		Empty	f
579	200	3	x	Not Empty	t
580	201	1	hello world	Vowels: 3\nConsonants: 7	f
581	201	2	Programming	Vowels: 3\nConsonants: 8	f
582	201	3	AEIOU bcd 123!	Vowels: 5\nConsonants: 3	t
583	202	1	abc123!@	Digits: 3\nLetters: 3\nSpecial: 2	f
584	202	2	Hello World 2024!	Digits: 4\nLetters: 10\nSpecial: 1	f
585	202	3	#$%	Digits: 0\nLetters: 0\nSpecial: 3	t
586	203	1	Hello World	Uppercase: 2\nLowercase: 8	f
587	203	2	ABC def 123	Uppercase: 3\nLowercase: 3	f
588	203	3	123!	Uppercase: 0\nLowercase: 0	t
589	204	1	hello	h: 1\ne: 1\nl: 2\no: 1	f
590	204	2	banana	b: 1\na: 3\nn: 2	f
591	204	3	Aa a	A: 1\na: 2	t
592	205	1	hello world	1	f
593	205	2	a b c d	3	f
594	205	3	one  two   three	5	t
595	206	1	banana\na	3	f
596	206	2	Hello World\no	2	f
597	206	3	Hello\nh	0	t
598	207	1	hello	Before m: 4\nAfter m: 1	f
599	207	2	xyz	Before m: 0\nAfter m: 3	f
600	207	3	Mom Dad!	Before m: 3\nAfter m: 1	t
601	208	1	abcab	7	f
602	208	2	aaa	6	f
603	208	3	abc	3	t
604	209	1	An apple is on the table	4	f
605	209	2	The quick brown fox	0	f
606	209	3	Every Umbrella open	3	t
607	210	1	cats and dogs	2	f
608	210	2	this is his	3	f
609	210	3	BUS stops here	2	t
610	211	1	hello	olleh	f
611	211	2	Hello World	dlroW olleH	f
612	211	3	a	a	t
613	212	1	hello world	olleh dlrow	f
614	212	2	I love coding	I evol gnidoc	f
615	212	3	abc	cba	t
616	213	1	hello world	world hello	f
617	213	2	I love coding	coding love I	f
618	213	3	single	single	t
619	214	1	madam	Palindrome	f
620	214	2	hello	Not Palindrome	f
621	214	3	abba	Palindrome	t
622	215	1	abc\ncba	Yes	f
623	215	2	abc\nabc	No	f
624	215	3	abcd\ncba	No	t
625	216	1	hello	l	f
626	216	2	abcd	bc	f
627	216	3	a	a	t
628	217	1	abcdef	fed	f
629	217	2	hello	ol	f
630	217	3	ab	b	t
631	218	1	hello	ell	f
632	218	2	Python	ytho	f
633	218	3	abc	b	t
634	219	1	a1b2c	c1b2a	f
635	219	2	ab12cd	dc12ba	f
636	219	3	1abc2	1cba2	t
637	220	1	abc de	edc ba	f
638	220	2	I love it	t ievo lI	f
639	220	3	a b c d	d c b a	t
640	221	1	hello world	hll wrld	f
641	221	2	Programming	Prgrmmng	f
642	221	3	Education	dctn	t
643	222	1	hello world	helloworld	f
644	222	2	a b c	abc	f
645	222	3	x  y   z	xyz	t
646	223	1	hello	h*ll*	f
647	223	2	Programming Is Fun	Pr*gr*mm*ng *s F*n	f
648	223	3	xyz	xyz	t
649	224	1	hello world	hello_world	f
650	224	2	a b c	a_b_c	f
651	224	3	two  spaces	two__spaces	t
652	225	1	abc123	abc	f
653	225	2	a1b2 c3	ab c	f
654	225	3	R2D2 is 4ever	RD is ever	t
655	226	1	programming	poain	f
656	226	2	hello	heo	f
657	226	3	abcabcd	d	t
658	227	1	programming	progamin	f
659	227	2	hello	helo	f
660	227	3	aAbBaA	aAbB	t
661	228	1	aaabb	ab	f
662	228	2	bookkeeper	bokeper	f
663	228	3	abab	abab	t
664	229	1	Hello World	hELLO wORLD	f
665	229	2	abc123	ABC123	f
666	229	3	PyThOn!	pYtHoN!	t
667	230	1	abc	bcd	f
668	230	2	Hello	Ifmmp	f
669	230	3	xyz Z9	yza A9	t
670	231	1	hello world	hello\nworld	f
671	231	2	I love coding	I\nlove\ncoding	f
672	231	3	one	one	t
673	232	1	hello world code	1	f
674	232	2	I am a good boy	2	f
675	232	3	odd	0	t
676	233	1	I love programming	programming	f
677	233	2	cat dog bird	bird	f
678	233	3	apple mango kiwi	apple	t
679	234	1	I love programming	I	f
680	234	2	cat dog bird	cat	f
681	234	3	elephant ant bee	ant	t
682	235	1	hello big world	world big hello	f
683	235	2	one two	two one	f
684	235	3	single	single	t
685	236	1	level noon test cat	level noon test	f
686	236	2	Anna went to Ohio	Anna Ohio	f
687	236	3	a dad b	a dad b	t
688	237	1	banana and apple	3	f
689	237	2	The quick brown fox	0	f
690	237	3	Apple Avocado berry	2	t
691	238	1	hello world	Hello World	f
692	238	2	i love CODING	I Love CODING	f
693	238	3	mIXed case	MIXed Case	t
694	239	1	hello world	Hello World	f
695	239	2	i love CODING	I Love Coding	f
696	239	3	mIXed case	Mixed Case	t
697	240	1	hello    world	hello world	f
698	240	2	a  b   c    d	a b c d	f
699	240	3	one two	one two	t
700	241	1	50	15\n30\n45	f
701	241	2	100	15\n30\n45\n60\n75\n90	f
702	241	3	15	15	t
703	242	1	123	6	f
704	242	2	9999	36	f
705	242	3	0	0	t
706	243	1	153	Armstrong	f
707	243	2	123	Not Armstrong	f
708	243	3	1634	Armstrong	t
709	244	1		1\n2\n3\n4\n5\n6\n7\n8\n9\n153\n370\n371\n407	f
710	245	1	5	120	f
711	245	2	7	5040	f
712	245	3	0	1	t
713	246	1	2468	4	f
714	246	2	13579	0	f
715	246	3	1020	3	t
716	247	1	20	2\n3\n5\n7\n11\n13\n17\n19	f
717	247	2	10	2\n3\n5\n7	f
718	247	3	2	2	t
719	248	1	123	321	f
720	248	2	5	5	f
721	248	3	1200	21	t
722	249	1	121	true	f
723	249	2	123	false	f
724	249	3	1001	true	t
725	250	1	6	Perfect	f
726	250	2	12	Not Perfect	f
727	250	3	496	Perfect	t
728	251	1	listen\nsilent	Anagrams	f
729	251	2	hello\nworld	Not Anagrams	f
730	251	3	Dormitory\nDirty Room	Anagrams	t
731	252	1	hello world	hello: 2\nworld: 1	f
732	252	2	I love AI	I: 1\nlove: 2\nAI: 2	f
733	252	3	rhythm	rhythm: 0	t
734	253	1	this is a test	siht si a tset	f
735	253	2	hello world	hello world	f
736	253	3	ab abc abcd	ba abc dcba	t
737	254	1	hello	h2ll4	f
738	254	2	education	2d5c1t34n	f
739	254	3	AEIOU xyz	12345 xyz	t
740	255	1	programming	r g m	f
741	255	2	hello world	l o	f
742	255	3	aabbcc	a b c	t
743	256	1	level noon test cat	3	f
744	256	2	hello world	0	f
745	256	3	Anna a Bob	3	t
746	257	1	hello world foo bar	hello WORLD foo BAR	f
747	257	2	One Two Three	One tWO Three	f
748	257	3	single	single	t
749	258	1	abcd\ncdab	Yes	f
750	258	2	abcd\nacbd	No	f
751	258	3	abc\nabcd	No	t
752	259	1	I love education	education	f
753	259	2	hello world	hello	f
754	259	3	bee tree	bee	t
755	260	1	this is is a test test	this is a test	f
756	260	2	one two one two three	one two three	f
757	260	3	Hi hi HI	Hi hi HI	t
758	261	1	5\n3 9 2 7 5	Max: 9\nMin: 2	f
759	261	2	4\n-5 -2 -9 -1	Max: -1\nMin: -9	f
760	261	3	1\n42	Max: 42\nMin: 42	t
761	262	1	5\n-1 -2 0 4 5	Positive: 2\nNegative: 2\nZero: 1	f
762	262	2	3\n0 0 0	Positive: 0\nNegative: 0\nZero: 3	f
763	262	3	4\n-7 -8 -9 -10	Positive: 0\nNegative: 4\nZero: 0	t
764	263	1	6\n1 2 2 3 1 4	1 2 3 4	f
765	263	2	3\n5 5 5	5	f
766	263	3	5\n-1 0 -1 0 2	-1 0 2	t
767	264	1	5\n1 2 3 4 5	5 4 3 2 1	f
768	264	2	4\n10 -2 7 0	0 7 -2 10	f
769	264	3	2\n1 2	2 1	t
770	265	1	6\n0 1 0 3 12 0	1 3 12 0 0 0	f
771	265	2	4\n1 2 3 4	1 2 3 4	f
772	265	3	5\n0 0 -1 0 2	-1 2 0 0 0	t
773	266	1	6\n2 3 4 5 6 7	3	f
774	266	2	5\n1 2 3 4 5	0	f
775	266	3	4\n0 -2 -4 1	2	t
776	267	1	3\n1 2 3\n3\n4 5 6	1 2 3 4 5 6	f
777	267	2	2\n-1 0\n1\n7	-1 0 7	f
778	267	3	1\n5\n1\n5	5 5	t
779	268	1	5\n10 20 4 45 99	45	f
780	268	2	3\n5 5 3	3	f
781	268	3	4\n-1 -2 -3 -4	-2	t
782	269	1	4\n10 20 30 40	40 10 20 30	f
783	269	2	2\n1 2	2 1	f
784	269	3	1\n7	7	t
785	270	1	5\n1 2 3 4 5	6	f
786	270	2	4\n10 -2 7 3	1	f
787	270	3	1\n42	0	t
788	271	1		1 2 3 4 5 6 7 8 9 10\n2 4 6 8 10 12 14 16 18 20\n3 6 9 12 15 18 21 24 27 30\n4 8 12 16 20 24 28 32 36 40\n5 10 15 20 25 30 35 40 45 50\n6 12 18 24 30 36 42 48 54 60\n7 14 21 28 35 42 49 56 63 70\n8 16 24 32 40 48 56 64 72 80\n9 18 27 36 45 54 63 72 81 90\n10 20 30 40 50 60 70 80 90 100	f
789	272	1	5\n1 2 3 4 5\n5	1 4\n2 3	f
790	272	2	4\n1 5 7 -1\n6	1 5\n7 -1	f
791	272	3	4\n3 3 3 3\n6	3 3\n3 3\n3 3\n3 3\n3 3\n3 3	t
792	273	1	3\n1 2 3	1\n1 2\n1 2 3\n2\n2 3\n3	f
793	273	2	2\n4 5	4\n4 5\n5	f
794	273	3	1\n9	9	t
795	274	1	5\n1 2 3 4 5	Ascending	f
796	274	2	4\n9 7 4 1	Descending	f
797	274	3	4\n1 3 2 4	Not Sorted	t
798	275	1	8\n1 1 2 1 1 1 3 1\n1	3	f
799	275	2	5\n2 2 2 2 2\n2	5	f
800	275	3	4\n1 2 3 4\n5	0	t
801	276	1	hello	1	f
802	276	2	banana	4	f
803	276	3	abc	0	t
804	277	1	3	A\nAB\nABC	f
805	277	2	4	A\nAB\nABC\nABCD	f
806	277	3	1	A	t
807	278	1	4	1\n1 1\n1 2 1\n1 3 3 1	f
808	278	2	5	1\n1 1\n1 2 1\n1 3 3 1\n1 4 6 4 1	f
809	278	3	1	1	t
810	279	1	10	0\n1\n1\n2\n3\n5\n8	f
811	279	2	20	0\n1\n1\n2\n3\n5\n8\n13	f
812	279	3	1	0\n1\n1	t
813	280	1	3	1 2 3\n8 9 4\n7 6 5	f
814	280	2	4	1 2 3 4\n12 13 14 5\n11 16 15 6\n10 9 8 7	f
815	280	3	1	1	t
816	281	1	5\n35 40 75 20 90	3	f
817	281	2	3\n10 20 30	0	f
818	281	3	4\n40 40 40 39	3	t
819	282	1	5\n10 25 65 17 40	Adults: 2\nMinors: 2\nSeniors: 1	f
820	282	2	3\n18 59 60	Adults: 2\nMinors: 0\nSeniors: 1	f
821	282	3	2\n0 100	Adults: 0\nMinors: 1\nSeniors: 1	t
822	283	1	Passw0rd!	Valid	f
823	283	2	password	Invalid	f
824	283	3	PASSWORD1!	Invalid	t
825	284	1	10 + 5	15	f
826	284	2	20 - 25	-5	f
827	284	3	6 * -3	-18	t
828	284	4	20 / 4	5	t
829	285	1	5\nH T H H T	Heads: 3\nTails: 2	f
830	285	2	3\nT T T	Heads: 0\nTails: 3	f
831	285	3	1\nH	Heads: 1\nTails: 0	t
832	286	1	112233	1: 2\n2: 2\n3: 2	f
833	286	2	9070	0: 2\n7: 1\n9: 1	f
834	286	3	5	5: 1	t
835	287	1	4\n1 2 3 4\n4\n3 4 5 6	3 4	f
836	287	2	3\n10 20 30\n3\n30 10 50	10 30	f
837	287	3	4\n1 1 2 2\n2\n2 1	1 2	t
838	288	1	hello\nworld	l o	f
839	288	2	apple\nplane	a p l e	f
840	288	3	aabbc\ncba	a b c	t
841	289	1	5\n7 10 13 15 17	3	f
842	289	2	4\n1 4 6 8	0	f
843	289	3	6\n2 2 -3 0 1 97	3	t
844	290	1	madam arora teaches malayalam	madam arora malayalam	f
845	290	2	my dad and mom	dad mom	f
846	290	3	Anna went to see Bob	Anna Bob	t
847	51	2		1\n2\n3\n4\n5\n6\n7\n8\n9\n10	t
848	51	3		1\n2\n3\n4\n5\n6\n7\n8\n9\n10	t
849	52	2		2\n4\n6\n8\n10\n12\n14\n16\n18\n20\n22\n24\n26\n28\n30\n32\n34\n36\n38\n40\n42\n44\n46\n48\n50\n52\n54\n56\n58\n60\n62\n64\n66\n68\n70\n72\n74\n76\n78\n80\n82\n84\n86\n88\n90\n92\n94\n96\n98\n100	t
850	52	3		2\n4\n6\n8\n10\n12\n14\n16\n18\n20\n22\n24\n26\n28\n30\n32\n34\n36\n38\n40\n42\n44\n46\n48\n50\n52\n54\n56\n58\n60\n62\n64\n66\n68\n70\n72\n74\n76\n78\n80\n82\n84\n86\n88\n90\n92\n94\n96\n98\n100	t
851	53	2		1\n3\n5\n7\n9\n11\n13\n15\n17\n19\n21\n23\n25\n27\n29\n31\n33\n35\n37\n39\n41\n43\n45\n47\n49\n51\n53\n55\n57\n59\n61\n63\n65\n67\n69\n71\n73\n75\n77\n79\n81\n83\n85\n87\n89\n91\n93\n95\n97\n99	t
852	53	3		1\n3\n5\n7\n9\n11\n13\n15\n17\n19\n21\n23\n25\n27\n29\n31\n33\n35\n37\n39\n41\n43\n45\n47\n49\n51\n53\n55\n57\n59\n61\n63\n65\n67\n69\n71\n73\n75\n77\n79\n81\n83\n85\n87\n89\n91\n93\n95\n97\n99	t
853	54	2		10\n9\n8\n7\n6\n5\n4\n3\n2\n1	t
854	54	3		10\n9\n8\n7\n6\n5\n4\n3\n2\n1	t
855	67	2		2\n3\n5\n7\n11\n13\n17\n19\n23\n29\n31\n37\n41\n43\n47\n53\n59\n61\n67\n71\n73\n79\n83\n89\n97	t
856	67	3		2\n3\n5\n7\n11\n13\n17\n19\n23\n29\n31\n37\n41\n43\n47\n53\n59\n61\n67\n71\n73\n79\n83\n89\n97	t
857	81	2		2\n4\n6\n8\n11\n13\n15\n17\n19\n20\n22\n24\n26\n28\n31\n33\n35\n37\n39\n40\n42\n44\n46\n48\n51\n53\n55\n57\n59\n60\n62\n64\n66\n68\n71\n73\n75\n77\n79\n80\n82\n84\n86\n88\n91\n93\n95\n97\n99	t
858	81	3		2\n4\n6\n8\n11\n13\n15\n17\n19\n20\n22\n24\n26\n28\n31\n33\n35\n37\n39\n40\n42\n44\n46\n48\n51\n53\n55\n57\n59\n60\n62\n64\n66\n68\n71\n73\n75\n77\n79\n80\n82\n84\n86\n88\n91\n93\n95\n97\n99	t
859	82	2		57	t
860	82	3		57	t
861	83	2		1\n2\n3\n4\n5\n6\n7\n8\n9\n11\n22\n33\n44\n55\n66\n77\n88\n99\n101\n111\n121\n131\n141\n151\n161\n171\n181\n191\n202\n212\n222\n232\n242\n252\n262\n272\n282\n292\n303\n313\n323\n333\n343\n353\n363\n373\n383\n393\n404\n414\n424\n434\n444\n454\n464\n474\n484\n494	t
862	83	3		1\n2\n3\n4\n5\n6\n7\n8\n9\n11\n22\n33\n44\n55\n66\n77\n88\n99\n101\n111\n121\n131\n141\n151\n161\n171\n181\n191\n202\n212\n222\n232\n242\n252\n262\n272\n282\n292\n303\n313\n323\n333\n343\n353\n363\n373\n383\n393\n404\n414\n424\n434\n444\n454\n464\n474\n484\n494	t
863	84	2		3\n6\n9\n12\n15\n18\n21\n24\n27\n30\n33\n36\n39\n42\n45\n48\n51\n54\n57\n60\n63\n66\n69\n72\n75\n78\n81\n84\n87\n90\n93\n96\n99	t
864	84	3		3\n6\n9\n12\n15\n18\n21\n24\n27\n30\n33\n36\n39\n42\n45\n48\n51\n54\n57\n60\n63\n66\n69\n72\n75\n78\n81\n84\n87\n90\n93\n96\n99	t
865	91	2		*	t
866	91	3		*	t
867	92	2		****	t
868	92	3		****	t
869	97	2		**\n****\n******\n********\n**********	t
870	97	3		**\n****\n******\n********\n**********	t
871	98	2		*\n***\n*****\n*******\n*********	t
872	98	3		*\n***\n*****\n*******\n*********	t
873	244	2		1\n2\n3\n4\n5\n6\n7\n8\n9\n153\n370\n371\n407	t
874	244	3		1\n2\n3\n4\n5\n6\n7\n8\n9\n153\n370\n371\n407	t
875	271	2		1 2 3 4 5 6 7 8 9 10\n2 4 6 8 10 12 14 16 18 20\n3 6 9 12 15 18 21 24 27 30\n4 8 12 16 20 24 28 32 36 40\n5 10 15 20 25 30 35 40 45 50\n6 12 18 24 30 36 42 48 54 60\n7 14 21 28 35 42 49 56 63 70\n8 16 24 32 40 48 56 64 72 80\n9 18 27 36 45 54 63 72 81 90\n10 20 30 40 50 60 70 80 90 100	t
876	271	3		1 2 3 4 5 6 7 8 9 10\n2 4 6 8 10 12 14 16 18 20\n3 6 9 12 15 18 21 24 27 30\n4 8 12 16 20 24 28 32 36 40\n5 10 15 20 25 30 35 40 45 50\n6 12 18 24 30 36 42 48 54 60\n7 14 21 28 35 42 49 56 63 70\n8 16 24 32 40 48 56 64 72 80\n9 18 27 36 45 54 63 72 81 90\n10 20 30 40 50 60 70 80 90 100	t
\.


--
-- TOC entry 5156 (class 0 OID 0)
-- Dependencies: 233
-- Name: challenge_examples_example_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.challenge_examples_example_id_seq', 197, true);


--
-- TOC entry 5157 (class 0 OID 0)
-- Dependencies: 231
-- Name: challenges_challenge_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.challenges_challenge_id_seq', 290, true);


--
-- TOC entry 5158 (class 0 OID 0)
-- Dependencies: 237
-- Name: hints_hint_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.hints_hint_id_seq', 1, false);


--
-- TOC entry 5159 (class 0 OID 0)
-- Dependencies: 229
-- Name: levels_level_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.levels_level_id_seq', 29, true);


--
-- TOC entry 5160 (class 0 OID 0)
-- Dependencies: 227
-- Name: phases_phase_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.phases_phase_id_seq', 6, true);


--
-- TOC entry 5161 (class 0 OID 0)
-- Dependencies: 225
-- Name: subjects_subject_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.subjects_subject_id_seq', 1, true);


--
-- TOC entry 5162 (class 0 OID 0)
-- Dependencies: 235
-- Name: test_cases_test_case_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.test_cases_test_case_id_seq', 876, true);


--
-- TOC entry 4960 (class 2606 OID 16500)
-- Name: challenge_examples challenge_examples_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.challenge_examples
    ADD CONSTRAINT challenge_examples_pkey PRIMARY KEY (example_id);


--
-- TOC entry 4956 (class 2606 OID 16480)
-- Name: challenges challenges_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.challenges
    ADD CONSTRAINT challenges_pkey PRIMARY KEY (challenge_id);


--
-- TOC entry 4968 (class 2606 OID 16541)
-- Name: hints hints_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.hints
    ADD CONSTRAINT hints_pkey PRIMARY KEY (hint_id);


--
-- TOC entry 4952 (class 2606 OID 16455)
-- Name: levels levels_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.levels
    ADD CONSTRAINT levels_pkey PRIMARY KEY (level_id);


--
-- TOC entry 4948 (class 2606 OID 16435)
-- Name: phases phases_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.phases
    ADD CONSTRAINT phases_pkey PRIMARY KEY (phase_id);


--
-- TOC entry 4944 (class 2606 OID 16420)
-- Name: subjects subjects_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.subjects
    ADD CONSTRAINT subjects_pkey PRIMARY KEY (subject_id);


--
-- TOC entry 4946 (class 2606 OID 16422)
-- Name: subjects subjects_subject_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.subjects
    ADD CONSTRAINT subjects_subject_name_key UNIQUE (subject_name);


--
-- TOC entry 4964 (class 2606 OID 16521)
-- Name: test_cases test_cases_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.test_cases
    ADD CONSTRAINT test_cases_pkey PRIMARY KEY (test_case_id);


--
-- TOC entry 4962 (class 2606 OID 16502)
-- Name: challenge_examples unique_example_per_challenge; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.challenge_examples
    ADD CONSTRAINT unique_example_per_challenge UNIQUE (challenge_id, example_number);


--
-- TOC entry 4970 (class 2606 OID 16543)
-- Name: hints unique_hint_per_challenge; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.hints
    ADD CONSTRAINT unique_hint_per_challenge UNIQUE (challenge_id, hint_number);


--
-- TOC entry 4954 (class 2606 OID 16457)
-- Name: levels unique_level_per_phase; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.levels
    ADD CONSTRAINT unique_level_per_phase UNIQUE (phase_id, level_number);


--
-- TOC entry 4950 (class 2606 OID 16437)
-- Name: phases unique_phase_per_subject; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.phases
    ADD CONSTRAINT unique_phase_per_subject UNIQUE (subject_id, phase_number);


--
-- TOC entry 4958 (class 2606 OID 16482)
-- Name: challenges unique_question_per_level; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.challenges
    ADD CONSTRAINT unique_question_per_level UNIQUE (level_id, question_number);


--
-- TOC entry 4966 (class 2606 OID 16523)
-- Name: test_cases unique_test_case_per_challenge; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.test_cases
    ADD CONSTRAINT unique_test_case_per_challenge UNIQUE (challenge_id, test_case_number);


--
-- TOC entry 4973 (class 2606 OID 16483)
-- Name: challenges fk_challenges_level; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.challenges
    ADD CONSTRAINT fk_challenges_level FOREIGN KEY (level_id) REFERENCES public.levels(level_id);


--
-- TOC entry 4974 (class 2606 OID 16503)
-- Name: challenge_examples fk_examples_challenge; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.challenge_examples
    ADD CONSTRAINT fk_examples_challenge FOREIGN KEY (challenge_id) REFERENCES public.challenges(challenge_id) ON DELETE CASCADE;


--
-- TOC entry 4976 (class 2606 OID 16544)
-- Name: hints fk_hints_challenge; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.hints
    ADD CONSTRAINT fk_hints_challenge FOREIGN KEY (challenge_id) REFERENCES public.challenges(challenge_id) ON DELETE CASCADE;


--
-- TOC entry 4972 (class 2606 OID 16458)
-- Name: levels fk_levels_phase; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.levels
    ADD CONSTRAINT fk_levels_phase FOREIGN KEY (phase_id) REFERENCES public.phases(phase_id);


--
-- TOC entry 4971 (class 2606 OID 16438)
-- Name: phases fk_phases_subject; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.phases
    ADD CONSTRAINT fk_phases_subject FOREIGN KEY (subject_id) REFERENCES public.subjects(subject_id);


--
-- TOC entry 4975 (class 2606 OID 16524)
-- Name: test_cases fk_test_cases_challenge; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.test_cases
    ADD CONSTRAINT fk_test_cases_challenge FOREIGN KEY (challenge_id) REFERENCES public.challenges(challenge_id) ON DELETE CASCADE;


-- Completed on 2026-12-04 13:24:22

--
-- PostgreSQL database dump complete
--

\unrestrict 9gnszgwMlUUvu1gVXv3Cy6L7riJEliph9BDzmeCU4ZErY3T1a9fOJHc4zWlW5zp

