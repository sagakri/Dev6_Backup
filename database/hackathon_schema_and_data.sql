--
-- PostgreSQL database dump
--

\restrict m1CP19YfQ7li2Zq3UgEqFc5eL57rRD0PDeTxAPwea7Plsf7G8JMCMjq8koEQF7N

-- Dumped from database version 16.16
-- Dumped by pg_dump version 16.16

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

ALTER TABLE IF EXISTS ONLY hackathon.user_roles DROP CONSTRAINT IF EXISTS fk_user_roles__users;
ALTER TABLE IF EXISTS ONLY hackathon.user_roles DROP CONSTRAINT IF EXISTS fk_user_roles__hackathons;
ALTER TABLE IF EXISTS ONLY hackathon.user_roles DROP CONSTRAINT IF EXISTS fk_user_roles__granted_by;
ALTER TABLE IF EXISTS ONLY hackathon.teams DROP CONSTRAINT IF EXISTS fk_teams__teamlead;
ALTER TABLE IF EXISTS ONLY hackathon.teams DROP CONSTRAINT IF EXISTS fk_teams__hackathons;
ALTER TABLE IF EXISTS ONLY hackathon.team_members DROP CONSTRAINT IF EXISTS fk_team_members__users;
ALTER TABLE IF EXISTS ONLY hackathon.team_members DROP CONSTRAINT IF EXISTS fk_team_members__teams;
ALTER TABLE IF EXISTS ONLY hackathon.team_comments DROP CONSTRAINT IF EXISTS fk_team_comments__teams;
ALTER TABLE IF EXISTS ONLY hackathon.team_comments DROP CONSTRAINT IF EXISTS fk_team_comments__author;
ALTER TABLE IF EXISTS ONLY hackathon.support_tickets DROP CONSTRAINT IF EXISTS fk_support_tickets__users;
ALTER TABLE IF EXISTS ONLY hackathon.support_tickets DROP CONSTRAINT IF EXISTS fk_support_tickets__admin;
ALTER TABLE IF EXISTS ONLY hackathon.submissions DROP CONSTRAINT IF EXISTS fk_submissions__users;
ALTER TABLE IF EXISTS ONLY hackathon.submissions DROP CONSTRAINT IF EXISTS fk_submissions__teams;
ALTER TABLE IF EXISTS ONLY hackathon.notifications DROP CONSTRAINT IF EXISTS fk_notifications__users;
ALTER TABLE IF EXISTS ONLY hackathon.mentor_decisions DROP CONSTRAINT IF EXISTS fk_mentor_decisions__teams;
ALTER TABLE IF EXISTS ONLY hackathon.mentor_decisions DROP CONSTRAINT IF EXISTS fk_mentor_decisions__mentor;
ALTER TABLE IF EXISTS ONLY hackathon.mentor_assignments DROP CONSTRAINT IF EXISTS fk_mentor_assignments__teams;
ALTER TABLE IF EXISTS ONLY hackathon.mentor_assignments DROP CONSTRAINT IF EXISTS fk_mentor_assignments__mentor;
ALTER TABLE IF EXISTS ONLY hackathon.mentor_assignments DROP CONSTRAINT IF EXISTS fk_mentor_assignments__admin;
ALTER TABLE IF EXISTS ONLY hackathon.jury_scores DROP CONSTRAINT IF EXISTS fk_jury_scores__teams;
ALTER TABLE IF EXISTS ONLY hackathon.jury_scores DROP CONSTRAINT IF EXISTS fk_jury_scores__jury;
ALTER TABLE IF EXISTS ONLY hackathon.jury_scores DROP CONSTRAINT IF EXISTS fk_jury_scores__criteria;
ALTER TABLE IF EXISTS ONLY hackathon.jury_assignments DROP CONSTRAINT IF EXISTS fk_jury_assignments__teams;
ALTER TABLE IF EXISTS ONLY hackathon.jury_assignments DROP CONSTRAINT IF EXISTS fk_jury_assignments__jury;
ALTER TABLE IF EXISTS ONLY hackathon.criteria DROP CONSTRAINT IF EXISTS fk_criteria__hackathons;
DROP INDEX IF EXISTS hackathon.idx_users__email;
DROP INDEX IF EXISTS hackathon.idx_teams_hackathon_status;
DROP INDEX IF EXISTS hackathon.idx_teams__hack_status;
DROP INDEX IF EXISTS hackathon.idx_submissions_team_version;
DROP INDEX IF EXISTS hackathon.idx_submissions__team_version;
DROP INDEX IF EXISTS hackathon.idx_notifications__user_read;
DROP INDEX IF EXISTS hackathon.idx_mentor_decisions__team_date;
DROP INDEX IF EXISTS hackathon.idx_mentor_assignments_mentor_active;
DROP INDEX IF EXISTS hackathon.idx_mentor_assignments__mentor_active;
DROP INDEX IF EXISTS hackathon.idx_jury_scores_team_jury;
DROP INDEX IF EXISTS hackathon.idx_jury_scores__team_jury;
DROP INDEX IF EXISTS hackathon.idx_criteria__hackathon;
DROP INDEX IF EXISTS hackathon.idx_audit_log__created_actor;
DROP INDEX IF EXISTS hackathon.idx_audit_created_actor;
ALTER TABLE IF EXISTS ONLY hackathon.users DROP CONSTRAINT IF EXISTS uk_users__email;
ALTER TABLE IF EXISTS ONLY hackathon.user_roles DROP CONSTRAINT IF EXISTS uk_user_roles__user_role_hack;
ALTER TABLE IF EXISTS ONLY hackathon.user_roles DROP CONSTRAINT IF EXISTS uk_user_role_hackathon;
ALTER TABLE IF EXISTS ONLY hackathon.teams DROP CONSTRAINT IF EXISTS uk_teams__join_code;
ALTER TABLE IF EXISTS ONLY hackathon.teams DROP CONSTRAINT IF EXISTS uk_teams__hack_name;
ALTER TABLE IF EXISTS ONLY hackathon.teams DROP CONSTRAINT IF EXISTS uk_team_hackathon_name;
ALTER TABLE IF EXISTS ONLY hackathon.jury_scores DROP CONSTRAINT IF EXISTS uk_jury_scores__team_jury_crit;
ALTER TABLE IF EXISTS ONLY hackathon.jury_scores DROP CONSTRAINT IF EXISTS uk_jury_score;
ALTER TABLE IF EXISTS ONLY hackathon.users DROP CONSTRAINT IF EXISTS pk_users;
ALTER TABLE IF EXISTS ONLY hackathon.user_roles DROP CONSTRAINT IF EXISTS pk_user_roles;
ALTER TABLE IF EXISTS ONLY hackathon.teams DROP CONSTRAINT IF EXISTS pk_teams;
ALTER TABLE IF EXISTS ONLY hackathon.team_members DROP CONSTRAINT IF EXISTS pk_team_members;
ALTER TABLE IF EXISTS ONLY hackathon.team_comments DROP CONSTRAINT IF EXISTS pk_team_comments;
ALTER TABLE IF EXISTS ONLY hackathon.support_tickets DROP CONSTRAINT IF EXISTS pk_support_tickets;
ALTER TABLE IF EXISTS ONLY hackathon.submissions DROP CONSTRAINT IF EXISTS pk_submissions;
ALTER TABLE IF EXISTS ONLY hackathon.platform_settings DROP CONSTRAINT IF EXISTS pk_platform_settings;
ALTER TABLE IF EXISTS ONLY hackathon.notifications DROP CONSTRAINT IF EXISTS pk_notifications;
ALTER TABLE IF EXISTS ONLY hackathon.mentor_decisions DROP CONSTRAINT IF EXISTS pk_mentor_decisions;
ALTER TABLE IF EXISTS ONLY hackathon.mentor_assignments DROP CONSTRAINT IF EXISTS pk_mentor_assignments;
ALTER TABLE IF EXISTS ONLY hackathon.jury_scores DROP CONSTRAINT IF EXISTS pk_jury_scores;
ALTER TABLE IF EXISTS ONLY hackathon.jury_assignments DROP CONSTRAINT IF EXISTS pk_jury_assignments;
ALTER TABLE IF EXISTS ONLY hackathon.hackathons DROP CONSTRAINT IF EXISTS pk_hackathons;
ALTER TABLE IF EXISTS ONLY hackathon.criteria DROP CONSTRAINT IF EXISTS pk_criteria;
ALTER TABLE IF EXISTS ONLY hackathon.audit_log DROP CONSTRAINT IF EXISTS pk_audit_log;
ALTER TABLE IF EXISTS ONLY hackathon.users DROP CONSTRAINT IF EXISTS idx_users_email;
ALTER TABLE IF EXISTS ONLY hackathon.teams DROP CONSTRAINT IF EXISTS idx_teams_join_code;
ALTER TABLE IF EXISTS hackathon.users ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS hackathon.user_roles ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS hackathon.teams ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS hackathon.team_comments ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS hackathon.support_tickets ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS hackathon.submissions ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS hackathon.notifications ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS hackathon.mentor_decisions ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS hackathon.mentor_assignments ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS hackathon.jury_scores ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS hackathon.hackathons ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS hackathon.criteria ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS hackathon.audit_log ALTER COLUMN id DROP DEFAULT;
DROP SEQUENCE IF EXISTS hackathon.users_id_seq;
DROP TABLE IF EXISTS hackathon.users;
DROP SEQUENCE IF EXISTS hackathon.user_roles_id_seq;
DROP TABLE IF EXISTS hackathon.user_roles;
DROP SEQUENCE IF EXISTS hackathon.teams_id_seq;
DROP TABLE IF EXISTS hackathon.teams;
DROP TABLE IF EXISTS hackathon.team_members;
DROP SEQUENCE IF EXISTS hackathon.team_comments_id_seq;
DROP TABLE IF EXISTS hackathon.team_comments;
DROP SEQUENCE IF EXISTS hackathon.support_tickets_id_seq;
DROP TABLE IF EXISTS hackathon.support_tickets;
DROP SEQUENCE IF EXISTS hackathon.submissions_id_seq;
DROP TABLE IF EXISTS hackathon.submissions;
DROP TABLE IF EXISTS hackathon.platform_settings;
DROP SEQUENCE IF EXISTS hackathon.notifications_id_seq;
DROP TABLE IF EXISTS hackathon.notifications;
DROP SEQUENCE IF EXISTS hackathon.mentor_decisions_id_seq;
DROP TABLE IF EXISTS hackathon.mentor_decisions;
DROP SEQUENCE IF EXISTS hackathon.mentor_assignments_id_seq;
DROP TABLE IF EXISTS hackathon.mentor_assignments;
DROP SEQUENCE IF EXISTS hackathon.jury_scores_id_seq;
DROP TABLE IF EXISTS hackathon.jury_scores;
DROP TABLE IF EXISTS hackathon.jury_assignments;
DROP SEQUENCE IF EXISTS hackathon.hackathons_id_seq;
DROP TABLE IF EXISTS hackathon.hackathons;
DROP SEQUENCE IF EXISTS hackathon.criteria_id_seq;
DROP TABLE IF EXISTS hackathon.criteria;
DROP SEQUENCE IF EXISTS hackathon.audit_log_id_seq;
DROP TABLE IF EXISTS hackathon.audit_log;
DROP SCHEMA IF EXISTS hackathon;
--
-- Name: hackathon; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA hackathon;


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: audit_log; Type: TABLE; Schema: hackathon; Owner: -
--

CREATE TABLE hackathon.audit_log (
    id bigint NOT NULL,
    actor_id bigint,
    actor_name character varying(150),
    actor_role character varying(50),
    action character varying(50) NOT NULL,
    entity character varying(50) NOT NULL,
    entity_id bigint,
    old_value text,
    new_value text,
    ip_address character varying(45),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: audit_log_id_seq; Type: SEQUENCE; Schema: hackathon; Owner: -
--

CREATE SEQUENCE hackathon.audit_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: audit_log_id_seq; Type: SEQUENCE OWNED BY; Schema: hackathon; Owner: -
--

ALTER SEQUENCE hackathon.audit_log_id_seq OWNED BY hackathon.audit_log.id;


--
-- Name: criteria; Type: TABLE; Schema: hackathon; Owner: -
--

CREATE TABLE hackathon.criteria (
    id bigint NOT NULL,
    hackathon_id bigint NOT NULL,
    name character varying(150) NOT NULL,
    description character varying(500),
    weight smallint NOT NULL,
    max_score smallint DEFAULT 10 NOT NULL,
    sort_order smallint DEFAULT 1 NOT NULL,
    CONSTRAINT chk_criteria__max_score CHECK ((max_score > 0)),
    CONSTRAINT chk_criteria__weight CHECK (((weight >= 1) AND (weight <= 100)))
);


--
-- Name: criteria_id_seq; Type: SEQUENCE; Schema: hackathon; Owner: -
--

CREATE SEQUENCE hackathon.criteria_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: criteria_id_seq; Type: SEQUENCE OWNED BY; Schema: hackathon; Owner: -
--

ALTER SEQUENCE hackathon.criteria_id_seq OWNED BY hackathon.criteria.id;


--
-- Name: hackathons; Type: TABLE; Schema: hackathon; Owner: -
--

CREATE TABLE hackathon.hackathons (
    id bigint NOT NULL,
    title character varying(200) NOT NULL,
    short_description character varying(300) NOT NULL,
    task_text text NOT NULL,
    banner_url character varying(500),
    status character varying(20) NOT NULL,
    reg_start timestamp with time zone NOT NULL,
    reg_deadline timestamp with time zone NOT NULL,
    submit_deadline timestamp with time zone NOT NULL,
    mentor_deadline timestamp with time zone NOT NULL,
    jury_start timestamp with time zone NOT NULL,
    jury_deadline timestamp with time zone NOT NULL,
    results_date timestamp with time zone NOT NULL,
    min_team_size smallint DEFAULT 1 NOT NULL,
    max_team_size smallint DEFAULT 5 NOT NULL,
    mentors_per_team smallint DEFAULT 1 NOT NULL,
    require_all_mentors boolean DEFAULT false NOT NULL,
    auto_stages boolean DEFAULT true NOT NULL,
    results_published boolean DEFAULT false NOT NULL,
    jury_mode character varying(30) DEFAULT 'ALL_EVALUATE_ALL'::character varying NOT NULL,
    show_mentor_comment_to_jury boolean DEFAULT true NOT NULL,
    checklist_items text,
    CONSTRAINT chk_hackathons__dates CHECK (((reg_start < reg_deadline) AND (reg_deadline < submit_deadline) AND (submit_deadline < mentor_deadline) AND (mentor_deadline < jury_start) AND (jury_start < jury_deadline) AND (jury_deadline <= results_date))),
    CONSTRAINT chk_hackathons__team_size CHECK (((min_team_size >= 1) AND (max_team_size >= min_team_size) AND (mentors_per_team >= 1)))
);


--
-- Name: hackathons_id_seq; Type: SEQUENCE; Schema: hackathon; Owner: -
--

CREATE SEQUENCE hackathon.hackathons_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: hackathons_id_seq; Type: SEQUENCE OWNED BY; Schema: hackathon; Owner: -
--

ALTER SEQUENCE hackathon.hackathons_id_seq OWNED BY hackathon.hackathons.id;


--
-- Name: jury_assignments; Type: TABLE; Schema: hackathon; Owner: -
--

CREATE TABLE hackathon.jury_assignments (
    team_id bigint NOT NULL,
    jury_id bigint NOT NULL,
    assigned_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: jury_scores; Type: TABLE; Schema: hackathon; Owner: -
--

CREATE TABLE hackathon.jury_scores (
    id bigint NOT NULL,
    team_id bigint NOT NULL,
    jury_id bigint NOT NULL,
    criterion_id bigint NOT NULL,
    score smallint NOT NULL,
    comment character varying(500),
    is_draft boolean DEFAULT false NOT NULL,
    scored_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT chk_jury_scores__nonneg CHECK ((score >= 0))
);


--
-- Name: jury_scores_id_seq; Type: SEQUENCE; Schema: hackathon; Owner: -
--

CREATE SEQUENCE hackathon.jury_scores_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: jury_scores_id_seq; Type: SEQUENCE OWNED BY; Schema: hackathon; Owner: -
--

ALTER SEQUENCE hackathon.jury_scores_id_seq OWNED BY hackathon.jury_scores.id;


--
-- Name: mentor_assignments; Type: TABLE; Schema: hackathon; Owner: -
--

CREATE TABLE hackathon.mentor_assignments (
    id bigint NOT NULL,
    team_id bigint NOT NULL,
    mentor_id bigint NOT NULL,
    assigned_by bigint NOT NULL,
    assigned_at timestamp with time zone DEFAULT now() NOT NULL,
    is_active boolean DEFAULT true NOT NULL
);


--
-- Name: mentor_assignments_id_seq; Type: SEQUENCE; Schema: hackathon; Owner: -
--

CREATE SEQUENCE hackathon.mentor_assignments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: mentor_assignments_id_seq; Type: SEQUENCE OWNED BY; Schema: hackathon; Owner: -
--

ALTER SEQUENCE hackathon.mentor_assignments_id_seq OWNED BY hackathon.mentor_assignments.id;


--
-- Name: mentor_decisions; Type: TABLE; Schema: hackathon; Owner: -
--

CREATE TABLE hackathon.mentor_decisions (
    id bigint NOT NULL,
    team_id bigint NOT NULL,
    mentor_id bigint NOT NULL,
    decision character varying(10) NOT NULL,
    comment character varying(1000),
    checklist_json text,
    decided_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: mentor_decisions_id_seq; Type: SEQUENCE; Schema: hackathon; Owner: -
--

CREATE SEQUENCE hackathon.mentor_decisions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: mentor_decisions_id_seq; Type: SEQUENCE OWNED BY; Schema: hackathon; Owner: -
--

ALTER SEQUENCE hackathon.mentor_decisions_id_seq OWNED BY hackathon.mentor_decisions.id;


--
-- Name: notifications; Type: TABLE; Schema: hackathon; Owner: -
--

CREATE TABLE hackathon.notifications (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    type character varying(50) NOT NULL,
    title character varying(200) NOT NULL,
    body text NOT NULL,
    is_read boolean DEFAULT false NOT NULL,
    sent_email boolean DEFAULT false NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: notifications_id_seq; Type: SEQUENCE; Schema: hackathon; Owner: -
--

CREATE SEQUENCE hackathon.notifications_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: notifications_id_seq; Type: SEQUENCE OWNED BY; Schema: hackathon; Owner: -
--

ALTER SEQUENCE hackathon.notifications_id_seq OWNED BY hackathon.notifications.id;


--
-- Name: platform_settings; Type: TABLE; Schema: hackathon; Owner: -
--

CREATE TABLE hackathon.platform_settings (
    setting_key character varying(100) NOT NULL,
    setting_value text NOT NULL
);


--
-- Name: submissions; Type: TABLE; Schema: hackathon; Owner: -
--

CREATE TABLE hackathon.submissions (
    id bigint NOT NULL,
    team_id bigint NOT NULL,
    version smallint NOT NULL,
    video_url character varying(500) NOT NULL,
    presentation_url character varying(500) NOT NULL,
    project_url character varying(500) NOT NULL,
    submitted_by bigint NOT NULL,
    submitted_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT chk_submissions__version CHECK ((version >= 1))
);


--
-- Name: submissions_id_seq; Type: SEQUENCE; Schema: hackathon; Owner: -
--

CREATE SEQUENCE hackathon.submissions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: submissions_id_seq; Type: SEQUENCE OWNED BY; Schema: hackathon; Owner: -
--

ALTER SEQUENCE hackathon.submissions_id_seq OWNED BY hackathon.submissions.id;


--
-- Name: support_tickets; Type: TABLE; Schema: hackathon; Owner: -
--

CREATE TABLE hackathon.support_tickets (
    id bigint NOT NULL,
    user_id bigint,
    email character varying(150),
    subject character varying(200) NOT NULL,
    body text NOT NULL,
    reply text,
    status character varying(20) NOT NULL,
    assigned_to bigint,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    closed_at timestamp with time zone,
    contact_email character varying(150)
);


--
-- Name: support_tickets_id_seq; Type: SEQUENCE; Schema: hackathon; Owner: -
--

CREATE SEQUENCE hackathon.support_tickets_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: support_tickets_id_seq; Type: SEQUENCE OWNED BY; Schema: hackathon; Owner: -
--

ALTER SEQUENCE hackathon.support_tickets_id_seq OWNED BY hackathon.support_tickets.id;


--
-- Name: team_comments; Type: TABLE; Schema: hackathon; Owner: -
--

CREATE TABLE hackathon.team_comments (
    id bigint NOT NULL,
    team_id bigint NOT NULL,
    author_id bigint NOT NULL,
    body character varying(1000) NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: team_comments_id_seq; Type: SEQUENCE; Schema: hackathon; Owner: -
--

CREATE SEQUENCE hackathon.team_comments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: team_comments_id_seq; Type: SEQUENCE OWNED BY; Schema: hackathon; Owner: -
--

ALTER SEQUENCE hackathon.team_comments_id_seq OWNED BY hackathon.team_comments.id;


--
-- Name: team_members; Type: TABLE; Schema: hackathon; Owner: -
--

CREATE TABLE hackathon.team_members (
    team_id bigint NOT NULL,
    user_id bigint NOT NULL,
    joined_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: teams; Type: TABLE; Schema: hackathon; Owner: -
--

CREATE TABLE hackathon.teams (
    id bigint NOT NULL,
    hackathon_id bigint NOT NULL,
    name character varying(50) NOT NULL,
    join_code character varying(6) NOT NULL,
    teamlead_id bigint NOT NULL,
    status character varying(20) NOT NULL,
    prize_place character varying(100),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: teams_id_seq; Type: SEQUENCE; Schema: hackathon; Owner: -
--

CREATE SEQUENCE hackathon.teams_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: teams_id_seq; Type: SEQUENCE OWNED BY; Schema: hackathon; Owner: -
--

ALTER SEQUENCE hackathon.teams_id_seq OWNED BY hackathon.teams.id;


--
-- Name: user_roles; Type: TABLE; Schema: hackathon; Owner: -
--

CREATE TABLE hackathon.user_roles (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    role character varying(20) NOT NULL,
    hackathon_id bigint,
    granted_by bigint,
    granted_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: user_roles_id_seq; Type: SEQUENCE; Schema: hackathon; Owner: -
--

CREATE SEQUENCE hackathon.user_roles_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: user_roles_id_seq; Type: SEQUENCE OWNED BY; Schema: hackathon; Owner: -
--

ALTER SEQUENCE hackathon.user_roles_id_seq OWNED BY hackathon.user_roles.id;


--
-- Name: users; Type: TABLE; Schema: hackathon; Owner: -
--

CREATE TABLE hackathon.users (
    id bigint NOT NULL,
    full_name character varying(100) NOT NULL,
    email character varying(150) NOT NULL,
    password_hash character varying(255) NOT NULL,
    education_type character varying(20) NOT NULL,
    institution character varying(150) NOT NULL,
    grade smallint,
    course smallint,
    faculty character varying(150),
    telegram character varying(100),
    phone character varying(20) NOT NULL,
    instagram character varying(100),
    extra_info character varying(500),
    is_blocked boolean DEFAULT false NOT NULL,
    failed_attempts integer DEFAULT 0 NOT NULL,
    locked_until timestamp with time zone,
    reset_token character varying(100),
    reset_token_expires_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    reset_token_expiry timestamp(6) with time zone
);


--
-- Name: users_id_seq; Type: SEQUENCE; Schema: hackathon; Owner: -
--

CREATE SEQUENCE hackathon.users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: hackathon; Owner: -
--

ALTER SEQUENCE hackathon.users_id_seq OWNED BY hackathon.users.id;


--
-- Name: audit_log id; Type: DEFAULT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.audit_log ALTER COLUMN id SET DEFAULT nextval('hackathon.audit_log_id_seq'::regclass);


--
-- Name: criteria id; Type: DEFAULT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.criteria ALTER COLUMN id SET DEFAULT nextval('hackathon.criteria_id_seq'::regclass);


--
-- Name: hackathons id; Type: DEFAULT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.hackathons ALTER COLUMN id SET DEFAULT nextval('hackathon.hackathons_id_seq'::regclass);


--
-- Name: jury_scores id; Type: DEFAULT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.jury_scores ALTER COLUMN id SET DEFAULT nextval('hackathon.jury_scores_id_seq'::regclass);


--
-- Name: mentor_assignments id; Type: DEFAULT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.mentor_assignments ALTER COLUMN id SET DEFAULT nextval('hackathon.mentor_assignments_id_seq'::regclass);


--
-- Name: mentor_decisions id; Type: DEFAULT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.mentor_decisions ALTER COLUMN id SET DEFAULT nextval('hackathon.mentor_decisions_id_seq'::regclass);


--
-- Name: notifications id; Type: DEFAULT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.notifications ALTER COLUMN id SET DEFAULT nextval('hackathon.notifications_id_seq'::regclass);


--
-- Name: submissions id; Type: DEFAULT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.submissions ALTER COLUMN id SET DEFAULT nextval('hackathon.submissions_id_seq'::regclass);


--
-- Name: support_tickets id; Type: DEFAULT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.support_tickets ALTER COLUMN id SET DEFAULT nextval('hackathon.support_tickets_id_seq'::regclass);


--
-- Name: team_comments id; Type: DEFAULT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.team_comments ALTER COLUMN id SET DEFAULT nextval('hackathon.team_comments_id_seq'::regclass);


--
-- Name: teams id; Type: DEFAULT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.teams ALTER COLUMN id SET DEFAULT nextval('hackathon.teams_id_seq'::regclass);


--
-- Name: user_roles id; Type: DEFAULT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.user_roles ALTER COLUMN id SET DEFAULT nextval('hackathon.user_roles_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.users ALTER COLUMN id SET DEFAULT nextval('hackathon.users_id_seq'::regclass);


--
-- Data for Name: audit_log; Type: TABLE DATA; Schema: hackathon; Owner: -
--

COPY hackathon.audit_log (id, actor_id, actor_name, actor_role, action, entity, entity_id, old_value, new_value, ip_address, created_at) FROM stdin;
1	31	Бектур Менторов (mentor1@hackaton.kg)	USER, MENTOR	LOGIN_SUCCESS	user	31	\N	Вход в систему	0:0:0:0:0:0:0:1	2026-12-09 00:35:36.304513+06
2	31	Бектур Менторов (mentor1@hackaton.kg)	USER, MENTOR	LOGIN_SUCCESS	user	31	\N	Вход в систему	0:0:0:0:0:0:0:1	2026-12-09 00:38:22.379618+06
3	31	Бектур Менторов (mentor1@hackaton.kg)	USER, MENTOR	LOGIN_SUCCESS	user	31	\N	Вход в систему	0:0:0:0:0:0:0:1	2026-12-09 00:39:03.25368+06
4	31	Бектур Менторов (mentor1@hackaton.kg)	USER, MENTOR	LOGIN_SUCCESS	user	31	\N	Вход в систему	0:0:0:0:0:0:0:1	2026-12-09 00:42:12.641879+06
5	31	Бектур Менторов (mentor1@hackaton.kg)	USER, MENTOR	LOGIN_SUCCESS	user	31	\N	Вход в систему	0:0:0:0:0:0:0:1	2026-12-09 00:44:06.093611+06
6	31	Бектур Менторов (mentor1@hackaton.kg)	USER, MENTOR	LOGOUT	user	31	\N	Выход	0:0:0:0:0:0:0:1	2026-12-09 00:44:33.2925+06
7	29	Айбек Администраторов (admin@hackaton.kg)	USER, ADMIN	LOGIN_SUCCESS	user	29	\N	Вход в систему	0:0:0:0:0:0:0:1	2026-12-09 00:45:18.756866+06
38	29	Айбек Администраторов (admin@hackaton.kg)	USER, ADMIN	LOGIN_SUCCESS	user	29	\N	Вход в систему	0:0:0:0:0:0:0:1	2026-12-09 11:37:00.961541+06
39	29	Айбек Администраторов (admin@hackaton.kg)	USER, ADMIN	RESULTS_PUBLISH	hackathon	4	false	true (FINISHED)	0:0:0:0:0:0:0:1	2026-12-09 11:37:25.065935+06
40	29	Айбек Администраторов (admin@hackaton.kg)	USER, ADMIN	LOGOUT	user	29	\N	Выход	0:0:0:0:0:0:0:1	2026-12-09 11:38:04.773863+06
41	42	sagakiri (ukukgpt11@eblanomail.com)	USER	REGISTER	user	42	\N	ukukgpt11@eblanomail.com	0:0:0:0:0:0:0:1	2026-12-09 11:39:51.198735+06
42	42	sagakiri (ukukgpt11@eblanomail.com)	USER	LOGIN_SUCCESS	user	42	\N	Вход в систему	0:0:0:0:0:0:0:1	2026-12-09 11:40:01.109187+06
43	42	sagakiri (ukukgpt11@eblanomail.com)	USER	LOGIN_SUCCESS	user	42	\N	Вход в систему	0:0:0:0:0:0:0:1	2026-12-10 23:51:09.686009+06
44	42	sagakiri (ukukgpt11@eblanomail.com)	USER	TEAM_CREATE	team	7	\N	Aleks (2AWVAY)	0:0:0:0:0:0:0:1	2026-12-10 23:51:27.509576+06
45	42	sagakiri (ukukgpt11@eblanomail.com)	USER	TEAM_COMMENT	team	7	\N	re	0:0:0:0:0:0:0:1	2026-12-10 23:51:34.770974+06
46	42	sagakiri (ukukgpt11@eblanomail.com)	USER	TEAM_COMMENT	team	7	\N	dsffs	0:0:0:0:0:0:0:1	2026-12-10 23:53:03.019468+06
47	42	sagakiri (ukukgpt11@eblanomail.com)	USER	LOGOUT	user	42	\N	Выход	0:0:0:0:0:0:0:1	2026-12-10 23:53:08.097736+06
48	29	Айбек Администраторов (admin@hackaton.kg)	USER, ADMIN	LOGIN_FAILED	user	29	\N	Попытка #1	0:0:0:0:0:0:0:1	2026-12-10 23:53:26.558535+06
49	29	Айбек Администраторов (admin@hackaton.kg)	USER, ADMIN	LOGIN_SUCCESS	user	29	\N	Вход в систему	0:0:0:0:0:0:0:1	2026-12-10 23:53:49.397447+06
\.


--
-- Data for Name: criteria; Type: TABLE DATA; Schema: hackathon; Owner: -
--

COPY hackathon.criteria (id, hackathon_id, name, description, weight, max_score, sort_order) FROM stdin;
3	2	Актуальность и польза	Насколько задача важна и применима на практике	20	10	1
4	2	Техническая реализация	Качество архитектуры, кода и работоспособность прототипа	30	10	2
5	2	Новизна решения	Оригинальность подхода и технологическая новизна	20	10	3
6	2	Качество презентации	Ясность подачи, структура и убедительность выступления	15	10	4
7	2	Готовность к запуску	Потенциал внедрения и масштабирования	15	10	5
8	3	Актуальность и польза	Насколько задача важна и применима на практике	20	10	1
9	3	Техническая реализация	Качество архитектуры, кода и работоспособность прототипа	30	10	2
10	3	Новизна решения	Оригинальность подхода и технологическая новизна	20	10	3
11	3	Качество презентации	Ясность подачи, структура и убедительность выступления	15	10	4
12	3	Готовность к запуску	Потенциал внедрения и масштабирования	15	10	5
13	4	Актуальность и польза	Насколько задача важна и применима на практике	20	10	1
14	4	Техническая реализация	Качество архитектуры, кода и работоспособность прототипа	30	10	2
15	4	Новизна решения	Оригинальность подхода и технологическая новизна	20	10	3
16	4	Качество презентации	Ясность подачи, структура и убедительность выступления	15	10	4
17	4	Готовность к запуску	Потенциал внедрения и масштабирования	15	10	5
\.


--
-- Data for Name: hackathons; Type: TABLE DATA; Schema: hackathon; Owner: -
--

COPY hackathon.hackathons (id, title, short_description, task_text, banner_url, status, reg_start, reg_deadline, submit_deadline, mentor_deadline, jury_start, jury_deadline, results_date, min_team_size, max_team_size, mentors_per_team, require_all_mentors, auto_stages, results_published, jury_mode, show_mentor_comment_to_jury, checklist_items) FROM stdin;
2	INAI AI & FinTech Hackathon 2026	Создайте прототип цифрового решения на базе ИИ или FinTech за 48 часов и защитите его перед экспертами индустрии.	Разработайте рабочий веб- или мобильный прототип, решающий актуальную задачу в сфере образования, финансов или городских сервисов.\n\nФормат сдачи: ссылка на демо-видео (до 3 минут), ссылка на презентацию и ссылка на репозиторий/проект.	\N	RUNNING	2026-12-07 00:16:20.146729+06	2026-12-12 00:16:20.146729+06	2026-12-14 00:16:20.146729+06	2026-12-16 00:16:20.146729+06	2026-12-17 00:16:20.146729+06	2026-12-19 00:16:20.146729+06	2026-12-20 00:16:20.146729+06	1	5	1	f	f	f	ALL_EVALUATE_ALL	t	Работа отправлена до дедлайна\nВсе три ссылки открываются\nПроект соответствует теме задания\nПрезентация содержит описание решения\nКоманда соответствует правилам по составу
3	INAI Smart City Hackathon 2025	Проведённый городской хакатон по цифровым сервисам для Бишкека, транспорту и экологии.	Разработайте прототип решения для умного города: мониторинг транспорта, экологии или городских обращений.	\N	FINISHED	2026-10-10 00:16:20.146729+06	2026-10-20 00:16:20.146729+06	2026-10-25 00:16:20.146729+06	2026-10-28 00:16:20.146729+06	2026-10-29 00:16:20.146729+06	2026-11-01 00:16:20.146729+06	2026-11-02 00:16:20.146729+06	1	5	1	f	f	t	ALL_EVALUATE_ALL	t	Работа отправлена до дедлайна\nВсе три ссылки открываются\nПроект соответствует теме задания\nПрезентация содержит описание решения\nКоманда соответствует правилам по составу
4	INAI CyberSecurity & Cloud Cup 2027	Предстоящий хакатон по кибербезопасности, защите данных и облачным технологиям.	Создайте инструмент анализа уязвимостей, защиты API или мониторинга облачной инфраструктуры.	\N	FINISHED	2026-12-19 00:16:20.146729+06	2027-01-03 00:16:20.146729+06	2027-01-08 00:16:20.146729+06	2027-01-10 00:16:20.146729+06	2027-01-11 00:16:20.146729+06	2027-01-14 00:16:20.146729+06	2027-01-15 00:16:20.146729+06	1	5	1	f	f	t	ALL_EVALUATE_ALL	t	Работа отправлена до дедлайна\nВсе три ссылки открываются\nПроект соответствует теме задания\nПрезентация содержит описание решения\nКоманда соответствует правилам по составу
\.


--
-- Data for Name: jury_assignments; Type: TABLE DATA; Schema: hackathon; Owner: -
--

COPY hackathon.jury_assignments (team_id, jury_id, assigned_at) FROM stdin;
\.


--
-- Data for Name: jury_scores; Type: TABLE DATA; Schema: hackathon; Owner: -
--

COPY hackathon.jury_scores (id, team_id, jury_id, criterion_id, score, comment, is_draft, scored_at) FROM stdin;
\.


--
-- Data for Name: mentor_assignments; Type: TABLE DATA; Schema: hackathon; Owner: -
--

COPY hackathon.mentor_assignments (id, team_id, mentor_id, assigned_by, assigned_at, is_active) FROM stdin;
1	1	31	29	2026-12-09 00:16:20.23736+06	t
2	2	31	29	2026-12-09 00:16:20.259495+06	t
\.


--
-- Data for Name: mentor_decisions; Type: TABLE DATA; Schema: hackathon; Owner: -
--

COPY hackathon.mentor_decisions (id, team_id, mentor_id, decision, comment, checklist_json, decided_at) FROM stdin;
1	1	31	PASS	Отличный прототип, все ссылки открываются, презентация чёткая.	\N	2026-12-08 23:16:20.146729+06
\.


--
-- Data for Name: notifications; Type: TABLE DATA; Schema: hackathon; Owner: -
--

COPY hackathon.notifications (id, user_id, type, title, body, is_read, sent_email, created_at) FROM stdin;
1	42	REGISTER	Добро пожаловать на платформу!	Ваша учётная запись успешно создана. Вы можете выбрать хакатон и создать команду.	f	t	2026-12-09 11:39:51.201246+06
2	42	TEAM_CREATED	Команда «Aleks» создана	Код для приглашения участников: 2AWVAY. Вы назначены тимлидом.	f	t	2026-12-10 23:51:27.514976+06
\.


--
-- Data for Name: platform_settings; Type: TABLE DATA; Schema: hackathon; Owner: -
--

COPY hackathon.platform_settings (setting_key, setting_value) FROM stdin;
\.


--
-- Data for Name: submissions; Type: TABLE DATA; Schema: hackathon; Owner: -
--

COPY hackathon.submissions (id, team_id, version, video_url, presentation_url, project_url, submitted_by, submitted_at) FROM stdin;
1	1	1	https://youtu.be/demo1	https://docs.google.com/presentation/d/demo1	https://github.com/inai/neuralkg	36	2026-12-09 00:16:20.225036+06
2	2	1	https://youtu.be/demo2	https://docs.google.com/presentation/d/demo2	https://github.com/inai/finflow	37	2026-12-09 00:16:20.255929+06
3	3	1	https://youtu.be/demo3	https://docs.google.com/presentation/d/demo3	https://github.com/inai/edubot	38	2026-12-09 00:16:20.263674+06
4	5	1	https://youtu.be/past1	https://docs.google.com/presentation/d/past1	https://github.com/inai/bishkek-ai	40	2026-12-09 00:16:20.285276+06
5	6	1	https://youtu.be/past2	https://docs.google.com/presentation/d/past2	https://github.com/inai/ecoroute	41	2026-12-09 00:16:20.290538+06
\.


--
-- Data for Name: support_tickets; Type: TABLE DATA; Schema: hackathon; Owner: -
--

COPY hackathon.support_tickets (id, user_id, email, subject, body, reply, status, assigned_to, created_at, closed_at, contact_email) FROM stdin;
\.


--
-- Data for Name: team_comments; Type: TABLE DATA; Schema: hackathon; Owner: -
--

COPY hackathon.team_comments (id, team_id, author_id, body, created_at) FROM stdin;
1	7	42	re	2026-12-10 23:51:34.763788+06
2	7	42	dsffs	2026-12-10 23:53:03.017273+06
\.


--
-- Data for Name: team_members; Type: TABLE DATA; Schema: hackathon; Owner: -
--

COPY hackathon.team_members (team_id, user_id, joined_at) FROM stdin;
1	36	2026-12-09 00:16:20.2017+06
1	40	2026-12-09 00:16:20.220167+06
2	37	2026-12-09 00:16:20.252134+06
2	41	2026-12-09 00:16:20.253807+06
3	38	2026-12-09 00:16:20.262664+06
4	39	2026-12-09 00:16:20.26696+06
5	40	2026-12-09 00:16:20.283139+06
6	41	2026-12-09 00:16:20.289088+06
7	42	2026-12-10 23:51:27.501883+06
\.


--
-- Data for Name: teams; Type: TABLE DATA; Schema: hackathon; Owner: -
--

COPY hackathon.teams (id, hackathon_id, name, join_code, teamlead_id, status, prize_place, created_at) FROM stdin;
1	2	NeuralKG	NRKG01	36	APPROVED	\N	2026-12-09 00:16:20.193294+06
2	2	FinFlow	FFLW02	37	IN_REVIEW	\N	2026-12-09 00:16:20.249973+06
3	2	EduBot	EDUB03	38	SUBMITTED	\N	2026-12-09 00:16:20.261158+06
4	2	GreenTech	GRNT04	39	DRAFT	\N	2026-12-09 00:16:20.265672+06
5	3	BishkekAI	BSHK01	40	WINNER	1 место	2026-12-09 00:16:20.278+06
6	3	EcoRoute	ECOR02	41	WINNER	2 место	2026-12-09 00:16:20.285276+06
7	2	Aleks	2AWVAY	42	DRAFT	\N	2026-12-10 23:51:27.495632+06
\.


--
-- Data for Name: user_roles; Type: TABLE DATA; Schema: hackathon; Owner: -
--

COPY hackathon.user_roles (id, user_id, role, hackathon_id, granted_by, granted_at) FROM stdin;
21	29	USER	\N	29	2026-12-09 00:16:18.530463+06
22	29	ADMIN	\N	29	2026-12-09 00:16:18.536253+06
23	30	USER	\N	29	2026-12-09 00:16:18.660947+06
24	30	ADMIN	\N	29	2026-12-09 00:16:18.660947+06
25	31	USER	\N	29	2026-12-09 00:16:20.130779+06
26	32	USER	\N	29	2026-12-09 00:16:20.134105+06
27	33	USER	\N	29	2026-12-09 00:16:20.13648+06
28	34	USER	\N	29	2026-12-09 00:16:20.137034+06
29	35	USER	\N	29	2026-12-09 00:16:20.137034+06
30	36	USER	\N	29	2026-12-09 00:16:20.137034+06
31	37	USER	\N	29	2026-12-09 00:16:20.137034+06
32	38	USER	\N	29	2026-12-09 00:16:20.137034+06
33	39	USER	\N	29	2026-12-09 00:16:20.137034+06
34	40	USER	\N	29	2026-12-09 00:16:20.137034+06
35	41	USER	\N	29	2026-12-09 00:16:20.146729+06
36	31	MENTOR	2	29	2026-12-09 00:16:20.185169+06
37	32	MENTOR	2	29	2026-12-09 00:16:20.188715+06
38	33	MENTOR	2	29	2026-12-09 00:16:20.188715+06
39	34	JURY	2	29	2026-12-09 00:16:20.192285+06
40	35	JURY	2	29	2026-12-09 00:16:20.193294+06
41	31	MENTOR	3	29	2026-12-09 00:16:20.278+06
42	34	JURY	3	29	2026-12-09 00:16:20.278+06
43	31	MENTOR	4	29	2026-12-09 00:16:20.300361+06
44	34	JURY	4	29	2026-12-09 00:16:20.302073+06
45	42	USER	\N	\N	2026-12-09 11:39:51.192215+06
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: hackathon; Owner: -
--

COPY hackathon.users (id, full_name, email, password_hash, education_type, institution, grade, course, faculty, telegram, phone, instagram, extra_info, is_blocked, failed_attempts, locked_until, reset_token, reset_token_expires_at, created_at, reset_token_expiry) FROM stdin;
2	TEST_USER	существующий_email	test_hash	UNIVERSITY	TEST	\N	\N	\N	\N	+996700000000	\N	\N	f	0	\N	\N	\N	2026-12-06 14:02:45.856728+06	\N
30	Администратор ИНАИ	admin@inai.kg	$2a$10$cvC/xJUcPoYelPLKywVkAuN2klCgZTyN./av6utSpanlWmHuCodKO	UNIVERSITY	INAI.KG	\N	2	Прикладная информатика	\N	+996700000099	\N	\N	f	0	\N	\N	\N	2026-12-09 00:16:18.656381+06	\N
31	Бектур Менторов	mentor1@hackaton.kg	$2a$10$vjHXoAMaZblP1rV0NpH6fODl5cARmmMqhCn.gD/wJ9o3u6rSSwJQK	UNIVERSITY	INAI.KG	\N	2	Прикладная информатика	\N	+996700000002	\N	\N	f	0	\N	\N	\N	2026-12-09 00:16:18.7861+06	\N
32	Алина Наставникова	mentor2@hackaton.kg	$2a$10$L41VueMMGEZ54YHkvWgso.tumSHJ7nFUUyIx8V/khjFGceY17A2oy	UNIVERSITY	АУЦА	\N	2	Прикладная информатика	\N	+996700000003	\N	\N	f	0	\N	\N	\N	2026-12-09 00:16:18.907251+06	\N
33	Данияр Экспертов	mentor3@hackaton.kg	$2a$10$prDt557ZWJxhQVthGcLk8.EZv1UnSI8VQxJhjNXyzC4GmgDWnoN/O	UNIVERSITY	КГТУ	\N	2	Прикладная информатика	\N	+996700000004	\N	\N	f	0	\N	\N	\N	2026-12-09 00:16:19.036781+06	\N
34	Тимур Жюриев	jury1@hackaton.kg	$2a$10$vI2GYgdW77d..dm70PKvMe4ZI1z/TNMhcQzOi6vcoIDWdemKoL5yG	UNIVERSITY	ПВТ КР	\N	2	Прикладная информатика	\N	+996700000005	\N	\N	f	0	\N	\N	\N	2026-12-09 00:16:19.158807+06	\N
35	Мадина Судьина	jury2@hackaton.kg	$2a$10$.J2e61xsQ1pGWwln8Ep7MeX5E62IshPo9SpAW5Vd29opTmmTvzvte	UNIVERSITY	TechHub Bishkek	\N	2	Прикладная информатика	\N	+996700000006	\N	\N	f	0	\N	\N	\N	2026-12-09 00:16:19.301932+06	\N
36	Эрлан Тимлидов	lead1@hackaton.kg	$2a$10$3c69pBdgdW1gOMcZyUGTPObbAfkgSlBjENH5ES/KjVbuTpvFOERXO	UNIVERSITY	INAI.KG	\N	2	Прикладная информатика	\N	+996700111111	\N	\N	f	0	\N	\N	\N	2026-12-09 00:16:19.456136+06	\N
37	Айдана Кодова	lead2@hackaton.kg	$2a$10$UhZtFVzcdMUiusxgd/.jFujGSvb5xoLRE.KJ32qYEM5w0ItP5UwlC	UNIVERSITY	КГТУ им. И. Раззакова	\N	2	Прикладная информатика	\N	+996700222222	\N	\N	f	0	\N	\N	\N	2026-12-09 00:16:19.593883+06	\N
38	Санжар Проектов	lead3@hackaton.kg	$2a$10$fMXjLB.zr19NYhmiSFJQ.uIm/lipOrsQguIOEKmI3C.VMzucmGDqC	COLLEGE	Колледж ИНАИ	\N	2	Прикладная информатика	\N	+996700333333	\N	\N	f	0	\N	\N	\N	2026-12-09 00:16:19.730272+06	\N
39	Камила Стартапова	lead4@hackaton.kg	$2a$10$V5wTCNMhlK1LjV3h6PPPK.ijguH5bt0gcJsrVc2l8ecjt5nTr/Zxm	SCHOOL	Школа-гимназия №61	11	\N	\N	\N	+996700444444	\N	\N	f	0	\N	\N	\N	2026-12-09 00:16:19.85265+06	\N
40	Нурбек Участников	user1@hackaton.kg	$2a$10$LPR7jcyLRZIpoMnt.Mqe/.0ygCHFIFohAPF5G6HF64mVtIduMr0ue	UNIVERSITY	INAI.KG	\N	2	Прикладная информатика	\N	+996700555555	\N	\N	f	0	\N	\N	\N	2026-12-09 00:16:19.998564+06	\N
41	Бермет Дизайнова	user2@hackaton.kg	$2a$10$1hI20etidUIr21FY.Ohi8uTNB873aVDlHtMdZasGXLri2n0.tr5fO	UNIVERSITY	АУЦА	\N	2	Прикладная информатика	\N	+996700666666	\N	\N	f	0	\N	\N	\N	2026-12-09 00:16:20.125708+06	\N
42	sagakiri	ukukgpt11@eblanomail.com	$2a$10$GPzPGTCyi6RYY0xALWjDPe5suyB4Y6WghaAvwv0DH8b4XBClKJdCy	UNIVERSITY	INAI.KG	\N	3	AIN	@user	+996555999111	\N	\N	f	0	\N	\N	\N	2026-12-09 11:39:51.180007+06	\N
29	Айбек Администраторов	admin@hackaton.kg	$2a$10$wYqocNfUD5ODS/swL0dlou9Qky/KI.qXRfUlblZj314HQp6Cn40XC	UNIVERSITY	INAI.KG	\N	2	Прикладная информатика	\N	+996700000001	\N	\N	f	0	\N	\N	\N	2026-12-09 00:16:18.44316+06	\N
\.


--
-- Name: audit_log_id_seq; Type: SEQUENCE SET; Schema: hackathon; Owner: -
--

SELECT pg_catalog.setval('hackathon.audit_log_id_seq', 49, true);


--
-- Name: criteria_id_seq; Type: SEQUENCE SET; Schema: hackathon; Owner: -
--

SELECT pg_catalog.setval('hackathon.criteria_id_seq', 17, true);


--
-- Name: hackathons_id_seq; Type: SEQUENCE SET; Schema: hackathon; Owner: -
--

SELECT pg_catalog.setval('hackathon.hackathons_id_seq', 4, true);


--
-- Name: jury_scores_id_seq; Type: SEQUENCE SET; Schema: hackathon; Owner: -
--

SELECT pg_catalog.setval('hackathon.jury_scores_id_seq', 1, false);


--
-- Name: mentor_assignments_id_seq; Type: SEQUENCE SET; Schema: hackathon; Owner: -
--

SELECT pg_catalog.setval('hackathon.mentor_assignments_id_seq', 2, true);


--
-- Name: mentor_decisions_id_seq; Type: SEQUENCE SET; Schema: hackathon; Owner: -
--

SELECT pg_catalog.setval('hackathon.mentor_decisions_id_seq', 1, true);


--
-- Name: notifications_id_seq; Type: SEQUENCE SET; Schema: hackathon; Owner: -
--

SELECT pg_catalog.setval('hackathon.notifications_id_seq', 2, true);


--
-- Name: submissions_id_seq; Type: SEQUENCE SET; Schema: hackathon; Owner: -
--

SELECT pg_catalog.setval('hackathon.submissions_id_seq', 5, true);


--
-- Name: support_tickets_id_seq; Type: SEQUENCE SET; Schema: hackathon; Owner: -
--

SELECT pg_catalog.setval('hackathon.support_tickets_id_seq', 1, false);


--
-- Name: team_comments_id_seq; Type: SEQUENCE SET; Schema: hackathon; Owner: -
--

SELECT pg_catalog.setval('hackathon.team_comments_id_seq', 2, true);


--
-- Name: teams_id_seq; Type: SEQUENCE SET; Schema: hackathon; Owner: -
--

SELECT pg_catalog.setval('hackathon.teams_id_seq', 7, true);


--
-- Name: user_roles_id_seq; Type: SEQUENCE SET; Schema: hackathon; Owner: -
--

SELECT pg_catalog.setval('hackathon.user_roles_id_seq', 45, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: hackathon; Owner: -
--

SELECT pg_catalog.setval('hackathon.users_id_seq', 42, true);


--
-- Name: teams idx_teams_join_code; Type: CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.teams
    ADD CONSTRAINT idx_teams_join_code UNIQUE (join_code);


--
-- Name: users idx_users_email; Type: CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.users
    ADD CONSTRAINT idx_users_email UNIQUE (email);


--
-- Name: audit_log pk_audit_log; Type: CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.audit_log
    ADD CONSTRAINT pk_audit_log PRIMARY KEY (id);


--
-- Name: criteria pk_criteria; Type: CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.criteria
    ADD CONSTRAINT pk_criteria PRIMARY KEY (id);


--
-- Name: hackathons pk_hackathons; Type: CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.hackathons
    ADD CONSTRAINT pk_hackathons PRIMARY KEY (id);


--
-- Name: jury_assignments pk_jury_assignments; Type: CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.jury_assignments
    ADD CONSTRAINT pk_jury_assignments PRIMARY KEY (team_id, jury_id);


--
-- Name: jury_scores pk_jury_scores; Type: CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.jury_scores
    ADD CONSTRAINT pk_jury_scores PRIMARY KEY (id);


--
-- Name: mentor_assignments pk_mentor_assignments; Type: CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.mentor_assignments
    ADD CONSTRAINT pk_mentor_assignments PRIMARY KEY (id);


--
-- Name: mentor_decisions pk_mentor_decisions; Type: CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.mentor_decisions
    ADD CONSTRAINT pk_mentor_decisions PRIMARY KEY (id);


--
-- Name: notifications pk_notifications; Type: CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.notifications
    ADD CONSTRAINT pk_notifications PRIMARY KEY (id);


--
-- Name: platform_settings pk_platform_settings; Type: CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.platform_settings
    ADD CONSTRAINT pk_platform_settings PRIMARY KEY (setting_key);


--
-- Name: submissions pk_submissions; Type: CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.submissions
    ADD CONSTRAINT pk_submissions PRIMARY KEY (id);


--
-- Name: support_tickets pk_support_tickets; Type: CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.support_tickets
    ADD CONSTRAINT pk_support_tickets PRIMARY KEY (id);


--
-- Name: team_comments pk_team_comments; Type: CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.team_comments
    ADD CONSTRAINT pk_team_comments PRIMARY KEY (id);


--
-- Name: team_members pk_team_members; Type: CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.team_members
    ADD CONSTRAINT pk_team_members PRIMARY KEY (team_id, user_id);


--
-- Name: teams pk_teams; Type: CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.teams
    ADD CONSTRAINT pk_teams PRIMARY KEY (id);


--
-- Name: user_roles pk_user_roles; Type: CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.user_roles
    ADD CONSTRAINT pk_user_roles PRIMARY KEY (id);


--
-- Name: users pk_users; Type: CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.users
    ADD CONSTRAINT pk_users PRIMARY KEY (id);


--
-- Name: jury_scores uk_jury_score; Type: CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.jury_scores
    ADD CONSTRAINT uk_jury_score UNIQUE (team_id, jury_id, criterion_id);


--
-- Name: jury_scores uk_jury_scores__team_jury_crit; Type: CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.jury_scores
    ADD CONSTRAINT uk_jury_scores__team_jury_crit UNIQUE (team_id, jury_id, criterion_id);


--
-- Name: teams uk_team_hackathon_name; Type: CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.teams
    ADD CONSTRAINT uk_team_hackathon_name UNIQUE (hackathon_id, name);


--
-- Name: teams uk_teams__hack_name; Type: CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.teams
    ADD CONSTRAINT uk_teams__hack_name UNIQUE (hackathon_id, name);


--
-- Name: teams uk_teams__join_code; Type: CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.teams
    ADD CONSTRAINT uk_teams__join_code UNIQUE (join_code);


--
-- Name: user_roles uk_user_role_hackathon; Type: CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.user_roles
    ADD CONSTRAINT uk_user_role_hackathon UNIQUE (user_id, role, hackathon_id);


--
-- Name: user_roles uk_user_roles__user_role_hack; Type: CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.user_roles
    ADD CONSTRAINT uk_user_roles__user_role_hack UNIQUE (user_id, role, hackathon_id);


--
-- Name: users uk_users__email; Type: CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.users
    ADD CONSTRAINT uk_users__email UNIQUE (email);


--
-- Name: idx_audit_created_actor; Type: INDEX; Schema: hackathon; Owner: -
--

CREATE INDEX idx_audit_created_actor ON hackathon.audit_log USING btree (created_at, actor_id);


--
-- Name: idx_audit_log__created_actor; Type: INDEX; Schema: hackathon; Owner: -
--

CREATE INDEX idx_audit_log__created_actor ON hackathon.audit_log USING btree (created_at DESC, actor_id);


--
-- Name: idx_criteria__hackathon; Type: INDEX; Schema: hackathon; Owner: -
--

CREATE INDEX idx_criteria__hackathon ON hackathon.criteria USING btree (hackathon_id, sort_order);


--
-- Name: idx_jury_scores__team_jury; Type: INDEX; Schema: hackathon; Owner: -
--

CREATE INDEX idx_jury_scores__team_jury ON hackathon.jury_scores USING btree (team_id, jury_id);


--
-- Name: idx_jury_scores_team_jury; Type: INDEX; Schema: hackathon; Owner: -
--

CREATE INDEX idx_jury_scores_team_jury ON hackathon.jury_scores USING btree (team_id, jury_id);


--
-- Name: idx_mentor_assignments__mentor_active; Type: INDEX; Schema: hackathon; Owner: -
--

CREATE INDEX idx_mentor_assignments__mentor_active ON hackathon.mentor_assignments USING btree (mentor_id, is_active);


--
-- Name: idx_mentor_assignments_mentor_active; Type: INDEX; Schema: hackathon; Owner: -
--

CREATE INDEX idx_mentor_assignments_mentor_active ON hackathon.mentor_assignments USING btree (mentor_id, is_active);


--
-- Name: idx_mentor_decisions__team_date; Type: INDEX; Schema: hackathon; Owner: -
--

CREATE INDEX idx_mentor_decisions__team_date ON hackathon.mentor_decisions USING btree (team_id, decided_at DESC);


--
-- Name: idx_notifications__user_read; Type: INDEX; Schema: hackathon; Owner: -
--

CREATE INDEX idx_notifications__user_read ON hackathon.notifications USING btree (user_id, is_read, created_at DESC);


--
-- Name: idx_submissions__team_version; Type: INDEX; Schema: hackathon; Owner: -
--

CREATE INDEX idx_submissions__team_version ON hackathon.submissions USING btree (team_id, version DESC);


--
-- Name: idx_submissions_team_version; Type: INDEX; Schema: hackathon; Owner: -
--

CREATE INDEX idx_submissions_team_version ON hackathon.submissions USING btree (team_id, version);


--
-- Name: idx_teams__hack_status; Type: INDEX; Schema: hackathon; Owner: -
--

CREATE INDEX idx_teams__hack_status ON hackathon.teams USING btree (hackathon_id, status);


--
-- Name: idx_teams_hackathon_status; Type: INDEX; Schema: hackathon; Owner: -
--

CREATE INDEX idx_teams_hackathon_status ON hackathon.teams USING btree (hackathon_id, status);


--
-- Name: idx_users__email; Type: INDEX; Schema: hackathon; Owner: -
--

CREATE INDEX idx_users__email ON hackathon.users USING btree (email);


--
-- Name: criteria fk_criteria__hackathons; Type: FK CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.criteria
    ADD CONSTRAINT fk_criteria__hackathons FOREIGN KEY (hackathon_id) REFERENCES hackathon.hackathons(id) ON DELETE CASCADE;


--
-- Name: jury_assignments fk_jury_assignments__jury; Type: FK CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.jury_assignments
    ADD CONSTRAINT fk_jury_assignments__jury FOREIGN KEY (jury_id) REFERENCES hackathon.users(id) ON DELETE CASCADE;


--
-- Name: jury_assignments fk_jury_assignments__teams; Type: FK CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.jury_assignments
    ADD CONSTRAINT fk_jury_assignments__teams FOREIGN KEY (team_id) REFERENCES hackathon.teams(id) ON DELETE CASCADE;


--
-- Name: jury_scores fk_jury_scores__criteria; Type: FK CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.jury_scores
    ADD CONSTRAINT fk_jury_scores__criteria FOREIGN KEY (criterion_id) REFERENCES hackathon.criteria(id) ON DELETE CASCADE;


--
-- Name: jury_scores fk_jury_scores__jury; Type: FK CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.jury_scores
    ADD CONSTRAINT fk_jury_scores__jury FOREIGN KEY (jury_id) REFERENCES hackathon.users(id);


--
-- Name: jury_scores fk_jury_scores__teams; Type: FK CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.jury_scores
    ADD CONSTRAINT fk_jury_scores__teams FOREIGN KEY (team_id) REFERENCES hackathon.teams(id) ON DELETE CASCADE;


--
-- Name: mentor_assignments fk_mentor_assignments__admin; Type: FK CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.mentor_assignments
    ADD CONSTRAINT fk_mentor_assignments__admin FOREIGN KEY (assigned_by) REFERENCES hackathon.users(id);


--
-- Name: mentor_assignments fk_mentor_assignments__mentor; Type: FK CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.mentor_assignments
    ADD CONSTRAINT fk_mentor_assignments__mentor FOREIGN KEY (mentor_id) REFERENCES hackathon.users(id);


--
-- Name: mentor_assignments fk_mentor_assignments__teams; Type: FK CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.mentor_assignments
    ADD CONSTRAINT fk_mentor_assignments__teams FOREIGN KEY (team_id) REFERENCES hackathon.teams(id) ON DELETE CASCADE;


--
-- Name: mentor_decisions fk_mentor_decisions__mentor; Type: FK CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.mentor_decisions
    ADD CONSTRAINT fk_mentor_decisions__mentor FOREIGN KEY (mentor_id) REFERENCES hackathon.users(id);


--
-- Name: mentor_decisions fk_mentor_decisions__teams; Type: FK CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.mentor_decisions
    ADD CONSTRAINT fk_mentor_decisions__teams FOREIGN KEY (team_id) REFERENCES hackathon.teams(id) ON DELETE CASCADE;


--
-- Name: notifications fk_notifications__users; Type: FK CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.notifications
    ADD CONSTRAINT fk_notifications__users FOREIGN KEY (user_id) REFERENCES hackathon.users(id) ON DELETE CASCADE;


--
-- Name: submissions fk_submissions__teams; Type: FK CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.submissions
    ADD CONSTRAINT fk_submissions__teams FOREIGN KEY (team_id) REFERENCES hackathon.teams(id) ON DELETE CASCADE;


--
-- Name: submissions fk_submissions__users; Type: FK CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.submissions
    ADD CONSTRAINT fk_submissions__users FOREIGN KEY (submitted_by) REFERENCES hackathon.users(id);


--
-- Name: support_tickets fk_support_tickets__admin; Type: FK CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.support_tickets
    ADD CONSTRAINT fk_support_tickets__admin FOREIGN KEY (assigned_to) REFERENCES hackathon.users(id);


--
-- Name: support_tickets fk_support_tickets__users; Type: FK CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.support_tickets
    ADD CONSTRAINT fk_support_tickets__users FOREIGN KEY (user_id) REFERENCES hackathon.users(id);


--
-- Name: team_comments fk_team_comments__author; Type: FK CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.team_comments
    ADD CONSTRAINT fk_team_comments__author FOREIGN KEY (author_id) REFERENCES hackathon.users(id);


--
-- Name: team_comments fk_team_comments__teams; Type: FK CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.team_comments
    ADD CONSTRAINT fk_team_comments__teams FOREIGN KEY (team_id) REFERENCES hackathon.teams(id) ON DELETE CASCADE;


--
-- Name: team_members fk_team_members__teams; Type: FK CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.team_members
    ADD CONSTRAINT fk_team_members__teams FOREIGN KEY (team_id) REFERENCES hackathon.teams(id) ON DELETE CASCADE;


--
-- Name: team_members fk_team_members__users; Type: FK CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.team_members
    ADD CONSTRAINT fk_team_members__users FOREIGN KEY (user_id) REFERENCES hackathon.users(id) ON DELETE CASCADE;


--
-- Name: teams fk_teams__hackathons; Type: FK CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.teams
    ADD CONSTRAINT fk_teams__hackathons FOREIGN KEY (hackathon_id) REFERENCES hackathon.hackathons(id) ON DELETE CASCADE;


--
-- Name: teams fk_teams__teamlead; Type: FK CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.teams
    ADD CONSTRAINT fk_teams__teamlead FOREIGN KEY (teamlead_id) REFERENCES hackathon.users(id);


--
-- Name: user_roles fk_user_roles__granted_by; Type: FK CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.user_roles
    ADD CONSTRAINT fk_user_roles__granted_by FOREIGN KEY (granted_by) REFERENCES hackathon.users(id);


--
-- Name: user_roles fk_user_roles__hackathons; Type: FK CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.user_roles
    ADD CONSTRAINT fk_user_roles__hackathons FOREIGN KEY (hackathon_id) REFERENCES hackathon.hackathons(id) ON DELETE CASCADE;


--
-- Name: user_roles fk_user_roles__users; Type: FK CONSTRAINT; Schema: hackathon; Owner: -
--

ALTER TABLE ONLY hackathon.user_roles
    ADD CONSTRAINT fk_user_roles__users FOREIGN KEY (user_id) REFERENCES hackathon.users(id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict m1CP19YfQ7li2Zq3UgEqFc5eL57rRD0PDeTxAPwea7Plsf7G8JMCMjq8koEQF7N

