--
-- PostgreSQL database dump
--

\restrict RMlYcgkJSz5g1g4bLePYCZP26XoQXOkmZS294HYd7oNWCICNfeIC0K4G7N1H1cz

-- Dumped from database version 16.11 (Debian 16.11-1.pgdg11+1)
-- Dumped by pg_dump version 16.11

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
-- Name: gitserver; Type: SCHEMA; Schema: -; Owner: creylopez
--

CREATE SCHEMA gitserver;


ALTER SCHEMA gitserver OWNER TO creylopez;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: abuse_report; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.abuse_report (
    id bigint NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    reporter_id bigint NOT NULL,
    content_type integer NOT NULL,
    content_id bigint NOT NULL,
    category integer NOT NULL,
    remarks character varying(500),
    shadow_copy_id bigint,
    created_unix bigint NOT NULL
);


ALTER TABLE gitserver.abuse_report OWNER TO creylopez;

--
-- Name: abuse_report_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.abuse_report_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.abuse_report_id_seq OWNER TO creylopez;

--
-- Name: abuse_report_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.abuse_report_id_seq OWNED BY gitserver.abuse_report.id;


--
-- Name: abuse_report_shadow_copy; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.abuse_report_shadow_copy (
    id bigint NOT NULL,
    raw_value text NOT NULL,
    created_unix bigint NOT NULL
);


ALTER TABLE gitserver.abuse_report_shadow_copy OWNER TO creylopez;

--
-- Name: abuse_report_shadow_copy_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.abuse_report_shadow_copy_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.abuse_report_shadow_copy_id_seq OWNER TO creylopez;

--
-- Name: abuse_report_shadow_copy_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.abuse_report_shadow_copy_id_seq OWNED BY gitserver.abuse_report_shadow_copy.id;


--
-- Name: access; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.access (
    id bigint NOT NULL,
    user_id bigint,
    repo_id bigint,
    mode integer
);


ALTER TABLE gitserver.access OWNER TO creylopez;

--
-- Name: access_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.access_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.access_id_seq OWNER TO creylopez;

--
-- Name: access_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.access_id_seq OWNED BY gitserver.access.id;


--
-- Name: access_token; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.access_token (
    id bigint NOT NULL,
    uid bigint,
    name character varying(255),
    token_hash character varying(255),
    token_salt character varying(255),
    token_last_eight character varying(255),
    scope character varying(255),
    created_unix bigint,
    updated_unix bigint
);


ALTER TABLE gitserver.access_token OWNER TO creylopez;

--
-- Name: access_token_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.access_token_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.access_token_id_seq OWNER TO creylopez;

--
-- Name: access_token_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.access_token_id_seq OWNED BY gitserver.access_token.id;


--
-- Name: action; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.action (
    id bigint NOT NULL,
    user_id bigint,
    op_type integer,
    act_user_id bigint,
    repo_id bigint,
    comment_id bigint,
    is_deleted boolean DEFAULT false NOT NULL,
    ref_name character varying(255),
    is_private boolean DEFAULT false NOT NULL,
    content text,
    created_unix bigint
);


ALTER TABLE gitserver.action OWNER TO creylopez;

--
-- Name: action_artifact; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.action_artifact (
    id bigint NOT NULL,
    run_id bigint,
    runner_id bigint,
    repo_id bigint,
    owner_id bigint,
    commit_sha character varying(255),
    storage_path character varying(255),
    file_size bigint,
    file_compressed_size bigint,
    content_encoding character varying(255),
    artifact_path character varying(255),
    artifact_name character varying(255),
    status bigint,
    created_unix bigint,
    updated_unix bigint,
    expired_unix bigint
);


ALTER TABLE gitserver.action_artifact OWNER TO creylopez;

--
-- Name: action_artifact_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.action_artifact_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.action_artifact_id_seq OWNER TO creylopez;

--
-- Name: action_artifact_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.action_artifact_id_seq OWNED BY gitserver.action_artifact.id;


--
-- Name: action_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.action_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.action_id_seq OWNER TO creylopez;

--
-- Name: action_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.action_id_seq OWNED BY gitserver.action.id;


--
-- Name: action_run; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.action_run (
    id bigint NOT NULL,
    title character varying(255),
    repo_id bigint,
    owner_id bigint,
    workflow_id character varying(255),
    index bigint,
    trigger_user_id bigint,
    schedule_id bigint,
    ref character varying(255),
    commit_sha character varying(255),
    is_fork_pull_request boolean,
    need_approval boolean,
    approved_by bigint,
    event character varying(255),
    event_payload text,
    trigger_event character varying(255),
    status integer,
    version integer DEFAULT 0,
    started bigint,
    stopped bigint,
    previous_duration bigint,
    created bigint,
    updated bigint,
    notify_email boolean
);


ALTER TABLE gitserver.action_run OWNER TO creylopez;

--
-- Name: action_run_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.action_run_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.action_run_id_seq OWNER TO creylopez;

--
-- Name: action_run_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.action_run_id_seq OWNED BY gitserver.action_run.id;


--
-- Name: action_run_index; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.action_run_index (
    group_id bigint NOT NULL,
    max_index bigint
);


ALTER TABLE gitserver.action_run_index OWNER TO creylopez;

--
-- Name: action_run_job; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.action_run_job (
    id bigint NOT NULL,
    run_id bigint,
    repo_id bigint,
    owner_id bigint,
    commit_sha character varying(255),
    is_fork_pull_request boolean,
    name character varying(255),
    attempt bigint,
    workflow_payload bytea,
    job_id character varying(255),
    needs text,
    runs_on text,
    task_id bigint,
    status integer,
    started bigint,
    stopped bigint,
    created bigint,
    updated bigint
);


ALTER TABLE gitserver.action_run_job OWNER TO creylopez;

--
-- Name: action_run_job_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.action_run_job_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.action_run_job_id_seq OWNER TO creylopez;

--
-- Name: action_run_job_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.action_run_job_id_seq OWNED BY gitserver.action_run_job.id;


--
-- Name: action_runner; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.action_runner (
    id bigint NOT NULL,
    uuid character(36),
    name character varying(255),
    version character varying(64),
    owner_id bigint,
    repo_id bigint,
    description text,
    base integer,
    repo_range character varying(255),
    token_hash character varying(255),
    token_salt character varying(255),
    last_online bigint,
    last_active bigint,
    agent_labels text,
    created bigint,
    updated bigint,
    deleted bigint
);


ALTER TABLE gitserver.action_runner OWNER TO creylopez;

--
-- Name: action_runner_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.action_runner_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.action_runner_id_seq OWNER TO creylopez;

--
-- Name: action_runner_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.action_runner_id_seq OWNED BY gitserver.action_runner.id;


--
-- Name: action_runner_token; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.action_runner_token (
    id bigint NOT NULL,
    token character varying(255),
    owner_id bigint,
    repo_id bigint,
    is_active boolean,
    created bigint,
    updated bigint,
    deleted bigint
);


ALTER TABLE gitserver.action_runner_token OWNER TO creylopez;

--
-- Name: action_runner_token_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.action_runner_token_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.action_runner_token_id_seq OWNER TO creylopez;

--
-- Name: action_runner_token_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.action_runner_token_id_seq OWNED BY gitserver.action_runner_token.id;


--
-- Name: action_schedule; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.action_schedule (
    id bigint NOT NULL,
    title character varying(255),
    specs text,
    repo_id bigint,
    owner_id bigint,
    workflow_id character varying(255),
    trigger_user_id bigint,
    ref character varying(255),
    commit_sha character varying(255),
    event character varying(255),
    event_payload text,
    content bytea,
    created bigint,
    updated bigint
);


ALTER TABLE gitserver.action_schedule OWNER TO creylopez;

--
-- Name: action_schedule_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.action_schedule_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.action_schedule_id_seq OWNER TO creylopez;

--
-- Name: action_schedule_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.action_schedule_id_seq OWNED BY gitserver.action_schedule.id;


--
-- Name: action_schedule_spec; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.action_schedule_spec (
    id bigint NOT NULL,
    repo_id bigint,
    schedule_id bigint,
    next bigint,
    prev bigint,
    spec character varying(255),
    created bigint,
    updated bigint
);


ALTER TABLE gitserver.action_schedule_spec OWNER TO creylopez;

--
-- Name: action_schedule_spec_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.action_schedule_spec_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.action_schedule_spec_id_seq OWNER TO creylopez;

--
-- Name: action_schedule_spec_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.action_schedule_spec_id_seq OWNED BY gitserver.action_schedule_spec.id;


--
-- Name: action_task; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.action_task (
    id bigint NOT NULL,
    job_id bigint,
    attempt bigint,
    runner_id bigint,
    status integer,
    started bigint,
    stopped bigint,
    repo_id bigint,
    owner_id bigint,
    commit_sha character varying(255),
    is_fork_pull_request boolean,
    token_hash character varying(255),
    token_salt character varying(255),
    token_last_eight character varying(255),
    log_filename character varying(255),
    log_in_storage boolean,
    log_length bigint,
    log_size bigint,
    log_indexes bytea,
    log_expired boolean,
    created bigint,
    updated bigint
);


ALTER TABLE gitserver.action_task OWNER TO creylopez;

--
-- Name: action_task_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.action_task_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.action_task_id_seq OWNER TO creylopez;

--
-- Name: action_task_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.action_task_id_seq OWNED BY gitserver.action_task.id;


--
-- Name: action_task_output; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.action_task_output (
    id bigint NOT NULL,
    task_id bigint,
    output_key character varying(255),
    output_value text
);


ALTER TABLE gitserver.action_task_output OWNER TO creylopez;

--
-- Name: action_task_output_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.action_task_output_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.action_task_output_id_seq OWNER TO creylopez;

--
-- Name: action_task_output_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.action_task_output_id_seq OWNED BY gitserver.action_task_output.id;


--
-- Name: action_task_step; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.action_task_step (
    id bigint NOT NULL,
    name character varying(255),
    task_id bigint,
    index bigint,
    repo_id bigint,
    status integer,
    log_index bigint,
    log_length bigint,
    started bigint,
    stopped bigint,
    created bigint,
    updated bigint
);


ALTER TABLE gitserver.action_task_step OWNER TO creylopez;

--
-- Name: action_task_step_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.action_task_step_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.action_task_step_id_seq OWNER TO creylopez;

--
-- Name: action_task_step_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.action_task_step_id_seq OWNED BY gitserver.action_task_step.id;


--
-- Name: action_tasks_version; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.action_tasks_version (
    id bigint NOT NULL,
    owner_id bigint,
    repo_id bigint,
    version bigint,
    created_unix bigint,
    updated_unix bigint
);


ALTER TABLE gitserver.action_tasks_version OWNER TO creylopez;

--
-- Name: action_tasks_version_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.action_tasks_version_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.action_tasks_version_id_seq OWNER TO creylopez;

--
-- Name: action_tasks_version_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.action_tasks_version_id_seq OWNED BY gitserver.action_tasks_version.id;


--
-- Name: action_variable; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.action_variable (
    id bigint NOT NULL,
    owner_id bigint,
    repo_id bigint,
    name character varying(255) NOT NULL,
    data text NOT NULL,
    created_unix bigint NOT NULL,
    updated_unix bigint
);


ALTER TABLE gitserver.action_variable OWNER TO creylopez;

--
-- Name: action_variable_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.action_variable_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.action_variable_id_seq OWNER TO creylopez;

--
-- Name: action_variable_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.action_variable_id_seq OWNED BY gitserver.action_variable.id;


--
-- Name: app_state; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.app_state (
    id character varying(200) NOT NULL,
    revision bigint,
    content text
);


ALTER TABLE gitserver.app_state OWNER TO creylopez;

--
-- Name: attachment; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.attachment (
    id bigint NOT NULL,
    uuid uuid,
    repo_id bigint,
    issue_id bigint,
    release_id bigint,
    uploader_id bigint DEFAULT 0,
    comment_id bigint,
    name character varying(255),
    download_count bigint DEFAULT 0,
    size bigint DEFAULT 0,
    created_unix bigint,
    external_url character varying(255)
);


ALTER TABLE gitserver.attachment OWNER TO creylopez;

--
-- Name: attachment_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.attachment_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.attachment_id_seq OWNER TO creylopez;

--
-- Name: attachment_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.attachment_id_seq OWNED BY gitserver.attachment.id;


--
-- Name: badge; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.badge (
    id bigint NOT NULL,
    description character varying(255),
    image_url character varying(255)
);


ALTER TABLE gitserver.badge OWNER TO creylopez;

--
-- Name: badge_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.badge_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.badge_id_seq OWNER TO creylopez;

--
-- Name: badge_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.badge_id_seq OWNED BY gitserver.badge.id;


--
-- Name: branch; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.branch (
    id bigint NOT NULL,
    repo_id bigint,
    name character varying(255) NOT NULL,
    commit_id character varying(255),
    commit_message text,
    pusher_id bigint,
    is_deleted boolean,
    deleted_by_id bigint,
    deleted_unix bigint,
    commit_time bigint,
    created_unix bigint,
    updated_unix bigint
);


ALTER TABLE gitserver.branch OWNER TO creylopez;

--
-- Name: branch_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.branch_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.branch_id_seq OWNER TO creylopez;

--
-- Name: branch_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.branch_id_seq OWNED BY gitserver.branch.id;


--
-- Name: collaboration; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.collaboration (
    id bigint NOT NULL,
    repo_id bigint NOT NULL,
    user_id bigint NOT NULL,
    mode integer DEFAULT 2 NOT NULL,
    created_unix bigint,
    updated_unix bigint
);


ALTER TABLE gitserver.collaboration OWNER TO creylopez;

--
-- Name: collaboration_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.collaboration_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.collaboration_id_seq OWNER TO creylopez;

--
-- Name: collaboration_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.collaboration_id_seq OWNED BY gitserver.collaboration.id;


--
-- Name: comment; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.comment (
    id bigint NOT NULL,
    type integer,
    poster_id bigint,
    original_author character varying(255),
    original_author_id bigint,
    issue_id bigint,
    label_id bigint,
    old_project_id bigint,
    project_id bigint,
    old_milestone_id bigint,
    milestone_id bigint,
    time_id bigint,
    assignee_id bigint,
    removed_assignee boolean,
    assignee_team_id bigint DEFAULT 0 NOT NULL,
    resolve_doer_id bigint,
    old_title character varying(255),
    new_title character varying(255),
    old_ref character varying(255),
    new_ref character varying(255),
    dependent_issue_id bigint,
    commit_id bigint,
    line bigint,
    tree_path character varying(255),
    content text,
    content_version integer DEFAULT 0 NOT NULL,
    patch text,
    created_unix bigint,
    updated_unix bigint,
    commit_sha character varying(64),
    review_id bigint,
    invalidated boolean,
    ref_repo_id bigint,
    ref_issue_id bigint,
    ref_comment_id bigint,
    ref_action smallint,
    ref_is_pull boolean
);


ALTER TABLE gitserver.comment OWNER TO creylopez;

--
-- Name: comment_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.comment_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.comment_id_seq OWNER TO creylopez;

--
-- Name: comment_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.comment_id_seq OWNED BY gitserver.comment.id;


--
-- Name: commit_status; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.commit_status (
    id bigint NOT NULL,
    index bigint,
    repo_id bigint,
    state character varying(7) NOT NULL,
    sha character varying(64) NOT NULL,
    target_url text,
    description text,
    context_hash character varying(64),
    context text,
    creator_id bigint,
    created_unix bigint,
    updated_unix bigint
);


ALTER TABLE gitserver.commit_status OWNER TO creylopez;

--
-- Name: commit_status_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.commit_status_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.commit_status_id_seq OWNER TO creylopez;

--
-- Name: commit_status_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.commit_status_id_seq OWNED BY gitserver.commit_status.id;


--
-- Name: commit_status_index; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.commit_status_index (
    id bigint NOT NULL,
    repo_id bigint,
    sha character varying(255),
    max_index bigint
);


ALTER TABLE gitserver.commit_status_index OWNER TO creylopez;

--
-- Name: commit_status_index_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.commit_status_index_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.commit_status_index_id_seq OWNER TO creylopez;

--
-- Name: commit_status_index_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.commit_status_index_id_seq OWNED BY gitserver.commit_status_index.id;


--
-- Name: commit_status_summary; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.commit_status_summary (
    id bigint NOT NULL,
    repo_id bigint,
    sha character varying(64) NOT NULL,
    state character varying(7) NOT NULL,
    target_url text
);


ALTER TABLE gitserver.commit_status_summary OWNER TO creylopez;

--
-- Name: commit_status_summary_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.commit_status_summary_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.commit_status_summary_id_seq OWNER TO creylopez;

--
-- Name: commit_status_summary_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.commit_status_summary_id_seq OWNED BY gitserver.commit_status_summary.id;


--
-- Name: dbfs_data; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.dbfs_data (
    id bigint NOT NULL,
    revision bigint NOT NULL,
    meta_id bigint NOT NULL,
    blob_offset bigint NOT NULL,
    blob_size bigint NOT NULL,
    blob_data bytea NOT NULL
);


ALTER TABLE gitserver.dbfs_data OWNER TO creylopez;

--
-- Name: dbfs_data_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.dbfs_data_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.dbfs_data_id_seq OWNER TO creylopez;

--
-- Name: dbfs_data_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.dbfs_data_id_seq OWNED BY gitserver.dbfs_data.id;


--
-- Name: dbfs_meta; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.dbfs_meta (
    id bigint NOT NULL,
    full_path character varying(500) NOT NULL,
    block_size bigint NOT NULL,
    file_size bigint NOT NULL,
    create_timestamp bigint NOT NULL,
    modify_timestamp bigint NOT NULL
);


ALTER TABLE gitserver.dbfs_meta OWNER TO creylopez;

--
-- Name: dbfs_meta_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.dbfs_meta_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.dbfs_meta_id_seq OWNER TO creylopez;

--
-- Name: dbfs_meta_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.dbfs_meta_id_seq OWNED BY gitserver.dbfs_meta.id;


--
-- Name: deploy_key; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.deploy_key (
    id bigint NOT NULL,
    key_id bigint,
    repo_id bigint,
    name character varying(255),
    fingerprint character varying(255),
    mode integer DEFAULT 1 NOT NULL,
    created_unix bigint,
    updated_unix bigint
);


ALTER TABLE gitserver.deploy_key OWNER TO creylopez;

--
-- Name: deploy_key_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.deploy_key_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.deploy_key_id_seq OWNER TO creylopez;

--
-- Name: deploy_key_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.deploy_key_id_seq OWNED BY gitserver.deploy_key.id;


--
-- Name: email_address; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.email_address (
    id bigint NOT NULL,
    uid bigint NOT NULL,
    email character varying(255) NOT NULL,
    lower_email character varying(255) NOT NULL,
    is_activated boolean,
    is_primary boolean DEFAULT false NOT NULL
);


ALTER TABLE gitserver.email_address OWNER TO creylopez;

--
-- Name: email_address_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.email_address_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.email_address_id_seq OWNER TO creylopez;

--
-- Name: email_address_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.email_address_id_seq OWNED BY gitserver.email_address.id;


--
-- Name: email_hash; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.email_hash (
    hash character varying(32) NOT NULL,
    email character varying(255) NOT NULL
);


ALTER TABLE gitserver.email_hash OWNER TO creylopez;

--
-- Name: external_login_user; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.external_login_user (
    external_id character varying(255) NOT NULL,
    user_id bigint NOT NULL,
    login_source_id bigint NOT NULL,
    raw_data json,
    provider character varying(25),
    email character varying(255),
    name character varying(255),
    first_name character varying(255),
    last_name character varying(255),
    nick_name character varying(255),
    description character varying(255),
    avatar_url text,
    location character varying(255),
    access_token text,
    access_token_secret text,
    refresh_token text,
    expires_at timestamp without time zone
);


ALTER TABLE gitserver.external_login_user OWNER TO creylopez;

--
-- Name: federated_user; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.federated_user (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    external_id character varying(255) NOT NULL,
    federation_host_id bigint NOT NULL,
    key_id character varying(255),
    public_key bytea,
    inbox_path character varying(255),
    normalized_original_url character varying(255)
);


ALTER TABLE gitserver.federated_user OWNER TO creylopez;

--
-- Name: federated_user_activity; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.federated_user_activity (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    actor_id bigint,
    actor_uri character varying(255),
    note_content text,
    note_url character varying(255),
    original_note text,
    created bigint
);


ALTER TABLE gitserver.federated_user_activity OWNER TO creylopez;

--
-- Name: federated_user_activity_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.federated_user_activity_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.federated_user_activity_id_seq OWNER TO creylopez;

--
-- Name: federated_user_activity_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.federated_user_activity_id_seq OWNED BY gitserver.federated_user_activity.id;


--
-- Name: federated_user_follower; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.federated_user_follower (
    id bigint NOT NULL,
    followed_user_id bigint NOT NULL,
    following_user_id bigint NOT NULL
);


ALTER TABLE gitserver.federated_user_follower OWNER TO creylopez;

--
-- Name: federated_user_follower_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.federated_user_follower_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.federated_user_follower_id_seq OWNER TO creylopez;

--
-- Name: federated_user_follower_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.federated_user_follower_id_seq OWNED BY gitserver.federated_user_follower.id;


--
-- Name: federated_user_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.federated_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.federated_user_id_seq OWNER TO creylopez;

--
-- Name: federated_user_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.federated_user_id_seq OWNED BY gitserver.federated_user.id;


--
-- Name: federation_host; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.federation_host (
    id bigint NOT NULL,
    host_fqdn character varying(255) NOT NULL,
    host_port bigint DEFAULT 443 NOT NULL,
    software_name character varying(255),
    host_schema character varying(255) DEFAULT 'https'::character varying NOT NULL,
    latest_activity timestamp without time zone NOT NULL,
    key_id character varying(255),
    public_key bytea,
    created bigint,
    updated bigint
);


ALTER TABLE gitserver.federation_host OWNER TO creylopez;

--
-- Name: federation_host_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.federation_host_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.federation_host_id_seq OWNER TO creylopez;

--
-- Name: federation_host_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.federation_host_id_seq OWNED BY gitserver.federation_host.id;


--
-- Name: follow; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.follow (
    id bigint NOT NULL,
    user_id bigint,
    follow_id bigint,
    created_unix bigint
);


ALTER TABLE gitserver.follow OWNER TO creylopez;

--
-- Name: follow_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.follow_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.follow_id_seq OWNER TO creylopez;

--
-- Name: follow_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.follow_id_seq OWNED BY gitserver.follow.id;


--
-- Name: following_repo; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.following_repo (
    id bigint NOT NULL,
    repo_id bigint NOT NULL,
    external_id character varying(255) NOT NULL,
    federation_host_id bigint NOT NULL,
    uri character varying(255)
);


ALTER TABLE gitserver.following_repo OWNER TO creylopez;

--
-- Name: following_repo_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.following_repo_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.following_repo_id_seq OWNER TO creylopez;

--
-- Name: following_repo_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.following_repo_id_seq OWNED BY gitserver.following_repo.id;


--
-- Name: forgejo_auth_token; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.forgejo_auth_token (
    id bigint NOT NULL,
    uid bigint,
    lookup_key character varying(255),
    hashed_validator character varying(255),
    purpose character varying(255) DEFAULT 'long_term_authorization'::character varying NOT NULL,
    expiry bigint
);


ALTER TABLE gitserver.forgejo_auth_token OWNER TO creylopez;

--
-- Name: forgejo_auth_token_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.forgejo_auth_token_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.forgejo_auth_token_id_seq OWNER TO creylopez;

--
-- Name: forgejo_auth_token_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.forgejo_auth_token_id_seq OWNED BY gitserver.forgejo_auth_token.id;


--
-- Name: forgejo_blocked_user; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.forgejo_blocked_user (
    id bigint NOT NULL,
    block_id bigint,
    user_id bigint,
    created_unix bigint
);


ALTER TABLE gitserver.forgejo_blocked_user OWNER TO creylopez;

--
-- Name: forgejo_blocked_user_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.forgejo_blocked_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.forgejo_blocked_user_id_seq OWNER TO creylopez;

--
-- Name: forgejo_blocked_user_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.forgejo_blocked_user_id_seq OWNED BY gitserver.forgejo_blocked_user.id;


--
-- Name: forgejo_repo_flag; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.forgejo_repo_flag (
    id bigint NOT NULL,
    repo_id bigint,
    name character varying(255)
);


ALTER TABLE gitserver.forgejo_repo_flag OWNER TO creylopez;

--
-- Name: forgejo_repo_flag_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.forgejo_repo_flag_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.forgejo_repo_flag_id_seq OWNER TO creylopez;

--
-- Name: forgejo_repo_flag_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.forgejo_repo_flag_id_seq OWNED BY gitserver.forgejo_repo_flag.id;


--
-- Name: forgejo_sem_ver; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.forgejo_sem_ver (
    version character varying(255)
);


ALTER TABLE gitserver.forgejo_sem_ver OWNER TO creylopez;

--
-- Name: forgejo_version; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.forgejo_version (
    id bigint NOT NULL,
    version bigint
);


ALTER TABLE gitserver.forgejo_version OWNER TO creylopez;

--
-- Name: forgejo_version_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.forgejo_version_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.forgejo_version_id_seq OWNER TO creylopez;

--
-- Name: forgejo_version_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.forgejo_version_id_seq OWNED BY gitserver.forgejo_version.id;


--
-- Name: gpg_key; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.gpg_key (
    id bigint NOT NULL,
    owner_id bigint NOT NULL,
    key_id character(16) NOT NULL,
    primary_key_id character(16),
    content text NOT NULL,
    created_unix bigint,
    expired_unix bigint,
    added_unix bigint,
    emails text,
    verified boolean DEFAULT false NOT NULL,
    can_sign boolean,
    can_encrypt_comms boolean,
    can_encrypt_storage boolean,
    can_certify boolean
);


ALTER TABLE gitserver.gpg_key OWNER TO creylopez;

--
-- Name: gpg_key_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.gpg_key_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.gpg_key_id_seq OWNER TO creylopez;

--
-- Name: gpg_key_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.gpg_key_id_seq OWNED BY gitserver.gpg_key.id;


--
-- Name: gpg_key_import; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.gpg_key_import (
    key_id character(16) NOT NULL,
    content text NOT NULL
);


ALTER TABLE gitserver.gpg_key_import OWNER TO creylopez;

--
-- Name: hook_task; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.hook_task (
    id bigint NOT NULL,
    hook_id bigint,
    uuid character varying(255),
    payload_content text,
    payload_version integer DEFAULT 1,
    event_type character varying(255),
    is_delivered boolean,
    delivered bigint,
    is_succeed boolean,
    request_content text,
    response_content text
);


ALTER TABLE gitserver.hook_task OWNER TO creylopez;

--
-- Name: hook_task_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.hook_task_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.hook_task_id_seq OWNER TO creylopez;

--
-- Name: hook_task_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.hook_task_id_seq OWNED BY gitserver.hook_task.id;


--
-- Name: issue; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.issue (
    id bigint NOT NULL,
    repo_id bigint,
    index bigint,
    poster_id bigint,
    original_author character varying(255),
    original_author_id bigint,
    name character varying(255),
    content text,
    content_version integer DEFAULT 0 NOT NULL,
    milestone_id bigint,
    priority integer,
    is_closed boolean,
    is_pull boolean,
    num_comments integer,
    ref character varying(255),
    pin_order integer DEFAULT 0,
    deadline_unix bigint,
    created bigint,
    created_unix bigint,
    updated_unix bigint,
    closed_unix bigint,
    is_locked boolean DEFAULT false NOT NULL
);


ALTER TABLE gitserver.issue OWNER TO creylopez;

--
-- Name: issue_assignees; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.issue_assignees (
    id bigint NOT NULL,
    assignee_id bigint,
    issue_id bigint
);


ALTER TABLE gitserver.issue_assignees OWNER TO creylopez;

--
-- Name: issue_assignees_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.issue_assignees_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.issue_assignees_id_seq OWNER TO creylopez;

--
-- Name: issue_assignees_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.issue_assignees_id_seq OWNED BY gitserver.issue_assignees.id;


--
-- Name: issue_content_history; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.issue_content_history (
    id bigint NOT NULL,
    poster_id bigint,
    issue_id bigint,
    comment_id bigint,
    edited_unix bigint,
    content_text text,
    is_first_created boolean,
    is_deleted boolean
);


ALTER TABLE gitserver.issue_content_history OWNER TO creylopez;

--
-- Name: issue_content_history_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.issue_content_history_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.issue_content_history_id_seq OWNER TO creylopez;

--
-- Name: issue_content_history_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.issue_content_history_id_seq OWNED BY gitserver.issue_content_history.id;


--
-- Name: issue_dependency; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.issue_dependency (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    issue_id bigint NOT NULL,
    dependency_id bigint NOT NULL,
    created_unix bigint,
    updated_unix bigint
);


ALTER TABLE gitserver.issue_dependency OWNER TO creylopez;

--
-- Name: issue_dependency_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.issue_dependency_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.issue_dependency_id_seq OWNER TO creylopez;

--
-- Name: issue_dependency_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.issue_dependency_id_seq OWNED BY gitserver.issue_dependency.id;


--
-- Name: issue_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.issue_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.issue_id_seq OWNER TO creylopez;

--
-- Name: issue_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.issue_id_seq OWNED BY gitserver.issue.id;


--
-- Name: issue_index; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.issue_index (
    group_id bigint NOT NULL,
    max_index bigint
);


ALTER TABLE gitserver.issue_index OWNER TO creylopez;

--
-- Name: issue_label; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.issue_label (
    id bigint NOT NULL,
    issue_id bigint,
    label_id bigint
);


ALTER TABLE gitserver.issue_label OWNER TO creylopez;

--
-- Name: issue_label_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.issue_label_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.issue_label_id_seq OWNER TO creylopez;

--
-- Name: issue_label_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.issue_label_id_seq OWNED BY gitserver.issue_label.id;


--
-- Name: issue_user; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.issue_user (
    id bigint NOT NULL,
    uid bigint,
    issue_id bigint,
    is_read boolean,
    is_mentioned boolean
);


ALTER TABLE gitserver.issue_user OWNER TO creylopez;

--
-- Name: issue_user_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.issue_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.issue_user_id_seq OWNER TO creylopez;

--
-- Name: issue_user_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.issue_user_id_seq OWNED BY gitserver.issue_user.id;


--
-- Name: issue_watch; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.issue_watch (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    issue_id bigint NOT NULL,
    is_watching boolean NOT NULL,
    created_unix bigint NOT NULL,
    updated_unix bigint NOT NULL
);


ALTER TABLE gitserver.issue_watch OWNER TO creylopez;

--
-- Name: issue_watch_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.issue_watch_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.issue_watch_id_seq OWNER TO creylopez;

--
-- Name: issue_watch_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.issue_watch_id_seq OWNED BY gitserver.issue_watch.id;


--
-- Name: label; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.label (
    id bigint NOT NULL,
    repo_id bigint,
    org_id bigint,
    name character varying(255),
    exclusive boolean,
    description character varying(255),
    color character varying(7),
    num_issues integer,
    num_closed_issues integer,
    created_unix bigint,
    updated_unix bigint,
    archived_unix bigint
);


ALTER TABLE gitserver.label OWNER TO creylopez;

--
-- Name: label_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.label_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.label_id_seq OWNER TO creylopez;

--
-- Name: label_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.label_id_seq OWNED BY gitserver.label.id;


--
-- Name: language_stat; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.language_stat (
    id bigint NOT NULL,
    repo_id bigint NOT NULL,
    commit_id character varying(255),
    is_primary boolean,
    language character varying(50) NOT NULL,
    size bigint DEFAULT 0 NOT NULL,
    created_unix bigint
);


ALTER TABLE gitserver.language_stat OWNER TO creylopez;

--
-- Name: language_stat_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.language_stat_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.language_stat_id_seq OWNER TO creylopez;

--
-- Name: language_stat_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.language_stat_id_seq OWNED BY gitserver.language_stat.id;


--
-- Name: lfs_lock; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.lfs_lock (
    id bigint NOT NULL,
    repo_id bigint NOT NULL,
    owner_id bigint NOT NULL,
    path text,
    created timestamp without time zone
);


ALTER TABLE gitserver.lfs_lock OWNER TO creylopez;

--
-- Name: lfs_lock_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.lfs_lock_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.lfs_lock_id_seq OWNER TO creylopez;

--
-- Name: lfs_lock_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.lfs_lock_id_seq OWNED BY gitserver.lfs_lock.id;


--
-- Name: lfs_meta_object; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.lfs_meta_object (
    id bigint NOT NULL,
    oid character varying(255) NOT NULL,
    size bigint NOT NULL,
    repository_id bigint NOT NULL,
    created_unix bigint,
    updated_unix bigint
);


ALTER TABLE gitserver.lfs_meta_object OWNER TO creylopez;

--
-- Name: lfs_meta_object_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.lfs_meta_object_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.lfs_meta_object_id_seq OWNER TO creylopez;

--
-- Name: lfs_meta_object_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.lfs_meta_object_id_seq OWNED BY gitserver.lfs_meta_object.id;


--
-- Name: login_source; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.login_source (
    id bigint NOT NULL,
    type integer,
    name character varying(255),
    is_active boolean DEFAULT false NOT NULL,
    is_sync_enabled boolean DEFAULT false NOT NULL,
    cfg text,
    created_unix bigint,
    updated_unix bigint
);


ALTER TABLE gitserver.login_source OWNER TO creylopez;

--
-- Name: login_source_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.login_source_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.login_source_id_seq OWNER TO creylopez;

--
-- Name: login_source_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.login_source_id_seq OWNED BY gitserver.login_source.id;


--
-- Name: milestone; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.milestone (
    id bigint NOT NULL,
    repo_id bigint,
    name character varying(255),
    content text,
    is_closed boolean,
    num_issues integer,
    num_closed_issues integer,
    completeness integer,
    created_unix bigint,
    updated_unix bigint,
    deadline_unix bigint,
    closed_date_unix bigint
);


ALTER TABLE gitserver.milestone OWNER TO creylopez;

--
-- Name: milestone_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.milestone_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.milestone_id_seq OWNER TO creylopez;

--
-- Name: milestone_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.milestone_id_seq OWNED BY gitserver.milestone.id;


--
-- Name: mirror; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.mirror (
    id bigint NOT NULL,
    repo_id bigint,
    "interval" bigint,
    enable_prune boolean DEFAULT true NOT NULL,
    updated_unix bigint,
    next_update_unix bigint,
    lfs_enabled boolean DEFAULT false NOT NULL,
    lfs_endpoint text,
    remote_address character varying(2048)
);


ALTER TABLE gitserver.mirror OWNER TO creylopez;

--
-- Name: mirror_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.mirror_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.mirror_id_seq OWNER TO creylopez;

--
-- Name: mirror_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.mirror_id_seq OWNED BY gitserver.mirror.id;


--
-- Name: notice; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.notice (
    id bigint NOT NULL,
    type integer,
    description text,
    created_unix bigint
);


ALTER TABLE gitserver.notice OWNER TO creylopez;

--
-- Name: notice_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.notice_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.notice_id_seq OWNER TO creylopez;

--
-- Name: notice_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.notice_id_seq OWNED BY gitserver.notice.id;


--
-- Name: notification; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.notification (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    repo_id bigint NOT NULL,
    status smallint NOT NULL,
    source smallint NOT NULL,
    issue_id bigint NOT NULL,
    commit_id character varying(255),
    comment_id bigint,
    updated_by bigint NOT NULL,
    created_unix bigint NOT NULL,
    updated_unix bigint NOT NULL
);


ALTER TABLE gitserver.notification OWNER TO creylopez;

--
-- Name: notification_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.notification_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.notification_id_seq OWNER TO creylopez;

--
-- Name: notification_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.notification_id_seq OWNED BY gitserver.notification.id;


--
-- Name: oauth2_application; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.oauth2_application (
    id bigint NOT NULL,
    uid bigint,
    name character varying(255),
    client_id character varying(255),
    client_secret character varying(255),
    confidential_client boolean DEFAULT true NOT NULL,
    redirect_uris text,
    created_unix bigint,
    updated_unix bigint
);


ALTER TABLE gitserver.oauth2_application OWNER TO creylopez;

--
-- Name: oauth2_application_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.oauth2_application_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.oauth2_application_id_seq OWNER TO creylopez;

--
-- Name: oauth2_application_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.oauth2_application_id_seq OWNED BY gitserver.oauth2_application.id;


--
-- Name: oauth2_authorization_code; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.oauth2_authorization_code (
    id bigint NOT NULL,
    grant_id bigint,
    code character varying(255),
    code_challenge character varying(255),
    code_challenge_method character varying(255),
    redirect_uri character varying(255),
    valid_until bigint
);


ALTER TABLE gitserver.oauth2_authorization_code OWNER TO creylopez;

--
-- Name: oauth2_authorization_code_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.oauth2_authorization_code_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.oauth2_authorization_code_id_seq OWNER TO creylopez;

--
-- Name: oauth2_authorization_code_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.oauth2_authorization_code_id_seq OWNED BY gitserver.oauth2_authorization_code.id;


--
-- Name: oauth2_grant; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.oauth2_grant (
    id bigint NOT NULL,
    user_id bigint,
    application_id bigint,
    counter bigint DEFAULT 1 NOT NULL,
    scope text,
    nonce text,
    created_unix bigint,
    updated_unix bigint
);


ALTER TABLE gitserver.oauth2_grant OWNER TO creylopez;

--
-- Name: oauth2_grant_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.oauth2_grant_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.oauth2_grant_id_seq OWNER TO creylopez;

--
-- Name: oauth2_grant_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.oauth2_grant_id_seq OWNED BY gitserver.oauth2_grant.id;


--
-- Name: org_user; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.org_user (
    id bigint NOT NULL,
    uid bigint,
    org_id bigint,
    is_public boolean
);


ALTER TABLE gitserver.org_user OWNER TO creylopez;

--
-- Name: org_user_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.org_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.org_user_id_seq OWNER TO creylopez;

--
-- Name: org_user_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.org_user_id_seq OWNED BY gitserver.org_user.id;


--
-- Name: package; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.package (
    id bigint NOT NULL,
    owner_id bigint NOT NULL,
    repo_id bigint,
    type character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    lower_name character varying(255) NOT NULL,
    semver_compatible boolean DEFAULT false NOT NULL,
    is_internal boolean DEFAULT false NOT NULL
);


ALTER TABLE gitserver.package OWNER TO creylopez;

--
-- Name: package_blob; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.package_blob (
    id bigint NOT NULL,
    size bigint DEFAULT 0 NOT NULL,
    hash_md5 character(32) NOT NULL,
    hash_sha1 character(40) NOT NULL,
    hash_sha256 character(64) NOT NULL,
    hash_sha512 character(128) NOT NULL,
    hash_blake2b character(128),
    created_unix bigint NOT NULL
);


ALTER TABLE gitserver.package_blob OWNER TO creylopez;

--
-- Name: package_blob_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.package_blob_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.package_blob_id_seq OWNER TO creylopez;

--
-- Name: package_blob_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.package_blob_id_seq OWNED BY gitserver.package_blob.id;


--
-- Name: package_blob_upload; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.package_blob_upload (
    id character varying(255) NOT NULL,
    bytes_received bigint DEFAULT 0 NOT NULL,
    hash_state_bytes bytea,
    created_unix bigint NOT NULL,
    updated_unix bigint NOT NULL
);


ALTER TABLE gitserver.package_blob_upload OWNER TO creylopez;

--
-- Name: package_cleanup_rule; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.package_cleanup_rule (
    id bigint NOT NULL,
    enabled boolean DEFAULT false NOT NULL,
    owner_id bigint DEFAULT 0 NOT NULL,
    type character varying(255) NOT NULL,
    keep_count integer DEFAULT 0 NOT NULL,
    keep_pattern character varying(255) DEFAULT ''::character varying NOT NULL,
    remove_days integer DEFAULT 0 NOT NULL,
    remove_pattern character varying(255) DEFAULT ''::character varying NOT NULL,
    match_full_name boolean DEFAULT false NOT NULL,
    created_unix bigint DEFAULT 0 NOT NULL,
    updated_unix bigint DEFAULT 0 NOT NULL
);


ALTER TABLE gitserver.package_cleanup_rule OWNER TO creylopez;

--
-- Name: package_cleanup_rule_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.package_cleanup_rule_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.package_cleanup_rule_id_seq OWNER TO creylopez;

--
-- Name: package_cleanup_rule_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.package_cleanup_rule_id_seq OWNED BY gitserver.package_cleanup_rule.id;


--
-- Name: package_file; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.package_file (
    id bigint NOT NULL,
    version_id bigint NOT NULL,
    blob_id bigint NOT NULL,
    name character varying(255) NOT NULL,
    lower_name character varying(255) NOT NULL,
    composite_key character varying(255),
    is_lead boolean DEFAULT false NOT NULL,
    created_unix bigint NOT NULL
);


ALTER TABLE gitserver.package_file OWNER TO creylopez;

--
-- Name: package_file_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.package_file_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.package_file_id_seq OWNER TO creylopez;

--
-- Name: package_file_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.package_file_id_seq OWNED BY gitserver.package_file.id;


--
-- Name: package_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.package_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.package_id_seq OWNER TO creylopez;

--
-- Name: package_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.package_id_seq OWNED BY gitserver.package.id;


--
-- Name: package_property; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.package_property (
    id bigint NOT NULL,
    ref_type bigint NOT NULL,
    ref_id bigint NOT NULL,
    name character varying(255) NOT NULL,
    value text NOT NULL
);


ALTER TABLE gitserver.package_property OWNER TO creylopez;

--
-- Name: package_property_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.package_property_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.package_property_id_seq OWNER TO creylopez;

--
-- Name: package_property_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.package_property_id_seq OWNED BY gitserver.package_property.id;


--
-- Name: package_version; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.package_version (
    id bigint NOT NULL,
    package_id bigint NOT NULL,
    creator_id bigint DEFAULT 0 NOT NULL,
    version character varying(255) NOT NULL,
    lower_version character varying(255) NOT NULL,
    created_unix bigint NOT NULL,
    is_internal boolean DEFAULT false NOT NULL,
    metadata_json text,
    download_count bigint DEFAULT 0 NOT NULL
);


ALTER TABLE gitserver.package_version OWNER TO creylopez;

--
-- Name: package_version_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.package_version_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.package_version_id_seq OWNER TO creylopez;

--
-- Name: package_version_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.package_version_id_seq OWNED BY gitserver.package_version.id;


--
-- Name: project; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.project (
    id bigint NOT NULL,
    title character varying(255) NOT NULL,
    description text,
    owner_id bigint,
    repo_id bigint,
    creator_id bigint NOT NULL,
    is_closed boolean,
    board_type bigint,
    card_type bigint,
    type bigint,
    created_unix bigint,
    updated_unix bigint,
    closed_date_unix bigint
);


ALTER TABLE gitserver.project OWNER TO creylopez;

--
-- Name: project_board; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.project_board (
    id bigint NOT NULL,
    title character varying(255),
    "default" boolean DEFAULT false NOT NULL,
    sorting integer DEFAULT 0 NOT NULL,
    color character varying(7),
    project_id bigint NOT NULL,
    creator_id bigint NOT NULL,
    created_unix bigint,
    updated_unix bigint
);


ALTER TABLE gitserver.project_board OWNER TO creylopez;

--
-- Name: project_board_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.project_board_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.project_board_id_seq OWNER TO creylopez;

--
-- Name: project_board_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.project_board_id_seq OWNED BY gitserver.project_board.id;


--
-- Name: project_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.project_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.project_id_seq OWNER TO creylopez;

--
-- Name: project_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.project_id_seq OWNED BY gitserver.project.id;


--
-- Name: project_issue; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.project_issue (
    id bigint NOT NULL,
    issue_id bigint,
    project_id bigint,
    project_board_id bigint,
    sorting bigint DEFAULT 0 NOT NULL
);


ALTER TABLE gitserver.project_issue OWNER TO creylopez;

--
-- Name: project_issue_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.project_issue_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.project_issue_id_seq OWNER TO creylopez;

--
-- Name: project_issue_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.project_issue_id_seq OWNED BY gitserver.project_issue.id;


--
-- Name: protected_branch; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.protected_branch (
    id bigint NOT NULL,
    repo_id bigint,
    branch_name character varying(255),
    can_push boolean DEFAULT false NOT NULL,
    enable_whitelist boolean,
    whitelist_user_i_ds text,
    whitelist_team_i_ds text,
    enable_merge_whitelist boolean DEFAULT false NOT NULL,
    whitelist_deploy_keys boolean DEFAULT false NOT NULL,
    merge_whitelist_user_i_ds text,
    merge_whitelist_team_i_ds text,
    enable_status_check boolean DEFAULT false NOT NULL,
    status_check_contexts text,
    enable_approvals_whitelist boolean DEFAULT false NOT NULL,
    approvals_whitelist_user_i_ds text,
    approvals_whitelist_team_i_ds text,
    required_approvals bigint DEFAULT 0 NOT NULL,
    block_on_rejected_reviews boolean DEFAULT false NOT NULL,
    block_on_official_review_requests boolean DEFAULT false NOT NULL,
    block_on_outdated_branch boolean DEFAULT false NOT NULL,
    dismiss_stale_approvals boolean DEFAULT false NOT NULL,
    ignore_stale_approvals boolean DEFAULT false NOT NULL,
    require_signed_commits boolean DEFAULT false NOT NULL,
    protected_file_patterns text,
    unprotected_file_patterns text,
    apply_to_admins boolean DEFAULT false NOT NULL,
    created_unix bigint,
    updated_unix bigint
);


ALTER TABLE gitserver.protected_branch OWNER TO creylopez;

--
-- Name: protected_branch_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.protected_branch_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.protected_branch_id_seq OWNER TO creylopez;

--
-- Name: protected_branch_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.protected_branch_id_seq OWNED BY gitserver.protected_branch.id;


--
-- Name: protected_tag; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.protected_tag (
    id bigint NOT NULL,
    repo_id bigint,
    name_pattern character varying(255),
    allowlist_user_i_ds text,
    allowlist_team_i_ds text,
    created_unix bigint,
    updated_unix bigint
);


ALTER TABLE gitserver.protected_tag OWNER TO creylopez;

--
-- Name: protected_tag_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.protected_tag_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.protected_tag_id_seq OWNER TO creylopez;

--
-- Name: protected_tag_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.protected_tag_id_seq OWNED BY gitserver.protected_tag.id;


--
-- Name: public_key; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.public_key (
    id bigint NOT NULL,
    owner_id bigint NOT NULL,
    name character varying(255) NOT NULL,
    fingerprint character varying(255) NOT NULL,
    content text NOT NULL,
    mode integer DEFAULT 2 NOT NULL,
    type integer DEFAULT 1 NOT NULL,
    login_source_id bigint DEFAULT 0 NOT NULL,
    created_unix bigint,
    updated_unix bigint,
    verified boolean DEFAULT false NOT NULL
);


ALTER TABLE gitserver.public_key OWNER TO creylopez;

--
-- Name: public_key_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.public_key_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.public_key_id_seq OWNER TO creylopez;

--
-- Name: public_key_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.public_key_id_seq OWNED BY gitserver.public_key.id;


--
-- Name: pull_auto_merge; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.pull_auto_merge (
    id bigint NOT NULL,
    pull_id bigint,
    doer_id bigint NOT NULL,
    merge_style character varying(30),
    message text,
    delete_branch_after_merge boolean DEFAULT false NOT NULL,
    created_unix bigint
);


ALTER TABLE gitserver.pull_auto_merge OWNER TO creylopez;

--
-- Name: pull_auto_merge_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.pull_auto_merge_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.pull_auto_merge_id_seq OWNER TO creylopez;

--
-- Name: pull_auto_merge_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.pull_auto_merge_id_seq OWNED BY gitserver.pull_auto_merge.id;


--
-- Name: pull_request; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.pull_request (
    id bigint NOT NULL,
    type integer,
    status integer,
    conflicted_files json,
    commits_ahead integer,
    commits_behind integer,
    changed_protected_files json,
    issue_id bigint,
    index bigint,
    head_repo_id bigint,
    base_repo_id bigint,
    head_branch character varying(255),
    base_branch character varying(255),
    merge_base character varying(64),
    allow_maintainer_edit boolean DEFAULT false NOT NULL,
    has_merged boolean,
    merged_commit_id character varying(64),
    merger_id bigint,
    merged_unix bigint,
    flow integer DEFAULT 0 NOT NULL
);


ALTER TABLE gitserver.pull_request OWNER TO creylopez;

--
-- Name: pull_request_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.pull_request_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.pull_request_id_seq OWNER TO creylopez;

--
-- Name: pull_request_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.pull_request_id_seq OWNED BY gitserver.pull_request.id;


--
-- Name: push_mirror; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.push_mirror (
    id bigint NOT NULL,
    repo_id bigint,
    remote_name character varying(255),
    remote_address character varying(2048),
    public_key character varying(100),
    private_key bytea,
    sync_on_commit boolean DEFAULT true NOT NULL,
    "interval" bigint,
    created_unix bigint,
    last_update bigint,
    last_error text
);


ALTER TABLE gitserver.push_mirror OWNER TO creylopez;

--
-- Name: push_mirror_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.push_mirror_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.push_mirror_id_seq OWNER TO creylopez;

--
-- Name: push_mirror_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.push_mirror_id_seq OWNED BY gitserver.push_mirror.id;


--
-- Name: quota_group; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.quota_group (
    name character varying(255) NOT NULL
);


ALTER TABLE gitserver.quota_group OWNER TO creylopez;

--
-- Name: quota_group_mapping; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.quota_group_mapping (
    id bigint NOT NULL,
    kind integer NOT NULL,
    mapped_id bigint NOT NULL,
    group_name character varying(255) NOT NULL
);


ALTER TABLE gitserver.quota_group_mapping OWNER TO creylopez;

--
-- Name: quota_group_mapping_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.quota_group_mapping_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.quota_group_mapping_id_seq OWNER TO creylopez;

--
-- Name: quota_group_mapping_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.quota_group_mapping_id_seq OWNED BY gitserver.quota_group_mapping.id;


--
-- Name: quota_group_rule_mapping; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.quota_group_rule_mapping (
    id bigint NOT NULL,
    group_name character varying(255) NOT NULL,
    rule_name character varying(255) NOT NULL
);


ALTER TABLE gitserver.quota_group_rule_mapping OWNER TO creylopez;

--
-- Name: quota_group_rule_mapping_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.quota_group_rule_mapping_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.quota_group_rule_mapping_id_seq OWNER TO creylopez;

--
-- Name: quota_group_rule_mapping_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.quota_group_rule_mapping_id_seq OWNED BY gitserver.quota_group_rule_mapping.id;


--
-- Name: quota_rule; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.quota_rule (
    name character varying(255) NOT NULL,
    "limit" bigint NOT NULL,
    subjects text
);


ALTER TABLE gitserver.quota_rule OWNER TO creylopez;

--
-- Name: reaction; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.reaction (
    id bigint NOT NULL,
    type character varying(255) NOT NULL,
    issue_id bigint NOT NULL,
    comment_id bigint,
    user_id bigint NOT NULL,
    original_author_id bigint DEFAULT 0 NOT NULL,
    original_author character varying(255),
    created_unix bigint
);


ALTER TABLE gitserver.reaction OWNER TO creylopez;

--
-- Name: reaction_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.reaction_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.reaction_id_seq OWNER TO creylopez;

--
-- Name: reaction_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.reaction_id_seq OWNED BY gitserver.reaction.id;


--
-- Name: release; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.release (
    id bigint NOT NULL,
    repo_id bigint,
    publisher_id bigint,
    tag_name character varying(255),
    original_author character varying(255),
    original_author_id bigint,
    lower_tag_name character varying(255),
    target character varying(255),
    title character varying(255),
    sha1 character varying(64),
    hide_archive_links boolean DEFAULT false NOT NULL,
    num_commits bigint,
    note text,
    is_draft boolean DEFAULT false NOT NULL,
    is_prerelease boolean DEFAULT false NOT NULL,
    is_tag boolean DEFAULT false NOT NULL,
    created_unix bigint
);


ALTER TABLE gitserver.release OWNER TO creylopez;

--
-- Name: release_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.release_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.release_id_seq OWNER TO creylopez;

--
-- Name: release_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.release_id_seq OWNED BY gitserver.release.id;


--
-- Name: renamed_branch; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.renamed_branch (
    id bigint NOT NULL,
    repo_id bigint NOT NULL,
    "from" character varying(255),
    "to" character varying(255),
    created_unix bigint
);


ALTER TABLE gitserver.renamed_branch OWNER TO creylopez;

--
-- Name: renamed_branch_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.renamed_branch_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.renamed_branch_id_seq OWNER TO creylopez;

--
-- Name: renamed_branch_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.renamed_branch_id_seq OWNED BY gitserver.renamed_branch.id;


--
-- Name: repo_archive_download_count; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.repo_archive_download_count (
    id bigint NOT NULL,
    repo_id bigint,
    release_id bigint,
    type integer,
    count bigint
);


ALTER TABLE gitserver.repo_archive_download_count OWNER TO creylopez;

--
-- Name: repo_archive_download_count_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.repo_archive_download_count_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.repo_archive_download_count_id_seq OWNER TO creylopez;

--
-- Name: repo_archive_download_count_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.repo_archive_download_count_id_seq OWNED BY gitserver.repo_archive_download_count.id;


--
-- Name: repo_archiver; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.repo_archiver (
    id bigint NOT NULL,
    repo_id bigint,
    type integer,
    status integer,
    commit_id character varying(64),
    created_unix bigint NOT NULL
);


ALTER TABLE gitserver.repo_archiver OWNER TO creylopez;

--
-- Name: repo_archiver_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.repo_archiver_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.repo_archiver_id_seq OWNER TO creylopez;

--
-- Name: repo_archiver_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.repo_archiver_id_seq OWNED BY gitserver.repo_archiver.id;


--
-- Name: repo_indexer_status; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.repo_indexer_status (
    id bigint NOT NULL,
    repo_id bigint,
    commit_sha character varying(64),
    indexer_type integer DEFAULT 0 NOT NULL
);


ALTER TABLE gitserver.repo_indexer_status OWNER TO creylopez;

--
-- Name: repo_indexer_status_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.repo_indexer_status_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.repo_indexer_status_id_seq OWNER TO creylopez;

--
-- Name: repo_indexer_status_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.repo_indexer_status_id_seq OWNED BY gitserver.repo_indexer_status.id;


--
-- Name: repo_redirect; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.repo_redirect (
    id bigint NOT NULL,
    owner_id bigint,
    lower_name character varying(255) NOT NULL,
    redirect_repo_id bigint
);


ALTER TABLE gitserver.repo_redirect OWNER TO creylopez;

--
-- Name: repo_redirect_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.repo_redirect_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.repo_redirect_id_seq OWNER TO creylopez;

--
-- Name: repo_redirect_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.repo_redirect_id_seq OWNED BY gitserver.repo_redirect.id;


--
-- Name: repo_topic; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.repo_topic (
    repo_id bigint NOT NULL,
    topic_id bigint NOT NULL
);


ALTER TABLE gitserver.repo_topic OWNER TO creylopez;

--
-- Name: repo_transfer; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.repo_transfer (
    id bigint NOT NULL,
    doer_id bigint,
    recipient_id bigint,
    repo_id bigint,
    team_i_ds text,
    created_unix bigint NOT NULL,
    updated_unix bigint NOT NULL
);


ALTER TABLE gitserver.repo_transfer OWNER TO creylopez;

--
-- Name: repo_transfer_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.repo_transfer_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.repo_transfer_id_seq OWNER TO creylopez;

--
-- Name: repo_transfer_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.repo_transfer_id_seq OWNED BY gitserver.repo_transfer.id;


--
-- Name: repo_unit; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.repo_unit (
    id bigint NOT NULL,
    repo_id bigint,
    type integer,
    config text,
    created_unix bigint,
    default_permissions integer DEFAULT 0 NOT NULL
);


ALTER TABLE gitserver.repo_unit OWNER TO creylopez;

--
-- Name: repo_unit_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.repo_unit_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.repo_unit_id_seq OWNER TO creylopez;

--
-- Name: repo_unit_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.repo_unit_id_seq OWNED BY gitserver.repo_unit.id;


--
-- Name: repository; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.repository (
    id bigint NOT NULL,
    owner_id bigint,
    owner_name character varying(255),
    lower_name character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    description text,
    website character varying(2048),
    original_service_type integer,
    original_url character varying(2048),
    default_branch character varying(255),
    wiki_branch character varying(255),
    num_watches integer,
    num_stars integer,
    num_forks integer,
    num_issues integer,
    num_closed_issues integer,
    num_pulls integer,
    num_closed_pulls integer,
    num_milestones integer DEFAULT 0 NOT NULL,
    num_closed_milestones integer DEFAULT 0 NOT NULL,
    num_projects integer DEFAULT 0 NOT NULL,
    num_closed_projects integer DEFAULT 0 NOT NULL,
    num_action_runs integer DEFAULT 0 NOT NULL,
    num_closed_action_runs integer DEFAULT 0 NOT NULL,
    is_private boolean,
    is_empty boolean,
    is_archived boolean,
    is_mirror boolean,
    status integer DEFAULT 0 NOT NULL,
    is_fork boolean DEFAULT false NOT NULL,
    fork_id bigint,
    is_template boolean DEFAULT false NOT NULL,
    template_id bigint,
    size bigint DEFAULT 0 NOT NULL,
    git_size bigint DEFAULT 0 NOT NULL,
    lfs_size bigint DEFAULT 0 NOT NULL,
    is_fsck_enabled boolean DEFAULT true NOT NULL,
    close_issues_via_commit_in_any_branch boolean DEFAULT false NOT NULL,
    topics json NOT NULL,
    object_format_name character varying(6) DEFAULT 'sha1'::character varying NOT NULL,
    trust_model integer,
    avatar character varying(64),
    created_unix bigint,
    updated_unix bigint,
    archived_unix bigint DEFAULT 0
);


ALTER TABLE gitserver.repository OWNER TO creylopez;

--
-- Name: repository_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.repository_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.repository_id_seq OWNER TO creylopez;

--
-- Name: repository_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.repository_id_seq OWNED BY gitserver.repository.id;


--
-- Name: review; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.review (
    id bigint NOT NULL,
    type integer,
    reviewer_id bigint,
    reviewer_team_id bigint DEFAULT 0 NOT NULL,
    original_author character varying(255),
    original_author_id bigint,
    issue_id bigint,
    content text,
    official boolean DEFAULT false NOT NULL,
    commit_id character varying(64),
    stale boolean DEFAULT false NOT NULL,
    dismissed boolean DEFAULT false NOT NULL,
    created_unix bigint,
    updated_unix bigint
);


ALTER TABLE gitserver.review OWNER TO creylopez;

--
-- Name: review_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.review_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.review_id_seq OWNER TO creylopez;

--
-- Name: review_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.review_id_seq OWNED BY gitserver.review.id;


--
-- Name: review_state; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.review_state (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    pull_id bigint DEFAULT 0 NOT NULL,
    commit_sha character varying(64) NOT NULL,
    updated_files json NOT NULL,
    updated_unix bigint
);


ALTER TABLE gitserver.review_state OWNER TO creylopez;

--
-- Name: review_state_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.review_state_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.review_state_id_seq OWNER TO creylopez;

--
-- Name: review_state_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.review_state_id_seq OWNED BY gitserver.review_state.id;


--
-- Name: secret; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.secret (
    id bigint NOT NULL,
    owner_id bigint NOT NULL,
    repo_id bigint DEFAULT 0 NOT NULL,
    name character varying(255) NOT NULL,
    data text,
    created_unix bigint NOT NULL
);


ALTER TABLE gitserver.secret OWNER TO creylopez;

--
-- Name: secret_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.secret_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.secret_id_seq OWNER TO creylopez;

--
-- Name: secret_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.secret_id_seq OWNED BY gitserver.secret.id;


--
-- Name: session; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.session (
    key character(16) NOT NULL,
    data bytea,
    expiry bigint
);


ALTER TABLE gitserver.session OWNER TO creylopez;

--
-- Name: star; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.star (
    id bigint NOT NULL,
    uid bigint,
    repo_id bigint,
    created_unix bigint
);


ALTER TABLE gitserver.star OWNER TO creylopez;

--
-- Name: star_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.star_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.star_id_seq OWNER TO creylopez;

--
-- Name: star_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.star_id_seq OWNED BY gitserver.star.id;


--
-- Name: stopwatch; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.stopwatch (
    id bigint NOT NULL,
    issue_id bigint,
    user_id bigint,
    created_unix bigint
);


ALTER TABLE gitserver.stopwatch OWNER TO creylopez;

--
-- Name: stopwatch_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.stopwatch_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.stopwatch_id_seq OWNER TO creylopez;

--
-- Name: stopwatch_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.stopwatch_id_seq OWNED BY gitserver.stopwatch.id;


--
-- Name: system_setting; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.system_setting (
    id bigint NOT NULL,
    setting_key character varying(255),
    setting_value text,
    version integer,
    created bigint,
    updated bigint
);


ALTER TABLE gitserver.system_setting OWNER TO creylopez;

--
-- Name: system_setting_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.system_setting_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.system_setting_id_seq OWNER TO creylopez;

--
-- Name: system_setting_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.system_setting_id_seq OWNED BY gitserver.system_setting.id;


--
-- Name: task; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.task (
    id bigint NOT NULL,
    doer_id bigint,
    owner_id bigint,
    repo_id bigint,
    type integer,
    status integer,
    start_time bigint,
    end_time bigint,
    payload_content text,
    message text,
    created bigint
);


ALTER TABLE gitserver.task OWNER TO creylopez;

--
-- Name: task_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.task_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.task_id_seq OWNER TO creylopez;

--
-- Name: task_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.task_id_seq OWNED BY gitserver.task.id;


--
-- Name: team; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.team (
    id bigint NOT NULL,
    org_id bigint,
    lower_name character varying(255),
    name character varying(255),
    description character varying(255),
    authorize integer,
    num_repos integer,
    num_members integer,
    includes_all_repositories boolean DEFAULT false NOT NULL,
    can_create_org_repo boolean DEFAULT false NOT NULL
);


ALTER TABLE gitserver.team OWNER TO creylopez;

--
-- Name: team_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.team_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.team_id_seq OWNER TO creylopez;

--
-- Name: team_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.team_id_seq OWNED BY gitserver.team.id;


--
-- Name: team_invite; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.team_invite (
    id bigint NOT NULL,
    token character varying(255) DEFAULT ''::character varying NOT NULL,
    inviter_id bigint DEFAULT 0 NOT NULL,
    org_id bigint DEFAULT 0 NOT NULL,
    team_id bigint DEFAULT 0 NOT NULL,
    email character varying(255) DEFAULT ''::character varying NOT NULL,
    created_unix bigint,
    updated_unix bigint
);


ALTER TABLE gitserver.team_invite OWNER TO creylopez;

--
-- Name: team_invite_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.team_invite_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.team_invite_id_seq OWNER TO creylopez;

--
-- Name: team_invite_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.team_invite_id_seq OWNED BY gitserver.team_invite.id;


--
-- Name: team_repo; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.team_repo (
    id bigint NOT NULL,
    org_id bigint,
    team_id bigint,
    repo_id bigint
);


ALTER TABLE gitserver.team_repo OWNER TO creylopez;

--
-- Name: team_repo_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.team_repo_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.team_repo_id_seq OWNER TO creylopez;

--
-- Name: team_repo_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.team_repo_id_seq OWNED BY gitserver.team_repo.id;


--
-- Name: team_unit; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.team_unit (
    id bigint NOT NULL,
    org_id bigint,
    team_id bigint,
    type integer,
    access_mode integer
);


ALTER TABLE gitserver.team_unit OWNER TO creylopez;

--
-- Name: team_unit_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.team_unit_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.team_unit_id_seq OWNER TO creylopez;

--
-- Name: team_unit_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.team_unit_id_seq OWNED BY gitserver.team_unit.id;


--
-- Name: team_user; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.team_user (
    id bigint NOT NULL,
    org_id bigint,
    team_id bigint,
    uid bigint
);


ALTER TABLE gitserver.team_user OWNER TO creylopez;

--
-- Name: team_user_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.team_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.team_user_id_seq OWNER TO creylopez;

--
-- Name: team_user_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.team_user_id_seq OWNED BY gitserver.team_user.id;


--
-- Name: topic; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.topic (
    id bigint NOT NULL,
    name character varying(50),
    repo_count integer,
    created_unix bigint,
    updated_unix bigint
);


ALTER TABLE gitserver.topic OWNER TO creylopez;

--
-- Name: topic_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.topic_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.topic_id_seq OWNER TO creylopez;

--
-- Name: topic_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.topic_id_seq OWNED BY gitserver.topic.id;


--
-- Name: tracked_time; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.tracked_time (
    id bigint NOT NULL,
    issue_id bigint,
    user_id bigint,
    created_unix bigint,
    "time" bigint NOT NULL,
    deleted boolean DEFAULT false NOT NULL
);


ALTER TABLE gitserver.tracked_time OWNER TO creylopez;

--
-- Name: tracked_time_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.tracked_time_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.tracked_time_id_seq OWNER TO creylopez;

--
-- Name: tracked_time_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.tracked_time_id_seq OWNED BY gitserver.tracked_time.id;


--
-- Name: two_factor; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.two_factor (
    id bigint NOT NULL,
    uid bigint,
    secret bytea,
    scratch_salt character varying(255),
    scratch_hash character varying(255),
    last_used_passcode character varying(10),
    created_unix bigint,
    updated_unix bigint
);


ALTER TABLE gitserver.two_factor OWNER TO creylopez;

--
-- Name: two_factor_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.two_factor_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.two_factor_id_seq OWNER TO creylopez;

--
-- Name: two_factor_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.two_factor_id_seq OWNED BY gitserver.two_factor.id;


--
-- Name: upload; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.upload (
    id bigint NOT NULL,
    uuid uuid,
    name character varying(255)
);


ALTER TABLE gitserver.upload OWNER TO creylopez;

--
-- Name: upload_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.upload_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.upload_id_seq OWNER TO creylopez;

--
-- Name: upload_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.upload_id_seq OWNED BY gitserver.upload.id;


--
-- Name: user; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver."user" (
    id bigint NOT NULL,
    lower_name character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    full_name character varying(255),
    email character varying(255) NOT NULL,
    keep_email_private boolean,
    email_notifications_preference character varying(20) DEFAULT 'enabled'::character varying NOT NULL,
    passwd character varying(255) NOT NULL,
    passwd_hash_algo character varying(255) DEFAULT 'argon2'::character varying NOT NULL,
    must_change_password boolean DEFAULT false NOT NULL,
    login_type integer,
    login_source bigint DEFAULT 0 NOT NULL,
    login_name character varying(255),
    type integer,
    location character varying(255),
    website character varying(255),
    pronouns character varying(255),
    rands character varying(32),
    salt character varying(32),
    language character varying(5),
    description character varying(255),
    created_unix bigint,
    updated_unix bigint,
    last_login_unix bigint,
    last_repo_visibility boolean,
    max_repo_creation integer DEFAULT '-1'::integer NOT NULL,
    is_active boolean,
    is_admin boolean,
    is_restricted boolean DEFAULT false NOT NULL,
    allow_git_hook boolean,
    allow_import_local boolean,
    allow_create_organization boolean DEFAULT true,
    prohibit_login boolean DEFAULT false NOT NULL,
    avatar character varying(2048) NOT NULL,
    avatar_email character varying(255) NOT NULL,
    use_custom_avatar boolean,
    num_followers integer,
    num_following integer DEFAULT 0 NOT NULL,
    num_stars integer,
    num_repos integer,
    num_teams integer,
    num_members integer,
    visibility integer DEFAULT 0 NOT NULL,
    repo_admin_change_team_access boolean DEFAULT false NOT NULL,
    diff_view_style character varying(255) DEFAULT ''::character varying NOT NULL,
    theme character varying(255) DEFAULT ''::character varying NOT NULL,
    keep_activity_private boolean DEFAULT false NOT NULL,
    keep_pronouns_private boolean DEFAULT false NOT NULL,
    enable_repo_unit_hints boolean DEFAULT true NOT NULL
);


ALTER TABLE gitserver."user" OWNER TO creylopez;

--
-- Name: user_badge; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.user_badge (
    id bigint NOT NULL,
    badge_id bigint,
    user_id bigint
);


ALTER TABLE gitserver.user_badge OWNER TO creylopez;

--
-- Name: user_badge_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.user_badge_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.user_badge_id_seq OWNER TO creylopez;

--
-- Name: user_badge_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.user_badge_id_seq OWNED BY gitserver.user_badge.id;


--
-- Name: user_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.user_id_seq OWNER TO creylopez;

--
-- Name: user_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.user_id_seq OWNED BY gitserver."user".id;


--
-- Name: user_open_id; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.user_open_id (
    id bigint NOT NULL,
    uid bigint NOT NULL,
    uri character varying(255) NOT NULL,
    show boolean DEFAULT false
);


ALTER TABLE gitserver.user_open_id OWNER TO creylopez;

--
-- Name: user_open_id_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.user_open_id_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.user_open_id_id_seq OWNER TO creylopez;

--
-- Name: user_open_id_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.user_open_id_id_seq OWNED BY gitserver.user_open_id.id;


--
-- Name: user_redirect; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.user_redirect (
    id bigint NOT NULL,
    lower_name character varying(255) NOT NULL,
    redirect_user_id bigint,
    created_unix bigint DEFAULT 0 NOT NULL
);


ALTER TABLE gitserver.user_redirect OWNER TO creylopez;

--
-- Name: user_redirect_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.user_redirect_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.user_redirect_id_seq OWNER TO creylopez;

--
-- Name: user_redirect_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.user_redirect_id_seq OWNED BY gitserver.user_redirect.id;


--
-- Name: user_setting; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.user_setting (
    id bigint NOT NULL,
    user_id bigint,
    setting_key character varying(255),
    setting_value text
);


ALTER TABLE gitserver.user_setting OWNER TO creylopez;

--
-- Name: user_setting_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.user_setting_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.user_setting_id_seq OWNER TO creylopez;

--
-- Name: user_setting_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.user_setting_id_seq OWNED BY gitserver.user_setting.id;


--
-- Name: version; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.version (
    id bigint NOT NULL,
    version bigint
);


ALTER TABLE gitserver.version OWNER TO creylopez;

--
-- Name: version_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.version_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.version_id_seq OWNER TO creylopez;

--
-- Name: version_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.version_id_seq OWNED BY gitserver.version.id;


--
-- Name: watch; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.watch (
    id bigint NOT NULL,
    user_id bigint,
    repo_id bigint,
    mode smallint DEFAULT 1 NOT NULL,
    created_unix bigint,
    updated_unix bigint
);


ALTER TABLE gitserver.watch OWNER TO creylopez;

--
-- Name: watch_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.watch_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.watch_id_seq OWNER TO creylopez;

--
-- Name: watch_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.watch_id_seq OWNED BY gitserver.watch.id;


--
-- Name: webauthn_credential; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.webauthn_credential (
    id bigint NOT NULL,
    name character varying(255),
    lower_name character varying(255),
    user_id bigint,
    credential_id bytea,
    public_key bytea,
    attestation_type character varying(255),
    aaguid bytea,
    sign_count bigint,
    clone_warning boolean,
    backup_eligible boolean DEFAULT false NOT NULL,
    backup_state boolean DEFAULT false NOT NULL,
    legacy boolean DEFAULT true NOT NULL,
    created_unix bigint,
    updated_unix bigint
);


ALTER TABLE gitserver.webauthn_credential OWNER TO creylopez;

--
-- Name: webauthn_credential_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.webauthn_credential_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.webauthn_credential_id_seq OWNER TO creylopez;

--
-- Name: webauthn_credential_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.webauthn_credential_id_seq OWNED BY gitserver.webauthn_credential.id;


--
-- Name: webhook; Type: TABLE; Schema: gitserver; Owner: creylopez
--

CREATE TABLE gitserver.webhook (
    id bigint NOT NULL,
    repo_id bigint,
    owner_id bigint,
    is_system_webhook boolean,
    url text,
    http_method character varying(255),
    content_type integer,
    secret text,
    events text,
    is_active boolean,
    type character varying(16),
    meta text,
    last_status integer,
    header_authorization_encrypted text,
    created_unix bigint,
    updated_unix bigint
);


ALTER TABLE gitserver.webhook OWNER TO creylopez;

--
-- Name: webhook_id_seq; Type: SEQUENCE; Schema: gitserver; Owner: creylopez
--

CREATE SEQUENCE gitserver.webhook_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE gitserver.webhook_id_seq OWNER TO creylopez;

--
-- Name: webhook_id_seq; Type: SEQUENCE OWNED BY; Schema: gitserver; Owner: creylopez
--

ALTER SEQUENCE gitserver.webhook_id_seq OWNED BY gitserver.webhook.id;


--
-- Name: abuse_report id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.abuse_report ALTER COLUMN id SET DEFAULT nextval('gitserver.abuse_report_id_seq'::regclass);


--
-- Name: abuse_report_shadow_copy id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.abuse_report_shadow_copy ALTER COLUMN id SET DEFAULT nextval('gitserver.abuse_report_shadow_copy_id_seq'::regclass);


--
-- Name: access id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.access ALTER COLUMN id SET DEFAULT nextval('gitserver.access_id_seq'::regclass);


--
-- Name: access_token id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.access_token ALTER COLUMN id SET DEFAULT nextval('gitserver.access_token_id_seq'::regclass);


--
-- Name: action id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.action ALTER COLUMN id SET DEFAULT nextval('gitserver.action_id_seq'::regclass);


--
-- Name: action_artifact id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.action_artifact ALTER COLUMN id SET DEFAULT nextval('gitserver.action_artifact_id_seq'::regclass);


--
-- Name: action_run id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.action_run ALTER COLUMN id SET DEFAULT nextval('gitserver.action_run_id_seq'::regclass);


--
-- Name: action_run_job id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.action_run_job ALTER COLUMN id SET DEFAULT nextval('gitserver.action_run_job_id_seq'::regclass);


--
-- Name: action_runner id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.action_runner ALTER COLUMN id SET DEFAULT nextval('gitserver.action_runner_id_seq'::regclass);


--
-- Name: action_runner_token id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.action_runner_token ALTER COLUMN id SET DEFAULT nextval('gitserver.action_runner_token_id_seq'::regclass);


--
-- Name: action_schedule id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.action_schedule ALTER COLUMN id SET DEFAULT nextval('gitserver.action_schedule_id_seq'::regclass);


--
-- Name: action_schedule_spec id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.action_schedule_spec ALTER COLUMN id SET DEFAULT nextval('gitserver.action_schedule_spec_id_seq'::regclass);


--
-- Name: action_task id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.action_task ALTER COLUMN id SET DEFAULT nextval('gitserver.action_task_id_seq'::regclass);


--
-- Name: action_task_output id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.action_task_output ALTER COLUMN id SET DEFAULT nextval('gitserver.action_task_output_id_seq'::regclass);


--
-- Name: action_task_step id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.action_task_step ALTER COLUMN id SET DEFAULT nextval('gitserver.action_task_step_id_seq'::regclass);


--
-- Name: action_tasks_version id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.action_tasks_version ALTER COLUMN id SET DEFAULT nextval('gitserver.action_tasks_version_id_seq'::regclass);


--
-- Name: action_variable id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.action_variable ALTER COLUMN id SET DEFAULT nextval('gitserver.action_variable_id_seq'::regclass);


--
-- Name: attachment id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.attachment ALTER COLUMN id SET DEFAULT nextval('gitserver.attachment_id_seq'::regclass);


--
-- Name: badge id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.badge ALTER COLUMN id SET DEFAULT nextval('gitserver.badge_id_seq'::regclass);


--
-- Name: branch id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.branch ALTER COLUMN id SET DEFAULT nextval('gitserver.branch_id_seq'::regclass);


--
-- Name: collaboration id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.collaboration ALTER COLUMN id SET DEFAULT nextval('gitserver.collaboration_id_seq'::regclass);


--
-- Name: comment id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.comment ALTER COLUMN id SET DEFAULT nextval('gitserver.comment_id_seq'::regclass);


--
-- Name: commit_status id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.commit_status ALTER COLUMN id SET DEFAULT nextval('gitserver.commit_status_id_seq'::regclass);


--
-- Name: commit_status_index id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.commit_status_index ALTER COLUMN id SET DEFAULT nextval('gitserver.commit_status_index_id_seq'::regclass);


--
-- Name: commit_status_summary id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.commit_status_summary ALTER COLUMN id SET DEFAULT nextval('gitserver.commit_status_summary_id_seq'::regclass);


--
-- Name: dbfs_data id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.dbfs_data ALTER COLUMN id SET DEFAULT nextval('gitserver.dbfs_data_id_seq'::regclass);


--
-- Name: dbfs_meta id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.dbfs_meta ALTER COLUMN id SET DEFAULT nextval('gitserver.dbfs_meta_id_seq'::regclass);


--
-- Name: deploy_key id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.deploy_key ALTER COLUMN id SET DEFAULT nextval('gitserver.deploy_key_id_seq'::regclass);


--
-- Name: email_address id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.email_address ALTER COLUMN id SET DEFAULT nextval('gitserver.email_address_id_seq'::regclass);


--
-- Name: federated_user id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.federated_user ALTER COLUMN id SET DEFAULT nextval('gitserver.federated_user_id_seq'::regclass);


--
-- Name: federated_user_activity id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.federated_user_activity ALTER COLUMN id SET DEFAULT nextval('gitserver.federated_user_activity_id_seq'::regclass);


--
-- Name: federated_user_follower id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.federated_user_follower ALTER COLUMN id SET DEFAULT nextval('gitserver.federated_user_follower_id_seq'::regclass);


--
-- Name: federation_host id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.federation_host ALTER COLUMN id SET DEFAULT nextval('gitserver.federation_host_id_seq'::regclass);


--
-- Name: follow id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.follow ALTER COLUMN id SET DEFAULT nextval('gitserver.follow_id_seq'::regclass);


--
-- Name: following_repo id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.following_repo ALTER COLUMN id SET DEFAULT nextval('gitserver.following_repo_id_seq'::regclass);


--
-- Name: forgejo_auth_token id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.forgejo_auth_token ALTER COLUMN id SET DEFAULT nextval('gitserver.forgejo_auth_token_id_seq'::regclass);


--
-- Name: forgejo_blocked_user id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.forgejo_blocked_user ALTER COLUMN id SET DEFAULT nextval('gitserver.forgejo_blocked_user_id_seq'::regclass);


--
-- Name: forgejo_repo_flag id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.forgejo_repo_flag ALTER COLUMN id SET DEFAULT nextval('gitserver.forgejo_repo_flag_id_seq'::regclass);


--
-- Name: forgejo_version id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.forgejo_version ALTER COLUMN id SET DEFAULT nextval('gitserver.forgejo_version_id_seq'::regclass);


--
-- Name: gpg_key id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.gpg_key ALTER COLUMN id SET DEFAULT nextval('gitserver.gpg_key_id_seq'::regclass);


--
-- Name: hook_task id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.hook_task ALTER COLUMN id SET DEFAULT nextval('gitserver.hook_task_id_seq'::regclass);


--
-- Name: issue id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.issue ALTER COLUMN id SET DEFAULT nextval('gitserver.issue_id_seq'::regclass);


--
-- Name: issue_assignees id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.issue_assignees ALTER COLUMN id SET DEFAULT nextval('gitserver.issue_assignees_id_seq'::regclass);


--
-- Name: issue_content_history id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.issue_content_history ALTER COLUMN id SET DEFAULT nextval('gitserver.issue_content_history_id_seq'::regclass);


--
-- Name: issue_dependency id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.issue_dependency ALTER COLUMN id SET DEFAULT nextval('gitserver.issue_dependency_id_seq'::regclass);


--
-- Name: issue_label id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.issue_label ALTER COLUMN id SET DEFAULT nextval('gitserver.issue_label_id_seq'::regclass);


--
-- Name: issue_user id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.issue_user ALTER COLUMN id SET DEFAULT nextval('gitserver.issue_user_id_seq'::regclass);


--
-- Name: issue_watch id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.issue_watch ALTER COLUMN id SET DEFAULT nextval('gitserver.issue_watch_id_seq'::regclass);


--
-- Name: label id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.label ALTER COLUMN id SET DEFAULT nextval('gitserver.label_id_seq'::regclass);


--
-- Name: language_stat id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.language_stat ALTER COLUMN id SET DEFAULT nextval('gitserver.language_stat_id_seq'::regclass);


--
-- Name: lfs_lock id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.lfs_lock ALTER COLUMN id SET DEFAULT nextval('gitserver.lfs_lock_id_seq'::regclass);


--
-- Name: lfs_meta_object id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.lfs_meta_object ALTER COLUMN id SET DEFAULT nextval('gitserver.lfs_meta_object_id_seq'::regclass);


--
-- Name: login_source id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.login_source ALTER COLUMN id SET DEFAULT nextval('gitserver.login_source_id_seq'::regclass);


--
-- Name: milestone id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.milestone ALTER COLUMN id SET DEFAULT nextval('gitserver.milestone_id_seq'::regclass);


--
-- Name: mirror id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.mirror ALTER COLUMN id SET DEFAULT nextval('gitserver.mirror_id_seq'::regclass);


--
-- Name: notice id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.notice ALTER COLUMN id SET DEFAULT nextval('gitserver.notice_id_seq'::regclass);


--
-- Name: notification id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.notification ALTER COLUMN id SET DEFAULT nextval('gitserver.notification_id_seq'::regclass);


--
-- Name: oauth2_application id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.oauth2_application ALTER COLUMN id SET DEFAULT nextval('gitserver.oauth2_application_id_seq'::regclass);


--
-- Name: oauth2_authorization_code id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.oauth2_authorization_code ALTER COLUMN id SET DEFAULT nextval('gitserver.oauth2_authorization_code_id_seq'::regclass);


--
-- Name: oauth2_grant id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.oauth2_grant ALTER COLUMN id SET DEFAULT nextval('gitserver.oauth2_grant_id_seq'::regclass);


--
-- Name: org_user id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.org_user ALTER COLUMN id SET DEFAULT nextval('gitserver.org_user_id_seq'::regclass);


--
-- Name: package id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.package ALTER COLUMN id SET DEFAULT nextval('gitserver.package_id_seq'::regclass);


--
-- Name: package_blob id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.package_blob ALTER COLUMN id SET DEFAULT nextval('gitserver.package_blob_id_seq'::regclass);


--
-- Name: package_cleanup_rule id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.package_cleanup_rule ALTER COLUMN id SET DEFAULT nextval('gitserver.package_cleanup_rule_id_seq'::regclass);


--
-- Name: package_file id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.package_file ALTER COLUMN id SET DEFAULT nextval('gitserver.package_file_id_seq'::regclass);


--
-- Name: package_property id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.package_property ALTER COLUMN id SET DEFAULT nextval('gitserver.package_property_id_seq'::regclass);


--
-- Name: package_version id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.package_version ALTER COLUMN id SET DEFAULT nextval('gitserver.package_version_id_seq'::regclass);


--
-- Name: project id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.project ALTER COLUMN id SET DEFAULT nextval('gitserver.project_id_seq'::regclass);


--
-- Name: project_board id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.project_board ALTER COLUMN id SET DEFAULT nextval('gitserver.project_board_id_seq'::regclass);


--
-- Name: project_issue id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.project_issue ALTER COLUMN id SET DEFAULT nextval('gitserver.project_issue_id_seq'::regclass);


--
-- Name: protected_branch id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.protected_branch ALTER COLUMN id SET DEFAULT nextval('gitserver.protected_branch_id_seq'::regclass);


--
-- Name: protected_tag id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.protected_tag ALTER COLUMN id SET DEFAULT nextval('gitserver.protected_tag_id_seq'::regclass);


--
-- Name: public_key id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.public_key ALTER COLUMN id SET DEFAULT nextval('gitserver.public_key_id_seq'::regclass);


--
-- Name: pull_auto_merge id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.pull_auto_merge ALTER COLUMN id SET DEFAULT nextval('gitserver.pull_auto_merge_id_seq'::regclass);


--
-- Name: pull_request id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.pull_request ALTER COLUMN id SET DEFAULT nextval('gitserver.pull_request_id_seq'::regclass);


--
-- Name: push_mirror id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.push_mirror ALTER COLUMN id SET DEFAULT nextval('gitserver.push_mirror_id_seq'::regclass);


--
-- Name: quota_group_mapping id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.quota_group_mapping ALTER COLUMN id SET DEFAULT nextval('gitserver.quota_group_mapping_id_seq'::regclass);


--
-- Name: quota_group_rule_mapping id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.quota_group_rule_mapping ALTER COLUMN id SET DEFAULT nextval('gitserver.quota_group_rule_mapping_id_seq'::regclass);


--
-- Name: reaction id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.reaction ALTER COLUMN id SET DEFAULT nextval('gitserver.reaction_id_seq'::regclass);


--
-- Name: release id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.release ALTER COLUMN id SET DEFAULT nextval('gitserver.release_id_seq'::regclass);


--
-- Name: renamed_branch id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.renamed_branch ALTER COLUMN id SET DEFAULT nextval('gitserver.renamed_branch_id_seq'::regclass);


--
-- Name: repo_archive_download_count id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.repo_archive_download_count ALTER COLUMN id SET DEFAULT nextval('gitserver.repo_archive_download_count_id_seq'::regclass);


--
-- Name: repo_archiver id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.repo_archiver ALTER COLUMN id SET DEFAULT nextval('gitserver.repo_archiver_id_seq'::regclass);


--
-- Name: repo_indexer_status id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.repo_indexer_status ALTER COLUMN id SET DEFAULT nextval('gitserver.repo_indexer_status_id_seq'::regclass);


--
-- Name: repo_redirect id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.repo_redirect ALTER COLUMN id SET DEFAULT nextval('gitserver.repo_redirect_id_seq'::regclass);


--
-- Name: repo_transfer id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.repo_transfer ALTER COLUMN id SET DEFAULT nextval('gitserver.repo_transfer_id_seq'::regclass);


--
-- Name: repo_unit id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.repo_unit ALTER COLUMN id SET DEFAULT nextval('gitserver.repo_unit_id_seq'::regclass);


--
-- Name: repository id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.repository ALTER COLUMN id SET DEFAULT nextval('gitserver.repository_id_seq'::regclass);


--
-- Name: review id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.review ALTER COLUMN id SET DEFAULT nextval('gitserver.review_id_seq'::regclass);


--
-- Name: review_state id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.review_state ALTER COLUMN id SET DEFAULT nextval('gitserver.review_state_id_seq'::regclass);


--
-- Name: secret id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.secret ALTER COLUMN id SET DEFAULT nextval('gitserver.secret_id_seq'::regclass);


--
-- Name: star id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.star ALTER COLUMN id SET DEFAULT nextval('gitserver.star_id_seq'::regclass);


--
-- Name: stopwatch id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.stopwatch ALTER COLUMN id SET DEFAULT nextval('gitserver.stopwatch_id_seq'::regclass);


--
-- Name: system_setting id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.system_setting ALTER COLUMN id SET DEFAULT nextval('gitserver.system_setting_id_seq'::regclass);


--
-- Name: task id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.task ALTER COLUMN id SET DEFAULT nextval('gitserver.task_id_seq'::regclass);


--
-- Name: team id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.team ALTER COLUMN id SET DEFAULT nextval('gitserver.team_id_seq'::regclass);


--
-- Name: team_invite id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.team_invite ALTER COLUMN id SET DEFAULT nextval('gitserver.team_invite_id_seq'::regclass);


--
-- Name: team_repo id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.team_repo ALTER COLUMN id SET DEFAULT nextval('gitserver.team_repo_id_seq'::regclass);


--
-- Name: team_unit id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.team_unit ALTER COLUMN id SET DEFAULT nextval('gitserver.team_unit_id_seq'::regclass);


--
-- Name: team_user id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.team_user ALTER COLUMN id SET DEFAULT nextval('gitserver.team_user_id_seq'::regclass);


--
-- Name: topic id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.topic ALTER COLUMN id SET DEFAULT nextval('gitserver.topic_id_seq'::regclass);


--
-- Name: tracked_time id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.tracked_time ALTER COLUMN id SET DEFAULT nextval('gitserver.tracked_time_id_seq'::regclass);


--
-- Name: two_factor id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.two_factor ALTER COLUMN id SET DEFAULT nextval('gitserver.two_factor_id_seq'::regclass);


--
-- Name: upload id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.upload ALTER COLUMN id SET DEFAULT nextval('gitserver.upload_id_seq'::regclass);


--
-- Name: user id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver."user" ALTER COLUMN id SET DEFAULT nextval('gitserver.user_id_seq'::regclass);


--
-- Name: user_badge id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.user_badge ALTER COLUMN id SET DEFAULT nextval('gitserver.user_badge_id_seq'::regclass);


--
-- Name: user_open_id id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.user_open_id ALTER COLUMN id SET DEFAULT nextval('gitserver.user_open_id_id_seq'::regclass);


--
-- Name: user_redirect id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.user_redirect ALTER COLUMN id SET DEFAULT nextval('gitserver.user_redirect_id_seq'::regclass);


--
-- Name: user_setting id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.user_setting ALTER COLUMN id SET DEFAULT nextval('gitserver.user_setting_id_seq'::regclass);


--
-- Name: version id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.version ALTER COLUMN id SET DEFAULT nextval('gitserver.version_id_seq'::regclass);


--
-- Name: watch id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.watch ALTER COLUMN id SET DEFAULT nextval('gitserver.watch_id_seq'::regclass);


--
-- Name: webauthn_credential id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.webauthn_credential ALTER COLUMN id SET DEFAULT nextval('gitserver.webauthn_credential_id_seq'::regclass);


--
-- Name: webhook id; Type: DEFAULT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.webhook ALTER COLUMN id SET DEFAULT nextval('gitserver.webhook_id_seq'::regclass);


--
-- Data for Name: abuse_report; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.abuse_report (id, status, reporter_id, content_type, content_id, category, remarks, shadow_copy_id, created_unix) FROM stdin;
\.


--
-- Data for Name: abuse_report_shadow_copy; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.abuse_report_shadow_copy (id, raw_value, created_unix) FROM stdin;
\.


--
-- Data for Name: access; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.access (id, user_id, repo_id, mode) FROM stdin;
\.


--
-- Data for Name: access_token; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.access_token (id, uid, name, token_hash, token_salt, token_last_eight, scope, created_unix, updated_unix) FROM stdin;
\.


--
-- Data for Name: action; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.action (id, user_id, op_type, act_user_id, repo_id, comment_id, is_deleted, ref_name, is_private, content, created_unix) FROM stdin;
1	1	5	1	1	0	f	refs/heads/main	f	{"Commits":[{"Sha1":"2d2220c290aae02bd0209d9931af902b5e931d78","Message":"Añado contenedor para consola texto\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"Celestino Rey","CommitterEmail":"creylopez@yahoo.es","CommitterName":"Celestino Rey","Signature":null,"Verification":null,"Timestamp":"2026-01-26T19:46:39Z"}],"HeadCommit":{"Sha1":"2d2220c290aae02bd0209d9931af902b5e931d78","Message":"Añado contenedor para consola texto\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"Celestino Rey","CommitterEmail":"creylopez@yahoo.es","CommitterName":"Celestino Rey","Signature":null,"Verification":null,"Timestamp":"2026-01-26T19:46:39Z"},"CompareURL":"creylopez/CloudnativePG/compare/515a1252430f590af48d309a7d514083f213e7d2...2d2220c290aae02bd0209d9931af902b5e931d78","Len":1}	1769497827
2	1	5	1	2	0	f	refs/heads/cloudnative	f	{"Commits":[{"Sha1":"e5f3dd10deed31923978fe975b9f210e4b92f70f","Message":"Comento lo relativo a la db\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"Celestino Rey","CommitterEmail":"creylopez@yahoo.es","CommitterName":"Celestino Rey","Signature":null,"Verification":null,"Timestamp":"2026-01-27T07:24:07Z"}],"HeadCommit":{"Sha1":"e5f3dd10deed31923978fe975b9f210e4b92f70f","Message":"Comento lo relativo a la db\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"Celestino Rey","CommitterEmail":"creylopez@yahoo.es","CommitterName":"Celestino Rey","Signature":null,"Verification":null,"Timestamp":"2026-01-27T07:24:07Z"},"CompareURL":"creylopez/misfinanzas/compare/4db223d4b4dc12b81f58f170bb9ad2653ea73436...e5f3dd10deed31923978fe975b9f210e4b92f70f","Len":1}	1769498650
3	1	5	1	2	0	f	refs/heads/cloudnative	f	{"Commits":[{"Sha1":"505358a4d81fcb14e82a2bcf6cb76c430c887352","Message":"Añado secreto para postgresql\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"Celestino Rey","CommitterEmail":"creylopez@yahoo.es","CommitterName":"Celestino Rey","Signature":null,"Verification":null,"Timestamp":"2026-01-27T07:57:21Z"}],"HeadCommit":{"Sha1":"505358a4d81fcb14e82a2bcf6cb76c430c887352","Message":"Añado secreto para postgresql\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"Celestino Rey","CommitterEmail":"creylopez@yahoo.es","CommitterName":"Celestino Rey","Signature":null,"Verification":null,"Timestamp":"2026-01-27T07:57:21Z"},"CompareURL":"creylopez/misfinanzas/compare/e5f3dd10deed31923978fe975b9f210e4b92f70f...505358a4d81fcb14e82a2bcf6cb76c430c887352","Len":1}	1769500644
4	1	5	1	2	0	f	refs/heads/cloudnative	f	{"Commits":[{"Sha1":"5545a920b482f93cdc8db4c09d97dc9118ff5bcf","Message":"Añado targets para instanciar la base de datos\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"creylopez","CommitterEmail":"creylopez@yahoo.es","CommitterName":"creylopez","Signature":null,"Verification":null,"Timestamp":"2026-01-27T17:45:21Z"}],"HeadCommit":{"Sha1":"5545a920b482f93cdc8db4c09d97dc9118ff5bcf","Message":"Añado targets para instanciar la base de datos\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"creylopez","CommitterEmail":"creylopez@yahoo.es","CommitterName":"creylopez","Signature":null,"Verification":null,"Timestamp":"2026-01-27T17:45:21Z"},"CompareURL":"creylopez/misfinanzas/compare/505358a4d81fcb14e82a2bcf6cb76c430c887352...5545a920b482f93cdc8db4c09d97dc9118ff5bcf","Len":1}	1769535922
5	1	5	1	2	0	f	refs/heads/cloudnative	f	{"Commits":[{"Sha1":"41716fc7f55ffb2b1713753728413b2492b30ef3","Message":"Añado secreto especifico para la password de Postgres\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"creylopez","CommitterEmail":"creylopez@yahoo.es","CommitterName":"creylopez","Signature":null,"Verification":null,"Timestamp":"2026-01-27T17:49:18Z"}],"HeadCommit":{"Sha1":"41716fc7f55ffb2b1713753728413b2492b30ef3","Message":"Añado secreto especifico para la password de Postgres\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"creylopez","CommitterEmail":"creylopez@yahoo.es","CommitterName":"creylopez","Signature":null,"Verification":null,"Timestamp":"2026-01-27T17:49:18Z"},"CompareURL":"creylopez/misfinanzas/compare/5545a920b482f93cdc8db4c09d97dc9118ff5bcf...41716fc7f55ffb2b1713753728413b2492b30ef3","Len":1}	1769536159
6	1	5	1	2	0	f	refs/heads/cloudnative	f	{"Commits":[{"Sha1":"ac44899a4c719bbde581a74f20422447a836821a","Message":"Coloco bien envFrom\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"creylopez","CommitterEmail":"creylopez@yahoo.es","CommitterName":"creylopez","Signature":null,"Verification":null,"Timestamp":"2026-01-27T17:51:31Z"}],"HeadCommit":{"Sha1":"ac44899a4c719bbde581a74f20422447a836821a","Message":"Coloco bien envFrom\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"creylopez","CommitterEmail":"creylopez@yahoo.es","CommitterName":"creylopez","Signature":null,"Verification":null,"Timestamp":"2026-01-27T17:51:31Z"},"CompareURL":"creylopez/misfinanzas/compare/41716fc7f55ffb2b1713753728413b2492b30ef3...ac44899a4c719bbde581a74f20422447a836821a","Len":1}	1769536292
7	1	5	1	2	0	f	refs/heads/cloudnative	f	{"Commits":[{"Sha1":"ded3fb66e20704b40af854e904242ea5958054e0","Message":"Añado secreto-db a Jenkinsfile\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"Celestino Rey","CommitterEmail":"creylopez@yahoo.es","CommitterName":"Celestino Rey","Signature":null,"Verification":null,"Timestamp":"2026-01-27T17:54:39Z"}],"HeadCommit":{"Sha1":"ded3fb66e20704b40af854e904242ea5958054e0","Message":"Añado secreto-db a Jenkinsfile\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"Celestino Rey","CommitterEmail":"creylopez@yahoo.es","CommitterName":"Celestino Rey","Signature":null,"Verification":null,"Timestamp":"2026-01-27T17:54:39Z"},"CompareURL":"creylopez/misfinanzas/compare/ac44899a4c719bbde581a74f20422447a836821a...ded3fb66e20704b40af854e904242ea5958054e0","Len":1}	1769536483
8	1	5	1	2	0	f	refs/heads/main	f	{"Commits":[{"Sha1":"ded3fb66e20704b40af854e904242ea5958054e0","Message":"Añado secreto-db a Jenkinsfile\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"Celestino Rey","CommitterEmail":"creylopez@yahoo.es","CommitterName":"Celestino Rey","Signature":null,"Verification":null,"Timestamp":"2026-01-27T17:54:39Z"},{"Sha1":"ac44899a4c719bbde581a74f20422447a836821a","Message":"Coloco bien envFrom\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"creylopez","CommitterEmail":"creylopez@yahoo.es","CommitterName":"creylopez","Signature":null,"Verification":null,"Timestamp":"2026-01-27T17:51:31Z"},{"Sha1":"41716fc7f55ffb2b1713753728413b2492b30ef3","Message":"Añado secreto especifico para la password de Postgres\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"creylopez","CommitterEmail":"creylopez@yahoo.es","CommitterName":"creylopez","Signature":null,"Verification":null,"Timestamp":"2026-01-27T17:49:18Z"},{"Sha1":"5545a920b482f93cdc8db4c09d97dc9118ff5bcf","Message":"Añado targets para instanciar la base de datos\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"creylopez","CommitterEmail":"creylopez@yahoo.es","CommitterName":"creylopez","Signature":null,"Verification":null,"Timestamp":"2026-01-27T17:45:21Z"},{"Sha1":"505358a4d81fcb14e82a2bcf6cb76c430c887352","Message":"Añado secreto para postgresql\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"Celestino Rey","CommitterEmail":"creylopez@yahoo.es","CommitterName":"Celestino Rey","Signature":null,"Verification":null,"Timestamp":"2026-01-27T07:57:21Z"}],"HeadCommit":{"Sha1":"ded3fb66e20704b40af854e904242ea5958054e0","Message":"Añado secreto-db a Jenkinsfile\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"Celestino Rey","CommitterEmail":"creylopez@yahoo.es","CommitterName":"Celestino Rey","Signature":null,"Verification":null,"Timestamp":"2026-01-27T17:54:39Z"},"CompareURL":"creylopez/misfinanzas/compare/179baf4b0301f66347f950bf6c7775687b1513f7...ded3fb66e20704b40af854e904242ea5958054e0","Len":10}	1769541059
9	1	17	1	2	0	f	refs/heads/cloudnative	f		1769541074
10	1	5	1	2	0	f	refs/heads/repostajes	f		1769541205
11	1	5	1	2	0	f	refs/heads/repostajes	f	{"Commits":[{"Sha1":"1f85b829ef201b33b4af1c0827ab40e7be07bb65","Message":"Añado código de app repostajes\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"Celestino Rey","CommitterEmail":"creylopez@yahoo.es","CommitterName":"Celestino Rey","Signature":null,"Verification":null,"Timestamp":"2026-01-27T19:13:11Z"}],"HeadCommit":{"Sha1":"1f85b829ef201b33b4af1c0827ab40e7be07bb65","Message":"Añado código de app repostajes\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"Celestino Rey","CommitterEmail":"creylopez@yahoo.es","CommitterName":"Celestino Rey","Signature":null,"Verification":null,"Timestamp":"2026-01-27T19:13:11Z"},"CompareURL":"creylopez/misfinanzas/compare/ded3fb66e20704b40af854e904242ea5958054e0...1f85b829ef201b33b4af1c0827ab40e7be07bb65","Len":1}	1769541205
12	1	5	1	2	0	f	refs/heads/repostajes	f	{"Commits":[{"Sha1":"0890ef83e7db7c1a4862b9bc352b00797565dfeb","Message":"Actualizo settings\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"Celestino Rey","CommitterEmail":"creylopez@yahoo.es","CommitterName":"Celestino Rey","Signature":null,"Verification":null,"Timestamp":"2026-01-27T19:15:03Z"}],"HeadCommit":{"Sha1":"0890ef83e7db7c1a4862b9bc352b00797565dfeb","Message":"Actualizo settings\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"Celestino Rey","CommitterEmail":"creylopez@yahoo.es","CommitterName":"Celestino Rey","Signature":null,"Verification":null,"Timestamp":"2026-01-27T19:15:03Z"},"CompareURL":"creylopez/misfinanzas/compare/1f85b829ef201b33b4af1c0827ab40e7be07bb65...0890ef83e7db7c1a4862b9bc352b00797565dfeb","Len":1}	1769541312
13	1	5	1	1	0	f	refs/heads/main	f	{"Commits":[{"Sha1":"ec4bfceeb6fbd5bae6aa6428ee3f151d85662cce","Message":"Añado cluster-example.yaml\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"Celestino Rey","CommitterEmail":"creylopez@yahoo.es","CommitterName":"Celestino Rey","Signature":null,"Verification":null,"Timestamp":"2026-01-28T12:24:34Z"}],"HeadCommit":{"Sha1":"ec4bfceeb6fbd5bae6aa6428ee3f151d85662cce","Message":"Añado cluster-example.yaml\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"Celestino Rey","CommitterEmail":"creylopez@yahoo.es","CommitterName":"Celestino Rey","Signature":null,"Verification":null,"Timestamp":"2026-01-28T12:24:34Z"},"CompareURL":"creylopez/CloudnativePG/compare/2d2220c290aae02bd0209d9931af902b5e931d78...ec4bfceeb6fbd5bae6aa6428ee3f151d85662cce","Len":1}	1769603078
14	1	5	1	1	0	f	refs/heads/main	f	{"Commits":[{"Sha1":"8eaadfb72923696a6a30e99352576ce264602efd","Message":"Añado yaml para crear nuevas bd\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"Celestino Rey","CommitterEmail":"creylopez@yahoo.es","CommitterName":"Celestino Rey","Signature":null,"Verification":null,"Timestamp":"2026-01-28T15:44:08+01:00"}],"HeadCommit":{"Sha1":"8eaadfb72923696a6a30e99352576ce264602efd","Message":"Añado yaml para crear nuevas bd\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"Celestino Rey","CommitterEmail":"creylopez@yahoo.es","CommitterName":"Celestino Rey","Signature":null,"Verification":null,"Timestamp":"2026-01-28T15:44:08+01:00"},"CompareURL":"creylopez/CloudnativePG/compare/ec4bfceeb6fbd5bae6aa6428ee3f151d85662cce...8eaadfb72923696a6a30e99352576ce264602efd","Len":1}	1769611451
15	1	5	1	14	0	f	refs/heads/main	f	{"Commits":[{"Sha1":"9fb881ed41648f8dbb96f58e4b42d2033e85a481","Message":"Algunos cambios\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"Celestino Rey","CommitterEmail":"creylopez@yahoo.es","CommitterName":"Celestino Rey","Signature":null,"Verification":null,"Timestamp":"2026-01-28T15:03:03Z"}],"HeadCommit":{"Sha1":"9fb881ed41648f8dbb96f58e4b42d2033e85a481","Message":"Algunos cambios\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"Celestino Rey","CommitterEmail":"creylopez@yahoo.es","CommitterName":"Celestino Rey","Signature":null,"Verification":null,"Timestamp":"2026-01-28T15:03:03Z"},"CompareURL":"creylopez/reevolution/compare/462f35385fa92d01272772cd0cbc5b7f3b0cf764...9fb881ed41648f8dbb96f58e4b42d2033e85a481","Len":1}	1769612586
16	1	5	1	14	0	f	refs/heads/main	f	{"Commits":[{"Sha1":"6e525bf06e46966ed4044dc6072bfee8c076570a","Message":"Añado gitignore\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"Celestino Rey","CommitterEmail":"creylopez@yahoo.es","CommitterName":"Celestino Rey","Signature":null,"Verification":null,"Timestamp":"2026-01-28T15:04:44Z"}],"HeadCommit":{"Sha1":"6e525bf06e46966ed4044dc6072bfee8c076570a","Message":"Añado gitignore\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"Celestino Rey","CommitterEmail":"creylopez@yahoo.es","CommitterName":"Celestino Rey","Signature":null,"Verification":null,"Timestamp":"2026-01-28T15:04:44Z"},"CompareURL":"creylopez/reevolution/compare/9fb881ed41648f8dbb96f58e4b42d2033e85a481...6e525bf06e46966ed4044dc6072bfee8c076570a","Len":1}	1769612688
17	1	5	1	15	0	f	refs/heads/alpine	f		1769615136
18	1	5	1	15	0	f	refs/heads/alpine	f	{"Commits":[{"Sha1":"e0838a839eaed3c44d06428e8f8cad88ac1ab06e","Message":"Cambio a alpine. Cambio a cloudnative\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"Celestino Rey","CommitterEmail":"creylopez@yahoo.es","CommitterName":"Celestino Rey","Signature":null,"Verification":null,"Timestamp":"2026-01-28T15:45:21Z"}],"HeadCommit":{"Sha1":"e0838a839eaed3c44d06428e8f8cad88ac1ab06e","Message":"Cambio a alpine. Cambio a cloudnative\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"Celestino Rey","CommitterEmail":"creylopez@yahoo.es","CommitterName":"Celestino Rey","Signature":null,"Verification":null,"Timestamp":"2026-01-28T15:45:21Z"},"CompareURL":"creylopez/peritajes/compare/3cde553d2d4e4e31e2ef80842a88e874a1237466...e0838a839eaed3c44d06428e8f8cad88ac1ab06e","Len":1}	1769615136
19	1	5	1	15	0	f	refs/heads/main	f	{"Commits":[{"Sha1":"e0838a839eaed3c44d06428e8f8cad88ac1ab06e","Message":"Cambio a alpine. Cambio a cloudnative\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"Celestino Rey","CommitterEmail":"creylopez@yahoo.es","CommitterName":"Celestino Rey","Signature":null,"Verification":null,"Timestamp":"2026-01-28T15:45:21Z"}],"HeadCommit":{"Sha1":"e0838a839eaed3c44d06428e8f8cad88ac1ab06e","Message":"Cambio a alpine. Cambio a cloudnative\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"Celestino Rey","CommitterEmail":"creylopez@yahoo.es","CommitterName":"Celestino Rey","Signature":null,"Verification":null,"Timestamp":"2026-01-28T15:45:21Z"},"CompareURL":"creylopez/peritajes/compare/3cde553d2d4e4e31e2ef80842a88e874a1237466...e0838a839eaed3c44d06428e8f8cad88ac1ab06e","Len":1}	1769615419
20	1	17	1	15	0	f	refs/heads/alpine	f		1769615430
21	1	5	1	15	0	f	refs/heads/main	f	{"Commits":[{"Sha1":"2a2ad9444ae7d0f3f56a7c33773344697cda586c","Message":"Cambios en Jenkinsfile\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"Celestino Rey","CommitterEmail":"creylopez@yahoo.es","CommitterName":"Celestino Rey","Signature":null,"Verification":null,"Timestamp":"2026-01-28T16:04:22Z"}],"HeadCommit":{"Sha1":"2a2ad9444ae7d0f3f56a7c33773344697cda586c","Message":"Cambios en Jenkinsfile\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"Celestino Rey","CommitterEmail":"creylopez@yahoo.es","CommitterName":"Celestino Rey","Signature":null,"Verification":null,"Timestamp":"2026-01-28T16:04:22Z"},"CompareURL":"creylopez/peritajes/compare/e0838a839eaed3c44d06428e8f8cad88ac1ab06e...2a2ad9444ae7d0f3f56a7c33773344697cda586c","Len":1}	1769616266
22	1	5	1	2	0	f	refs/heads/repostajes	f	{"Commits":[{"Sha1":"f72ef159771986051cddfbd9efefa00780215836","Message":"Añado db finanzas\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"Celestino Rey","CommitterEmail":"creylopez@yahoo.es","CommitterName":"Celestino Rey","Signature":null,"Verification":null,"Timestamp":"2026-01-29T09:55:59Z"}],"HeadCommit":{"Sha1":"f72ef159771986051cddfbd9efefa00780215836","Message":"Añado db finanzas\\n","AuthorEmail":"creylopez@yahoo.es","AuthorName":"Celestino Rey","CommitterEmail":"creylopez@yahoo.es","CommitterName":"Celestino Rey","Signature":null,"Verification":null,"Timestamp":"2026-01-29T09:55:59Z"},"CompareURL":"creylopez/misfinanzas/compare/0890ef83e7db7c1a4862b9bc352b00797565dfeb...f72ef159771986051cddfbd9efefa00780215836","Len":1}	1769680568
\.


--
-- Data for Name: action_artifact; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.action_artifact (id, run_id, runner_id, repo_id, owner_id, commit_sha, storage_path, file_size, file_compressed_size, content_encoding, artifact_path, artifact_name, status, created_unix, updated_unix, expired_unix) FROM stdin;
\.


--
-- Data for Name: action_run; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.action_run (id, title, repo_id, owner_id, workflow_id, index, trigger_user_id, schedule_id, ref, commit_sha, is_fork_pull_request, need_approval, approved_by, event, event_payload, trigger_event, status, version, started, stopped, previous_duration, created, updated, notify_email) FROM stdin;
1	Comento lo relativo a la db	2	1	demo.yaml	1	1	0	refs/heads/cloudnative	e5f3dd10deed31923978fe975b9f210e4b92f70f	f	f	0	push	{"ref":"refs/heads/cloudnative","before":"4db223d4b4dc12b81f58f170bb9ad2653ea73436","after":"e5f3dd10deed31923978fe975b9f210e4b92f70f","compare_url":"https://gitserver.reymota.es/creylopez/misfinanzas/compare/4db223d4b4dc12b81f58f170bb9ad2653ea73436...e5f3dd10deed31923978fe975b9f210e4b92f70f","commits":[{"id":"e5f3dd10deed31923978fe975b9f210e4b92f70f","message":"Comento lo relativo a la db\\n","url":"https://gitserver.reymota.es/creylopez/misfinanzas/commit/e5f3dd10deed31923978fe975b9f210e4b92f70f","author":{"name":"Celestino Rey","email":"creylopez@yahoo.es","username":"creylopez"},"committer":{"name":"Celestino Rey","email":"creylopez@yahoo.es","username":"creylopez"},"verification":null,"timestamp":"2026-01-27T07:24:07Z","added":[],"removed":[],"modified":["K8S/Makefile"]}],"total_commits":0,"head_commit":{"id":"e5f3dd10deed31923978fe975b9f210e4b92f70f","message":"Comento lo relativo a la db\\n","url":"https://gitserver.reymota.es/creylopez/misfinanzas/commit/e5f3dd10deed31923978fe975b9f210e4b92f70f","author":{"name":"Celestino Rey","email":"creylopez@yahoo.es","username":"creylopez"},"committer":{"name":"Celestino Rey","email":"creylopez@yahoo.es","username":"creylopez"},"verification":null,"timestamp":"2026-01-27T07:24:07Z","added":[],"removed":[],"modified":["K8S/Makefile"]},"repository":{"id":2,"owner":{"id":1,"login":"creylopez","login_name":"","source_id":0,"full_name":"","email":"creylopez@yahoo.es","avatar_url":"https://gitserver.reymota.es/avatars/a42d50374d86f5690869659b19ecdd4b","html_url":"https://gitserver.reymota.es/creylopez","language":"","is_admin":false,"last_login":"0001-01-01T00:00:00Z","created":"2026-01-27T07:08:24Z","restricted":false,"active":false,"prohibit_login":false,"location":"","pronouns":"","website":"","description":"","visibility":"public","followers_count":0,"following_count":0,"starred_repos_count":0,"username":"creylopez"},"name":"misfinanzas","full_name":"creylopez/misfinanzas","description":"","empty":false,"private":false,"fork":false,"template":false,"parent":null,"mirror":false,"size":13823,"language":"","languages_url":"https://gitserver.reymota.es/api/v1/repos/creylopez/misfinanzas/languages","html_url":"https://gitserver.reymota.es/creylopez/misfinanzas","url":"https://gitserver.reymota.es/api/v1/repos/creylopez/misfinanzas","link":"","ssh_url":"ssh://git@gitserver.reymota.es/creylopez/misfinanzas.git","clone_url":"https://gitserver.reymota.es/creylopez/misfinanzas.git","original_url":"https://gitserver-vm.reymota.es/creylopez/misfinanzas.git","website":"","stars_count":0,"forks_count":0,"watchers_count":1,"open_issues_count":0,"open_pr_counter":0,"release_counter":0,"default_branch":"main","archived":false,"created_at":"2026-01-27T07:11:03Z","updated_at":"2026-01-27T07:11:06Z","archived_at":"1970-01-01T00:00:00Z","permissions":{"admin":true,"push":true,"pull":true},"has_issues":true,"internal_tracker":{"enable_time_tracker":true,"allow_only_contributors_to_track_time":true,"enable_issue_dependencies":true},"has_wiki":true,"wiki_branch":"main","globally_editable_wiki":false,"has_pull_requests":true,"has_projects":true,"has_releases":true,"has_packages":true,"has_actions":true,"ignore_whitespace_conflicts":false,"allow_merge_commits":true,"allow_rebase":true,"allow_rebase_explicit":true,"allow_squash_merge":true,"allow_fast_forward_only_merge":true,"allow_rebase_update":true,"default_delete_branch_after_merge":false,"default_merge_style":"merge","default_allow_maintainer_edit":false,"default_update_style":"merge","avatar_url":"","internal":false,"mirror_interval":"","object_format_name":"sha1","mirror_updated":"0001-01-01T00:00:00Z","repo_transfer":null,"topics":[]},"pusher":{"id":1,"login":"creylopez","login_name":"","source_id":0,"full_name":"","email":"creylopez@noreply.localhost","avatar_url":"https://gitserver.reymota.es/avatars/a42d50374d86f5690869659b19ecdd4b","html_url":"https://gitserver.reymota.es/creylopez","language":"","is_admin":false,"last_login":"0001-01-01T00:00:00Z","created":"2026-01-27T07:08:24Z","restricted":false,"active":false,"prohibit_login":false,"location":"","pronouns":"","website":"","description":"","visibility":"public","followers_count":0,"following_count":0,"starred_repos_count":0,"username":"creylopez"},"sender":{"id":1,"login":"creylopez","login_name":"","source_id":0,"full_name":"","email":"creylopez@noreply.localhost","avatar_url":"https://gitserver.reymota.es/avatars/a42d50374d86f5690869659b19ecdd4b","html_url":"https://gitserver.reymota.es/creylopez","language":"","is_admin":false,"last_login":"0001-01-01T00:00:00Z","created":"2026-01-27T07:08:24Z","restricted":false,"active":false,"prohibit_login":false,"location":"","pronouns":"","website":"","description":"","visibility":"public","followers_count":0,"following_count":0,"starred_repos_count":0,"username":"creylopez"}}	push	3	2	0	1769500644	0	1769498650	1769500644	f
2	Añado secreto para postgresql	2	1	demo.yaml	2	1	0	refs/heads/cloudnative	505358a4d81fcb14e82a2bcf6cb76c430c887352	f	f	0	push	{"ref":"refs/heads/cloudnative","before":"e5f3dd10deed31923978fe975b9f210e4b92f70f","after":"505358a4d81fcb14e82a2bcf6cb76c430c887352","compare_url":"https://gitserver.reymota.es/creylopez/misfinanzas/compare/e5f3dd10deed31923978fe975b9f210e4b92f70f...505358a4d81fcb14e82a2bcf6cb76c430c887352","commits":[{"id":"505358a4d81fcb14e82a2bcf6cb76c430c887352","message":"Añado secreto para postgresql\\n","url":"https://gitserver.reymota.es/creylopez/misfinanzas/commit/505358a4d81fcb14e82a2bcf6cb76c430c887352","author":{"name":"Celestino Rey","email":"creylopez@yahoo.es","username":"creylopez"},"committer":{"name":"Celestino Rey","email":"creylopez@yahoo.es","username":"creylopez"},"verification":null,"timestamp":"2026-01-27T07:57:21Z","added":["K8S/secreto-db.yaml"],"removed":[],"modified":["K8S/Makefile","K8S/finanzas-deployment.yaml"]}],"total_commits":0,"head_commit":{"id":"505358a4d81fcb14e82a2bcf6cb76c430c887352","message":"Añado secreto para postgresql\\n","url":"https://gitserver.reymota.es/creylopez/misfinanzas/commit/505358a4d81fcb14e82a2bcf6cb76c430c887352","author":{"name":"Celestino Rey","email":"creylopez@yahoo.es","username":"creylopez"},"committer":{"name":"Celestino Rey","email":"creylopez@yahoo.es","username":"creylopez"},"verification":null,"timestamp":"2026-01-27T07:57:21Z","added":["K8S/secreto-db.yaml"],"removed":[],"modified":["K8S/Makefile","K8S/finanzas-deployment.yaml"]},"repository":{"id":2,"owner":{"id":1,"login":"creylopez","login_name":"","source_id":0,"full_name":"","email":"creylopez@yahoo.es","avatar_url":"https://gitserver.reymota.es/avatars/a42d50374d86f5690869659b19ecdd4b","html_url":"https://gitserver.reymota.es/creylopez","language":"","is_admin":false,"last_login":"0001-01-01T00:00:00Z","created":"2026-01-27T07:08:24Z","restricted":false,"active":false,"prohibit_login":false,"location":"","pronouns":"","website":"","description":"","visibility":"public","followers_count":0,"following_count":0,"starred_repos_count":0,"username":"creylopez"},"name":"misfinanzas","full_name":"creylopez/misfinanzas","description":"","empty":false,"private":false,"fork":false,"template":false,"parent":null,"mirror":false,"size":13825,"language":"","languages_url":"https://gitserver.reymota.es/api/v1/repos/creylopez/misfinanzas/languages","html_url":"https://gitserver.reymota.es/creylopez/misfinanzas","url":"https://gitserver.reymota.es/api/v1/repos/creylopez/misfinanzas","link":"","ssh_url":"ssh://git@gitserver.reymota.es/creylopez/misfinanzas.git","clone_url":"https://gitserver.reymota.es/creylopez/misfinanzas.git","original_url":"https://gitserver-vm.reymota.es/creylopez/misfinanzas.git","website":"","stars_count":0,"forks_count":0,"watchers_count":1,"open_issues_count":0,"open_pr_counter":0,"release_counter":0,"default_branch":"main","archived":false,"created_at":"2026-01-27T07:11:03Z","updated_at":"2026-01-27T07:24:10Z","archived_at":"1970-01-01T00:00:00Z","permissions":{"admin":true,"push":true,"pull":true},"has_issues":true,"internal_tracker":{"enable_time_tracker":true,"allow_only_contributors_to_track_time":true,"enable_issue_dependencies":true},"has_wiki":true,"wiki_branch":"main","globally_editable_wiki":false,"has_pull_requests":true,"has_projects":true,"has_releases":true,"has_packages":true,"has_actions":true,"ignore_whitespace_conflicts":false,"allow_merge_commits":true,"allow_rebase":true,"allow_rebase_explicit":true,"allow_squash_merge":true,"allow_fast_forward_only_merge":true,"allow_rebase_update":true,"default_delete_branch_after_merge":false,"default_merge_style":"merge","default_allow_maintainer_edit":false,"default_update_style":"merge","avatar_url":"","internal":false,"mirror_interval":"","object_format_name":"sha1","mirror_updated":"0001-01-01T00:00:00Z","repo_transfer":null,"topics":[]},"pusher":{"id":1,"login":"creylopez","login_name":"","source_id":0,"full_name":"","email":"creylopez@noreply.localhost","avatar_url":"https://gitserver.reymota.es/avatars/a42d50374d86f5690869659b19ecdd4b","html_url":"https://gitserver.reymota.es/creylopez","language":"","is_admin":false,"last_login":"0001-01-01T00:00:00Z","created":"2026-01-27T07:08:24Z","restricted":false,"active":false,"prohibit_login":false,"location":"","pronouns":"","website":"","description":"","visibility":"public","followers_count":0,"following_count":0,"starred_repos_count":0,"username":"creylopez"},"sender":{"id":1,"login":"creylopez","login_name":"","source_id":0,"full_name":"","email":"creylopez@noreply.localhost","avatar_url":"https://gitserver.reymota.es/avatars/a42d50374d86f5690869659b19ecdd4b","html_url":"https://gitserver.reymota.es/creylopez","language":"","is_admin":false,"last_login":"0001-01-01T00:00:00Z","created":"2026-01-27T07:08:24Z","restricted":false,"active":false,"prohibit_login":false,"location":"","pronouns":"","website":"","description":"","visibility":"public","followers_count":0,"following_count":0,"starred_repos_count":0,"username":"creylopez"}}	push	3	2	0	1769535922	0	1769500644	1769535922	f
3	Añado targets para instanciar la base de datos	2	1	demo.yaml	3	1	0	refs/heads/cloudnative	5545a920b482f93cdc8db4c09d97dc9118ff5bcf	f	f	0	push	{"ref":"refs/heads/cloudnative","before":"505358a4d81fcb14e82a2bcf6cb76c430c887352","after":"5545a920b482f93cdc8db4c09d97dc9118ff5bcf","compare_url":"https://gitserver.reymota.es/creylopez/misfinanzas/compare/505358a4d81fcb14e82a2bcf6cb76c430c887352...5545a920b482f93cdc8db4c09d97dc9118ff5bcf","commits":[{"id":"5545a920b482f93cdc8db4c09d97dc9118ff5bcf","message":"Añado targets para instanciar la base de datos\\n","url":"https://gitserver.reymota.es/creylopez/misfinanzas/commit/5545a920b482f93cdc8db4c09d97dc9118ff5bcf","author":{"name":"creylopez","email":"creylopez@yahoo.es","username":"creylopez"},"committer":{"name":"creylopez","email":"creylopez@yahoo.es","username":"creylopez"},"verification":null,"timestamp":"2026-01-27T17:45:21Z","added":[],"removed":[],"modified":["K8S/Makefile"]}],"total_commits":0,"head_commit":{"id":"5545a920b482f93cdc8db4c09d97dc9118ff5bcf","message":"Añado targets para instanciar la base de datos\\n","url":"https://gitserver.reymota.es/creylopez/misfinanzas/commit/5545a920b482f93cdc8db4c09d97dc9118ff5bcf","author":{"name":"creylopez","email":"creylopez@yahoo.es","username":"creylopez"},"committer":{"name":"creylopez","email":"creylopez@yahoo.es","username":"creylopez"},"verification":null,"timestamp":"2026-01-27T17:45:21Z","added":[],"removed":[],"modified":["K8S/Makefile"]},"repository":{"id":2,"owner":{"id":1,"login":"creylopez","login_name":"","source_id":0,"full_name":"","email":"creylopez@yahoo.es","avatar_url":"https://gitserver.reymota.es/avatars/a42d50374d86f5690869659b19ecdd4b","html_url":"https://gitserver.reymota.es/creylopez","language":"","is_admin":false,"last_login":"0001-01-01T00:00:00Z","created":"2026-01-27T07:08:24Z","restricted":false,"active":false,"prohibit_login":false,"location":"","pronouns":"","website":"","description":"","visibility":"public","followers_count":0,"following_count":0,"starred_repos_count":0,"username":"creylopez"},"name":"misfinanzas","full_name":"creylopez/misfinanzas","description":"","empty":false,"private":false,"fork":false,"template":false,"parent":null,"mirror":false,"size":13828,"language":"","languages_url":"https://gitserver.reymota.es/api/v1/repos/creylopez/misfinanzas/languages","html_url":"https://gitserver.reymota.es/creylopez/misfinanzas","url":"https://gitserver.reymota.es/api/v1/repos/creylopez/misfinanzas","link":"","ssh_url":"ssh://git@gitserver.reymota.es/creylopez/misfinanzas.git","clone_url":"https://gitserver.reymota.es/creylopez/misfinanzas.git","original_url":"https://gitserver-vm.reymota.es/creylopez/misfinanzas.git","website":"","stars_count":0,"forks_count":0,"watchers_count":1,"open_issues_count":0,"open_pr_counter":0,"release_counter":0,"default_branch":"main","archived":false,"created_at":"2026-01-27T07:11:03Z","updated_at":"2026-01-27T07:57:24Z","archived_at":"1970-01-01T00:00:00Z","permissions":{"admin":true,"push":true,"pull":true},"has_issues":true,"internal_tracker":{"enable_time_tracker":true,"allow_only_contributors_to_track_time":true,"enable_issue_dependencies":true},"has_wiki":true,"wiki_branch":"main","globally_editable_wiki":false,"has_pull_requests":true,"has_projects":true,"has_releases":true,"has_packages":true,"has_actions":true,"ignore_whitespace_conflicts":false,"allow_merge_commits":true,"allow_rebase":true,"allow_rebase_explicit":true,"allow_squash_merge":true,"allow_fast_forward_only_merge":true,"allow_rebase_update":true,"default_delete_branch_after_merge":false,"default_merge_style":"merge","default_allow_maintainer_edit":false,"default_update_style":"merge","avatar_url":"","internal":false,"mirror_interval":"","object_format_name":"sha1","mirror_updated":"0001-01-01T00:00:00Z","repo_transfer":null,"topics":[]},"pusher":{"id":1,"login":"creylopez","login_name":"","source_id":0,"full_name":"","email":"creylopez@noreply.localhost","avatar_url":"https://gitserver.reymota.es/avatars/a42d50374d86f5690869659b19ecdd4b","html_url":"https://gitserver.reymota.es/creylopez","language":"","is_admin":false,"last_login":"0001-01-01T00:00:00Z","created":"2026-01-27T07:08:24Z","restricted":false,"active":false,"prohibit_login":false,"location":"","pronouns":"","website":"","description":"","visibility":"public","followers_count":0,"following_count":0,"starred_repos_count":0,"username":"creylopez"},"sender":{"id":1,"login":"creylopez","login_name":"","source_id":0,"full_name":"","email":"creylopez@noreply.localhost","avatar_url":"https://gitserver.reymota.es/avatars/a42d50374d86f5690869659b19ecdd4b","html_url":"https://gitserver.reymota.es/creylopez","language":"","is_admin":false,"last_login":"0001-01-01T00:00:00Z","created":"2026-01-27T07:08:24Z","restricted":false,"active":false,"prohibit_login":false,"location":"","pronouns":"","website":"","description":"","visibility":"public","followers_count":0,"following_count":0,"starred_repos_count":0,"username":"creylopez"}}	push	3	2	0	1769536159	0	1769535922	1769536159	f
4	Añado secreto especifico para la password de Postgres	2	1	demo.yaml	4	1	0	refs/heads/cloudnative	41716fc7f55ffb2b1713753728413b2492b30ef3	f	f	0	push	{"ref":"refs/heads/cloudnative","before":"5545a920b482f93cdc8db4c09d97dc9118ff5bcf","after":"41716fc7f55ffb2b1713753728413b2492b30ef3","compare_url":"https://gitserver.reymota.es/creylopez/misfinanzas/compare/5545a920b482f93cdc8db4c09d97dc9118ff5bcf...41716fc7f55ffb2b1713753728413b2492b30ef3","commits":[{"id":"41716fc7f55ffb2b1713753728413b2492b30ef3","message":"Añado secreto especifico para la password de Postgres\\n","url":"https://gitserver.reymota.es/creylopez/misfinanzas/commit/41716fc7f55ffb2b1713753728413b2492b30ef3","author":{"name":"creylopez","email":"creylopez@yahoo.es","username":"creylopez"},"committer":{"name":"creylopez","email":"creylopez@yahoo.es","username":"creylopez"},"verification":null,"timestamp":"2026-01-27T17:49:18Z","added":[],"removed":[],"modified":["K8S/Makefile"]}],"total_commits":0,"head_commit":{"id":"41716fc7f55ffb2b1713753728413b2492b30ef3","message":"Añado secreto especifico para la password de Postgres\\n","url":"https://gitserver.reymota.es/creylopez/misfinanzas/commit/41716fc7f55ffb2b1713753728413b2492b30ef3","author":{"name":"creylopez","email":"creylopez@yahoo.es","username":"creylopez"},"committer":{"name":"creylopez","email":"creylopez@yahoo.es","username":"creylopez"},"verification":null,"timestamp":"2026-01-27T17:49:18Z","added":[],"removed":[],"modified":["K8S/Makefile"]},"repository":{"id":2,"owner":{"id":1,"login":"creylopez","login_name":"","source_id":0,"full_name":"","email":"creylopez@yahoo.es","avatar_url":"https://gitserver.reymota.es/avatars/a42d50374d86f5690869659b19ecdd4b","html_url":"https://gitserver.reymota.es/creylopez","language":"","is_admin":false,"last_login":"0001-01-01T00:00:00Z","created":"2026-01-27T07:08:24Z","restricted":false,"active":false,"prohibit_login":false,"location":"","pronouns":"","website":"","description":"","visibility":"public","followers_count":0,"following_count":0,"starred_repos_count":0,"username":"creylopez"},"name":"misfinanzas","full_name":"creylopez/misfinanzas","description":"","empty":false,"private":false,"fork":false,"template":false,"parent":null,"mirror":false,"size":13830,"language":"","languages_url":"https://gitserver.reymota.es/api/v1/repos/creylopez/misfinanzas/languages","html_url":"https://gitserver.reymota.es/creylopez/misfinanzas","url":"https://gitserver.reymota.es/api/v1/repos/creylopez/misfinanzas","link":"","ssh_url":"ssh://git@gitserver.reymota.es/creylopez/misfinanzas.git","clone_url":"https://gitserver.reymota.es/creylopez/misfinanzas.git","original_url":"https://gitserver-vm.reymota.es/creylopez/misfinanzas.git","website":"","stars_count":0,"forks_count":0,"watchers_count":1,"open_issues_count":0,"open_pr_counter":0,"release_counter":0,"default_branch":"main","archived":false,"created_at":"2026-01-27T07:11:03Z","updated_at":"2026-01-27T17:45:22Z","archived_at":"1970-01-01T00:00:00Z","permissions":{"admin":true,"push":true,"pull":true},"has_issues":true,"internal_tracker":{"enable_time_tracker":true,"allow_only_contributors_to_track_time":true,"enable_issue_dependencies":true},"has_wiki":true,"wiki_branch":"main","globally_editable_wiki":false,"has_pull_requests":true,"has_projects":true,"has_releases":true,"has_packages":true,"has_actions":true,"ignore_whitespace_conflicts":false,"allow_merge_commits":true,"allow_rebase":true,"allow_rebase_explicit":true,"allow_squash_merge":true,"allow_fast_forward_only_merge":true,"allow_rebase_update":true,"default_delete_branch_after_merge":false,"default_merge_style":"merge","default_allow_maintainer_edit":false,"default_update_style":"merge","avatar_url":"","internal":false,"mirror_interval":"","object_format_name":"sha1","mirror_updated":"0001-01-01T00:00:00Z","repo_transfer":null,"topics":[]},"pusher":{"id":1,"login":"creylopez","login_name":"","source_id":0,"full_name":"","email":"creylopez@noreply.localhost","avatar_url":"https://gitserver.reymota.es/avatars/a42d50374d86f5690869659b19ecdd4b","html_url":"https://gitserver.reymota.es/creylopez","language":"","is_admin":false,"last_login":"0001-01-01T00:00:00Z","created":"2026-01-27T07:08:24Z","restricted":false,"active":false,"prohibit_login":false,"location":"","pronouns":"","website":"","description":"","visibility":"public","followers_count":0,"following_count":0,"starred_repos_count":0,"username":"creylopez"},"sender":{"id":1,"login":"creylopez","login_name":"","source_id":0,"full_name":"","email":"creylopez@noreply.localhost","avatar_url":"https://gitserver.reymota.es/avatars/a42d50374d86f5690869659b19ecdd4b","html_url":"https://gitserver.reymota.es/creylopez","language":"","is_admin":false,"last_login":"0001-01-01T00:00:00Z","created":"2026-01-27T07:08:24Z","restricted":false,"active":false,"prohibit_login":false,"location":"","pronouns":"","website":"","description":"","visibility":"public","followers_count":0,"following_count":0,"starred_repos_count":0,"username":"creylopez"}}	push	3	2	0	1769536292	0	1769536159	1769536292	f
5	Coloco bien envFrom	2	1	demo.yaml	5	1	0	refs/heads/cloudnative	ac44899a4c719bbde581a74f20422447a836821a	f	f	0	push	{"ref":"refs/heads/cloudnative","before":"41716fc7f55ffb2b1713753728413b2492b30ef3","after":"ac44899a4c719bbde581a74f20422447a836821a","compare_url":"https://gitserver.reymota.es/creylopez/misfinanzas/compare/41716fc7f55ffb2b1713753728413b2492b30ef3...ac44899a4c719bbde581a74f20422447a836821a","commits":[{"id":"ac44899a4c719bbde581a74f20422447a836821a","message":"Coloco bien envFrom\\n","url":"https://gitserver.reymota.es/creylopez/misfinanzas/commit/ac44899a4c719bbde581a74f20422447a836821a","author":{"name":"creylopez","email":"creylopez@yahoo.es","username":"creylopez"},"committer":{"name":"creylopez","email":"creylopez@yahoo.es","username":"creylopez"},"verification":null,"timestamp":"2026-01-27T17:51:31Z","added":[],"removed":[],"modified":["K8S/finanzas-deployment.yaml"]}],"total_commits":0,"head_commit":{"id":"ac44899a4c719bbde581a74f20422447a836821a","message":"Coloco bien envFrom\\n","url":"https://gitserver.reymota.es/creylopez/misfinanzas/commit/ac44899a4c719bbde581a74f20422447a836821a","author":{"name":"creylopez","email":"creylopez@yahoo.es","username":"creylopez"},"committer":{"name":"creylopez","email":"creylopez@yahoo.es","username":"creylopez"},"verification":null,"timestamp":"2026-01-27T17:51:31Z","added":[],"removed":[],"modified":["K8S/finanzas-deployment.yaml"]},"repository":{"id":2,"owner":{"id":1,"login":"creylopez","login_name":"","source_id":0,"full_name":"","email":"creylopez@yahoo.es","avatar_url":"https://gitserver.reymota.es/avatars/a42d50374d86f5690869659b19ecdd4b","html_url":"https://gitserver.reymota.es/creylopez","language":"","is_admin":false,"last_login":"0001-01-01T00:00:00Z","created":"2026-01-27T07:08:24Z","restricted":false,"active":false,"prohibit_login":false,"location":"","pronouns":"","website":"","description":"","visibility":"public","followers_count":0,"following_count":0,"starred_repos_count":0,"username":"creylopez"},"name":"misfinanzas","full_name":"creylopez/misfinanzas","description":"","empty":false,"private":false,"fork":false,"template":false,"parent":null,"mirror":false,"size":13832,"language":"","languages_url":"https://gitserver.reymota.es/api/v1/repos/creylopez/misfinanzas/languages","html_url":"https://gitserver.reymota.es/creylopez/misfinanzas","url":"https://gitserver.reymota.es/api/v1/repos/creylopez/misfinanzas","link":"","ssh_url":"ssh://git@gitserver.reymota.es/creylopez/misfinanzas.git","clone_url":"https://gitserver.reymota.es/creylopez/misfinanzas.git","original_url":"https://gitserver-vm.reymota.es/creylopez/misfinanzas.git","website":"","stars_count":0,"forks_count":0,"watchers_count":1,"open_issues_count":0,"open_pr_counter":0,"release_counter":0,"default_branch":"main","archived":false,"created_at":"2026-01-27T07:11:03Z","updated_at":"2026-01-27T17:49:19Z","archived_at":"1970-01-01T00:00:00Z","permissions":{"admin":true,"push":true,"pull":true},"has_issues":true,"internal_tracker":{"enable_time_tracker":true,"allow_only_contributors_to_track_time":true,"enable_issue_dependencies":true},"has_wiki":true,"wiki_branch":"main","globally_editable_wiki":false,"has_pull_requests":true,"has_projects":true,"has_releases":true,"has_packages":true,"has_actions":true,"ignore_whitespace_conflicts":false,"allow_merge_commits":true,"allow_rebase":true,"allow_rebase_explicit":true,"allow_squash_merge":true,"allow_fast_forward_only_merge":true,"allow_rebase_update":true,"default_delete_branch_after_merge":false,"default_merge_style":"merge","default_allow_maintainer_edit":false,"default_update_style":"merge","avatar_url":"","internal":false,"mirror_interval":"","object_format_name":"sha1","mirror_updated":"0001-01-01T00:00:00Z","repo_transfer":null,"topics":[]},"pusher":{"id":1,"login":"creylopez","login_name":"","source_id":0,"full_name":"","email":"creylopez@noreply.localhost","avatar_url":"https://gitserver.reymota.es/avatars/a42d50374d86f5690869659b19ecdd4b","html_url":"https://gitserver.reymota.es/creylopez","language":"","is_admin":false,"last_login":"0001-01-01T00:00:00Z","created":"2026-01-27T07:08:24Z","restricted":false,"active":false,"prohibit_login":false,"location":"","pronouns":"","website":"","description":"","visibility":"public","followers_count":0,"following_count":0,"starred_repos_count":0,"username":"creylopez"},"sender":{"id":1,"login":"creylopez","login_name":"","source_id":0,"full_name":"","email":"creylopez@noreply.localhost","avatar_url":"https://gitserver.reymota.es/avatars/a42d50374d86f5690869659b19ecdd4b","html_url":"https://gitserver.reymota.es/creylopez","language":"","is_admin":false,"last_login":"0001-01-01T00:00:00Z","created":"2026-01-27T07:08:24Z","restricted":false,"active":false,"prohibit_login":false,"location":"","pronouns":"","website":"","description":"","visibility":"public","followers_count":0,"following_count":0,"starred_repos_count":0,"username":"creylopez"}}	push	3	2	0	1769536483	0	1769536292	1769536483	f
8	Añado código de app repostajes	2	1	demo.yaml	8	1	0	refs/heads/repostajes	1f85b829ef201b33b4af1c0827ab40e7be07bb65	f	f	0	push	{"ref":"refs/heads/repostajes","before":"0000000000000000000000000000000000000000","after":"1f85b829ef201b33b4af1c0827ab40e7be07bb65","compare_url":"https://gitserver.reymota.es/creylopez/misfinanzas/compare/ded3fb66e20704b40af854e904242ea5958054e0...1f85b829ef201b33b4af1c0827ab40e7be07bb65","commits":[{"id":"1f85b829ef201b33b4af1c0827ab40e7be07bb65","message":"Añado código de app repostajes\\n","url":"https://gitserver.reymota.es/creylopez/misfinanzas/commit/1f85b829ef201b33b4af1c0827ab40e7be07bb65","author":{"name":"Celestino Rey","email":"creylopez@yahoo.es","username":"creylopez"},"committer":{"name":"Celestino Rey","email":"creylopez@yahoo.es","username":"creylopez"},"verification":null,"timestamp":"2026-01-27T19:13:11Z","added":["src/repostajes/.gitignore","src/repostajes/__init__.py","src/repostajes/admin.py","src/repostajes/apps.py","src/repostajes/forms.py","src/repostajes/management/__init__.py","src/repostajes/management/commands/__init__.py","src/repostajes/management/commands/importar_repostajes.py","src/repostajes/management/commands/importar_vehiculos.py","src/repostajes/models.py","src/repostajes/serializers.py","src/repostajes/static/css/portal.css","src/repostajes/static/images/app-logo.svg","src/repostajes/static/images/background/background-1.jpg","src/repostajes/static/images/background/background-2.jpg","src/repostajes/static/images/background/background-3.jpg","src/repostajes/static/images/background/background-palmeras.jpg","src/repostajes/static/images/doc-thumb-1.jpg","src/repostajes/static/images/doc-thumb-2.jpg","src/repostajes/static/images/favicon.ico","src/repostajes/static/images/favicon.png","src/repostajes/static/images/portal-logo.svg","src/repostajes/static/images/profiles/profile-1.png","src/repostajes/static/images/profiles/profile-2.png","src/repostajes/static/images/profiles/profile-3.png","src/repostajes/static/images/profiles/profile-4.png","src/repostajes/static/images/profiles/profile-5.png","src/repostajes/static/images/profiles/profile-6.png","src/repostajes/static/images/reymota-logo.svg","src/repostajes/static/images/user.png","src/repostajes/static/images/users/user-1.jpg","src/repostajes/static/images/users/user-2.jpg","src/repostajes/static/images/users/user-3.jpg","src/repostajes/static/images/users/user-4.jpg","src/repostajes/static/images/users/user-5.jpg","src/repostajes/static/images/users/user-6.jpg","src/repostajes/static/images/users/user-7.jpg","src/repostajes/static/images/users/user-8.jpg","src/repostajes/static/images/users/user-9.jpg","src/repostajes/static/js/app.js","src/repostajes/static/js/charts-demo.js","src/repostajes/static/js/index-charts.js","src/repostajes/static/plugins/bootstrap/css/bootstrap-grid.css","src/repostajes/static/plugins/bootstrap/css/bootstrap-grid.css.map","src/repostajes/static/plugins/bootstrap/css/bootstrap-grid.min.css","src/repostajes/static/plugins/bootstrap/css/bootstrap-grid.min.css.map","src/repostajes/static/plugins/bootstrap/css/bootstrap-grid.rtl.css","src/repostajes/static/plugins/bootstrap/css/bootstrap-grid.rtl.css.map","src/repostajes/static/plugins/bootstrap/css/bootstrap-grid.rtl.min.css","src/repostajes/static/plugins/bootstrap/css/bootstrap-grid.rtl.min.css.map","src/repostajes/static/plugins/bootstrap/css/bootstrap-reboot.css","src/repostajes/static/plugins/bootstrap/css/bootstrap-reboot.css.map","src/repostajes/static/plugins/bootstrap/css/bootstrap-reboot.min.css","src/repostajes/static/plugins/bootstrap/css/bootstrap-reboot.min.css.map","src/repostajes/static/plugins/bootstrap/css/bootstrap-reboot.rtl.css","src/repostajes/static/plugins/bootstrap/css/bootstrap-reboot.rtl.css.map","src/repostajes/static/plugins/bootstrap/css/bootstrap-reboot.rtl.min.css","src/repostajes/static/plugins/bootstrap/css/bootstrap-reboot.rtl.min.css.map","src/repostajes/static/plugins/bootstrap/css/bootstrap-utilities.css","src/repostajes/static/plugins/bootstrap/css/bootstrap-utilities.css.map","src/repostajes/static/plugins/bootstrap/css/bootstrap-utilities.min.css","src/repostajes/static/plugins/bootstrap/css/bootstrap-utilities.min.css.map","src/repostajes/static/plugins/bootstrap/css/bootstrap-utilities.rtl.css","src/repostajes/static/plugins/bootstrap/css/bootstrap-utilities.rtl.css.map","src/repostajes/static/plugins/bootstrap/css/bootstrap-utilities.rtl.min.css","src/repostajes/static/plugins/bootstrap/css/bootstrap-utilities.rtl.min.css.map","src/repostajes/static/plugins/bootstrap/css/bootstrap.css","src/repostajes/static/plugins/bootstrap/css/bootstrap.css.map","src/repostajes/static/plugins/bootstrap/css/bootstrap.min.css","src/repostajes/static/plugins/bootstrap/css/bootstrap.min.css.map","src/repostajes/static/plugins/bootstrap/css/bootstrap.rtl.css","src/repostajes/static/plugins/bootstrap/css/bootstrap.rtl.css.map","src/repostajes/static/plugins/bootstrap/css/bootstrap.rtl.min.css","src/repostajes/static/plugins/bootstrap/css/bootstrap.rtl.min.css.map","src/repostajes/static/plugins/bootstrap/js/bootstrap.bundle.js","src/repostajes/static/plugins/bootstrap/js/bootstrap.bundle.js.map","src/repostajes/static/plugins/bootstrap/js/bootstrap.bundle.min.js","src/repostajes/static/plugins/bootstrap/js/bootstrap.bundle.min.js.map","src/repostajes/static/plugins/bootstrap/js/bootstrap.esm.js","src/repostajes/static/plugins/bootstrap/js/bootstrap.esm.js.map","src/repostajes/static/plugins/bootstrap/js/bootstrap.esm.min.js","src/repostajes/static/plugins/bootstrap/js/bootstrap.esm.min.js.map","src/repostajes/static/plugins/bootstrap/js/bootstrap.js","src/repostajes/static/plugins/bootstrap/js/bootstrap.js.map","src/repostajes/static/plugins/bootstrap/js/bootstrap.min.js","src/repostajes/static/plugins/bootstrap/js/bootstrap.min.js.map","src/repostajes/static/plugins/chart.js/chart.min.js","src/repostajes/static/plugins/fontawesome/LICENSE.txt","src/repostajes/static/plugins/fontawesome/css/all.css","src/repostajes/static/plugins/fontawesome/css/all.min.css","src/repostajes/static/plugins/fontawesome/css/brands.css","src/repostajes/static/plugins/fontawesome/css/brands.min.css","src/repostajes/static/plugins/fontawesome/css/fontawesome.css","src/repostajes/static/plugins/fontawesome/css/fontawesome.min.css","src/repostajes/static/plugins/fontawesome/css/regular.css","src/repostajes/static/plugins/fontawesome/css/regular.min.css","src/repostajes/static/plugins/fontawesome/css/solid.css","src/repostajes/static/plugins/fontawesome/css/solid.min.css","src/repostajes/static/plugins/fontawesome/css/svg-with-js.css","src/repostajes/static/plugins/fontawesome/css/svg-with-js.min.css","src/repostajes/static/plugins/fontawesome/css/v4-font-face.css","src/repostajes/static/plugins/fontawesome/css/v4-font-face.min.css","src/repostajes/static/plugins/fontawesome/css/v4-shims.css","src/repostajes/static/plugins/fontawesome/css/v4-shims.min.css","src/repostajes/static/plugins/fontawesome/css/v5-font-face.css","src/repostajes/static/plugins/fontawesome/css/v5-font-face.min.css","src/repostajes/static/plugins/fontawesome/js/all.js","src/repostajes/static/plugins/fontawesome/js/all.min.js","src/repostajes/static/plugins/fontawesome/js/brands.js","src/repostajes/static/plugins/fontawesome/js/brands.min.js","src/repostajes/static/plugins/fontawesome/js/conflict-detection.js","src/repostajes/static/plugins/fontawesome/js/conflict-detection.min.js","src/repostajes/static/plugins/fontawesome/js/fontawesome.js","src/repostajes/static/plugins/fontawesome/js/fontawesome.min.js","src/repostajes/static/plugins/fontawesome/js/regular.js","src/repostajes/static/plugins/fontawesome/js/regular.min.js","src/repostajes/static/plugins/fontawesome/js/solid.js","src/repostajes/static/plugins/fontawesome/js/solid.min.js","src/repostajes/static/plugins/fontawesome/js/v4-shims.js","src/repostajes/static/plugins/fontawesome/js/v4-shims.min.js","src/repostajes/static/plugins/fontawesome/less/_animated.less","src/repostajes/static/plugins/fontawesome/less/_bordered-pulled.less","src/repostajes/static/plugins/fontawesome/less/_core.less","src/repostajes/static/plugins/fontawesome/less/_fixed-width.less","src/repostajes/static/plugins/fontawesome/less/_icons.less","src/repostajes/static/plugins/fontawesome/less/_list.less","src/repostajes/static/plugins/fontawesome/less/_mixins.less","src/repostajes/static/plugins/fontawesome/less/_rotated-flipped.less","src/repostajes/static/plugins/fontawesome/less/_screen-reader.less","src/repostajes/static/plugins/fontawesome/less/_shims.less","src/repostajes/static/plugins/fontawesome/less/_sizing.less","src/repostajes/static/plugins/fontawesome/less/_stacked.less","src/repostajes/static/plugins/fontawesome/less/_variables.less","src/repostajes/static/plugins/fontawesome/less/brands.less","src/repostajes/static/plugins/fontawesome/less/fontawesome.less","src/repostajes/static/plugins/fontawesome/less/regular.less","src/repostajes/static/plugins/fontawesome/less/solid.less","src/repostajes/static/plugins/fontawesome/less/v4-shims.less","src/repostajes/static/plugins/fontawesome/metadata/categories.yml","src/repostajes/static/plugins/fontawesome/metadata/icon-families.json","src/repostajes/static/plugins/fontawesome/metadata/icon-families.yml","src/repostajes/static/plugins/fontawesome/metadata/icons.json","src/repostajes/static/plugins/fontawesome/metadata/icons.yml","src/repostajes/static/plugins/fontawesome/metadata/shims.json","src/repostajes/static/plugins/fontawesome/metadata/shims.yml","src/repostajes/static/plugins/fontawesome/metadata/sponsors.yml","src/repostajes/static/plugins/fontawesome/scss/_animated.scss","src/repostajes/static/plugins/fontawesome/scss/_bordered-pulled.scss","src/repostajes/static/plugins/fontawesome/scss/_core.scss","src/repostajes/static/plugins/fontawesome/scss/_fixed-width.scss","src/repostajes/static/plugins/fontawesome/scss/_functions.scss","src/repostajes/static/plugins/fontawesome/scss/_icons.scss","src/repostajes/static/plugins/fontawesome/scss/_list.scss","src/repostajes/static/plugins/fontawesome/scss/_mixins.scss","src/repostajes/static/plugins/fontawesome/scss/_rotated-flipped.scss","src/repostajes/static/plugins/fontawesome/scss/_screen-reader.scss","src/repostajes/static/plugins/fontawesome/scss/_shims.scss","src/repostajes/static/plugins/fontawesome/scss/_sizing.scss","src/repostajes/static/plugins/fontawesome/scss/_stacked.scss","src/repostajes/static/plugins/fontawesome/scss/_variables.scss","src/repostajes/static/plugins/fontawesome/scss/brands.scss","src/repostajes/static/plugins/fontawesome/scss/fontawesome.scss","src/repostajes/static/plugins/fontawesome/scss/regular.scss","src/repostajes/static/plugins/fontawesome/scss/solid.scss","src/repostajes/static/plugins/fontawesome/scss/v4-shims.scss","src/repostajes/static/plugins/fontawesome/sprites/brands.svg","src/repostajes/static/plugins/fontawesome/sprites/regular.svg","src/repostajes/static/plugins/fontawesome/sprites/solid.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/42-group.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/500px.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/accessible-icon.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/accusoft.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/adn.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/adversal.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/affiliatetheme.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/airbnb.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/algolia.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/alipay.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/amazon-pay.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/amazon.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/amilia.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/android.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/angellist.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/angrycreative.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/angular.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/app-store-ios.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/app-store.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/apper.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/apple-pay.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/apple.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/artstation.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/asymmetrik.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/atlassian.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/audible.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/autoprefixer.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/avianex.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/aviato.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/aws.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/bandcamp.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/battle-net.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/behance.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/bilibili.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/bimobject.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/bitbucket.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/bitcoin.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/bity.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/black-tie.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/blackberry.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/blogger-b.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/blogger.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/bluetooth-b.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/bluetooth.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/bootstrap.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/bots.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/btc.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/buffer.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/buromobelexperte.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/buy-n-large.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/buysellads.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/canadian-maple-leaf.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cc-amazon-pay.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cc-amex.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cc-apple-pay.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cc-diners-club.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cc-discover.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cc-jcb.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cc-mastercard.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cc-paypal.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cc-stripe.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cc-visa.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/centercode.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/centos.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/chrome.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/chromecast.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cloudflare.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cloudscale.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cloudsmith.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cloudversify.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cmplid.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/codepen.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/codiepie.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/confluence.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/connectdevelop.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/contao.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cotton-bureau.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cpanel.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/creative-commons-by.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/creative-commons-nc-eu.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/creative-commons-nc-jp.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/creative-commons-nc.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/creative-commons-nd.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/creative-commons-pd-alt.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/creative-commons-pd.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/creative-commons-remix.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/creative-commons-sa.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/creative-commons-sampling-plus.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/creative-commons-sampling.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/creative-commons-share.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/creative-commons-zero.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/creative-commons.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/critical-role.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/css3-alt.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/css3.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cuttlefish.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/d-and-d-beyond.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/d-and-d.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/dailymotion.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/dashcube.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/deezer.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/delicious.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/deploydog.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/deskpro.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/dev.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/deviantart.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/dhl.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/diaspora.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/digg.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/digital-ocean.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/discord.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/discourse.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/dochub.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/docker.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/draft2digital.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/dribbble.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/dropbox.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/drupal.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/dyalog.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/earlybirds.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/ebay.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/edge-legacy.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/edge.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/elementor.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/ello.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/ember.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/empire.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/envira.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/erlang.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/ethereum.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/etsy.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/evernote.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/expeditedssl.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/facebook-f.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/facebook-messenger.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/facebook.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/fantasy-flight-games.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/fedex.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/fedora.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/figma.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/firefox-browser.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/firefox.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/first-order-alt.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/first-order.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/firstdraft.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/flickr.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/flipboard.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/fly.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/font-awesome.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/fonticons-fi.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/fonticons.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/fort-awesome-alt.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/fort-awesome.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/forumbee.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/foursquare.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/free-code-camp.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/freebsd.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/fulcrum.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/galactic-republic.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/galactic-senate.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/get-pocket.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/gg-circle.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/gg.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/git-alt.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/git.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/github-alt.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/github.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/gitkraken.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/gitlab.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/gitter.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/glide-g.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/glide.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/gofore.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/golang.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/goodreads-g.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/goodreads.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/google-drive.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/google-pay.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/google-play.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/google-plus-g.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/google-plus.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/google-wallet.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/google.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/gratipay.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/grav.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/gripfire.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/grunt.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/guilded.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/gulp.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/hacker-news.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/hackerrank.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/hashnode.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/hips.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/hire-a-helper.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/hive.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/hooli.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/hornbill.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/hotjar.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/houzz.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/html5.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/hubspot.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/ideal.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/imdb.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/instagram.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/instalod.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/intercom.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/internet-explorer.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/invision.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/ioxhost.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/itch-io.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/itunes-note.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/itunes.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/java.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/jedi-order.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/jenkins.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/jira.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/joget.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/joomla.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/js.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/jsfiddle.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/kaggle.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/keybase.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/keycdn.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/kickstarter-k.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/kickstarter.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/korvue.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/laravel.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/lastfm.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/leanpub.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/less.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/line.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/linkedin-in.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/linkedin.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/linode.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/linux.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/lyft.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/magento.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/mailchimp.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/mandalorian.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/markdown.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/mastodon.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/maxcdn.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/mdb.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/medapps.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/medium.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/medrt.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/meetup.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/megaport.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/mendeley.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/meta.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/microblog.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/microsoft.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/mix.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/mixcloud.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/mixer.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/mizuni.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/modx.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/monero.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/napster.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/neos.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/nfc-directional.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/nfc-symbol.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/nimblr.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/node-js.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/node.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/npm.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/ns8.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/nutritionix.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/octopus-deploy.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/odnoklassniki.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/odysee.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/old-republic.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/opencart.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/openid.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/opera.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/optin-monster.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/orcid.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/osi.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/padlet.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/page4.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/pagelines.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/palfed.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/patreon.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/paypal.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/perbyte.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/periscope.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/phabricator.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/phoenix-framework.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/phoenix-squadron.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/php.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/pied-piper-alt.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/pied-piper-hat.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/pied-piper-pp.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/pied-piper.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/pinterest-p.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/pinterest.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/pix.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/playstation.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/product-hunt.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/pushed.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/python.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/qq.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/quinscape.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/quora.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/r-project.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/raspberry-pi.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/ravelry.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/react.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/reacteurope.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/readme.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/rebel.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/red-river.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/reddit-alien.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/reddit.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/redhat.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/renren.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/replyd.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/researchgate.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/resolving.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/rev.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/rocketchat.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/rockrms.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/rust.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/safari.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/salesforce.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/sass.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/schlix.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/screenpal.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/scribd.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/searchengin.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/sellcast.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/sellsy.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/servicestack.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/shirtsinbulk.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/shopify.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/shopware.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/simplybuilt.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/sistrix.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/sith.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/sitrox.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/sketch.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/skyatlas.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/skype.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/slack.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/slideshare.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/snapchat.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/soundcloud.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/sourcetree.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/space-awesome.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/speakap.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/speaker-deck.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/spotify.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-behance.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-dribbble.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-facebook.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-font-awesome-stroke.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-font-awesome.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-git.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-github.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-gitlab.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-google-plus.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-hacker-news.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-instagram.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-js.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-lastfm.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-odnoklassniki.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-pied-piper.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-pinterest.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-reddit.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-snapchat.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-steam.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-tumblr.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-twitter.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-viadeo.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-vimeo.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-whatsapp.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-xing.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-youtube.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/squarespace.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/stack-exchange.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/stack-overflow.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/stackpath.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/staylinked.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/steam-symbol.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/steam.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/sticker-mule.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/strava.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/stripe-s.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/stripe.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/stubber.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/studiovinari.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/stumbleupon-circle.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/stumbleupon.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/superpowers.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/supple.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/suse.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/swift.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/symfony.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/teamspeak.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/telegram.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/tencent-weibo.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/the-red-yeti.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/themeco.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/themeisle.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/think-peaks.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/tiktok.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/trade-federation.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/trello.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/tumblr.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/twitch.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/twitter.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/typo3.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/uber.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/ubuntu.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/uikit.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/umbraco.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/uncharted.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/uniregistry.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/unity.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/unsplash.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/untappd.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/ups.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/usb.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/usps.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/ussunnah.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/vaadin.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/viacoin.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/viadeo.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/viber.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/vimeo-v.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/vimeo.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/vine.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/vk.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/vnv.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/vuejs.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/watchman-monitoring.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/waze.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/weebly.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/weibo.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/weixin.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/whatsapp.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/whmcs.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/wikipedia-w.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/windows.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/wirsindhandwerk.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/wix.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/wizards-of-the-coast.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/wodu.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/wolf-pack-battalion.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/wordpress-simple.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/wordpress.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/wpbeginner.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/wpexplorer.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/wpforms.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/wpressr.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/xbox.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/xing.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/y-combinator.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/yahoo.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/yammer.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/yandex-international.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/yandex.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/yarn.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/yelp.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/yoast.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/youtube.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/zhihu.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/address-book.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/address-card.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/bell-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/bell.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/bookmark.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/building.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/calendar-check.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/calendar-days.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/calendar-minus.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/calendar-plus.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/calendar-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/calendar.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/chart-bar.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/chess-bishop.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/chess-king.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/chess-knight.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/chess-pawn.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/chess-queen.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/chess-rook.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/circle-check.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/circle-dot.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/circle-down.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/circle-left.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/circle-pause.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/circle-play.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/circle-question.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/circle-right.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/circle-stop.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/circle-up.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/circle-user.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/circle-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/circle.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/clipboard.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/clock.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/clone.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/closed-captioning.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/comment-dots.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/comment.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/comments.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/compass.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/copy.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/copyright.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/credit-card.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/envelope-open.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/envelope.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/eye-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/eye.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-angry.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-dizzy.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-flushed.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-frown-open.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-frown.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-grimace.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-grin-beam-sweat.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-grin-beam.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-grin-hearts.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-grin-squint-tears.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-grin-squint.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-grin-stars.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-grin-tears.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-grin-tongue-squint.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-grin-tongue-wink.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-grin-tongue.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-grin-wide.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-grin-wink.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-grin.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-kiss-beam.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-kiss-wink-heart.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-kiss.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-laugh-beam.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-laugh-squint.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-laugh-wink.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-laugh.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-meh-blank.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-meh.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-rolling-eyes.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-sad-cry.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-sad-tear.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-smile-beam.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-smile-wink.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-smile.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-surprise.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-tired.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/file-audio.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/file-code.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/file-excel.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/file-image.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/file-lines.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/file-pdf.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/file-powerpoint.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/file-video.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/file-word.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/file-zipper.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/file.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/flag.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/floppy-disk.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/folder-closed.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/folder-open.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/folder.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/font-awesome.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/futbol.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/gem.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/hand-back-fist.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/hand-lizard.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/hand-peace.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/hand-point-down.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/hand-point-left.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/hand-point-right.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/hand-point-up.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/hand-pointer.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/hand-scissors.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/hand-spock.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/hand.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/handshake.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/hard-drive.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/heart.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/hospital.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/hourglass-half.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/hourglass.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/id-badge.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/id-card.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/image.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/images.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/keyboard.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/lemon.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/life-ring.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/lightbulb.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/map.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/message.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/money-bill-1.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/moon.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/newspaper.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/note-sticky.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/object-group.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/object-ungroup.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/paper-plane.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/paste.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/pen-to-square.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/rectangle-list.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/rectangle-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/registered.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/share-from-square.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/snowflake.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/square-caret-down.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/square-caret-left.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/square-caret-right.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/square-caret-up.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/square-check.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/square-full.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/square-minus.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/square-plus.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/square.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/star-half-stroke.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/star-half.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/star.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/sun.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/thumbs-down.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/thumbs-up.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/trash-can.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/user.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/window-maximize.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/window-minimize.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/window-restore.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/0.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/1.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/2.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/3.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/4.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/5.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/6.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/7.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/8.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/9.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/a.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/address-book.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/address-card.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/align-center.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/align-justify.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/align-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/align-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/anchor-circle-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/anchor-circle-exclamation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/anchor-circle-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/anchor-lock.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/anchor.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/angle-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/angle-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/angle-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/angle-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/angles-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/angles-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/angles-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/angles-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ankh.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/apple-whole.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/archway.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-down-1-9.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-down-9-1.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-down-a-z.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-down-long.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-down-short-wide.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-down-up-across-line.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-down-up-lock.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-down-wide-short.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-down-z-a.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-left-long.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-pointer.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-right-arrow-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-right-from-bracket.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-right-long.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-right-to-bracket.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-right-to-city.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-rotate-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-rotate-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-trend-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-trend-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-turn-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-turn-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-up-1-9.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-up-9-1.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-up-a-z.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-up-from-bracket.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-up-from-ground-water.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-up-from-water-pump.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-up-long.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-up-right-dots.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-up-right-from-square.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-up-short-wide.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-up-wide-short.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-up-z-a.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrows-down-to-line.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrows-down-to-people.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrows-left-right-to-line.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrows-left-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrows-rotate.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrows-spin.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrows-split-up-and-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrows-to-circle.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrows-to-dot.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrows-to-eye.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrows-turn-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrows-turn-to-dots.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrows-up-down-left-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrows-up-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrows-up-to-line.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/asterisk.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/at.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/atom.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/audio-description.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/austral-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/award.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/b.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/baby-carriage.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/baby.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/backward-fast.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/backward-step.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/backward.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bacon.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bacteria.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bacterium.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bag-shopping.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bahai.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/baht-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ban-smoking.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ban.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bandage.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bangladeshi-taka-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/barcode.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bars-progress.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bars-staggered.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bars.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/baseball-bat-ball.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/baseball.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/basket-shopping.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/basketball.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bath.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/battery-empty.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/battery-full.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/battery-half.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/battery-quarter.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/battery-three-quarters.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bed-pulse.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bed.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/beer-mug-empty.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bell-concierge.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bell-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bell.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bezier-curve.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bicycle.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/binoculars.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/biohazard.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bitcoin-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/blender-phone.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/blender.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/blog.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bold.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bolt-lightning.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bolt.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bomb.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bone.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bong.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/book-atlas.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/book-bible.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/book-bookmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/book-journal-whills.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/book-medical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/book-open-reader.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/book-open.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/book-quran.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/book-skull.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/book-tanakh.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/book.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bookmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/border-all.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/border-none.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/border-top-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bore-hole.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bottle-droplet.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bottle-water.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bowl-food.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bowl-rice.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bowling-ball.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/box-archive.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/box-open.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/box-tissue.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/box.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/boxes-packing.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/boxes-stacked.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/braille.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/brain.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/brazilian-real-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bread-slice.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bridge-circle-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bridge-circle-exclamation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bridge-circle-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bridge-lock.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bridge-water.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bridge.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/briefcase-medical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/briefcase.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/broom-ball.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/broom.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/brush.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bucket.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bug-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bug.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bugs.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/building-circle-arrow-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/building-circle-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/building-circle-exclamation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/building-circle-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/building-columns.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/building-flag.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/building-lock.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/building-ngo.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/building-shield.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/building-un.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/building-user.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/building-wheat.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/building.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bullhorn.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bullseye.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/burger.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/burst.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bus-simple.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/business-time.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/c.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cable-car.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cake-candles.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/calculator.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/calendar-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/calendar-day.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/calendar-days.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/calendar-minus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/calendar-plus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/calendar-week.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/calendar-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/calendar.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/camera-retro.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/camera-rotate.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/camera.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/campground.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/candy-cane.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cannabis.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/capsules.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/car-battery.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/car-burst.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/car-on.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/car-rear.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/car-side.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/car-tunnel.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/car.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/caravan.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/caret-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/caret-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/caret-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/caret-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/carrot.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cart-arrow-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cart-flatbed-suitcase.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cart-flatbed.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cart-plus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cart-shopping.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cash-register.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cat.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cedi-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cent-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/certificate.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chair.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chalkboard-user.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chalkboard.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/champagne-glasses.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/charging-station.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chart-area.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chart-bar.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chart-column.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chart-gantt.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chart-line.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chart-pie.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chart-simple.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/check-double.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/check-to-slot.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cheese.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chess-bishop.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chess-board.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chess-king.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chess-knight.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chess-pawn.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chess-queen.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chess-rook.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chess.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chevron-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chevron-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chevron-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chevron-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/child-combatant.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/child-dress.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/child-reaching.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/child.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/children.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/church.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-arrow-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-arrow-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-arrow-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-arrow-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-chevron-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-chevron-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-chevron-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-chevron-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-dollar-to-slot.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-dot.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-exclamation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-h.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-half-stroke.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-info.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-minus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-nodes.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-notch.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-pause.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-play.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-plus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-question.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-radiation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-stop.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-user.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/city.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/clapperboard.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/clipboard-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/clipboard-list.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/clipboard-question.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/clipboard-user.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/clipboard.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/clock-rotate-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/clock.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/clone.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/closed-captioning.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cloud-arrow-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cloud-arrow-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cloud-bolt.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cloud-meatball.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cloud-moon-rain.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cloud-moon.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cloud-rain.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cloud-showers-heavy.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cloud-showers-water.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cloud-sun-rain.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cloud-sun.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cloud.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/clover.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/code-branch.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/code-commit.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/code-compare.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/code-fork.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/code-merge.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/code-pull-request.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/code.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/coins.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/colon-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/comment-dollar.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/comment-dots.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/comment-medical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/comment-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/comment-sms.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/comment.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/comments-dollar.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/comments.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/compact-disc.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/compass-drafting.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/compass.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/compress.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/computer-mouse.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/computer.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cookie-bite.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cookie.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/copy.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/copyright.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/couch.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cow.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/credit-card.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/crop-simple.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/crop.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cross.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/crosshairs.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/crow.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/crown.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/crutch.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cruzeiro-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cube.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cubes-stacked.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cubes.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/d.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/database.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/delete-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/democrat.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/desktop.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dharmachakra.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/diagram-next.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/diagram-predecessor.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/diagram-project.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/diagram-successor.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/diamond-turn-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/diamond.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dice-d20.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dice-d6.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dice-five.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dice-four.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dice-one.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dice-six.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dice-three.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dice-two.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dice.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/disease.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/display.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/divide.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dna.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dog.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dollar-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dolly.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dong-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/door-closed.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/door-open.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dove.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/down-left-and-up-right-to-center.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/down-long.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/download.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dragon.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/draw-polygon.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/droplet-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/droplet.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/drum-steelpan.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/drum.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/drumstick-bite.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dumbbell.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dumpster-fire.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dumpster.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dungeon.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/e.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ear-deaf.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ear-listen.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/earth-africa.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/earth-americas.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/earth-asia.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/earth-europe.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/earth-oceania.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/egg.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/eject.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/elevator.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ellipsis-vertical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ellipsis.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/envelope-circle-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/envelope-open-text.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/envelope-open.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/envelope.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/envelopes-bulk.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/equals.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/eraser.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ethernet.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/euro-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/exclamation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/expand.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/explosion.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/eye-dropper.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/eye-low-vision.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/eye-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/eye.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/f.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-angry.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-dizzy.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-flushed.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-frown-open.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-frown.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-grimace.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-grin-beam-sweat.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-grin-beam.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-grin-hearts.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-grin-squint-tears.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-grin-squint.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-grin-stars.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-grin-tears.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-grin-tongue-squint.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-grin-tongue-wink.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-grin-tongue.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-grin-wide.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-grin-wink.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-grin.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-kiss-beam.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-kiss-wink-heart.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-kiss.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-laugh-beam.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-laugh-squint.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-laugh-wink.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-laugh.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-meh-blank.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-meh.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-rolling-eyes.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-sad-cry.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-sad-tear.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-smile-beam.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-smile-wink.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-smile.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-surprise.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-tired.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/fan.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/faucet-drip.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/faucet.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/fax.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/feather-pointed.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/feather.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ferry.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-arrow-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-arrow-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-audio.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-circle-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-circle-exclamation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-circle-minus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-circle-plus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-circle-question.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-circle-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-code.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-contract.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-csv.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-excel.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-export.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-image.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-import.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-invoice-dollar.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-invoice.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-lines.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-medical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-pdf.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-pen.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-powerpoint.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-prescription.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-shield.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-signature.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-video.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-waveform.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-word.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-zipper.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/fill-drip.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/fill.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/film.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/filter-circle-dollar.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/filter-circle-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/filter.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/fingerprint.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/fire-burner.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/fire-extinguisher.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/fire-flame-curved.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/fire-flame-simple.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/fire.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/fish-fins.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/fish.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/flag-checkered.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/flag-usa.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/flag.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/flask-vial.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/flask.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/floppy-disk.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/florin-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/folder-closed.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/folder-minus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/folder-open.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/folder-plus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/folder-tree.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/folder.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/font-awesome.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/font.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/football.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/forward-fast.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/forward-step.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/forward.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/franc-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/frog.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/futbol.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/g.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/gamepad.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/gas-pump.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/gauge-high.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/gauge-simple-high.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/gauge-simple.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/gauge.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/gavel.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/gear.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/gears.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/gem.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/genderless.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ghost.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/gift.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/gifts.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/glass-water-droplet.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/glass-water.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/glasses.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/globe.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/golf-ball-tee.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/gopuram.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/graduation-cap.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/greater-than-equal.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/greater-than.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/grip-lines-vertical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/grip-lines.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/grip-vertical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/grip.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/group-arrows-rotate.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/guarani-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/guitar.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/gun.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/h.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hammer.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hamsa.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-back-fist.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-dots.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-fist.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-holding-dollar.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-holding-droplet.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-holding-hand.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-holding-heart.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-holding-medical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-holding.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-lizard.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-middle-finger.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-peace.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-point-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-point-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-point-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-point-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-pointer.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-scissors.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-sparkles.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-spock.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/handcuffs.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hands-asl-interpreting.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hands-bound.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hands-bubbles.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hands-clapping.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hands-holding-child.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hands-holding-circle.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hands-holding.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hands-praying.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hands.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/handshake-angle.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/handshake-simple-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/handshake-simple.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/handshake-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/handshake.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hanukiah.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hard-drive.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hashtag.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hat-cowboy-side.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hat-cowboy.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hat-wizard.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/head-side-cough-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/head-side-cough.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/head-side-mask.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/head-side-virus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/heading.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/headphones-simple.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/headphones.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/headset.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/heart-circle-bolt.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/heart-circle-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/heart-circle-exclamation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/heart-circle-minus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/heart-circle-plus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/heart-circle-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/heart-crack.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/heart-pulse.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/heart.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/helicopter-symbol.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/helicopter.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/helmet-safety.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/helmet-un.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/highlighter.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hill-avalanche.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hill-rockslide.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hippo.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hockey-puck.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/holly-berry.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/horse-head.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/horse.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hospital-user.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hospital.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hot-tub-person.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hotdog.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hotel.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hourglass-end.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hourglass-half.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hourglass-start.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hourglass.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-chimney-crack.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-chimney-medical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-chimney-user.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-chimney-window.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-chimney.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-circle-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-circle-exclamation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-circle-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-crack.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-fire.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-flag.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-flood-water-circle-arrow-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-flood-water.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-laptop.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-lock.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-medical-circle-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-medical-circle-exclamation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-medical-circle-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-medical-flag.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-medical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-signal.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-tsunami.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-user.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hryvnia-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hurricane.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/i-cursor.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/i.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ice-cream.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/icicles.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/icons.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/id-badge.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/id-card-clip.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/id-card.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/igloo.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/image-portrait.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/image.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/images.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/inbox.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/indent.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/indian-rupee-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/industry.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/infinity.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/info.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/italic.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/j.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/jar-wheat.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/jar.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/jedi.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/jet-fighter-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/jet-fighter.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/joint.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/jug-detergent.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/k.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/kaaba.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/key.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/keyboard.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/khanda.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/kip-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/kit-medical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/kitchen-set.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/kiwi-bird.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/l.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/land-mine-on.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/landmark-dome.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/landmark-flag.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/landmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/language.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/laptop-code.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/laptop-file.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/laptop-medical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/laptop.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/lari-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/layer-group.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/leaf.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/left-long.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/left-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/lemon.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/less-than-equal.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/less-than.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/life-ring.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/lightbulb.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/lines-leaning.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/link-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/link.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/lira-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/list-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/list-ol.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/list-ul.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/list.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/litecoin-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/location-arrow.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/location-crosshairs.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/location-dot.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/location-pin-lock.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/location-pin.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/lock-open.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/lock.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/locust.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/lungs-virus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/lungs.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/m.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/magnet.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/magnifying-glass-arrow-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/magnifying-glass-chart.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/magnifying-glass-dollar.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/magnifying-glass-location.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/magnifying-glass-minus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/magnifying-glass-plus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/magnifying-glass.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/manat-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/map-location-dot.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/map-location.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/map-pin.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/map.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/marker.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mars-and-venus-burst.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mars-and-venus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mars-double.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mars-stroke-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mars-stroke-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mars-stroke.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mars.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/martini-glass-citrus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/martini-glass-empty.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/martini-glass.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mask-face.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mask-ventilator.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mask.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/masks-theater.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mattress-pillow.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/maximize.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/medal.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/memory.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/menorah.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mercury.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/message.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/meteor.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/microchip.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/microphone-lines-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/microphone-lines.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/microphone-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/microphone.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/microscope.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mill-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/minimize.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/minus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mitten.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mobile-button.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mobile-retro.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mobile-screen-button.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mobile-screen.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mobile.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/money-bill-1-wave.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/money-bill-1.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/money-bill-transfer.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/money-bill-trend-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/money-bill-wave.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/money-bill-wheat.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/money-bill.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/money-bills.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/money-check-dollar.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/money-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/monument.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/moon.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mortar-pestle.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mosque.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mosquito-net.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mosquito.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/motorcycle.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mound.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mountain-city.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mountain-sun.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mountain.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mug-hot.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mug-saucer.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/music.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/n.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/naira-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/network-wired.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/neuter.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/newspaper.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/not-equal.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/notdef.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/note-sticky.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/notes-medical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/o.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/object-group.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/object-ungroup.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/oil-can.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/oil-well.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/om.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/otter.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/outdent.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/p.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/pager.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/paint-roller.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/paintbrush.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/palette.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/pallet.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/panorama.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/paper-plane.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/paperclip.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/parachute-box.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/paragraph.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/passport.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/paste.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/pause.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/paw.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/peace.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/pen-clip.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/pen-fancy.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/pen-nib.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/pen-ruler.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/pen-to-square.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/pen.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/pencil.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/people-arrows.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/people-carry-box.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/people-group.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/people-line.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/people-pulling.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/people-robbery.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/people-roof.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/pepper-hot.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/percent.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-arrow-down-to-line.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-arrow-up-from-line.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-biking.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-booth.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-breastfeeding.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-burst.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-cane.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-chalkboard.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-circle-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-circle-exclamation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-circle-minus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-circle-plus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-circle-question.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-circle-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-digging.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-dots-from-line.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-dress-burst.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-dress.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-drowning.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-falling-burst.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-falling.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-half-dress.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-harassing.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-hiking.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-military-pointing.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-military-rifle.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-military-to-person.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-praying.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-pregnant.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-rays.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-rifle.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-running.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-shelter.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-skating.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-skiing-nordic.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-skiing.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-snowboarding.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-swimming.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-through-window.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-walking-arrow-loop-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-walking-arrow-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-walking-dashed-line-arrow-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-walking-luggage.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-walking-with-cane.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-walking.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/peseta-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/peso-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/phone-flip.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/phone-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/phone-volume.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/phone.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/photo-film.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/piggy-bank.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/pills.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/pizza-slice.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/place-of-worship.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plane-arrival.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plane-circle-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plane-circle-exclamation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plane-circle-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plane-departure.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plane-lock.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plane-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plane-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plane.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plant-wilt.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plate-wheat.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/play.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plug-circle-bolt.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plug-circle-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plug-circle-exclamation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plug-circle-minus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plug-circle-plus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plug-circle-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plug.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plus-minus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/podcast.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/poo-storm.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/poo.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/poop.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/power-off.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/prescription-bottle-medical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/prescription-bottle.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/prescription.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/print.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/pump-medical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/pump-soap.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/puzzle-piece.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/q.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/qrcode.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/question.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/quote-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/quote-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/r.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/radiation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/radio.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/rainbow.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ranking-star.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/receipt.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/record-vinyl.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/rectangle-ad.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/rectangle-list.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/rectangle-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/recycle.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/registered.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/repeat.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/reply-all.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/reply.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/republican.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/restroom.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/retweet.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ribbon.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/right-from-bracket.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/right-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/right-long.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/right-to-bracket.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ring.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/road-barrier.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/road-bridge.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/road-circle-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/road-circle-exclamation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/road-circle-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/road-lock.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/road-spikes.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/road.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/robot.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/rocket.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/rotate-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/rotate-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/rotate.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/route.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/rss.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ruble-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/rug.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ruler-combined.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ruler-horizontal.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ruler-vertical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ruler.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/rupee-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/rupiah-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/s.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/sack-dollar.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/sack-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/sailboat.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/satellite-dish.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/satellite.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/scale-balanced.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/scale-unbalanced-flip.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/scale-unbalanced.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/school-circle-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/school-circle-exclamation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/school-circle-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/school-flag.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/school-lock.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/school.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/scissors.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/screwdriver-wrench.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/screwdriver.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/scroll-torah.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/scroll.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/sd-card.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/section.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/seedling.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/server.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/shapes.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/share-from-square.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/share-nodes.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/share.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/sheet-plastic.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/shekel-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/shield-cat.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/shield-dog.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/shield-halved.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/shield-heart.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/shield-virus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/shield.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ship.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/shirt.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/shoe-prints.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/shop-lock.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/shop-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/shop.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/shower.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/shrimp.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/shuffle.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/shuttle-space.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/sign-hanging.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/signal.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/signature.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/signs-post.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/sim-card.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/sink.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/sitemap.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/skull-crossbones.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/skull.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/sleigh.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/sliders.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/smog.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/smoking.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/snowflake.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/snowman.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/snowplow.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/soap.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/socks.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/solar-panel.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/sort-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/sort-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/sort.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/spa.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/spaghetti-monster-flying.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/spell-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/spider.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/spinner.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/splotch.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/spoon.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/spray-can-sparkles.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/spray-can.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-arrow-up-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-caret-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-caret-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-caret-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-caret-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-envelope.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-full.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-h.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-minus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-nfi.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-parking.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-pen.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-person-confined.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-phone-flip.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-phone.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-plus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-poll-horizontal.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-poll-vertical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-root-variable.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-rss.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-share-nodes.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-up-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-virus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/staff-snake.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/stairs.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/stamp.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/stapler.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/star-and-crescent.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/star-half-stroke.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/star-half.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/star-of-david.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/star-of-life.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/star.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/sterling-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/stethoscope.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/stop.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/stopwatch-20.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/stopwatch.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/store-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/store.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/street-view.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/strikethrough.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/stroopwafel.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/subscript.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/suitcase-medical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/suitcase-rolling.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/suitcase.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/sun-plant-wilt.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/sun.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/superscript.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/swatchbook.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/synagogue.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/syringe.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/t.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/table-cells-large.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/table-cells.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/table-columns.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/table-list.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/table-tennis-paddle-ball.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/table.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tablet-button.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tablet-screen-button.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tablet.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tablets.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tachograph-digital.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tag.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tags.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tape.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tarp-droplet.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tarp.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/taxi.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/teeth-open.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/teeth.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/temperature-arrow-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/temperature-arrow-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/temperature-empty.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/temperature-full.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/temperature-half.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/temperature-high.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/temperature-low.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/temperature-quarter.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/temperature-three-quarters.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tenge-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tent-arrow-down-to-line.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tent-arrow-left-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tent-arrow-turn-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tent-arrows-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tent.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tents.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/terminal.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/text-height.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/text-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/text-width.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/thermometer.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/thumbs-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/thumbs-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/thumbtack.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ticket-simple.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ticket.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/timeline.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/toggle-off.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/toggle-on.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/toilet-paper-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/toilet-paper.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/toilet-portable.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/toilet.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/toilets-portable.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/toolbox.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tooth.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/torii-gate.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tornado.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tower-broadcast.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tower-cell.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tower-observation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tractor.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/trademark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/traffic-light.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/trailer.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/train-subway.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/train-tram.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/train.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/transgender.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/trash-arrow-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/trash-can-arrow-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/trash-can.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/trash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tree-city.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tree.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/triangle-exclamation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/trophy.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/trowel-bricks.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/trowel.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/truck-arrow-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/truck-droplet.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/truck-fast.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/truck-field-un.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/truck-field.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/truck-front.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/truck-medical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/truck-monster.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/truck-moving.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/truck-pickup.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/truck-plane.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/truck-ramp-box.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/truck.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tty.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/turkish-lira-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/turn-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/turn-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tv.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/u.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/umbrella-beach.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/umbrella.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/underline.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/universal-access.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/unlock-keyhole.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/unlock.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/up-down-left-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/up-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/up-long.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/up-right-and-down-left-from-center.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/up-right-from-square.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/upload.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-astronaut.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-clock.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-doctor.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-gear.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-graduate.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-group.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-injured.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-large-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-large.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-lock.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-minus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-ninja.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-nurse.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-pen.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-plus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-secret.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-shield.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-tag.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-tie.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/users-between-lines.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/users-gear.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/users-line.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/users-rays.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/users-rectangle.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/users-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/users-viewfinder.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/users.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/utensils.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/v.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/van-shuttle.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/vault.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/vector-square.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/venus-double.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/venus-mars.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/venus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/vest-patches.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/vest.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/vial-circle-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/vial-virus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/vial.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/vials.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/video-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/video.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/vihara.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/virus-covid-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/virus-covid.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/virus-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/virus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/viruses.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/voicemail.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/volcano.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/volleyball.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/volume-high.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/volume-low.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/volume-off.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/volume-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/vr-cardboard.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/w.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/walkie-talkie.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/wallet.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/wand-magic-sparkles.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/wand-magic.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/wand-sparkles.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/warehouse.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/water-ladder.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/water.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/wave-square.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/weight-hanging.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/weight-scale.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/wheat-awn-circle-exclamation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/wheat-awn.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/wheelchair-move.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/wheelchair.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/whiskey-glass.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/wifi.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/wind.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/window-maximize.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/window-minimize.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/window-restore.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/wine-bottle.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/wine-glass-empty.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/wine-glass.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/won-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/worm.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/wrench.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/x-ray.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/x.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/xmarks-lines.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/y.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/yen-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/yin-yang.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/z.svg","src/repostajes/static/plugins/fontawesome/webfonts/fa-brands-400.ttf","src/repostajes/static/plugins/fontawesome/webfonts/fa-brands-400.woff2","src/repostajes/static/plugins/fontawesome/webfonts/fa-regular-400.ttf","src/repostajes/static/plugins/fontawesome/webfonts/fa-regular-400.woff2","src/repostajes/static/plugins/fontawesome/webfonts/fa-solid-900.ttf","src/repostajes/static/plugins/fontawesome/webfonts/fa-solid-900.woff2","src/repostajes/static/plugins/fontawesome/webfonts/fa-v4compatibility.ttf","src/repostajes/static/plugins/fontawesome/webfonts/fa-v4compatibility.woff2","src/repostajes/static/plugins/popper.min.js","src/repostajes/static/scss/app/_app.scss","src/repostajes/static/scss/app/_auth.scss","src/repostajes/static/scss/app/_base.scss","src/repostajes/static/scss/app/_header.scss","src/repostajes/static/scss/app/_mixins.scss","src/repostajes/static/scss/app/_sidepanel.scss","src/repostajes/static/scss/app/styles.scss","src/repostajes/static/scss/bootstrap/scss/_accordion.scss","src/repostajes/static/scss/bootstrap/scss/_alert.scss","src/repostajes/static/scss/bootstrap/scss/_badge.scss","src/repostajes/static/scss/bootstrap/scss/_breadcrumb.scss","src/repostajes/static/scss/bootstrap/scss/_button-group.scss","src/repostajes/static/scss/bootstrap/scss/_buttons.scss","src/repostajes/static/scss/bootstrap/scss/_card.scss","src/repostajes/static/scss/bootstrap/scss/_carousel.scss","src/repostajes/static/scss/bootstrap/scss/_close.scss","src/repostajes/static/scss/bootstrap/scss/_containers.scss","src/repostajes/static/scss/bootstrap/scss/_dropdown.scss","src/repostajes/static/scss/bootstrap/scss/_forms.scss","src/repostajes/static/scss/bootstrap/scss/_functions.scss","src/repostajes/static/scss/bootstrap/scss/_grid.scss","src/repostajes/static/scss/bootstrap/scss/_helpers.scss","src/repostajes/static/scss/bootstrap/scss/_images.scss","src/repostajes/static/scss/bootstrap/scss/_list-group.scss","src/repostajes/static/scss/bootstrap/scss/_maps.scss","src/repostajes/static/scss/bootstrap/scss/_mixins.scss","src/repostajes/static/scss/bootstrap/scss/_modal.scss","src/repostajes/static/scss/bootstrap/scss/_nav.scss","src/repostajes/static/scss/bootstrap/scss/_navbar.scss","src/repostajes/static/scss/bootstrap/scss/_offcanvas.scss","src/repostajes/static/scss/bootstrap/scss/_pagination.scss","src/repostajes/static/scss/bootstrap/scss/_placeholders.scss","src/repostajes/static/scss/bootstrap/scss/_popover.scss","src/repostajes/static/scss/bootstrap/scss/_progress.scss","src/repostajes/static/scss/bootstrap/scss/_reboot.scss","src/repostajes/static/scss/bootstrap/scss/_root.scss","src/repostajes/static/scss/bootstrap/scss/_spinners.scss","src/repostajes/static/scss/bootstrap/scss/_tables.scss","src/repostajes/static/scss/bootstrap/scss/_toasts.scss","src/repostajes/static/scss/bootstrap/scss/_tooltip.scss","src/repostajes/static/scss/bootstrap/scss/_transitions.scss","src/repostajes/static/scss/bootstrap/scss/_type.scss","src/repostajes/static/scss/bootstrap/scss/_utilities.scss","src/repostajes/static/scss/bootstrap/scss/_variables-dark.scss","src/repostajes/static/scss/bootstrap/scss/_variables.scss","src/repostajes/static/scss/bootstrap/scss/bootstrap-grid.scss","src/repostajes/static/scss/bootstrap/scss/bootstrap-reboot.scss","src/repostajes/static/scss/bootstrap/scss/bootstrap-utilities.scss","src/repostajes/static/scss/bootstrap/scss/bootstrap.scss","src/repostajes/static/scss/bootstrap/scss/forms/_floating-labels.scss","src/repostajes/static/scss/bootstrap/scss/forms/_form-check.scss","src/repostajes/static/scss/bootstrap/scss/forms/_form-control.scss","src/repostajes/static/scss/bootstrap/scss/forms/_form-range.scss","src/repostajes/static/scss/bootstrap/scss/forms/_form-select.scss","src/repostajes/static/scss/bootstrap/scss/forms/_form-text.scss","src/repostajes/static/scss/bootstrap/scss/forms/_input-group.scss","src/repostajes/static/scss/bootstrap/scss/forms/_labels.scss","src/repostajes/static/scss/bootstrap/scss/forms/_validation.scss","src/repostajes/static/scss/bootstrap/scss/helpers/_clearfix.scss","src/repostajes/static/scss/bootstrap/scss/helpers/_color-bg.scss","src/repostajes/static/scss/bootstrap/scss/helpers/_colored-links.scss","src/repostajes/static/scss/bootstrap/scss/helpers/_focus-ring.scss","src/repostajes/static/scss/bootstrap/scss/helpers/_icon-link.scss","src/repostajes/static/scss/bootstrap/scss/helpers/_position.scss","src/repostajes/static/scss/bootstrap/scss/helpers/_ratio.scss","src/repostajes/static/scss/bootstrap/scss/helpers/_stacks.scss","src/repostajes/static/scss/bootstrap/scss/helpers/_stretched-link.scss","src/repostajes/static/scss/bootstrap/scss/helpers/_text-truncation.scss","src/repostajes/static/scss/bootstrap/scss/helpers/_visually-hidden.scss","src/repostajes/static/scss/bootstrap/scss/helpers/_vr.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_alert.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_backdrop.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_banner.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_border-radius.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_box-shadow.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_breakpoints.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_buttons.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_caret.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_clearfix.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_color-mode.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_color-scheme.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_container.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_deprecate.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_forms.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_gradients.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_grid.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_image.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_list-group.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_lists.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_pagination.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_reset-text.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_resize.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_table-variants.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_text-truncate.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_transition.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_utilities.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_visually-hidden.scss","src/repostajes/static/scss/bootstrap/scss/tests/jasmine.js","src/repostajes/static/scss/bootstrap/scss/tests/mixins/_color-modes.test.scss","src/repostajes/static/scss/bootstrap/scss/tests/mixins/_media-query-color-mode-full.test.scss","src/repostajes/static/scss/bootstrap/scss/tests/mixins/_utilities.test.scss","src/repostajes/static/scss/bootstrap/scss/tests/sass-true/register.js","src/repostajes/static/scss/bootstrap/scss/tests/sass-true/runner.js","src/repostajes/static/scss/bootstrap/scss/tests/utilities/_api.test.scss","src/repostajes/static/scss/bootstrap/scss/utilities/_api.scss","src/repostajes/static/scss/bootstrap/scss/vendor/_rfs.scss","src/repostajes/static/scss/portal.scss","src/repostajes/templatetags/mi_filtro.py","src/repostajes/tests.py","src/repostajes/urls.py","src/repostajes/views.py","src/templates/repostajes/_menu-repostajes.html","src/templates/repostajes/detalle_repostaje.html","src/templates/repostajes/detalle_vehiculo.html","src/templates/repostajes/form_repostaje.html","src/templates/repostajes/form_vehiculo.html","src/templates/repostajes/index.html","src/templates/repostajes/lista_repostajes.html","src/templates/repostajes/lista_vehiculos.html"],"removed":[],"modified":[]}],"total_commits":0,"head_commit":{"id":"1f85b829ef201b33b4af1c0827ab40e7be07bb65","message":"Añado código de app repostajes\\n","url":"https://gitserver.reymota.es/creylopez/misfinanzas/commit/1f85b829ef201b33b4af1c0827ab40e7be07bb65","author":{"name":"Celestino Rey","email":"creylopez@yahoo.es","username":"creylopez"},"committer":{"name":"Celestino Rey","email":"creylopez@yahoo.es","username":"creylopez"},"verification":null,"timestamp":"2026-01-27T19:13:11Z","added":["src/repostajes/.gitignore","src/repostajes/__init__.py","src/repostajes/admin.py","src/repostajes/apps.py","src/repostajes/forms.py","src/repostajes/management/__init__.py","src/repostajes/management/commands/__init__.py","src/repostajes/management/commands/importar_repostajes.py","src/repostajes/management/commands/importar_vehiculos.py","src/repostajes/models.py","src/repostajes/serializers.py","src/repostajes/static/css/portal.css","src/repostajes/static/images/app-logo.svg","src/repostajes/static/images/background/background-1.jpg","src/repostajes/static/images/background/background-2.jpg","src/repostajes/static/images/background/background-3.jpg","src/repostajes/static/images/background/background-palmeras.jpg","src/repostajes/static/images/doc-thumb-1.jpg","src/repostajes/static/images/doc-thumb-2.jpg","src/repostajes/static/images/favicon.ico","src/repostajes/static/images/favicon.png","src/repostajes/static/images/portal-logo.svg","src/repostajes/static/images/profiles/profile-1.png","src/repostajes/static/images/profiles/profile-2.png","src/repostajes/static/images/profiles/profile-3.png","src/repostajes/static/images/profiles/profile-4.png","src/repostajes/static/images/profiles/profile-5.png","src/repostajes/static/images/profiles/profile-6.png","src/repostajes/static/images/reymota-logo.svg","src/repostajes/static/images/user.png","src/repostajes/static/images/users/user-1.jpg","src/repostajes/static/images/users/user-2.jpg","src/repostajes/static/images/users/user-3.jpg","src/repostajes/static/images/users/user-4.jpg","src/repostajes/static/images/users/user-5.jpg","src/repostajes/static/images/users/user-6.jpg","src/repostajes/static/images/users/user-7.jpg","src/repostajes/static/images/users/user-8.jpg","src/repostajes/static/images/users/user-9.jpg","src/repostajes/static/js/app.js","src/repostajes/static/js/charts-demo.js","src/repostajes/static/js/index-charts.js","src/repostajes/static/plugins/bootstrap/css/bootstrap-grid.css","src/repostajes/static/plugins/bootstrap/css/bootstrap-grid.css.map","src/repostajes/static/plugins/bootstrap/css/bootstrap-grid.min.css","src/repostajes/static/plugins/bootstrap/css/bootstrap-grid.min.css.map","src/repostajes/static/plugins/bootstrap/css/bootstrap-grid.rtl.css","src/repostajes/static/plugins/bootstrap/css/bootstrap-grid.rtl.css.map","src/repostajes/static/plugins/bootstrap/css/bootstrap-grid.rtl.min.css","src/repostajes/static/plugins/bootstrap/css/bootstrap-grid.rtl.min.css.map","src/repostajes/static/plugins/bootstrap/css/bootstrap-reboot.css","src/repostajes/static/plugins/bootstrap/css/bootstrap-reboot.css.map","src/repostajes/static/plugins/bootstrap/css/bootstrap-reboot.min.css","src/repostajes/static/plugins/bootstrap/css/bootstrap-reboot.min.css.map","src/repostajes/static/plugins/bootstrap/css/bootstrap-reboot.rtl.css","src/repostajes/static/plugins/bootstrap/css/bootstrap-reboot.rtl.css.map","src/repostajes/static/plugins/bootstrap/css/bootstrap-reboot.rtl.min.css","src/repostajes/static/plugins/bootstrap/css/bootstrap-reboot.rtl.min.css.map","src/repostajes/static/plugins/bootstrap/css/bootstrap-utilities.css","src/repostajes/static/plugins/bootstrap/css/bootstrap-utilities.css.map","src/repostajes/static/plugins/bootstrap/css/bootstrap-utilities.min.css","src/repostajes/static/plugins/bootstrap/css/bootstrap-utilities.min.css.map","src/repostajes/static/plugins/bootstrap/css/bootstrap-utilities.rtl.css","src/repostajes/static/plugins/bootstrap/css/bootstrap-utilities.rtl.css.map","src/repostajes/static/plugins/bootstrap/css/bootstrap-utilities.rtl.min.css","src/repostajes/static/plugins/bootstrap/css/bootstrap-utilities.rtl.min.css.map","src/repostajes/static/plugins/bootstrap/css/bootstrap.css","src/repostajes/static/plugins/bootstrap/css/bootstrap.css.map","src/repostajes/static/plugins/bootstrap/css/bootstrap.min.css","src/repostajes/static/plugins/bootstrap/css/bootstrap.min.css.map","src/repostajes/static/plugins/bootstrap/css/bootstrap.rtl.css","src/repostajes/static/plugins/bootstrap/css/bootstrap.rtl.css.map","src/repostajes/static/plugins/bootstrap/css/bootstrap.rtl.min.css","src/repostajes/static/plugins/bootstrap/css/bootstrap.rtl.min.css.map","src/repostajes/static/plugins/bootstrap/js/bootstrap.bundle.js","src/repostajes/static/plugins/bootstrap/js/bootstrap.bundle.js.map","src/repostajes/static/plugins/bootstrap/js/bootstrap.bundle.min.js","src/repostajes/static/plugins/bootstrap/js/bootstrap.bundle.min.js.map","src/repostajes/static/plugins/bootstrap/js/bootstrap.esm.js","src/repostajes/static/plugins/bootstrap/js/bootstrap.esm.js.map","src/repostajes/static/plugins/bootstrap/js/bootstrap.esm.min.js","src/repostajes/static/plugins/bootstrap/js/bootstrap.esm.min.js.map","src/repostajes/static/plugins/bootstrap/js/bootstrap.js","src/repostajes/static/plugins/bootstrap/js/bootstrap.js.map","src/repostajes/static/plugins/bootstrap/js/bootstrap.min.js","src/repostajes/static/plugins/bootstrap/js/bootstrap.min.js.map","src/repostajes/static/plugins/chart.js/chart.min.js","src/repostajes/static/plugins/fontawesome/LICENSE.txt","src/repostajes/static/plugins/fontawesome/css/all.css","src/repostajes/static/plugins/fontawesome/css/all.min.css","src/repostajes/static/plugins/fontawesome/css/brands.css","src/repostajes/static/plugins/fontawesome/css/brands.min.css","src/repostajes/static/plugins/fontawesome/css/fontawesome.css","src/repostajes/static/plugins/fontawesome/css/fontawesome.min.css","src/repostajes/static/plugins/fontawesome/css/regular.css","src/repostajes/static/plugins/fontawesome/css/regular.min.css","src/repostajes/static/plugins/fontawesome/css/solid.css","src/repostajes/static/plugins/fontawesome/css/solid.min.css","src/repostajes/static/plugins/fontawesome/css/svg-with-js.css","src/repostajes/static/plugins/fontawesome/css/svg-with-js.min.css","src/repostajes/static/plugins/fontawesome/css/v4-font-face.css","src/repostajes/static/plugins/fontawesome/css/v4-font-face.min.css","src/repostajes/static/plugins/fontawesome/css/v4-shims.css","src/repostajes/static/plugins/fontawesome/css/v4-shims.min.css","src/repostajes/static/plugins/fontawesome/css/v5-font-face.css","src/repostajes/static/plugins/fontawesome/css/v5-font-face.min.css","src/repostajes/static/plugins/fontawesome/js/all.js","src/repostajes/static/plugins/fontawesome/js/all.min.js","src/repostajes/static/plugins/fontawesome/js/brands.js","src/repostajes/static/plugins/fontawesome/js/brands.min.js","src/repostajes/static/plugins/fontawesome/js/conflict-detection.js","src/repostajes/static/plugins/fontawesome/js/conflict-detection.min.js","src/repostajes/static/plugins/fontawesome/js/fontawesome.js","src/repostajes/static/plugins/fontawesome/js/fontawesome.min.js","src/repostajes/static/plugins/fontawesome/js/regular.js","src/repostajes/static/plugins/fontawesome/js/regular.min.js","src/repostajes/static/plugins/fontawesome/js/solid.js","src/repostajes/static/plugins/fontawesome/js/solid.min.js","src/repostajes/static/plugins/fontawesome/js/v4-shims.js","src/repostajes/static/plugins/fontawesome/js/v4-shims.min.js","src/repostajes/static/plugins/fontawesome/less/_animated.less","src/repostajes/static/plugins/fontawesome/less/_bordered-pulled.less","src/repostajes/static/plugins/fontawesome/less/_core.less","src/repostajes/static/plugins/fontawesome/less/_fixed-width.less","src/repostajes/static/plugins/fontawesome/less/_icons.less","src/repostajes/static/plugins/fontawesome/less/_list.less","src/repostajes/static/plugins/fontawesome/less/_mixins.less","src/repostajes/static/plugins/fontawesome/less/_rotated-flipped.less","src/repostajes/static/plugins/fontawesome/less/_screen-reader.less","src/repostajes/static/plugins/fontawesome/less/_shims.less","src/repostajes/static/plugins/fontawesome/less/_sizing.less","src/repostajes/static/plugins/fontawesome/less/_stacked.less","src/repostajes/static/plugins/fontawesome/less/_variables.less","src/repostajes/static/plugins/fontawesome/less/brands.less","src/repostajes/static/plugins/fontawesome/less/fontawesome.less","src/repostajes/static/plugins/fontawesome/less/regular.less","src/repostajes/static/plugins/fontawesome/less/solid.less","src/repostajes/static/plugins/fontawesome/less/v4-shims.less","src/repostajes/static/plugins/fontawesome/metadata/categories.yml","src/repostajes/static/plugins/fontawesome/metadata/icon-families.json","src/repostajes/static/plugins/fontawesome/metadata/icon-families.yml","src/repostajes/static/plugins/fontawesome/metadata/icons.json","src/repostajes/static/plugins/fontawesome/metadata/icons.yml","src/repostajes/static/plugins/fontawesome/metadata/shims.json","src/repostajes/static/plugins/fontawesome/metadata/shims.yml","src/repostajes/static/plugins/fontawesome/metadata/sponsors.yml","src/repostajes/static/plugins/fontawesome/scss/_animated.scss","src/repostajes/static/plugins/fontawesome/scss/_bordered-pulled.scss","src/repostajes/static/plugins/fontawesome/scss/_core.scss","src/repostajes/static/plugins/fontawesome/scss/_fixed-width.scss","src/repostajes/static/plugins/fontawesome/scss/_functions.scss","src/repostajes/static/plugins/fontawesome/scss/_icons.scss","src/repostajes/static/plugins/fontawesome/scss/_list.scss","src/repostajes/static/plugins/fontawesome/scss/_mixins.scss","src/repostajes/static/plugins/fontawesome/scss/_rotated-flipped.scss","src/repostajes/static/plugins/fontawesome/scss/_screen-reader.scss","src/repostajes/static/plugins/fontawesome/scss/_shims.scss","src/repostajes/static/plugins/fontawesome/scss/_sizing.scss","src/repostajes/static/plugins/fontawesome/scss/_stacked.scss","src/repostajes/static/plugins/fontawesome/scss/_variables.scss","src/repostajes/static/plugins/fontawesome/scss/brands.scss","src/repostajes/static/plugins/fontawesome/scss/fontawesome.scss","src/repostajes/static/plugins/fontawesome/scss/regular.scss","src/repostajes/static/plugins/fontawesome/scss/solid.scss","src/repostajes/static/plugins/fontawesome/scss/v4-shims.scss","src/repostajes/static/plugins/fontawesome/sprites/brands.svg","src/repostajes/static/plugins/fontawesome/sprites/regular.svg","src/repostajes/static/plugins/fontawesome/sprites/solid.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/42-group.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/500px.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/accessible-icon.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/accusoft.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/adn.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/adversal.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/affiliatetheme.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/airbnb.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/algolia.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/alipay.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/amazon-pay.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/amazon.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/amilia.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/android.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/angellist.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/angrycreative.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/angular.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/app-store-ios.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/app-store.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/apper.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/apple-pay.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/apple.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/artstation.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/asymmetrik.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/atlassian.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/audible.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/autoprefixer.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/avianex.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/aviato.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/aws.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/bandcamp.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/battle-net.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/behance.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/bilibili.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/bimobject.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/bitbucket.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/bitcoin.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/bity.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/black-tie.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/blackberry.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/blogger-b.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/blogger.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/bluetooth-b.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/bluetooth.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/bootstrap.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/bots.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/btc.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/buffer.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/buromobelexperte.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/buy-n-large.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/buysellads.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/canadian-maple-leaf.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cc-amazon-pay.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cc-amex.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cc-apple-pay.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cc-diners-club.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cc-discover.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cc-jcb.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cc-mastercard.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cc-paypal.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cc-stripe.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cc-visa.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/centercode.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/centos.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/chrome.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/chromecast.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cloudflare.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cloudscale.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cloudsmith.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cloudversify.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cmplid.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/codepen.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/codiepie.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/confluence.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/connectdevelop.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/contao.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cotton-bureau.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cpanel.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/creative-commons-by.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/creative-commons-nc-eu.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/creative-commons-nc-jp.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/creative-commons-nc.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/creative-commons-nd.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/creative-commons-pd-alt.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/creative-commons-pd.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/creative-commons-remix.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/creative-commons-sa.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/creative-commons-sampling-plus.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/creative-commons-sampling.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/creative-commons-share.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/creative-commons-zero.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/creative-commons.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/critical-role.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/css3-alt.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/css3.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/cuttlefish.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/d-and-d-beyond.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/d-and-d.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/dailymotion.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/dashcube.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/deezer.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/delicious.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/deploydog.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/deskpro.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/dev.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/deviantart.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/dhl.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/diaspora.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/digg.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/digital-ocean.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/discord.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/discourse.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/dochub.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/docker.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/draft2digital.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/dribbble.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/dropbox.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/drupal.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/dyalog.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/earlybirds.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/ebay.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/edge-legacy.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/edge.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/elementor.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/ello.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/ember.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/empire.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/envira.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/erlang.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/ethereum.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/etsy.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/evernote.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/expeditedssl.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/facebook-f.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/facebook-messenger.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/facebook.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/fantasy-flight-games.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/fedex.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/fedora.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/figma.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/firefox-browser.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/firefox.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/first-order-alt.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/first-order.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/firstdraft.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/flickr.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/flipboard.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/fly.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/font-awesome.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/fonticons-fi.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/fonticons.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/fort-awesome-alt.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/fort-awesome.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/forumbee.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/foursquare.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/free-code-camp.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/freebsd.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/fulcrum.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/galactic-republic.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/galactic-senate.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/get-pocket.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/gg-circle.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/gg.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/git-alt.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/git.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/github-alt.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/github.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/gitkraken.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/gitlab.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/gitter.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/glide-g.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/glide.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/gofore.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/golang.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/goodreads-g.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/goodreads.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/google-drive.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/google-pay.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/google-play.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/google-plus-g.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/google-plus.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/google-wallet.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/google.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/gratipay.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/grav.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/gripfire.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/grunt.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/guilded.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/gulp.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/hacker-news.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/hackerrank.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/hashnode.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/hips.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/hire-a-helper.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/hive.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/hooli.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/hornbill.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/hotjar.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/houzz.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/html5.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/hubspot.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/ideal.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/imdb.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/instagram.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/instalod.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/intercom.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/internet-explorer.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/invision.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/ioxhost.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/itch-io.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/itunes-note.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/itunes.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/java.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/jedi-order.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/jenkins.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/jira.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/joget.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/joomla.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/js.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/jsfiddle.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/kaggle.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/keybase.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/keycdn.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/kickstarter-k.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/kickstarter.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/korvue.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/laravel.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/lastfm.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/leanpub.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/less.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/line.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/linkedin-in.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/linkedin.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/linode.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/linux.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/lyft.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/magento.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/mailchimp.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/mandalorian.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/markdown.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/mastodon.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/maxcdn.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/mdb.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/medapps.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/medium.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/medrt.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/meetup.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/megaport.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/mendeley.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/meta.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/microblog.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/microsoft.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/mix.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/mixcloud.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/mixer.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/mizuni.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/modx.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/monero.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/napster.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/neos.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/nfc-directional.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/nfc-symbol.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/nimblr.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/node-js.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/node.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/npm.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/ns8.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/nutritionix.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/octopus-deploy.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/odnoklassniki.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/odysee.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/old-republic.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/opencart.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/openid.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/opera.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/optin-monster.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/orcid.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/osi.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/padlet.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/page4.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/pagelines.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/palfed.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/patreon.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/paypal.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/perbyte.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/periscope.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/phabricator.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/phoenix-framework.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/phoenix-squadron.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/php.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/pied-piper-alt.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/pied-piper-hat.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/pied-piper-pp.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/pied-piper.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/pinterest-p.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/pinterest.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/pix.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/playstation.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/product-hunt.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/pushed.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/python.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/qq.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/quinscape.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/quora.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/r-project.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/raspberry-pi.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/ravelry.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/react.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/reacteurope.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/readme.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/rebel.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/red-river.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/reddit-alien.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/reddit.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/redhat.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/renren.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/replyd.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/researchgate.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/resolving.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/rev.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/rocketchat.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/rockrms.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/rust.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/safari.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/salesforce.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/sass.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/schlix.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/screenpal.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/scribd.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/searchengin.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/sellcast.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/sellsy.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/servicestack.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/shirtsinbulk.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/shopify.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/shopware.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/simplybuilt.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/sistrix.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/sith.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/sitrox.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/sketch.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/skyatlas.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/skype.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/slack.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/slideshare.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/snapchat.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/soundcloud.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/sourcetree.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/space-awesome.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/speakap.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/speaker-deck.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/spotify.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-behance.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-dribbble.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-facebook.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-font-awesome-stroke.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-font-awesome.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-git.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-github.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-gitlab.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-google-plus.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-hacker-news.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-instagram.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-js.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-lastfm.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-odnoklassniki.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-pied-piper.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-pinterest.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-reddit.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-snapchat.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-steam.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-tumblr.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-twitter.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-viadeo.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-vimeo.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-whatsapp.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-xing.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/square-youtube.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/squarespace.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/stack-exchange.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/stack-overflow.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/stackpath.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/staylinked.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/steam-symbol.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/steam.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/sticker-mule.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/strava.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/stripe-s.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/stripe.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/stubber.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/studiovinari.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/stumbleupon-circle.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/stumbleupon.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/superpowers.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/supple.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/suse.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/swift.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/symfony.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/teamspeak.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/telegram.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/tencent-weibo.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/the-red-yeti.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/themeco.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/themeisle.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/think-peaks.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/tiktok.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/trade-federation.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/trello.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/tumblr.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/twitch.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/twitter.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/typo3.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/uber.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/ubuntu.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/uikit.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/umbraco.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/uncharted.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/uniregistry.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/unity.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/unsplash.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/untappd.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/ups.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/usb.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/usps.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/ussunnah.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/vaadin.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/viacoin.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/viadeo.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/viber.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/vimeo-v.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/vimeo.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/vine.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/vk.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/vnv.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/vuejs.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/watchman-monitoring.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/waze.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/weebly.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/weibo.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/weixin.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/whatsapp.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/whmcs.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/wikipedia-w.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/windows.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/wirsindhandwerk.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/wix.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/wizards-of-the-coast.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/wodu.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/wolf-pack-battalion.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/wordpress-simple.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/wordpress.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/wpbeginner.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/wpexplorer.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/wpforms.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/wpressr.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/xbox.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/xing.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/y-combinator.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/yahoo.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/yammer.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/yandex-international.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/yandex.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/yarn.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/yelp.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/yoast.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/youtube.svg","src/repostajes/static/plugins/fontawesome/svgs/brands/zhihu.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/address-book.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/address-card.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/bell-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/bell.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/bookmark.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/building.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/calendar-check.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/calendar-days.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/calendar-minus.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/calendar-plus.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/calendar-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/calendar.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/chart-bar.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/chess-bishop.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/chess-king.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/chess-knight.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/chess-pawn.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/chess-queen.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/chess-rook.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/circle-check.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/circle-dot.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/circle-down.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/circle-left.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/circle-pause.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/circle-play.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/circle-question.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/circle-right.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/circle-stop.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/circle-up.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/circle-user.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/circle-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/circle.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/clipboard.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/clock.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/clone.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/closed-captioning.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/comment-dots.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/comment.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/comments.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/compass.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/copy.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/copyright.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/credit-card.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/envelope-open.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/envelope.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/eye-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/eye.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-angry.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-dizzy.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-flushed.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-frown-open.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-frown.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-grimace.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-grin-beam-sweat.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-grin-beam.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-grin-hearts.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-grin-squint-tears.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-grin-squint.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-grin-stars.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-grin-tears.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-grin-tongue-squint.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-grin-tongue-wink.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-grin-tongue.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-grin-wide.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-grin-wink.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-grin.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-kiss-beam.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-kiss-wink-heart.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-kiss.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-laugh-beam.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-laugh-squint.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-laugh-wink.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-laugh.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-meh-blank.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-meh.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-rolling-eyes.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-sad-cry.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-sad-tear.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-smile-beam.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-smile-wink.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-smile.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-surprise.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/face-tired.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/file-audio.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/file-code.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/file-excel.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/file-image.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/file-lines.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/file-pdf.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/file-powerpoint.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/file-video.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/file-word.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/file-zipper.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/file.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/flag.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/floppy-disk.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/folder-closed.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/folder-open.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/folder.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/font-awesome.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/futbol.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/gem.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/hand-back-fist.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/hand-lizard.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/hand-peace.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/hand-point-down.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/hand-point-left.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/hand-point-right.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/hand-point-up.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/hand-pointer.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/hand-scissors.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/hand-spock.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/hand.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/handshake.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/hard-drive.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/heart.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/hospital.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/hourglass-half.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/hourglass.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/id-badge.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/id-card.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/image.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/images.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/keyboard.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/lemon.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/life-ring.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/lightbulb.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/map.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/message.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/money-bill-1.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/moon.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/newspaper.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/note-sticky.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/object-group.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/object-ungroup.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/paper-plane.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/paste.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/pen-to-square.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/rectangle-list.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/rectangle-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/registered.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/share-from-square.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/snowflake.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/square-caret-down.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/square-caret-left.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/square-caret-right.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/square-caret-up.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/square-check.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/square-full.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/square-minus.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/square-plus.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/square.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/star-half-stroke.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/star-half.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/star.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/sun.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/thumbs-down.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/thumbs-up.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/trash-can.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/user.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/window-maximize.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/window-minimize.svg","src/repostajes/static/plugins/fontawesome/svgs/regular/window-restore.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/0.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/1.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/2.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/3.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/4.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/5.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/6.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/7.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/8.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/9.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/a.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/address-book.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/address-card.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/align-center.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/align-justify.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/align-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/align-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/anchor-circle-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/anchor-circle-exclamation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/anchor-circle-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/anchor-lock.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/anchor.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/angle-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/angle-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/angle-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/angle-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/angles-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/angles-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/angles-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/angles-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ankh.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/apple-whole.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/archway.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-down-1-9.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-down-9-1.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-down-a-z.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-down-long.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-down-short-wide.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-down-up-across-line.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-down-up-lock.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-down-wide-short.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-down-z-a.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-left-long.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-pointer.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-right-arrow-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-right-from-bracket.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-right-long.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-right-to-bracket.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-right-to-city.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-rotate-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-rotate-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-trend-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-trend-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-turn-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-turn-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-up-1-9.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-up-9-1.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-up-a-z.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-up-from-bracket.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-up-from-ground-water.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-up-from-water-pump.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-up-long.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-up-right-dots.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-up-right-from-square.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-up-short-wide.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-up-wide-short.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-up-z-a.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrow-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrows-down-to-line.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrows-down-to-people.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrows-left-right-to-line.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrows-left-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrows-rotate.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrows-spin.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrows-split-up-and-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrows-to-circle.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrows-to-dot.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrows-to-eye.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrows-turn-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrows-turn-to-dots.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrows-up-down-left-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrows-up-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/arrows-up-to-line.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/asterisk.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/at.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/atom.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/audio-description.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/austral-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/award.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/b.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/baby-carriage.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/baby.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/backward-fast.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/backward-step.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/backward.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bacon.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bacteria.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bacterium.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bag-shopping.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bahai.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/baht-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ban-smoking.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ban.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bandage.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bangladeshi-taka-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/barcode.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bars-progress.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bars-staggered.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bars.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/baseball-bat-ball.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/baseball.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/basket-shopping.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/basketball.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bath.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/battery-empty.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/battery-full.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/battery-half.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/battery-quarter.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/battery-three-quarters.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bed-pulse.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bed.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/beer-mug-empty.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bell-concierge.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bell-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bell.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bezier-curve.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bicycle.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/binoculars.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/biohazard.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bitcoin-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/blender-phone.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/blender.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/blog.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bold.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bolt-lightning.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bolt.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bomb.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bone.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bong.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/book-atlas.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/book-bible.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/book-bookmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/book-journal-whills.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/book-medical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/book-open-reader.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/book-open.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/book-quran.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/book-skull.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/book-tanakh.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/book.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bookmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/border-all.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/border-none.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/border-top-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bore-hole.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bottle-droplet.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bottle-water.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bowl-food.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bowl-rice.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bowling-ball.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/box-archive.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/box-open.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/box-tissue.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/box.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/boxes-packing.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/boxes-stacked.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/braille.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/brain.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/brazilian-real-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bread-slice.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bridge-circle-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bridge-circle-exclamation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bridge-circle-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bridge-lock.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bridge-water.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bridge.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/briefcase-medical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/briefcase.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/broom-ball.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/broom.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/brush.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bucket.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bug-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bug.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bugs.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/building-circle-arrow-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/building-circle-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/building-circle-exclamation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/building-circle-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/building-columns.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/building-flag.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/building-lock.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/building-ngo.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/building-shield.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/building-un.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/building-user.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/building-wheat.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/building.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bullhorn.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bullseye.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/burger.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/burst.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bus-simple.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/bus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/business-time.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/c.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cable-car.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cake-candles.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/calculator.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/calendar-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/calendar-day.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/calendar-days.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/calendar-minus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/calendar-plus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/calendar-week.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/calendar-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/calendar.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/camera-retro.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/camera-rotate.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/camera.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/campground.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/candy-cane.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cannabis.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/capsules.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/car-battery.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/car-burst.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/car-on.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/car-rear.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/car-side.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/car-tunnel.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/car.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/caravan.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/caret-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/caret-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/caret-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/caret-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/carrot.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cart-arrow-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cart-flatbed-suitcase.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cart-flatbed.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cart-plus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cart-shopping.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cash-register.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cat.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cedi-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cent-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/certificate.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chair.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chalkboard-user.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chalkboard.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/champagne-glasses.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/charging-station.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chart-area.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chart-bar.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chart-column.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chart-gantt.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chart-line.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chart-pie.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chart-simple.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/check-double.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/check-to-slot.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cheese.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chess-bishop.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chess-board.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chess-king.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chess-knight.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chess-pawn.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chess-queen.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chess-rook.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chess.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chevron-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chevron-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chevron-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/chevron-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/child-combatant.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/child-dress.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/child-reaching.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/child.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/children.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/church.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-arrow-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-arrow-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-arrow-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-arrow-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-chevron-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-chevron-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-chevron-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-chevron-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-dollar-to-slot.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-dot.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-exclamation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-h.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-half-stroke.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-info.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-minus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-nodes.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-notch.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-pause.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-play.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-plus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-question.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-radiation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-stop.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-user.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/circle.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/city.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/clapperboard.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/clipboard-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/clipboard-list.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/clipboard-question.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/clipboard-user.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/clipboard.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/clock-rotate-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/clock.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/clone.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/closed-captioning.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cloud-arrow-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cloud-arrow-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cloud-bolt.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cloud-meatball.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cloud-moon-rain.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cloud-moon.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cloud-rain.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cloud-showers-heavy.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cloud-showers-water.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cloud-sun-rain.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cloud-sun.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cloud.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/clover.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/code-branch.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/code-commit.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/code-compare.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/code-fork.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/code-merge.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/code-pull-request.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/code.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/coins.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/colon-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/comment-dollar.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/comment-dots.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/comment-medical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/comment-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/comment-sms.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/comment.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/comments-dollar.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/comments.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/compact-disc.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/compass-drafting.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/compass.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/compress.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/computer-mouse.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/computer.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cookie-bite.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cookie.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/copy.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/copyright.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/couch.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cow.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/credit-card.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/crop-simple.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/crop.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cross.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/crosshairs.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/crow.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/crown.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/crutch.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cruzeiro-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cube.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cubes-stacked.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/cubes.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/d.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/database.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/delete-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/democrat.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/desktop.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dharmachakra.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/diagram-next.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/diagram-predecessor.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/diagram-project.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/diagram-successor.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/diamond-turn-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/diamond.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dice-d20.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dice-d6.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dice-five.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dice-four.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dice-one.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dice-six.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dice-three.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dice-two.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dice.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/disease.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/display.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/divide.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dna.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dog.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dollar-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dolly.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dong-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/door-closed.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/door-open.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dove.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/down-left-and-up-right-to-center.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/down-long.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/download.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dragon.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/draw-polygon.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/droplet-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/droplet.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/drum-steelpan.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/drum.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/drumstick-bite.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dumbbell.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dumpster-fire.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dumpster.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/dungeon.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/e.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ear-deaf.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ear-listen.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/earth-africa.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/earth-americas.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/earth-asia.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/earth-europe.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/earth-oceania.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/egg.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/eject.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/elevator.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ellipsis-vertical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ellipsis.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/envelope-circle-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/envelope-open-text.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/envelope-open.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/envelope.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/envelopes-bulk.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/equals.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/eraser.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ethernet.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/euro-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/exclamation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/expand.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/explosion.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/eye-dropper.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/eye-low-vision.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/eye-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/eye.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/f.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-angry.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-dizzy.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-flushed.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-frown-open.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-frown.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-grimace.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-grin-beam-sweat.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-grin-beam.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-grin-hearts.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-grin-squint-tears.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-grin-squint.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-grin-stars.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-grin-tears.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-grin-tongue-squint.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-grin-tongue-wink.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-grin-tongue.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-grin-wide.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-grin-wink.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-grin.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-kiss-beam.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-kiss-wink-heart.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-kiss.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-laugh-beam.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-laugh-squint.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-laugh-wink.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-laugh.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-meh-blank.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-meh.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-rolling-eyes.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-sad-cry.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-sad-tear.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-smile-beam.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-smile-wink.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-smile.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-surprise.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/face-tired.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/fan.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/faucet-drip.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/faucet.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/fax.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/feather-pointed.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/feather.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ferry.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-arrow-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-arrow-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-audio.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-circle-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-circle-exclamation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-circle-minus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-circle-plus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-circle-question.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-circle-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-code.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-contract.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-csv.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-excel.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-export.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-image.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-import.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-invoice-dollar.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-invoice.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-lines.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-medical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-pdf.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-pen.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-powerpoint.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-prescription.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-shield.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-signature.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-video.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-waveform.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-word.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file-zipper.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/file.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/fill-drip.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/fill.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/film.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/filter-circle-dollar.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/filter-circle-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/filter.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/fingerprint.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/fire-burner.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/fire-extinguisher.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/fire-flame-curved.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/fire-flame-simple.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/fire.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/fish-fins.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/fish.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/flag-checkered.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/flag-usa.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/flag.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/flask-vial.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/flask.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/floppy-disk.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/florin-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/folder-closed.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/folder-minus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/folder-open.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/folder-plus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/folder-tree.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/folder.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/font-awesome.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/font.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/football.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/forward-fast.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/forward-step.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/forward.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/franc-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/frog.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/futbol.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/g.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/gamepad.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/gas-pump.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/gauge-high.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/gauge-simple-high.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/gauge-simple.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/gauge.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/gavel.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/gear.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/gears.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/gem.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/genderless.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ghost.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/gift.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/gifts.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/glass-water-droplet.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/glass-water.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/glasses.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/globe.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/golf-ball-tee.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/gopuram.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/graduation-cap.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/greater-than-equal.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/greater-than.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/grip-lines-vertical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/grip-lines.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/grip-vertical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/grip.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/group-arrows-rotate.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/guarani-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/guitar.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/gun.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/h.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hammer.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hamsa.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-back-fist.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-dots.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-fist.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-holding-dollar.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-holding-droplet.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-holding-hand.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-holding-heart.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-holding-medical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-holding.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-lizard.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-middle-finger.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-peace.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-point-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-point-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-point-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-point-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-pointer.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-scissors.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-sparkles.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand-spock.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hand.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/handcuffs.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hands-asl-interpreting.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hands-bound.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hands-bubbles.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hands-clapping.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hands-holding-child.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hands-holding-circle.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hands-holding.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hands-praying.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hands.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/handshake-angle.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/handshake-simple-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/handshake-simple.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/handshake-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/handshake.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hanukiah.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hard-drive.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hashtag.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hat-cowboy-side.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hat-cowboy.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hat-wizard.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/head-side-cough-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/head-side-cough.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/head-side-mask.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/head-side-virus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/heading.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/headphones-simple.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/headphones.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/headset.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/heart-circle-bolt.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/heart-circle-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/heart-circle-exclamation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/heart-circle-minus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/heart-circle-plus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/heart-circle-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/heart-crack.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/heart-pulse.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/heart.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/helicopter-symbol.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/helicopter.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/helmet-safety.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/helmet-un.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/highlighter.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hill-avalanche.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hill-rockslide.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hippo.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hockey-puck.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/holly-berry.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/horse-head.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/horse.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hospital-user.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hospital.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hot-tub-person.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hotdog.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hotel.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hourglass-end.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hourglass-half.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hourglass-start.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hourglass.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-chimney-crack.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-chimney-medical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-chimney-user.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-chimney-window.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-chimney.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-circle-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-circle-exclamation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-circle-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-crack.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-fire.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-flag.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-flood-water-circle-arrow-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-flood-water.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-laptop.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-lock.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-medical-circle-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-medical-circle-exclamation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-medical-circle-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-medical-flag.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-medical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-signal.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-tsunami.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house-user.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/house.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hryvnia-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/hurricane.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/i-cursor.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/i.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ice-cream.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/icicles.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/icons.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/id-badge.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/id-card-clip.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/id-card.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/igloo.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/image-portrait.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/image.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/images.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/inbox.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/indent.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/indian-rupee-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/industry.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/infinity.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/info.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/italic.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/j.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/jar-wheat.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/jar.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/jedi.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/jet-fighter-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/jet-fighter.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/joint.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/jug-detergent.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/k.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/kaaba.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/key.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/keyboard.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/khanda.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/kip-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/kit-medical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/kitchen-set.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/kiwi-bird.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/l.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/land-mine-on.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/landmark-dome.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/landmark-flag.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/landmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/language.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/laptop-code.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/laptop-file.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/laptop-medical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/laptop.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/lari-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/layer-group.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/leaf.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/left-long.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/left-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/lemon.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/less-than-equal.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/less-than.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/life-ring.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/lightbulb.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/lines-leaning.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/link-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/link.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/lira-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/list-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/list-ol.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/list-ul.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/list.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/litecoin-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/location-arrow.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/location-crosshairs.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/location-dot.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/location-pin-lock.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/location-pin.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/lock-open.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/lock.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/locust.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/lungs-virus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/lungs.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/m.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/magnet.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/magnifying-glass-arrow-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/magnifying-glass-chart.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/magnifying-glass-dollar.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/magnifying-glass-location.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/magnifying-glass-minus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/magnifying-glass-plus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/magnifying-glass.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/manat-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/map-location-dot.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/map-location.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/map-pin.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/map.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/marker.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mars-and-venus-burst.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mars-and-venus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mars-double.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mars-stroke-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mars-stroke-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mars-stroke.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mars.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/martini-glass-citrus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/martini-glass-empty.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/martini-glass.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mask-face.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mask-ventilator.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mask.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/masks-theater.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mattress-pillow.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/maximize.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/medal.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/memory.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/menorah.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mercury.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/message.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/meteor.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/microchip.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/microphone-lines-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/microphone-lines.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/microphone-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/microphone.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/microscope.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mill-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/minimize.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/minus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mitten.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mobile-button.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mobile-retro.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mobile-screen-button.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mobile-screen.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mobile.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/money-bill-1-wave.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/money-bill-1.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/money-bill-transfer.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/money-bill-trend-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/money-bill-wave.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/money-bill-wheat.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/money-bill.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/money-bills.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/money-check-dollar.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/money-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/monument.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/moon.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mortar-pestle.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mosque.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mosquito-net.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mosquito.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/motorcycle.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mound.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mountain-city.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mountain-sun.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mountain.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mug-hot.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/mug-saucer.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/music.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/n.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/naira-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/network-wired.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/neuter.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/newspaper.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/not-equal.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/notdef.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/note-sticky.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/notes-medical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/o.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/object-group.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/object-ungroup.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/oil-can.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/oil-well.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/om.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/otter.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/outdent.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/p.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/pager.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/paint-roller.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/paintbrush.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/palette.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/pallet.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/panorama.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/paper-plane.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/paperclip.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/parachute-box.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/paragraph.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/passport.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/paste.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/pause.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/paw.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/peace.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/pen-clip.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/pen-fancy.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/pen-nib.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/pen-ruler.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/pen-to-square.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/pen.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/pencil.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/people-arrows.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/people-carry-box.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/people-group.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/people-line.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/people-pulling.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/people-robbery.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/people-roof.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/pepper-hot.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/percent.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-arrow-down-to-line.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-arrow-up-from-line.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-biking.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-booth.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-breastfeeding.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-burst.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-cane.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-chalkboard.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-circle-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-circle-exclamation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-circle-minus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-circle-plus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-circle-question.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-circle-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-digging.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-dots-from-line.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-dress-burst.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-dress.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-drowning.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-falling-burst.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-falling.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-half-dress.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-harassing.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-hiking.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-military-pointing.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-military-rifle.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-military-to-person.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-praying.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-pregnant.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-rays.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-rifle.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-running.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-shelter.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-skating.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-skiing-nordic.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-skiing.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-snowboarding.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-swimming.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-through-window.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-walking-arrow-loop-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-walking-arrow-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-walking-dashed-line-arrow-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-walking-luggage.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-walking-with-cane.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person-walking.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/person.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/peseta-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/peso-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/phone-flip.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/phone-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/phone-volume.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/phone.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/photo-film.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/piggy-bank.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/pills.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/pizza-slice.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/place-of-worship.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plane-arrival.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plane-circle-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plane-circle-exclamation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plane-circle-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plane-departure.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plane-lock.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plane-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plane-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plane.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plant-wilt.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plate-wheat.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/play.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plug-circle-bolt.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plug-circle-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plug-circle-exclamation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plug-circle-minus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plug-circle-plus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plug-circle-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plug.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plus-minus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/plus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/podcast.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/poo-storm.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/poo.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/poop.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/power-off.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/prescription-bottle-medical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/prescription-bottle.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/prescription.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/print.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/pump-medical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/pump-soap.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/puzzle-piece.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/q.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/qrcode.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/question.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/quote-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/quote-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/r.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/radiation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/radio.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/rainbow.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ranking-star.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/receipt.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/record-vinyl.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/rectangle-ad.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/rectangle-list.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/rectangle-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/recycle.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/registered.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/repeat.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/reply-all.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/reply.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/republican.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/restroom.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/retweet.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ribbon.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/right-from-bracket.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/right-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/right-long.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/right-to-bracket.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ring.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/road-barrier.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/road-bridge.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/road-circle-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/road-circle-exclamation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/road-circle-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/road-lock.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/road-spikes.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/road.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/robot.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/rocket.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/rotate-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/rotate-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/rotate.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/route.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/rss.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ruble-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/rug.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ruler-combined.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ruler-horizontal.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ruler-vertical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ruler.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/rupee-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/rupiah-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/s.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/sack-dollar.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/sack-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/sailboat.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/satellite-dish.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/satellite.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/scale-balanced.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/scale-unbalanced-flip.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/scale-unbalanced.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/school-circle-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/school-circle-exclamation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/school-circle-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/school-flag.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/school-lock.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/school.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/scissors.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/screwdriver-wrench.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/screwdriver.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/scroll-torah.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/scroll.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/sd-card.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/section.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/seedling.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/server.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/shapes.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/share-from-square.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/share-nodes.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/share.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/sheet-plastic.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/shekel-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/shield-cat.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/shield-dog.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/shield-halved.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/shield-heart.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/shield-virus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/shield.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ship.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/shirt.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/shoe-prints.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/shop-lock.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/shop-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/shop.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/shower.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/shrimp.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/shuffle.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/shuttle-space.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/sign-hanging.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/signal.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/signature.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/signs-post.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/sim-card.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/sink.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/sitemap.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/skull-crossbones.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/skull.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/sleigh.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/sliders.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/smog.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/smoking.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/snowflake.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/snowman.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/snowplow.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/soap.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/socks.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/solar-panel.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/sort-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/sort-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/sort.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/spa.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/spaghetti-monster-flying.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/spell-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/spider.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/spinner.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/splotch.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/spoon.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/spray-can-sparkles.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/spray-can.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-arrow-up-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-caret-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-caret-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-caret-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-caret-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-envelope.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-full.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-h.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-minus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-nfi.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-parking.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-pen.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-person-confined.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-phone-flip.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-phone.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-plus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-poll-horizontal.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-poll-vertical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-root-variable.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-rss.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-share-nodes.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-up-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-virus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/square.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/staff-snake.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/stairs.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/stamp.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/stapler.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/star-and-crescent.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/star-half-stroke.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/star-half.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/star-of-david.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/star-of-life.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/star.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/sterling-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/stethoscope.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/stop.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/stopwatch-20.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/stopwatch.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/store-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/store.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/street-view.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/strikethrough.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/stroopwafel.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/subscript.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/suitcase-medical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/suitcase-rolling.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/suitcase.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/sun-plant-wilt.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/sun.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/superscript.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/swatchbook.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/synagogue.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/syringe.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/t.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/table-cells-large.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/table-cells.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/table-columns.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/table-list.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/table-tennis-paddle-ball.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/table.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tablet-button.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tablet-screen-button.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tablet.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tablets.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tachograph-digital.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tag.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tags.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tape.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tarp-droplet.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tarp.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/taxi.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/teeth-open.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/teeth.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/temperature-arrow-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/temperature-arrow-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/temperature-empty.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/temperature-full.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/temperature-half.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/temperature-high.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/temperature-low.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/temperature-quarter.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/temperature-three-quarters.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tenge-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tent-arrow-down-to-line.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tent-arrow-left-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tent-arrow-turn-left.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tent-arrows-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tent.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tents.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/terminal.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/text-height.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/text-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/text-width.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/thermometer.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/thumbs-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/thumbs-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/thumbtack.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ticket-simple.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/ticket.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/timeline.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/toggle-off.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/toggle-on.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/toilet-paper-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/toilet-paper.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/toilet-portable.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/toilet.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/toilets-portable.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/toolbox.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tooth.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/torii-gate.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tornado.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tower-broadcast.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tower-cell.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tower-observation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tractor.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/trademark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/traffic-light.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/trailer.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/train-subway.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/train-tram.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/train.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/transgender.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/trash-arrow-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/trash-can-arrow-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/trash-can.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/trash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tree-city.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tree.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/triangle-exclamation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/trophy.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/trowel-bricks.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/trowel.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/truck-arrow-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/truck-droplet.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/truck-fast.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/truck-field-un.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/truck-field.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/truck-front.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/truck-medical.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/truck-monster.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/truck-moving.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/truck-pickup.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/truck-plane.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/truck-ramp-box.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/truck.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tty.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/turkish-lira-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/turn-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/turn-up.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/tv.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/u.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/umbrella-beach.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/umbrella.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/underline.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/universal-access.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/unlock-keyhole.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/unlock.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/up-down-left-right.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/up-down.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/up-long.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/up-right-and-down-left-from-center.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/up-right-from-square.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/upload.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-astronaut.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-clock.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-doctor.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-gear.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-graduate.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-group.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-injured.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-large-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-large.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-lock.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-minus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-ninja.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-nurse.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-pen.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-plus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-secret.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-shield.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-tag.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-tie.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/user.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/users-between-lines.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/users-gear.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/users-line.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/users-rays.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/users-rectangle.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/users-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/users-viewfinder.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/users.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/utensils.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/v.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/van-shuttle.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/vault.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/vector-square.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/venus-double.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/venus-mars.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/venus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/vest-patches.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/vest.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/vial-circle-check.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/vial-virus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/vial.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/vials.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/video-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/video.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/vihara.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/virus-covid-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/virus-covid.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/virus-slash.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/virus.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/viruses.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/voicemail.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/volcano.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/volleyball.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/volume-high.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/volume-low.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/volume-off.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/volume-xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/vr-cardboard.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/w.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/walkie-talkie.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/wallet.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/wand-magic-sparkles.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/wand-magic.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/wand-sparkles.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/warehouse.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/water-ladder.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/water.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/wave-square.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/weight-hanging.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/weight-scale.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/wheat-awn-circle-exclamation.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/wheat-awn.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/wheelchair-move.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/wheelchair.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/whiskey-glass.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/wifi.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/wind.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/window-maximize.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/window-minimize.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/window-restore.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/wine-bottle.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/wine-glass-empty.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/wine-glass.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/won-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/worm.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/wrench.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/x-ray.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/x.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/xmark.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/xmarks-lines.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/y.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/yen-sign.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/yin-yang.svg","src/repostajes/static/plugins/fontawesome/svgs/solid/z.svg","src/repostajes/static/plugins/fontawesome/webfonts/fa-brands-400.ttf","src/repostajes/static/plugins/fontawesome/webfonts/fa-brands-400.woff2","src/repostajes/static/plugins/fontawesome/webfonts/fa-regular-400.ttf","src/repostajes/static/plugins/fontawesome/webfonts/fa-regular-400.woff2","src/repostajes/static/plugins/fontawesome/webfonts/fa-solid-900.ttf","src/repostajes/static/plugins/fontawesome/webfonts/fa-solid-900.woff2","src/repostajes/static/plugins/fontawesome/webfonts/fa-v4compatibility.ttf","src/repostajes/static/plugins/fontawesome/webfonts/fa-v4compatibility.woff2","src/repostajes/static/plugins/popper.min.js","src/repostajes/static/scss/app/_app.scss","src/repostajes/static/scss/app/_auth.scss","src/repostajes/static/scss/app/_base.scss","src/repostajes/static/scss/app/_header.scss","src/repostajes/static/scss/app/_mixins.scss","src/repostajes/static/scss/app/_sidepanel.scss","src/repostajes/static/scss/app/styles.scss","src/repostajes/static/scss/bootstrap/scss/_accordion.scss","src/repostajes/static/scss/bootstrap/scss/_alert.scss","src/repostajes/static/scss/bootstrap/scss/_badge.scss","src/repostajes/static/scss/bootstrap/scss/_breadcrumb.scss","src/repostajes/static/scss/bootstrap/scss/_button-group.scss","src/repostajes/static/scss/bootstrap/scss/_buttons.scss","src/repostajes/static/scss/bootstrap/scss/_card.scss","src/repostajes/static/scss/bootstrap/scss/_carousel.scss","src/repostajes/static/scss/bootstrap/scss/_close.scss","src/repostajes/static/scss/bootstrap/scss/_containers.scss","src/repostajes/static/scss/bootstrap/scss/_dropdown.scss","src/repostajes/static/scss/bootstrap/scss/_forms.scss","src/repostajes/static/scss/bootstrap/scss/_functions.scss","src/repostajes/static/scss/bootstrap/scss/_grid.scss","src/repostajes/static/scss/bootstrap/scss/_helpers.scss","src/repostajes/static/scss/bootstrap/scss/_images.scss","src/repostajes/static/scss/bootstrap/scss/_list-group.scss","src/repostajes/static/scss/bootstrap/scss/_maps.scss","src/repostajes/static/scss/bootstrap/scss/_mixins.scss","src/repostajes/static/scss/bootstrap/scss/_modal.scss","src/repostajes/static/scss/bootstrap/scss/_nav.scss","src/repostajes/static/scss/bootstrap/scss/_navbar.scss","src/repostajes/static/scss/bootstrap/scss/_offcanvas.scss","src/repostajes/static/scss/bootstrap/scss/_pagination.scss","src/repostajes/static/scss/bootstrap/scss/_placeholders.scss","src/repostajes/static/scss/bootstrap/scss/_popover.scss","src/repostajes/static/scss/bootstrap/scss/_progress.scss","src/repostajes/static/scss/bootstrap/scss/_reboot.scss","src/repostajes/static/scss/bootstrap/scss/_root.scss","src/repostajes/static/scss/bootstrap/scss/_spinners.scss","src/repostajes/static/scss/bootstrap/scss/_tables.scss","src/repostajes/static/scss/bootstrap/scss/_toasts.scss","src/repostajes/static/scss/bootstrap/scss/_tooltip.scss","src/repostajes/static/scss/bootstrap/scss/_transitions.scss","src/repostajes/static/scss/bootstrap/scss/_type.scss","src/repostajes/static/scss/bootstrap/scss/_utilities.scss","src/repostajes/static/scss/bootstrap/scss/_variables-dark.scss","src/repostajes/static/scss/bootstrap/scss/_variables.scss","src/repostajes/static/scss/bootstrap/scss/bootstrap-grid.scss","src/repostajes/static/scss/bootstrap/scss/bootstrap-reboot.scss","src/repostajes/static/scss/bootstrap/scss/bootstrap-utilities.scss","src/repostajes/static/scss/bootstrap/scss/bootstrap.scss","src/repostajes/static/scss/bootstrap/scss/forms/_floating-labels.scss","src/repostajes/static/scss/bootstrap/scss/forms/_form-check.scss","src/repostajes/static/scss/bootstrap/scss/forms/_form-control.scss","src/repostajes/static/scss/bootstrap/scss/forms/_form-range.scss","src/repostajes/static/scss/bootstrap/scss/forms/_form-select.scss","src/repostajes/static/scss/bootstrap/scss/forms/_form-text.scss","src/repostajes/static/scss/bootstrap/scss/forms/_input-group.scss","src/repostajes/static/scss/bootstrap/scss/forms/_labels.scss","src/repostajes/static/scss/bootstrap/scss/forms/_validation.scss","src/repostajes/static/scss/bootstrap/scss/helpers/_clearfix.scss","src/repostajes/static/scss/bootstrap/scss/helpers/_color-bg.scss","src/repostajes/static/scss/bootstrap/scss/helpers/_colored-links.scss","src/repostajes/static/scss/bootstrap/scss/helpers/_focus-ring.scss","src/repostajes/static/scss/bootstrap/scss/helpers/_icon-link.scss","src/repostajes/static/scss/bootstrap/scss/helpers/_position.scss","src/repostajes/static/scss/bootstrap/scss/helpers/_ratio.scss","src/repostajes/static/scss/bootstrap/scss/helpers/_stacks.scss","src/repostajes/static/scss/bootstrap/scss/helpers/_stretched-link.scss","src/repostajes/static/scss/bootstrap/scss/helpers/_text-truncation.scss","src/repostajes/static/scss/bootstrap/scss/helpers/_visually-hidden.scss","src/repostajes/static/scss/bootstrap/scss/helpers/_vr.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_alert.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_backdrop.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_banner.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_border-radius.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_box-shadow.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_breakpoints.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_buttons.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_caret.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_clearfix.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_color-mode.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_color-scheme.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_container.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_deprecate.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_forms.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_gradients.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_grid.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_image.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_list-group.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_lists.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_pagination.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_reset-text.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_resize.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_table-variants.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_text-truncate.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_transition.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_utilities.scss","src/repostajes/static/scss/bootstrap/scss/mixins/_visually-hidden.scss","src/repostajes/static/scss/bootstrap/scss/tests/jasmine.js","src/repostajes/static/scss/bootstrap/scss/tests/mixins/_color-modes.test.scss","src/repostajes/static/scss/bootstrap/scss/tests/mixins/_media-query-color-mode-full.test.scss","src/repostajes/static/scss/bootstrap/scss/tests/mixins/_utilities.test.scss","src/repostajes/static/scss/bootstrap/scss/tests/sass-true/register.js","src/repostajes/static/scss/bootstrap/scss/tests/sass-true/runner.js","src/repostajes/static/scss/bootstrap/scss/tests/utilities/_api.test.scss","src/repostajes/static/scss/bootstrap/scss/utilities/_api.scss","src/repostajes/static/scss/bootstrap/scss/vendor/_rfs.scss","src/repostajes/static/scss/portal.scss","src/repostajes/templatetags/mi_filtro.py","src/repostajes/tests.py","src/repostajes/urls.py","src/repostajes/views.py","src/templates/repostajes/_menu-repostajes.html","src/templates/repostajes/detalle_repostaje.html","src/templates/repostajes/detalle_vehiculo.html","src/templates/repostajes/form_repostaje.html","src/templates/repostajes/form_vehiculo.html","src/templates/repostajes/index.html","src/templates/repostajes/lista_repostajes.html","src/templates/repostajes/lista_vehiculos.html"],"removed":[],"modified":[]},"repository":{"id":2,"owner":{"id":1,"login":"creylopez","login_name":"","source_id":0,"full_name":"","email":"creylopez@yahoo.es","avatar_url":"https://gitserver.reymota.es/avatars/a42d50374d86f5690869659b19ecdd4b","html_url":"https://gitserver.reymota.es/creylopez","language":"","is_admin":false,"last_login":"0001-01-01T00:00:00Z","created":"2026-01-27T07:08:24Z","restricted":false,"active":false,"prohibit_login":false,"location":"","pronouns":"","website":"","description":"","visibility":"public","followers_count":0,"following_count":0,"starred_repos_count":0,"username":"creylopez"},"name":"misfinanzas","full_name":"creylopez/misfinanzas","description":"","empty":false,"private":false,"fork":false,"template":false,"parent":null,"mirror":false,"size":13837,"language":"","languages_url":"https://gitserver.reymota.es/api/v1/repos/creylopez/misfinanzas/languages","html_url":"https://gitserver.reymota.es/creylopez/misfinanzas","url":"https://gitserver.reymota.es/api/v1/repos/creylopez/misfinanzas","link":"","ssh_url":"ssh://git@gitserver.reymota.es/creylopez/misfinanzas.git","clone_url":"https://gitserver.reymota.es/creylopez/misfinanzas.git","original_url":"https://gitserver-vm.reymota.es/creylopez/misfinanzas.git","website":"","stars_count":0,"forks_count":0,"watchers_count":1,"open_issues_count":0,"open_pr_counter":0,"release_counter":0,"default_branch":"main","archived":false,"created_at":"2026-01-27T07:11:03Z","updated_at":"2026-01-27T19:11:14Z","archived_at":"1970-01-01T00:00:00Z","permissions":{"admin":true,"push":true,"pull":true},"has_issues":true,"internal_tracker":{"enable_time_tracker":true,"allow_only_contributors_to_track_time":true,"enable_issue_dependencies":true},"has_wiki":true,"wiki_branch":"main","globally_editable_wiki":false,"has_pull_requests":true,"has_projects":true,"has_releases":true,"has_packages":true,"has_actions":true,"ignore_whitespace_conflicts":false,"allow_merge_commits":true,"allow_rebase":true,"allow_rebase_explicit":true,"allow_squash_merge":true,"allow_fast_forward_only_merge":true,"allow_rebase_update":true,"default_delete_branch_after_merge":false,"default_merge_style":"merge","default_allow_maintainer_edit":false,"default_update_style":"merge","avatar_url":"","internal":false,"mirror_interval":"","object_format_name":"sha1","mirror_updated":"0001-01-01T00:00:00Z","repo_transfer":null,"topics":[]},"pusher":{"id":1,"login":"creylopez","login_name":"","source_id":0,"full_name":"","email":"creylopez@noreply.localhost","avatar_url":"https://gitserver.reymota.es/avatars/a42d50374d86f5690869659b19ecdd4b","html_url":"https://gitserver.reymota.es/creylopez","language":"","is_admin":false,"last_login":"0001-01-01T00:00:00Z","created":"2026-01-27T07:08:24Z","restricted":false,"active":false,"prohibit_login":false,"location":"","pronouns":"","website":"","description":"","visibility":"public","followers_count":0,"following_count":0,"starred_repos_count":0,"username":"creylopez"},"sender":{"id":1,"login":"creylopez","login_name":"","source_id":0,"full_name":"","email":"creylopez@noreply.localhost","avatar_url":"https://gitserver.reymota.es/avatars/a42d50374d86f5690869659b19ecdd4b","html_url":"https://gitserver.reymota.es/creylopez","language":"","is_admin":false,"last_login":"0001-01-01T00:00:00Z","created":"2026-01-27T07:08:24Z","restricted":false,"active":false,"prohibit_login":false,"location":"","pronouns":"","website":"","description":"","visibility":"public","followers_count":0,"following_count":0,"starred_repos_count":0,"username":"creylopez"}}	push	3	2	0	1769541312	0	1769541205	1769541312	f
7	Añado secreto-db a Jenkinsfile	2	1	demo.yaml	7	1	0	refs/heads/main	ded3fb66e20704b40af854e904242ea5958054e0	f	f	0	push	{"ref":"refs/heads/main","before":"179baf4b0301f66347f950bf6c7775687b1513f7","after":"ded3fb66e20704b40af854e904242ea5958054e0","compare_url":"https://gitserver.reymota.es/creylopez/misfinanzas/compare/179baf4b0301f66347f950bf6c7775687b1513f7...ded3fb66e20704b40af854e904242ea5958054e0","commits":[{"id":"ded3fb66e20704b40af854e904242ea5958054e0","message":"Añado secreto-db a Jenkinsfile\\n","url":"https://gitserver.reymota.es/creylopez/misfinanzas/commit/ded3fb66e20704b40af854e904242ea5958054e0","author":{"name":"Celestino Rey","email":"creylopez@yahoo.es","username":"creylopez"},"committer":{"name":"Celestino Rey","email":"creylopez@yahoo.es","username":"creylopez"},"verification":null,"timestamp":"2026-01-27T17:54:39Z","added":[],"removed":[],"modified":["Jenkinsfile"]},{"id":"ac44899a4c719bbde581a74f20422447a836821a","message":"Coloco bien envFrom\\n","url":"https://gitserver.reymota.es/creylopez/misfinanzas/commit/ac44899a4c719bbde581a74f20422447a836821a","author":{"name":"creylopez","email":"creylopez@yahoo.es","username":"creylopez"},"committer":{"name":"creylopez","email":"creylopez@yahoo.es","username":"creylopez"},"verification":null,"timestamp":"2026-01-27T17:51:31Z","added":[],"removed":[],"modified":["K8S/finanzas-deployment.yaml"]},{"id":"41716fc7f55ffb2b1713753728413b2492b30ef3","message":"Añado secreto especifico para la password de Postgres\\n","url":"https://gitserver.reymota.es/creylopez/misfinanzas/commit/41716fc7f55ffb2b1713753728413b2492b30ef3","author":{"name":"creylopez","email":"creylopez@yahoo.es","username":"creylopez"},"committer":{"name":"creylopez","email":"creylopez@yahoo.es","username":"creylopez"},"verification":null,"timestamp":"2026-01-27T17:49:18Z","added":[],"removed":[],"modified":["K8S/Makefile"]},{"id":"5545a920b482f93cdc8db4c09d97dc9118ff5bcf","message":"Añado targets para instanciar la base de datos\\n","url":"https://gitserver.reymota.es/creylopez/misfinanzas/commit/5545a920b482f93cdc8db4c09d97dc9118ff5bcf","author":{"name":"creylopez","email":"creylopez@yahoo.es","username":"creylopez"},"committer":{"name":"creylopez","email":"creylopez@yahoo.es","username":"creylopez"},"verification":null,"timestamp":"2026-01-27T17:45:21Z","added":[],"removed":[],"modified":["K8S/Makefile"]},{"id":"505358a4d81fcb14e82a2bcf6cb76c430c887352","message":"Añado secreto para postgresql\\n","url":"https://gitserver.reymota.es/creylopez/misfinanzas/commit/505358a4d81fcb14e82a2bcf6cb76c430c887352","author":{"name":"Celestino Rey","email":"creylopez@yahoo.es","username":"creylopez"},"committer":{"name":"Celestino Rey","email":"creylopez@yahoo.es","username":"creylopez"},"verification":null,"timestamp":"2026-01-27T07:57:21Z","added":["K8S/secreto-db.yaml"],"removed":[],"modified":["K8S/Makefile","K8S/finanzas-deployment.yaml"]}],"total_commits":0,"head_commit":{"id":"ded3fb66e20704b40af854e904242ea5958054e0","message":"Añado secreto-db a Jenkinsfile\\n","url":"https://gitserver.reymota.es/creylopez/misfinanzas/commit/ded3fb66e20704b40af854e904242ea5958054e0","author":{"name":"Celestino Rey","email":"creylopez@yahoo.es","username":"creylopez"},"committer":{"name":"Celestino Rey","email":"creylopez@yahoo.es","username":"creylopez"},"verification":null,"timestamp":"2026-01-27T17:54:39Z","added":[],"removed":[],"modified":["Jenkinsfile"]},"repository":{"id":2,"owner":{"id":1,"login":"creylopez","login_name":"","source_id":0,"full_name":"","email":"creylopez@yahoo.es","avatar_url":"https://gitserver.reymota.es/avatars/a42d50374d86f5690869659b19ecdd4b","html_url":"https://gitserver.reymota.es/creylopez","language":"","is_admin":false,"last_login":"0001-01-01T00:00:00Z","created":"2026-01-27T07:08:24Z","restricted":false,"active":false,"prohibit_login":false,"location":"","pronouns":"","website":"","description":"","visibility":"public","followers_count":0,"following_count":0,"starred_repos_count":0,"username":"creylopez"},"name":"misfinanzas","full_name":"creylopez/misfinanzas","description":"","empty":false,"private":false,"fork":false,"template":false,"parent":null,"mirror":false,"size":13837,"language":"","languages_url":"https://gitserver.reymota.es/api/v1/repos/creylopez/misfinanzas/languages","html_url":"https://gitserver.reymota.es/creylopez/misfinanzas","url":"https://gitserver.reymota.es/api/v1/repos/creylopez/misfinanzas","link":"","ssh_url":"ssh://git@gitserver.reymota.es/creylopez/misfinanzas.git","clone_url":"https://gitserver.reymota.es/creylopez/misfinanzas.git","original_url":"https://gitserver-vm.reymota.es/creylopez/misfinanzas.git","website":"","stars_count":0,"forks_count":0,"watchers_count":1,"open_issues_count":0,"open_pr_counter":0,"release_counter":0,"default_branch":"main","archived":false,"created_at":"2026-01-27T07:11:03Z","updated_at":"2026-01-27T17:54:44Z","archived_at":"1970-01-01T00:00:00Z","permissions":{"admin":true,"push":true,"pull":true},"has_issues":true,"internal_tracker":{"enable_time_tracker":true,"allow_only_contributors_to_track_time":true,"enable_issue_dependencies":true},"has_wiki":true,"wiki_branch":"main","globally_editable_wiki":false,"has_pull_requests":true,"has_projects":true,"has_releases":true,"has_packages":true,"has_actions":true,"ignore_whitespace_conflicts":false,"allow_merge_commits":true,"allow_rebase":true,"allow_rebase_explicit":true,"allow_squash_merge":true,"allow_fast_forward_only_merge":true,"allow_rebase_update":true,"default_delete_branch_after_merge":false,"default_merge_style":"merge","default_allow_maintainer_edit":false,"default_update_style":"merge","avatar_url":"","internal":false,"mirror_interval":"","object_format_name":"sha1","mirror_updated":"0001-01-01T00:00:00Z","repo_transfer":null,"topics":[]},"pusher":{"id":1,"login":"creylopez","login_name":"","source_id":0,"full_name":"","email":"creylopez@noreply.localhost","avatar_url":"https://gitserver.reymota.es/avatars/a42d50374d86f5690869659b19ecdd4b","html_url":"https://gitserver.reymota.es/creylopez","language":"","is_admin":false,"last_login":"0001-01-01T00:00:00Z","created":"2026-01-27T07:08:24Z","restricted":false,"active":false,"prohibit_login":false,"location":"","pronouns":"","website":"","description":"","visibility":"public","followers_count":0,"following_count":0,"starred_repos_count":0,"username":"creylopez"},"sender":{"id":1,"login":"creylopez","login_name":"","source_id":0,"full_name":"","email":"creylopez@noreply.localhost","avatar_url":"https://gitserver.reymota.es/avatars/a42d50374d86f5690869659b19ecdd4b","html_url":"https://gitserver.reymota.es/creylopez","language":"","is_admin":false,"last_login":"0001-01-01T00:00:00Z","created":"2026-01-27T07:08:24Z","restricted":false,"active":false,"prohibit_login":false,"location":"","pronouns":"","website":"","description":"","visibility":"public","followers_count":0,"following_count":0,"starred_repos_count":0,"username":"creylopez"}}	push	3	2	0	1769671051	0	1769541059	1769671051	f
6	Añado secreto-db a Jenkinsfile	2	1	demo.yaml	6	1	0	refs/heads/cloudnative	ded3fb66e20704b40af854e904242ea5958054e0	f	f	0	push	{"ref":"refs/heads/cloudnative","before":"ac44899a4c719bbde581a74f20422447a836821a","after":"ded3fb66e20704b40af854e904242ea5958054e0","compare_url":"https://gitserver.reymota.es/creylopez/misfinanzas/compare/ac44899a4c719bbde581a74f20422447a836821a...ded3fb66e20704b40af854e904242ea5958054e0","commits":[{"id":"ded3fb66e20704b40af854e904242ea5958054e0","message":"Añado secreto-db a Jenkinsfile\\n","url":"https://gitserver.reymota.es/creylopez/misfinanzas/commit/ded3fb66e20704b40af854e904242ea5958054e0","author":{"name":"Celestino Rey","email":"creylopez@yahoo.es","username":"creylopez"},"committer":{"name":"Celestino Rey","email":"creylopez@yahoo.es","username":"creylopez"},"verification":null,"timestamp":"2026-01-27T17:54:39Z","added":[],"removed":[],"modified":["Jenkinsfile"]}],"total_commits":0,"head_commit":{"id":"ded3fb66e20704b40af854e904242ea5958054e0","message":"Añado secreto-db a Jenkinsfile\\n","url":"https://gitserver.reymota.es/creylopez/misfinanzas/commit/ded3fb66e20704b40af854e904242ea5958054e0","author":{"name":"Celestino Rey","email":"creylopez@yahoo.es","username":"creylopez"},"committer":{"name":"Celestino Rey","email":"creylopez@yahoo.es","username":"creylopez"},"verification":null,"timestamp":"2026-01-27T17:54:39Z","added":[],"removed":[],"modified":["Jenkinsfile"]},"repository":{"id":2,"owner":{"id":1,"login":"creylopez","login_name":"","source_id":0,"full_name":"","email":"creylopez@yahoo.es","avatar_url":"https://gitserver.reymota.es/avatars/a42d50374d86f5690869659b19ecdd4b","html_url":"https://gitserver.reymota.es/creylopez","language":"","is_admin":false,"last_login":"0001-01-01T00:00:00Z","created":"2026-01-27T07:08:24Z","restricted":false,"active":false,"prohibit_login":false,"location":"","pronouns":"","website":"","description":"","visibility":"public","followers_count":0,"following_count":0,"starred_repos_count":0,"username":"creylopez"},"name":"misfinanzas","full_name":"creylopez/misfinanzas","description":"","empty":false,"private":false,"fork":false,"template":false,"parent":null,"mirror":false,"size":13835,"language":"","languages_url":"https://gitserver.reymota.es/api/v1/repos/creylopez/misfinanzas/languages","html_url":"https://gitserver.reymota.es/creylopez/misfinanzas","url":"https://gitserver.reymota.es/api/v1/repos/creylopez/misfinanzas","link":"","ssh_url":"ssh://git@gitserver.reymota.es/creylopez/misfinanzas.git","clone_url":"https://gitserver.reymota.es/creylopez/misfinanzas.git","original_url":"https://gitserver-vm.reymota.es/creylopez/misfinanzas.git","website":"","stars_count":0,"forks_count":0,"watchers_count":1,"open_issues_count":0,"open_pr_counter":0,"release_counter":0,"default_branch":"main","archived":false,"created_at":"2026-01-27T07:11:03Z","updated_at":"2026-01-27T17:51:32Z","archived_at":"1970-01-01T00:00:00Z","permissions":{"admin":true,"push":true,"pull":true},"has_issues":true,"internal_tracker":{"enable_time_tracker":true,"allow_only_contributors_to_track_time":true,"enable_issue_dependencies":true},"has_wiki":true,"wiki_branch":"main","globally_editable_wiki":false,"has_pull_requests":true,"has_projects":true,"has_releases":true,"has_packages":true,"has_actions":true,"ignore_whitespace_conflicts":false,"allow_merge_commits":true,"allow_rebase":true,"allow_rebase_explicit":true,"allow_squash_merge":true,"allow_fast_forward_only_merge":true,"allow_rebase_update":true,"default_delete_branch_after_merge":false,"default_merge_style":"merge","default_allow_maintainer_edit":false,"default_update_style":"merge","avatar_url":"","internal":false,"mirror_interval":"","object_format_name":"sha1","mirror_updated":"0001-01-01T00:00:00Z","repo_transfer":null,"topics":[]},"pusher":{"id":1,"login":"creylopez","login_name":"","source_id":0,"full_name":"","email":"creylopez@noreply.localhost","avatar_url":"https://gitserver.reymota.es/avatars/a42d50374d86f5690869659b19ecdd4b","html_url":"https://gitserver.reymota.es/creylopez","language":"","is_admin":false,"last_login":"0001-01-01T00:00:00Z","created":"2026-01-27T07:08:24Z","restricted":false,"active":false,"prohibit_login":false,"location":"","pronouns":"","website":"","description":"","visibility":"public","followers_count":0,"following_count":0,"starred_repos_count":0,"username":"creylopez"},"sender":{"id":1,"login":"creylopez","login_name":"","source_id":0,"full_name":"","email":"creylopez@noreply.localhost","avatar_url":"https://gitserver.reymota.es/avatars/a42d50374d86f5690869659b19ecdd4b","html_url":"https://gitserver.reymota.es/creylopez","language":"","is_admin":false,"last_login":"0001-01-01T00:00:00Z","created":"2026-01-27T07:08:24Z","restricted":false,"active":false,"prohibit_login":false,"location":"","pronouns":"","website":"","description":"","visibility":"public","followers_count":0,"following_count":0,"starred_repos_count":0,"username":"creylopez"}}	push	3	2	0	1769627265	0	1769536484	1769627265	f
9	Actualizo settings	2	1	demo.yaml	9	1	0	refs/heads/repostajes	0890ef83e7db7c1a4862b9bc352b00797565dfeb	f	f	0	push	{"ref":"refs/heads/repostajes","before":"1f85b829ef201b33b4af1c0827ab40e7be07bb65","after":"0890ef83e7db7c1a4862b9bc352b00797565dfeb","compare_url":"https://gitserver.reymota.es/creylopez/misfinanzas/compare/1f85b829ef201b33b4af1c0827ab40e7be07bb65...0890ef83e7db7c1a4862b9bc352b00797565dfeb","commits":[{"id":"0890ef83e7db7c1a4862b9bc352b00797565dfeb","message":"Actualizo settings\\n","url":"https://gitserver.reymota.es/creylopez/misfinanzas/commit/0890ef83e7db7c1a4862b9bc352b00797565dfeb","author":{"name":"Celestino Rey","email":"creylopez@yahoo.es","username":"creylopez"},"committer":{"name":"Celestino Rey","email":"creylopez@yahoo.es","username":"creylopez"},"verification":null,"timestamp":"2026-01-27T19:15:03Z","added":[],"removed":[],"modified":["src/misfinanzas/settings.py"]}],"total_commits":0,"head_commit":{"id":"0890ef83e7db7c1a4862b9bc352b00797565dfeb","message":"Actualizo settings\\n","url":"https://gitserver.reymota.es/creylopez/misfinanzas/commit/0890ef83e7db7c1a4862b9bc352b00797565dfeb","author":{"name":"Celestino Rey","email":"creylopez@yahoo.es","username":"creylopez"},"committer":{"name":"Celestino Rey","email":"creylopez@yahoo.es","username":"creylopez"},"verification":null,"timestamp":"2026-01-27T19:15:03Z","added":[],"removed":[],"modified":["src/misfinanzas/settings.py"]},"repository":{"id":2,"owner":{"id":1,"login":"creylopez","login_name":"","source_id":0,"full_name":"","email":"creylopez@yahoo.es","avatar_url":"https://gitserver.reymota.es/avatars/a42d50374d86f5690869659b19ecdd4b","html_url":"https://gitserver.reymota.es/creylopez","language":"","is_admin":false,"last_login":"0001-01-01T00:00:00Z","created":"2026-01-27T07:08:24Z","restricted":false,"active":false,"prohibit_login":false,"location":"","pronouns":"","website":"","description":"","visibility":"public","followers_count":0,"following_count":0,"starred_repos_count":0,"username":"creylopez"},"name":"misfinanzas","full_name":"creylopez/misfinanzas","description":"","empty":false,"private":false,"fork":false,"template":false,"parent":null,"mirror":false,"size":20440,"language":"","languages_url":"https://gitserver.reymota.es/api/v1/repos/creylopez/misfinanzas/languages","html_url":"https://gitserver.reymota.es/creylopez/misfinanzas","url":"https://gitserver.reymota.es/api/v1/repos/creylopez/misfinanzas","link":"","ssh_url":"ssh://git@gitserver.reymota.es/creylopez/misfinanzas.git","clone_url":"https://gitserver.reymota.es/creylopez/misfinanzas.git","original_url":"https://gitserver-vm.reymota.es/creylopez/misfinanzas.git","website":"","stars_count":0,"forks_count":0,"watchers_count":1,"open_issues_count":0,"open_pr_counter":0,"release_counter":0,"default_branch":"main","archived":false,"created_at":"2026-01-27T07:11:03Z","updated_at":"2026-01-27T19:13:25Z","archived_at":"1970-01-01T00:00:00Z","permissions":{"admin":true,"push":true,"pull":true},"has_issues":true,"internal_tracker":{"enable_time_tracker":true,"allow_only_contributors_to_track_time":true,"enable_issue_dependencies":true},"has_wiki":true,"wiki_branch":"main","globally_editable_wiki":false,"has_pull_requests":true,"has_projects":true,"has_releases":true,"has_packages":true,"has_actions":true,"ignore_whitespace_conflicts":false,"allow_merge_commits":true,"allow_rebase":true,"allow_rebase_explicit":true,"allow_squash_merge":true,"allow_fast_forward_only_merge":true,"allow_rebase_update":true,"default_delete_branch_after_merge":false,"default_merge_style":"merge","default_allow_maintainer_edit":false,"default_update_style":"merge","avatar_url":"","internal":false,"mirror_interval":"","object_format_name":"sha1","mirror_updated":"0001-01-01T00:00:00Z","repo_transfer":null,"topics":[]},"pusher":{"id":1,"login":"creylopez","login_name":"","source_id":0,"full_name":"","email":"creylopez@noreply.localhost","avatar_url":"https://gitserver.reymota.es/avatars/a42d50374d86f5690869659b19ecdd4b","html_url":"https://gitserver.reymota.es/creylopez","language":"","is_admin":false,"last_login":"0001-01-01T00:00:00Z","created":"2026-01-27T07:08:24Z","restricted":false,"active":false,"prohibit_login":false,"location":"","pronouns":"","website":"","description":"","visibility":"public","followers_count":0,"following_count":0,"starred_repos_count":0,"username":"creylopez"},"sender":{"id":1,"login":"creylopez","login_name":"","source_id":0,"full_name":"","email":"creylopez@noreply.localhost","avatar_url":"https://gitserver.reymota.es/avatars/a42d50374d86f5690869659b19ecdd4b","html_url":"https://gitserver.reymota.es/creylopez","language":"","is_admin":false,"last_login":"0001-01-01T00:00:00Z","created":"2026-01-27T07:08:24Z","restricted":false,"active":false,"prohibit_login":false,"location":"","pronouns":"","website":"","description":"","visibility":"public","followers_count":0,"following_count":0,"starred_repos_count":0,"username":"creylopez"}}	push	3	2	0	1769671052	0	1769541312	1769671052	f
10	Añado db finanzas	2	1	demo.yaml	10	1	0	refs/heads/repostajes	f72ef159771986051cddfbd9efefa00780215836	f	f	0	push	{"ref":"refs/heads/repostajes","before":"0890ef83e7db7c1a4862b9bc352b00797565dfeb","after":"f72ef159771986051cddfbd9efefa00780215836","compare_url":"https://gitserver.reymota.es/creylopez/misfinanzas/compare/0890ef83e7db7c1a4862b9bc352b00797565dfeb...f72ef159771986051cddfbd9efefa00780215836","commits":[{"id":"f72ef159771986051cddfbd9efefa00780215836","message":"Añado db finanzas\\n","url":"https://gitserver.reymota.es/creylopez/misfinanzas/commit/f72ef159771986051cddfbd9efefa00780215836","author":{"name":"Celestino Rey","email":"creylopez@yahoo.es","username":"creylopez"},"committer":{"name":"Celestino Rey","email":"creylopez@yahoo.es","username":"creylopez"},"verification":null,"timestamp":"2026-01-29T09:55:59Z","added":["K8S/finanzas-db.yaml"],"removed":[],"modified":[]}],"total_commits":0,"head_commit":{"id":"f72ef159771986051cddfbd9efefa00780215836","message":"Añado db finanzas\\n","url":"https://gitserver.reymota.es/creylopez/misfinanzas/commit/f72ef159771986051cddfbd9efefa00780215836","author":{"name":"Celestino Rey","email":"creylopez@yahoo.es","username":"creylopez"},"committer":{"name":"Celestino Rey","email":"creylopez@yahoo.es","username":"creylopez"},"verification":null,"timestamp":"2026-01-29T09:55:59Z","added":["K8S/finanzas-db.yaml"],"removed":[],"modified":[]},"repository":{"id":2,"owner":{"id":1,"login":"creylopez","login_name":"","source_id":0,"full_name":"","email":"creylopez@yahoo.es","avatar_url":"https://gitserver.reymota.es/avatars/a42d50374d86f5690869659b19ecdd4b","html_url":"https://gitserver.reymota.es/creylopez","language":"","is_admin":false,"last_login":"0001-01-01T00:00:00Z","created":"2026-01-27T07:08:24Z","restricted":false,"active":false,"prohibit_login":false,"location":"","pronouns":"","website":"","description":"","visibility":"public","followers_count":0,"following_count":0,"starred_repos_count":0,"username":"creylopez"},"name":"misfinanzas","full_name":"creylopez/misfinanzas","description":"","empty":false,"private":false,"fork":false,"template":false,"parent":null,"mirror":false,"size":20444,"language":"","languages_url":"https://gitserver.reymota.es/api/v1/repos/creylopez/misfinanzas/languages","html_url":"https://gitserver.reymota.es/creylopez/misfinanzas","url":"https://gitserver.reymota.es/api/v1/repos/creylopez/misfinanzas","link":"","ssh_url":"ssh://git@gitserver.reymota.es/creylopez/misfinanzas.git","clone_url":"https://gitserver.reymota.es/creylopez/misfinanzas.git","original_url":"https://gitserver-vm.reymota.es/creylopez/misfinanzas.git","website":"","stars_count":0,"forks_count":0,"watchers_count":1,"open_issues_count":0,"open_pr_counter":0,"release_counter":0,"default_branch":"main","archived":false,"created_at":"2026-01-27T07:11:03Z","updated_at":"2026-01-29T07:17:32Z","archived_at":"1970-01-01T00:00:00Z","permissions":{"admin":true,"push":true,"pull":true},"has_issues":true,"internal_tracker":{"enable_time_tracker":true,"allow_only_contributors_to_track_time":true,"enable_issue_dependencies":true},"has_wiki":true,"wiki_branch":"main","globally_editable_wiki":false,"has_pull_requests":true,"has_projects":true,"has_releases":true,"has_packages":true,"has_actions":true,"ignore_whitespace_conflicts":false,"allow_merge_commits":true,"allow_rebase":true,"allow_rebase_explicit":true,"allow_squash_merge":true,"allow_fast_forward_only_merge":true,"allow_rebase_update":true,"default_delete_branch_after_merge":false,"default_merge_style":"merge","default_allow_maintainer_edit":false,"default_update_style":"merge","avatar_url":"","internal":false,"mirror_interval":"","object_format_name":"sha1","mirror_updated":"0001-01-01T00:00:00Z","repo_transfer":null,"topics":[]},"pusher":{"id":1,"login":"creylopez","login_name":"","source_id":0,"full_name":"","email":"creylopez@noreply.localhost","avatar_url":"https://gitserver.reymota.es/avatars/a42d50374d86f5690869659b19ecdd4b","html_url":"https://gitserver.reymota.es/creylopez","language":"","is_admin":false,"last_login":"0001-01-01T00:00:00Z","created":"2026-01-27T07:08:24Z","restricted":false,"active":false,"prohibit_login":false,"location":"","pronouns":"","website":"","description":"","visibility":"public","followers_count":0,"following_count":0,"starred_repos_count":0,"username":"creylopez"},"sender":{"id":1,"login":"creylopez","login_name":"","source_id":0,"full_name":"","email":"creylopez@noreply.localhost","avatar_url":"https://gitserver.reymota.es/avatars/a42d50374d86f5690869659b19ecdd4b","html_url":"https://gitserver.reymota.es/creylopez","language":"","is_admin":false,"last_login":"0001-01-01T00:00:00Z","created":"2026-01-27T07:08:24Z","restricted":false,"active":false,"prohibit_login":false,"location":"","pronouns":"","website":"","description":"","visibility":"public","followers_count":0,"following_count":0,"starred_repos_count":0,"username":"creylopez"}}	push	5	1	0	0	0	1769680568	1769680568	f
\.


--
-- Data for Name: action_run_index; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.action_run_index (group_id, max_index) FROM stdin;
2	10
\.


--
-- Data for Name: action_run_job; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.action_run_job (id, run_id, repo_id, owner_id, commit_sha, is_fork_pull_request, name, attempt, workflow_payload, job_id, needs, runs_on, task_id, status, started, stopped, created, updated) FROM stdin;
1	1	2	1	e5f3dd10deed31923978fe975b9f210e4b92f70f	f	test	0	\\x226f6e223a205b707573685d0a6a6f62733a0a20202020746573743a0a20202020202020206e616d653a20746573740a202020202020202072756e732d6f6e3a207562756e74752d6c61746573740a202020202020202073746570733a0a2020202020202020202020202d2072756e3a206563686f20416c6c20476f6f640a	test	null	["ubuntu-latest"]	0	3	0	1769500644	1769498650	1769500644
2	2	2	1	505358a4d81fcb14e82a2bcf6cb76c430c887352	f	test	0	\\x226f6e223a205b707573685d0a6a6f62733a0a20202020746573743a0a20202020202020206e616d653a20746573740a202020202020202072756e732d6f6e3a207562756e74752d6c61746573740a202020202020202073746570733a0a2020202020202020202020202d2072756e3a206563686f20416c6c20476f6f640a	test	null	["ubuntu-latest"]	0	3	0	1769535922	1769500644	1769535922
3	3	2	1	5545a920b482f93cdc8db4c09d97dc9118ff5bcf	f	test	0	\\x226f6e223a205b707573685d0a6a6f62733a0a20202020746573743a0a20202020202020206e616d653a20746573740a202020202020202072756e732d6f6e3a207562756e74752d6c61746573740a202020202020202073746570733a0a2020202020202020202020202d2072756e3a206563686f20416c6c20476f6f640a	test	null	["ubuntu-latest"]	0	3	0	1769536159	1769535922	1769536159
4	4	2	1	41716fc7f55ffb2b1713753728413b2492b30ef3	f	test	0	\\x226f6e223a205b707573685d0a6a6f62733a0a20202020746573743a0a20202020202020206e616d653a20746573740a202020202020202072756e732d6f6e3a207562756e74752d6c61746573740a202020202020202073746570733a0a2020202020202020202020202d2072756e3a206563686f20416c6c20476f6f640a	test	null	["ubuntu-latest"]	0	3	0	1769536292	1769536159	1769536292
5	5	2	1	ac44899a4c719bbde581a74f20422447a836821a	f	test	0	\\x226f6e223a205b707573685d0a6a6f62733a0a20202020746573743a0a20202020202020206e616d653a20746573740a202020202020202072756e732d6f6e3a207562756e74752d6c61746573740a202020202020202073746570733a0a2020202020202020202020202d2072756e3a206563686f20416c6c20476f6f640a	test	null	["ubuntu-latest"]	0	3	0	1769536483	1769536292	1769536483
8	8	2	1	1f85b829ef201b33b4af1c0827ab40e7be07bb65	f	test	0	\\x226f6e223a205b707573685d0a6a6f62733a0a20202020746573743a0a20202020202020206e616d653a20746573740a202020202020202072756e732d6f6e3a207562756e74752d6c61746573740a202020202020202073746570733a0a2020202020202020202020202d2072756e3a206563686f20416c6c20476f6f640a	test	null	["ubuntu-latest"]	0	3	0	1769541312	1769541205	1769541312
6	6	2	1	ded3fb66e20704b40af854e904242ea5958054e0	f	test	0	\\x226f6e223a205b707573685d0a6a6f62733a0a20202020746573743a0a20202020202020206e616d653a20746573740a202020202020202072756e732d6f6e3a207562756e74752d6c61746573740a202020202020202073746570733a0a2020202020202020202020202d2072756e3a206563686f20416c6c20476f6f640a	test	null	["ubuntu-latest"]	0	3	0	1769627265	1769536484	1769627265
7	7	2	1	ded3fb66e20704b40af854e904242ea5958054e0	f	test	0	\\x226f6e223a205b707573685d0a6a6f62733a0a20202020746573743a0a20202020202020206e616d653a20746573740a202020202020202072756e732d6f6e3a207562756e74752d6c61746573740a202020202020202073746570733a0a2020202020202020202020202d2072756e3a206563686f20416c6c20476f6f640a	test	null	["ubuntu-latest"]	0	3	0	1769671051	1769541059	1769671051
9	9	2	1	0890ef83e7db7c1a4862b9bc352b00797565dfeb	f	test	0	\\x226f6e223a205b707573685d0a6a6f62733a0a20202020746573743a0a20202020202020206e616d653a20746573740a202020202020202072756e732d6f6e3a207562756e74752d6c61746573740a202020202020202073746570733a0a2020202020202020202020202d2072756e3a206563686f20416c6c20476f6f640a	test	null	["ubuntu-latest"]	0	3	0	1769671051	1769541312	1769671052
10	10	2	1	f72ef159771986051cddfbd9efefa00780215836	f	test	0	\\x226f6e223a205b707573685d0a6a6f62733a0a20202020746573743a0a20202020202020206e616d653a20746573740a202020202020202072756e732d6f6e3a207562756e74752d6c61746573740a202020202020202073746570733a0a2020202020202020202020202d2072756e3a206563686f20416c6c20476f6f640a	test	null	["ubuntu-latest"]	0	5	0	0	1769680568	1769680568
\.


--
-- Data for Name: action_runner; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.action_runner (id, uuid, name, version, owner_id, repo_id, description, base, repo_range, token_hash, token_salt, last_online, last_active, agent_labels, created, updated, deleted) FROM stdin;
\.


--
-- Data for Name: action_runner_token; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.action_runner_token (id, token, owner_id, repo_id, is_active, created, updated, deleted) FROM stdin;
\.


--
-- Data for Name: action_schedule; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.action_schedule (id, title, specs, repo_id, owner_id, workflow_id, trigger_user_id, ref, commit_sha, event, event_payload, content, created, updated) FROM stdin;
\.


--
-- Data for Name: action_schedule_spec; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.action_schedule_spec (id, repo_id, schedule_id, next, prev, spec, created, updated) FROM stdin;
\.


--
-- Data for Name: action_task; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.action_task (id, job_id, attempt, runner_id, status, started, stopped, repo_id, owner_id, commit_sha, is_fork_pull_request, token_hash, token_salt, token_last_eight, log_filename, log_in_storage, log_length, log_size, log_indexes, log_expired, created, updated) FROM stdin;
\.


--
-- Data for Name: action_task_output; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.action_task_output (id, task_id, output_key, output_value) FROM stdin;
\.


--
-- Data for Name: action_task_step; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.action_task_step (id, name, task_id, index, repo_id, status, log_index, log_length, started, stopped, created, updated) FROM stdin;
\.


--
-- Data for Name: action_tasks_version; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.action_tasks_version (id, owner_id, repo_id, version, created_unix, updated_unix) FROM stdin;
1	0	0	10	1769498650	1769498650
2	1	0	10	1769498650	1769498650
3	0	2	10	1769498650	1769498650
\.


--
-- Data for Name: action_variable; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.action_variable (id, owner_id, repo_id, name, data, created_unix, updated_unix) FROM stdin;
\.


--
-- Data for Name: app_state; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.app_state (id, revision, content) FROM stdin;
runtime-state	0	{"last_app_path":"/usr/local/bin/gitea","last_custom_conf":"/data/gitea/conf/app.ini"}
\.


--
-- Data for Name: attachment; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.attachment (id, uuid, repo_id, issue_id, release_id, uploader_id, comment_id, name, download_count, size, created_unix, external_url) FROM stdin;
\.


--
-- Data for Name: badge; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.badge (id, description, image_url) FROM stdin;
\.


--
-- Data for Name: branch; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.branch (id, repo_id, name, commit_id, commit_message, pusher_id, is_deleted, deleted_by_id, deleted_unix, commit_time, created_unix, updated_unix) FROM stdin;
26	15	alpine	e0838a839eaed3c44d06428e8f8cad88ac1ab06e	Cambio a alpine. Cambio a cloudnative	1	t	1	1769615430	1769615121	1769615136	1769615430
4	2	todojunto	fb5fc26d328694f5d5e737c1c50178b83ae30cad	Primera prueba	1	f	0	0	1750776551	1769497866	1769497866
5	3	main	924f8d553ff19af34ee1b67a4084f2573e4de309	Actualizar K8S/reymota-deployment.yaml	1	f	0	0	1768674178	1769497899	1769497899
6	3	cloudnative	06a037d8a9da01168e3df3bdb34632437fde804f	Cloudnative y alpine	1	f	0	0	1769288468	1769497899	1769497899
7	4	grafica-vm	600332521be5316cecf7a5018a36d339d415f9e4	Gráfica de consumo	1	f	0	0	1768892294	1769497918	1769497918
8	4	main	af063c98499a5f5d6ab2d682f0e0b9ca8b562886	Creo chart	1	f	0	0	1769010200	1769497918	1769497918
9	5	main	d1d47dc997ffc038c31839fd612de222bf9085b5	Añado instrucciones para revertir versión en nueva rama	1	f	0	0	1768769679	1769497935	1769497935
10	6	main	0006f5f1ceef60bbd06ee105c869927cfdb3840f	Añado instrucciones para Rocky Linux y values.xml para nodeport en longhorn-ui	1	f	0	0	1768644646	1769498021	1769498021
11	7	main	0d0278b5f9f95470b46ce53180a11a9d3b6a9ff8	Configuraciones actuales	1	f	0	0	1768642708	1769498036	1769498036
12	8	master	dcab73d976ad738182f9fe6730af4e338d1b8ad7	Foto de Cruz para que pueda ser llamada	1	f	0	0	1753204500	1769498055	1769498055
13	8	main	620181c939c740d936ea658ba4923eed1c0107c0	Añado musica.png	1	f	0	0	1673865714	1769498055	1769498055
14	9	main	6b35c4789fad9bb1a185e7252fe6a9f8afd11062	Actualizar README.md	1	f	0	0	1759933977	1769498072	1769498072
15	10	main	b96cdfdaa92ac9f13fccf5d97d95d5c3977fa51e	Limpieza y límites de subida en registry	1	f	0	0	1760362880	1769498089	1769498089
16	11	main	f0619e58f8c2da3d36fb7c3bb31bef7c47eb58b8	Dejándolo bonito	1	f	0	0	1763023252	1769498104	1769498104
17	12	main	7343e40c26c9527c88db3821d684a4269f73048b	Comento post	1	f	0	0	1763562069	1769498123	1769498123
18	13	main	1aeafbb8e48a055780f19fe81b7c0712c7e981f6	revert 064719149d2153791797f888fd5236aa3ba49570	1	f	0	0	1764096759	1769498143	1769498143
19	13	prueba	064719149d2153791797f888fd5236aa3ba49570	Actualizar README.md	1	f	0	0	1764096671	1769498143	1769498143
22	16	main	234a9068b165550daf7ab20cfc0078370848075a	Cambios para lanzar sin helm	1	f	0	0	1765882805	1769498192	1769498192
23	17	main	8b2bb6af86b17e359b795f644546834aba743279	Añado fecha última cotización	1	f	0	0	1767001704	1769498209	1769498209
24	18	main	2ec1b03c670335f39f03f87272a82a151755d62a	Instalación en enero de 2026	1	f	0	0	1768461575	1769498237	1769498237
21	15	main	2a2ad9444ae7d0f3f56a7c33773344697cda586c	Cambios en Jenkinsfile	1	f	0	0	1769616262	1769498177	1769616264
25	2	repostajes	f72ef159771986051cddfbd9efefa00780215836	Añado db finanzas	1	f	0	0	1769680559	1769541204	1769680567
3	2	main	ded3fb66e20704b40af854e904242ea5958054e0	Añado secreto-db a Jenkinsfile	1	f	0	0	1769536479	1769497866	1769541057
1	1	main	8eaadfb72923696a6a30e99352576ce264602efd	Añado yaml para crear nuevas bd	1	f	0	0	1769611448	1769497747	1769611450
20	14	main	6e525bf06e46966ed4044dc6072bfee8c076570a	Añado gitignore	1	f	0	0	1769612684	1769498162	1769612686
\.


--
-- Data for Name: collaboration; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.collaboration (id, repo_id, user_id, mode, created_unix, updated_unix) FROM stdin;
\.


--
-- Data for Name: comment; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.comment (id, type, poster_id, original_author, original_author_id, issue_id, label_id, old_project_id, project_id, old_milestone_id, milestone_id, time_id, assignee_id, removed_assignee, assignee_team_id, resolve_doer_id, old_title, new_title, old_ref, new_ref, dependent_issue_id, commit_id, line, tree_path, content, content_version, patch, created_unix, updated_unix, commit_sha, review_id, invalidated, ref_repo_id, ref_issue_id, ref_comment_id, ref_action, ref_is_pull) FROM stdin;
\.


--
-- Data for Name: commit_status; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.commit_status (id, index, repo_id, state, sha, target_url, description, context_hash, context, creator_id, created_unix, updated_unix) FROM stdin;
1	1	2	pending	e5f3dd10deed31923978fe975b9f210e4b92f70f	/creylopez/misfinanzas/actions/runs/1/jobs/0	Waiting to run	9f84e3a0e9a76a5bece5657c244c727e98e76b01	/ test (push)	-2	1769498650	1769498650
2	1	2	pending	505358a4d81fcb14e82a2bcf6cb76c430c887352	/creylopez/misfinanzas/actions/runs/2/jobs/0	Waiting to run	9f84e3a0e9a76a5bece5657c244c727e98e76b01	/ test (push)	-2	1769500644	1769500644
3	1	2	pending	5545a920b482f93cdc8db4c09d97dc9118ff5bcf	/creylopez/misfinanzas/actions/runs/3/jobs/0	Waiting to run	9f84e3a0e9a76a5bece5657c244c727e98e76b01	/ test (push)	-2	1769535922	1769535922
4	1	2	pending	41716fc7f55ffb2b1713753728413b2492b30ef3	/creylopez/misfinanzas/actions/runs/4/jobs/0	Waiting to run	9f84e3a0e9a76a5bece5657c244c727e98e76b01	/ test (push)	-2	1769536159	1769536159
5	1	2	pending	ac44899a4c719bbde581a74f20422447a836821a	/creylopez/misfinanzas/actions/runs/5/jobs/0	Waiting to run	9f84e3a0e9a76a5bece5657c244c727e98e76b01	/ test (push)	-2	1769536292	1769536292
6	1	2	pending	ded3fb66e20704b40af854e904242ea5958054e0	/creylopez/misfinanzas/actions/runs/6/jobs/0	Waiting to run	9f84e3a0e9a76a5bece5657c244c727e98e76b01	/ test (push)	-2	1769536484	1769536484
7	2	2	pending	ded3fb66e20704b40af854e904242ea5958054e0	/creylopez/misfinanzas/actions/runs/7/jobs/0	Waiting to run	9f84e3a0e9a76a5bece5657c244c727e98e76b01	/ test (push)	-2	1769541059	1769541059
8	1	2	pending	1f85b829ef201b33b4af1c0827ab40e7be07bb65	/creylopez/misfinanzas/actions/runs/8/jobs/0	Waiting to run	9f84e3a0e9a76a5bece5657c244c727e98e76b01	/ test (push)	-2	1769541205	1769541205
9	1	2	pending	0890ef83e7db7c1a4862b9bc352b00797565dfeb	/creylopez/misfinanzas/actions/runs/9/jobs/0	Waiting to run	9f84e3a0e9a76a5bece5657c244c727e98e76b01	/ test (push)	-2	1769541312	1769541312
10	3	2	failure	ded3fb66e20704b40af854e904242ea5958054e0	/creylopez/misfinanzas/actions/runs/6/jobs/0	Has been cancelled	9f84e3a0e9a76a5bece5657c244c727e98e76b01	/ test (push)	-2	1769627265	1769627265
11	4	2	failure	ded3fb66e20704b40af854e904242ea5958054e0	/creylopez/misfinanzas/actions/runs/7/jobs/0	Has been cancelled	9f84e3a0e9a76a5bece5657c244c727e98e76b01	/ test (push)	-2	1769671052	1769671052
12	2	2	failure	0890ef83e7db7c1a4862b9bc352b00797565dfeb	/creylopez/misfinanzas/actions/runs/9/jobs/0	Has been cancelled	9f84e3a0e9a76a5bece5657c244c727e98e76b01	/ test (push)	-2	1769671052	1769671052
13	1	2	pending	f72ef159771986051cddfbd9efefa00780215836	/creylopez/misfinanzas/actions/runs/10/jobs/0	Waiting to run	9f84e3a0e9a76a5bece5657c244c727e98e76b01	/ test (push)	-2	1769680568	1769680568
\.


--
-- Data for Name: commit_status_index; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.commit_status_index (id, repo_id, sha, max_index) FROM stdin;
1	2	e5f3dd10deed31923978fe975b9f210e4b92f70f	1
2	2	505358a4d81fcb14e82a2bcf6cb76c430c887352	1
3	2	5545a920b482f93cdc8db4c09d97dc9118ff5bcf	1
4	2	41716fc7f55ffb2b1713753728413b2492b30ef3	1
5	2	ac44899a4c719bbde581a74f20422447a836821a	1
8	2	1f85b829ef201b33b4af1c0827ab40e7be07bb65	1
6	2	ded3fb66e20704b40af854e904242ea5958054e0	4
9	2	0890ef83e7db7c1a4862b9bc352b00797565dfeb	2
13	2	f72ef159771986051cddfbd9efefa00780215836	1
\.


--
-- Data for Name: commit_status_summary; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.commit_status_summary (id, repo_id, sha, state, target_url) FROM stdin;
1	2	e5f3dd10deed31923978fe975b9f210e4b92f70f	pending	/creylopez/misfinanzas/actions/runs/1/jobs/0
2	2	505358a4d81fcb14e82a2bcf6cb76c430c887352	pending	/creylopez/misfinanzas/actions/runs/2/jobs/0
3	2	5545a920b482f93cdc8db4c09d97dc9118ff5bcf	pending	/creylopez/misfinanzas/actions/runs/3/jobs/0
4	2	41716fc7f55ffb2b1713753728413b2492b30ef3	pending	/creylopez/misfinanzas/actions/runs/4/jobs/0
5	2	ac44899a4c719bbde581a74f20422447a836821a	pending	/creylopez/misfinanzas/actions/runs/5/jobs/0
7	2	1f85b829ef201b33b4af1c0827ab40e7be07bb65	pending	/creylopez/misfinanzas/actions/runs/8/jobs/0
6	2	ded3fb66e20704b40af854e904242ea5958054e0	failure	/creylopez/misfinanzas/actions/runs/7/jobs/0
8	2	0890ef83e7db7c1a4862b9bc352b00797565dfeb	failure	/creylopez/misfinanzas/actions/runs/9/jobs/0
9	2	f72ef159771986051cddfbd9efefa00780215836	pending	/creylopez/misfinanzas/actions/runs/10/jobs/0
\.


--
-- Data for Name: dbfs_data; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.dbfs_data (id, revision, meta_id, blob_offset, blob_size, blob_data) FROM stdin;
\.


--
-- Data for Name: dbfs_meta; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.dbfs_meta (id, full_path, block_size, file_size, create_timestamp, modify_timestamp) FROM stdin;
\.


--
-- Data for Name: deploy_key; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.deploy_key (id, key_id, repo_id, name, fingerprint, mode, created_unix, updated_unix) FROM stdin;
\.


--
-- Data for Name: email_address; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.email_address (id, uid, email, lower_email, is_activated, is_primary) FROM stdin;
1	1	creylopez@yahoo.es	creylopez@yahoo.es	t	t
\.


--
-- Data for Name: email_hash; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.email_hash (hash, email) FROM stdin;
\.


--
-- Data for Name: external_login_user; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.external_login_user (external_id, user_id, login_source_id, raw_data, provider, email, name, first_name, last_name, nick_name, description, avatar_url, location, access_token, access_token_secret, refresh_token, expires_at) FROM stdin;
\.


--
-- Data for Name: federated_user; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.federated_user (id, user_id, external_id, federation_host_id, key_id, public_key, inbox_path, normalized_original_url) FROM stdin;
\.


--
-- Data for Name: federated_user_activity; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.federated_user_activity (id, user_id, actor_id, actor_uri, note_content, note_url, original_note, created) FROM stdin;
\.


--
-- Data for Name: federated_user_follower; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.federated_user_follower (id, followed_user_id, following_user_id) FROM stdin;
\.


--
-- Data for Name: federation_host; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.federation_host (id, host_fqdn, host_port, software_name, host_schema, latest_activity, key_id, public_key, created, updated) FROM stdin;
\.


--
-- Data for Name: follow; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.follow (id, user_id, follow_id, created_unix) FROM stdin;
\.


--
-- Data for Name: following_repo; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.following_repo (id, repo_id, external_id, federation_host_id, uri) FROM stdin;
\.


--
-- Data for Name: forgejo_auth_token; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.forgejo_auth_token (id, uid, lookup_key, hashed_validator, purpose, expiry) FROM stdin;
\.


--
-- Data for Name: forgejo_blocked_user; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.forgejo_blocked_user (id, block_id, user_id, created_unix) FROM stdin;
\.


--
-- Data for Name: forgejo_repo_flag; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.forgejo_repo_flag (id, repo_id, name) FROM stdin;
\.


--
-- Data for Name: forgejo_sem_ver; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.forgejo_sem_ver (version) FROM stdin;
12.0.4+gitea-1.22.0
\.


--
-- Data for Name: forgejo_version; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.forgejo_version (id, version) FROM stdin;
1	36
\.


--
-- Data for Name: gpg_key; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.gpg_key (id, owner_id, key_id, primary_key_id, content, created_unix, expired_unix, added_unix, emails, verified, can_sign, can_encrypt_comms, can_encrypt_storage, can_certify) FROM stdin;
\.


--
-- Data for Name: gpg_key_import; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.gpg_key_import (key_id, content) FROM stdin;
\.


--
-- Data for Name: hook_task; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.hook_task (id, hook_id, uuid, payload_content, payload_version, event_type, is_delivered, delivered, is_succeed, request_content, response_content) FROM stdin;
\.


--
-- Data for Name: issue; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.issue (id, repo_id, index, poster_id, original_author, original_author_id, name, content, content_version, milestone_id, priority, is_closed, is_pull, num_comments, ref, pin_order, deadline_unix, created, created_unix, updated_unix, closed_unix, is_locked) FROM stdin;
\.


--
-- Data for Name: issue_assignees; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.issue_assignees (id, assignee_id, issue_id) FROM stdin;
\.


--
-- Data for Name: issue_content_history; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.issue_content_history (id, poster_id, issue_id, comment_id, edited_unix, content_text, is_first_created, is_deleted) FROM stdin;
\.


--
-- Data for Name: issue_dependency; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.issue_dependency (id, user_id, issue_id, dependency_id, created_unix, updated_unix) FROM stdin;
\.


--
-- Data for Name: issue_index; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.issue_index (group_id, max_index) FROM stdin;
1	0
2	0
3	0
4	0
5	0
6	0
7	0
8	0
9	0
10	0
11	0
12	0
13	0
14	0
15	0
16	0
17	0
18	0
\.


--
-- Data for Name: issue_label; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.issue_label (id, issue_id, label_id) FROM stdin;
\.


--
-- Data for Name: issue_user; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.issue_user (id, uid, issue_id, is_read, is_mentioned) FROM stdin;
\.


--
-- Data for Name: issue_watch; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.issue_watch (id, user_id, issue_id, is_watching, created_unix, updated_unix) FROM stdin;
\.


--
-- Data for Name: label; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.label (id, repo_id, org_id, name, exclusive, description, color, num_issues, num_closed_issues, created_unix, updated_unix, archived_unix) FROM stdin;
\.


--
-- Data for Name: language_stat; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.language_stat (id, repo_id, commit_id, is_primary, language, size, created_unix) FROM stdin;
13	3	924f8d553ff19af34ee1b67a4084f2573e4de309	f	CSS	192570	1769497901
14	3	924f8d553ff19af34ee1b67a4084f2573e4de309	f	Makefile	2130	1769497901
15	3	924f8d553ff19af34ee1b67a4084f2573e4de309	f	SCSS	352201	1769497901
16	3	924f8d553ff19af34ee1b67a4084f2573e4de309	f	HTML	69777	1769497901
17	3	924f8d553ff19af34ee1b67a4084f2573e4de309	f	Dockerfile	1237	1769497901
18	3	924f8d553ff19af34ee1b67a4084f2573e4de309	f	Shell	2487	1769497901
19	3	924f8d553ff19af34ee1b67a4084f2573e4de309	f	Python	55469	1769497901
20	3	924f8d553ff19af34ee1b67a4084f2573e4de309	t	JavaScript	3222440	1769497901
21	4	af063c98499a5f5d6ab2d682f0e0b9ca8b562886	f	Python	23610	1769497919
22	4	af063c98499a5f5d6ab2d682f0e0b9ca8b562886	f	HTML	50514	1769497919
23	4	af063c98499a5f5d6ab2d682f0e0b9ca8b562886	f	Raku	392	1769497919
24	4	af063c98499a5f5d6ab2d682f0e0b9ca8b562886	f	Makefile	2227	1769497919
25	4	af063c98499a5f5d6ab2d682f0e0b9ca8b562886	f	Shell	9595	1769497919
26	4	af063c98499a5f5d6ab2d682f0e0b9ca8b562886	t	JavaScript	450894	1769497919
27	4	af063c98499a5f5d6ab2d682f0e0b9ca8b562886	f	CSS	19625	1769497919
28	4	af063c98499a5f5d6ab2d682f0e0b9ca8b562886	f	Dockerfile	743	1769497919
29	4	af063c98499a5f5d6ab2d682f0e0b9ca8b562886	f	Smarty	1792	1769497919
30	6	0006f5f1ceef60bbd06ee105c869927cfdb3840f	t	Shell	2529	1769498022
31	7	0d0278b5f9f95470b46ce53180a11a9d3b6a9ff8	t	Shell	1027	1769498037
32	8	dcab73d976ad738182f9fe6730af4e338d1b8ad7	t	Java	6814	1769498056
33	9	6b35c4789fad9bb1a185e7252fe6a9f8afd11062	t	Shell	192	1769498073
34	11	f0619e58f8c2da3d36fb7c3bb31bef7c47eb58b8	f	HTML	7232	1769498105
35	11	f0619e58f8c2da3d36fb7c3bb31bef7c47eb58b8	t	Python	32089	1769498105
36	12	7343e40c26c9527c88db3821d684a4269f73048b	f	Shell	2573	1769498125
37	12	7343e40c26c9527c88db3821d684a4269f73048b	f	CSS	320375	1769498125
38	12	7343e40c26c9527c88db3821d684a4269f73048b	t	JavaScript	3222440	1769498125
39	12	7343e40c26c9527c88db3821d684a4269f73048b	f	Dockerfile	1177	1769498125
40	12	7343e40c26c9527c88db3821d684a4269f73048b	f	Makefile	234	1769498125
41	12	7343e40c26c9527c88db3821d684a4269f73048b	f	Python	67826	1769498125
42	12	7343e40c26c9527c88db3821d684a4269f73048b	f	SCSS	352201	1769498125
43	12	7343e40c26c9527c88db3821d684a4269f73048b	f	HTML	69231	1769498125
51	16	234a9068b165550daf7ab20cfc0078370848075a	t	Shell	986	1769498193
52	17	8b2bb6af86b17e359b795f644546834aba743279	f	Dockerfile	1177	1769498210
53	17	8b2bb6af86b17e359b795f644546834aba743279	f	Shell	1418	1769498210
54	17	8b2bb6af86b17e359b795f644546834aba743279	f	Makefile	393	1769498210
55	17	8b2bb6af86b17e359b795f644546834aba743279	t	Python	48031	1769498210
56	17	8b2bb6af86b17e359b795f644546834aba743279	f	HTML	9483	1769498210
57	18	2ec1b03c670335f39f03f87272a82a151755d62a	t	Shell	24962	1769498237
9	2	ded3fb66e20704b40af854e904242ea5958054e0	f	Shell	2237	1769497868
7	2	ded3fb66e20704b40af854e904242ea5958054e0	f	CSS	320375	1769497868
12	2	ded3fb66e20704b40af854e904242ea5958054e0	t	JavaScript	3222440	1769497868
5	2	ded3fb66e20704b40af854e904242ea5958054e0	f	HTML	50988	1769497868
10	2	ded3fb66e20704b40af854e904242ea5958054e0	f	Makefile	2647	1769497868
11	2	ded3fb66e20704b40af854e904242ea5958054e0	f	Python	74523	1769497868
4	2	ded3fb66e20704b40af854e904242ea5958054e0	f	SCSS	352201	1769497868
6	2	ded3fb66e20704b40af854e904242ea5958054e0	f	Dockerfile	836	1769497868
8	2	ded3fb66e20704b40af854e904242ea5958054e0	f	Smarty	1792	1769497868
2	1	8eaadfb72923696a6a30e99352576ce264602efd	f	Dockerfile	165	1769497828
3	1	8eaadfb72923696a6a30e99352576ce264602efd	t	Makefile	1043	1769497828
1	1	8eaadfb72923696a6a30e99352576ce264602efd	f	Shell	67	1769497749
44	14	6e525bf06e46966ed4044dc6072bfee8c076570a	t	Shell	2376	1769498163
46	15	2a2ad9444ae7d0f3f56a7c33773344697cda586c	f	Makefile	2061	1769498178
47	15	2a2ad9444ae7d0f3f56a7c33773344697cda586c	f	Shell	1129	1769498178
48	15	2a2ad9444ae7d0f3f56a7c33773344697cda586c	f	Python	10792	1769498178
49	15	2a2ad9444ae7d0f3f56a7c33773344697cda586c	f	CSS	6668	1769498178
50	15	2a2ad9444ae7d0f3f56a7c33773344697cda586c	t	HTML	32265	1769498178
45	15	2a2ad9444ae7d0f3f56a7c33773344697cda586c	f	Dockerfile	836	1769498178
\.


--
-- Data for Name: lfs_lock; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.lfs_lock (id, repo_id, owner_id, path, created) FROM stdin;
\.


--
-- Data for Name: lfs_meta_object; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.lfs_meta_object (id, oid, size, repository_id, created_unix, updated_unix) FROM stdin;
\.


--
-- Data for Name: login_source; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.login_source (id, type, name, is_active, is_sync_enabled, cfg, created_unix, updated_unix) FROM stdin;
\.


--
-- Data for Name: milestone; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.milestone (id, repo_id, name, content, is_closed, num_issues, num_closed_issues, completeness, created_unix, updated_unix, deadline_unix, closed_date_unix) FROM stdin;
\.


--
-- Data for Name: mirror; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.mirror (id, repo_id, "interval", enable_prune, updated_unix, next_update_unix, lfs_enabled, lfs_endpoint, remote_address) FROM stdin;
\.


--
-- Data for Name: notice; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.notice (id, type, description, created_unix) FROM stdin;
\.


--
-- Data for Name: notification; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.notification (id, user_id, repo_id, status, source, issue_id, commit_id, comment_id, updated_by, created_unix, updated_unix) FROM stdin;
\.


--
-- Data for Name: oauth2_application; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.oauth2_application (id, uid, name, client_id, client_secret, confidential_client, redirect_uris, created_unix, updated_unix) FROM stdin;
1	0	git-credential-oauth	a4792ccc-144e-407e-86c9-5e7d8d9c3269		f	["http://127.0.0.1","https://127.0.0.1"]	1769497665	1769497665
2	0	Git Credential Manager	e90ee53c-94e2-48ac-9358-a874fb9e0662		f	["http://127.0.0.1","https://127.0.0.1"]	1769497665	1769497665
3	0	tea	d57cb8c4-630c-4168-8324-ec79935e18d4		f	["http://127.0.0.1","https://127.0.0.1"]	1769497665	1769497665
\.


--
-- Data for Name: oauth2_authorization_code; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.oauth2_authorization_code (id, grant_id, code, code_challenge, code_challenge_method, redirect_uri, valid_until) FROM stdin;
\.


--
-- Data for Name: oauth2_grant; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.oauth2_grant (id, user_id, application_id, counter, scope, nonce, created_unix, updated_unix) FROM stdin;
\.


--
-- Data for Name: org_user; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.org_user (id, uid, org_id, is_public) FROM stdin;
\.


--
-- Data for Name: package; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.package (id, owner_id, repo_id, type, name, lower_name, semver_compatible, is_internal) FROM stdin;
\.


--
-- Data for Name: package_blob; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.package_blob (id, size, hash_md5, hash_sha1, hash_sha256, hash_sha512, hash_blake2b, created_unix) FROM stdin;
\.


--
-- Data for Name: package_blob_upload; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.package_blob_upload (id, bytes_received, hash_state_bytes, created_unix, updated_unix) FROM stdin;
\.


--
-- Data for Name: package_cleanup_rule; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.package_cleanup_rule (id, enabled, owner_id, type, keep_count, keep_pattern, remove_days, remove_pattern, match_full_name, created_unix, updated_unix) FROM stdin;
\.


--
-- Data for Name: package_file; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.package_file (id, version_id, blob_id, name, lower_name, composite_key, is_lead, created_unix) FROM stdin;
\.


--
-- Data for Name: package_property; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.package_property (id, ref_type, ref_id, name, value) FROM stdin;
\.


--
-- Data for Name: package_version; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.package_version (id, package_id, creator_id, version, lower_version, created_unix, is_internal, metadata_json, download_count) FROM stdin;
\.


--
-- Data for Name: project; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.project (id, title, description, owner_id, repo_id, creator_id, is_closed, board_type, card_type, type, created_unix, updated_unix, closed_date_unix) FROM stdin;
\.


--
-- Data for Name: project_board; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.project_board (id, title, "default", sorting, color, project_id, creator_id, created_unix, updated_unix) FROM stdin;
\.


--
-- Data for Name: project_issue; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.project_issue (id, issue_id, project_id, project_board_id, sorting) FROM stdin;
\.


--
-- Data for Name: protected_branch; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.protected_branch (id, repo_id, branch_name, can_push, enable_whitelist, whitelist_user_i_ds, whitelist_team_i_ds, enable_merge_whitelist, whitelist_deploy_keys, merge_whitelist_user_i_ds, merge_whitelist_team_i_ds, enable_status_check, status_check_contexts, enable_approvals_whitelist, approvals_whitelist_user_i_ds, approvals_whitelist_team_i_ds, required_approvals, block_on_rejected_reviews, block_on_official_review_requests, block_on_outdated_branch, dismiss_stale_approvals, ignore_stale_approvals, require_signed_commits, protected_file_patterns, unprotected_file_patterns, apply_to_admins, created_unix, updated_unix) FROM stdin;
\.


--
-- Data for Name: protected_tag; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.protected_tag (id, repo_id, name_pattern, allowlist_user_i_ds, allowlist_team_i_ds, created_unix, updated_unix) FROM stdin;
\.


--
-- Data for Name: public_key; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.public_key (id, owner_id, name, fingerprint, content, mode, type, login_source_id, created_unix, updated_unix, verified) FROM stdin;
\.


--
-- Data for Name: pull_auto_merge; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.pull_auto_merge (id, pull_id, doer_id, merge_style, message, delete_branch_after_merge, created_unix) FROM stdin;
\.


--
-- Data for Name: pull_request; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.pull_request (id, type, status, conflicted_files, commits_ahead, commits_behind, changed_protected_files, issue_id, index, head_repo_id, base_repo_id, head_branch, base_branch, merge_base, allow_maintainer_edit, has_merged, merged_commit_id, merger_id, merged_unix, flow) FROM stdin;
\.


--
-- Data for Name: push_mirror; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.push_mirror (id, repo_id, remote_name, remote_address, public_key, private_key, sync_on_commit, "interval", created_unix, last_update, last_error) FROM stdin;
\.


--
-- Data for Name: quota_group; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.quota_group (name) FROM stdin;
\.


--
-- Data for Name: quota_group_mapping; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.quota_group_mapping (id, kind, mapped_id, group_name) FROM stdin;
\.


--
-- Data for Name: quota_group_rule_mapping; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.quota_group_rule_mapping (id, group_name, rule_name) FROM stdin;
\.


--
-- Data for Name: quota_rule; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.quota_rule (name, "limit", subjects) FROM stdin;
\.


--
-- Data for Name: reaction; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.reaction (id, type, issue_id, comment_id, user_id, original_author_id, original_author, created_unix) FROM stdin;
\.


--
-- Data for Name: release; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.release (id, repo_id, publisher_id, tag_name, original_author, original_author_id, lower_tag_name, target, title, sha1, hide_archive_links, num_commits, note, is_draft, is_prerelease, is_tag, created_unix) FROM stdin;
\.


--
-- Data for Name: renamed_branch; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.renamed_branch (id, repo_id, "from", "to", created_unix) FROM stdin;
\.


--
-- Data for Name: repo_archive_download_count; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.repo_archive_download_count (id, repo_id, release_id, type, count) FROM stdin;
\.


--
-- Data for Name: repo_archiver; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.repo_archiver (id, repo_id, type, status, commit_id, created_unix) FROM stdin;
1	2	1	1	ded3fb66e20704b40af854e904242ea5958054e0	1769680298
2	15	1	1	2a2ad9444ae7d0f3f56a7c33773344697cda586c	1769680326
3	14	1	1	6e525bf06e46966ed4044dc6072bfee8c076570a	1769680335
4	1	1	1	8eaadfb72923696a6a30e99352576ce264602efd	1769680356
5	18	1	1	2ec1b03c670335f39f03f87272a82a151755d62a	1769680365
6	17	1	1	8b2bb6af86b17e359b795f644546834aba743279	1769680377
7	16	1	1	234a9068b165550daf7ab20cfc0078370848075a	1769680384
8	13	1	1	1aeafbb8e48a055780f19fe81b7c0712c7e981f6	1769680399
\.


--
-- Data for Name: repo_indexer_status; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.repo_indexer_status (id, repo_id, commit_sha, indexer_type) FROM stdin;
3	3	924f8d553ff19af34ee1b67a4084f2573e4de309	1
4	4	af063c98499a5f5d6ab2d682f0e0b9ca8b562886	1
5	5	d1d47dc997ffc038c31839fd612de222bf9085b5	1
6	6	0006f5f1ceef60bbd06ee105c869927cfdb3840f	1
7	7	0d0278b5f9f95470b46ce53180a11a9d3b6a9ff8	1
8	8	dcab73d976ad738182f9fe6730af4e338d1b8ad7	1
9	9	6b35c4789fad9bb1a185e7252fe6a9f8afd11062	1
10	10	b96cdfdaa92ac9f13fccf5d97d95d5c3977fa51e	1
11	11	f0619e58f8c2da3d36fb7c3bb31bef7c47eb58b8	1
12	12	7343e40c26c9527c88db3821d684a4269f73048b	1
13	13	1aeafbb8e48a055780f19fe81b7c0712c7e981f6	1
16	16	234a9068b165550daf7ab20cfc0078370848075a	1
17	17	8b2bb6af86b17e359b795f644546834aba743279	1
18	18	2ec1b03c670335f39f03f87272a82a151755d62a	1
2	2	ded3fb66e20704b40af854e904242ea5958054e0	1
1	1	8eaadfb72923696a6a30e99352576ce264602efd	1
14	14	6e525bf06e46966ed4044dc6072bfee8c076570a	1
15	15	2a2ad9444ae7d0f3f56a7c33773344697cda586c	1
\.


--
-- Data for Name: repo_redirect; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.repo_redirect (id, owner_id, lower_name, redirect_repo_id) FROM stdin;
\.


--
-- Data for Name: repo_topic; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.repo_topic (repo_id, topic_id) FROM stdin;
\.


--
-- Data for Name: repo_transfer; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.repo_transfer (id, doer_id, recipient_id, repo_id, team_i_ds, created_unix, updated_unix) FROM stdin;
\.


--
-- Data for Name: repo_unit; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.repo_unit (id, repo_id, type, config, created_unix, default_permissions) FROM stdin;
1	1	1	\N	1769497745	0
2	1	2	{"EnableTimetracker":true,"AllowOnlyContributorsToTrackTime":true,"EnableDependencies":true}	1769497745	0
3	1	3	{"IgnoreWhitespaceConflicts":false,"AllowMerge":true,"AllowRebase":true,"AllowRebaseMerge":true,"AllowSquash":true,"AllowFastForwardOnly":true,"AllowManualMerge":false,"AutodetectManualMerge":false,"AllowRebaseUpdate":true,"DefaultDeleteBranchAfterMerge":false,"DefaultMergeStyle":"merge","DefaultUpdateStyle":"merge","DefaultAllowMaintainerEdit":false}	1769497745	0
4	1	4	\N	1769497745	0
5	1	5	\N	1769497745	0
6	1	8	\N	1769497745	0
7	1	9	\N	1769497745	0
8	1	10	\N	1769497745	0
9	2	1	\N	1769497863	0
10	2	2	{"EnableTimetracker":true,"AllowOnlyContributorsToTrackTime":true,"EnableDependencies":true}	1769497863	0
11	2	3	{"IgnoreWhitespaceConflicts":false,"AllowMerge":true,"AllowRebase":true,"AllowRebaseMerge":true,"AllowSquash":true,"AllowFastForwardOnly":true,"AllowManualMerge":false,"AutodetectManualMerge":false,"AllowRebaseUpdate":true,"DefaultDeleteBranchAfterMerge":false,"DefaultMergeStyle":"merge","DefaultUpdateStyle":"merge","DefaultAllowMaintainerEdit":false}	1769497863	0
12	2	4	\N	1769497863	0
13	2	5	\N	1769497863	0
14	2	8	\N	1769497863	0
15	2	9	\N	1769497863	0
16	2	10	\N	1769497863	0
17	3	1	\N	1769497896	0
18	3	2	{"EnableTimetracker":true,"AllowOnlyContributorsToTrackTime":true,"EnableDependencies":true}	1769497896	0
19	3	3	{"IgnoreWhitespaceConflicts":false,"AllowMerge":true,"AllowRebase":true,"AllowRebaseMerge":true,"AllowSquash":true,"AllowFastForwardOnly":true,"AllowManualMerge":false,"AutodetectManualMerge":false,"AllowRebaseUpdate":true,"DefaultDeleteBranchAfterMerge":false,"DefaultMergeStyle":"merge","DefaultUpdateStyle":"merge","DefaultAllowMaintainerEdit":false}	1769497896	0
20	3	4	\N	1769497896	0
21	3	5	\N	1769497896	0
22	3	8	\N	1769497896	0
23	3	9	\N	1769497896	0
24	3	10	\N	1769497896	0
25	4	1	\N	1769497916	0
26	4	2	{"EnableTimetracker":true,"AllowOnlyContributorsToTrackTime":true,"EnableDependencies":true}	1769497916	0
27	4	3	{"IgnoreWhitespaceConflicts":false,"AllowMerge":true,"AllowRebase":true,"AllowRebaseMerge":true,"AllowSquash":true,"AllowFastForwardOnly":true,"AllowManualMerge":false,"AutodetectManualMerge":false,"AllowRebaseUpdate":true,"DefaultDeleteBranchAfterMerge":false,"DefaultMergeStyle":"merge","DefaultUpdateStyle":"merge","DefaultAllowMaintainerEdit":false}	1769497916	0
28	4	4	\N	1769497916	0
29	4	5	\N	1769497916	0
30	4	8	\N	1769497916	0
31	4	9	\N	1769497916	0
32	4	10	\N	1769497916	0
33	5	1	\N	1769497934	0
34	5	2	{"EnableTimetracker":true,"AllowOnlyContributorsToTrackTime":true,"EnableDependencies":true}	1769497934	0
35	5	3	{"IgnoreWhitespaceConflicts":false,"AllowMerge":true,"AllowRebase":true,"AllowRebaseMerge":true,"AllowSquash":true,"AllowFastForwardOnly":true,"AllowManualMerge":false,"AutodetectManualMerge":false,"AllowRebaseUpdate":true,"DefaultDeleteBranchAfterMerge":false,"DefaultMergeStyle":"merge","DefaultUpdateStyle":"merge","DefaultAllowMaintainerEdit":false}	1769497934	0
36	5	4	\N	1769497934	0
37	5	5	\N	1769497934	0
38	5	8	\N	1769497934	0
39	5	9	\N	1769497934	0
40	5	10	\N	1769497934	0
41	6	1	\N	1769498019	0
42	6	2	{"EnableTimetracker":true,"AllowOnlyContributorsToTrackTime":true,"EnableDependencies":true}	1769498019	0
43	6	3	{"IgnoreWhitespaceConflicts":false,"AllowMerge":true,"AllowRebase":true,"AllowRebaseMerge":true,"AllowSquash":true,"AllowFastForwardOnly":true,"AllowManualMerge":false,"AutodetectManualMerge":false,"AllowRebaseUpdate":true,"DefaultDeleteBranchAfterMerge":false,"DefaultMergeStyle":"merge","DefaultUpdateStyle":"merge","DefaultAllowMaintainerEdit":false}	1769498019	0
44	6	4	\N	1769498019	0
45	6	5	\N	1769498019	0
46	6	8	\N	1769498019	0
47	6	9	\N	1769498019	0
48	6	10	\N	1769498019	0
49	7	1	\N	1769498035	0
50	7	2	{"EnableTimetracker":true,"AllowOnlyContributorsToTrackTime":true,"EnableDependencies":true}	1769498035	0
51	7	3	{"IgnoreWhitespaceConflicts":false,"AllowMerge":true,"AllowRebase":true,"AllowRebaseMerge":true,"AllowSquash":true,"AllowFastForwardOnly":true,"AllowManualMerge":false,"AutodetectManualMerge":false,"AllowRebaseUpdate":true,"DefaultDeleteBranchAfterMerge":false,"DefaultMergeStyle":"merge","DefaultUpdateStyle":"merge","DefaultAllowMaintainerEdit":false}	1769498035	0
52	7	4	\N	1769498035	0
53	7	5	\N	1769498035	0
54	7	8	\N	1769498035	0
55	7	9	\N	1769498035	0
56	7	10	\N	1769498035	0
57	8	1	\N	1769498050	0
58	8	2	{"EnableTimetracker":true,"AllowOnlyContributorsToTrackTime":true,"EnableDependencies":true}	1769498050	0
59	8	3	{"IgnoreWhitespaceConflicts":false,"AllowMerge":true,"AllowRebase":true,"AllowRebaseMerge":true,"AllowSquash":true,"AllowFastForwardOnly":true,"AllowManualMerge":false,"AutodetectManualMerge":false,"AllowRebaseUpdate":true,"DefaultDeleteBranchAfterMerge":false,"DefaultMergeStyle":"merge","DefaultUpdateStyle":"merge","DefaultAllowMaintainerEdit":false}	1769498050	0
60	8	4	\N	1769498050	0
61	8	5	\N	1769498050	0
62	8	8	\N	1769498050	0
63	8	9	\N	1769498050	0
64	8	10	\N	1769498050	0
65	9	1	\N	1769498071	0
66	9	2	{"EnableTimetracker":true,"AllowOnlyContributorsToTrackTime":true,"EnableDependencies":true}	1769498071	0
67	9	3	{"IgnoreWhitespaceConflicts":false,"AllowMerge":true,"AllowRebase":true,"AllowRebaseMerge":true,"AllowSquash":true,"AllowFastForwardOnly":true,"AllowManualMerge":false,"AutodetectManualMerge":false,"AllowRebaseUpdate":true,"DefaultDeleteBranchAfterMerge":false,"DefaultMergeStyle":"merge","DefaultUpdateStyle":"merge","DefaultAllowMaintainerEdit":false}	1769498071	0
68	9	4	\N	1769498071	0
69	9	5	\N	1769498071	0
70	9	8	\N	1769498071	0
71	9	9	\N	1769498071	0
72	9	10	\N	1769498071	0
73	10	1	\N	1769498088	0
74	10	2	{"EnableTimetracker":true,"AllowOnlyContributorsToTrackTime":true,"EnableDependencies":true}	1769498088	0
75	10	3	{"IgnoreWhitespaceConflicts":false,"AllowMerge":true,"AllowRebase":true,"AllowRebaseMerge":true,"AllowSquash":true,"AllowFastForwardOnly":true,"AllowManualMerge":false,"AutodetectManualMerge":false,"AllowRebaseUpdate":true,"DefaultDeleteBranchAfterMerge":false,"DefaultMergeStyle":"merge","DefaultUpdateStyle":"merge","DefaultAllowMaintainerEdit":false}	1769498088	0
76	10	4	\N	1769498088	0
77	10	5	\N	1769498088	0
78	10	8	\N	1769498088	0
79	10	9	\N	1769498088	0
80	10	10	\N	1769498088	0
81	11	1	\N	1769498103	0
82	11	2	{"EnableTimetracker":true,"AllowOnlyContributorsToTrackTime":true,"EnableDependencies":true}	1769498103	0
83	11	3	{"IgnoreWhitespaceConflicts":false,"AllowMerge":true,"AllowRebase":true,"AllowRebaseMerge":true,"AllowSquash":true,"AllowFastForwardOnly":true,"AllowManualMerge":false,"AutodetectManualMerge":false,"AllowRebaseUpdate":true,"DefaultDeleteBranchAfterMerge":false,"DefaultMergeStyle":"merge","DefaultUpdateStyle":"merge","DefaultAllowMaintainerEdit":false}	1769498103	0
84	11	4	\N	1769498103	0
85	11	5	\N	1769498103	0
86	11	8	\N	1769498103	0
87	11	9	\N	1769498103	0
88	11	10	\N	1769498103	0
89	12	1	\N	1769498121	0
90	12	2	{"EnableTimetracker":true,"AllowOnlyContributorsToTrackTime":true,"EnableDependencies":true}	1769498121	0
91	12	3	{"IgnoreWhitespaceConflicts":false,"AllowMerge":true,"AllowRebase":true,"AllowRebaseMerge":true,"AllowSquash":true,"AllowFastForwardOnly":true,"AllowManualMerge":false,"AutodetectManualMerge":false,"AllowRebaseUpdate":true,"DefaultDeleteBranchAfterMerge":false,"DefaultMergeStyle":"merge","DefaultUpdateStyle":"merge","DefaultAllowMaintainerEdit":false}	1769498121	0
92	12	4	\N	1769498121	0
93	12	5	\N	1769498121	0
94	12	8	\N	1769498121	0
95	12	9	\N	1769498121	0
96	12	10	\N	1769498121	0
97	13	1	\N	1769498141	0
98	13	2	{"EnableTimetracker":true,"AllowOnlyContributorsToTrackTime":true,"EnableDependencies":true}	1769498141	0
99	13	3	{"IgnoreWhitespaceConflicts":false,"AllowMerge":true,"AllowRebase":true,"AllowRebaseMerge":true,"AllowSquash":true,"AllowFastForwardOnly":true,"AllowManualMerge":false,"AutodetectManualMerge":false,"AllowRebaseUpdate":true,"DefaultDeleteBranchAfterMerge":false,"DefaultMergeStyle":"merge","DefaultUpdateStyle":"merge","DefaultAllowMaintainerEdit":false}	1769498141	0
100	13	4	\N	1769498141	0
101	13	5	\N	1769498141	0
102	13	8	\N	1769498141	0
103	13	9	\N	1769498141	0
104	13	10	\N	1769498141	0
105	14	1	\N	1769498161	0
106	14	2	{"EnableTimetracker":true,"AllowOnlyContributorsToTrackTime":true,"EnableDependencies":true}	1769498161	0
107	14	3	{"IgnoreWhitespaceConflicts":false,"AllowMerge":true,"AllowRebase":true,"AllowRebaseMerge":true,"AllowSquash":true,"AllowFastForwardOnly":true,"AllowManualMerge":false,"AutodetectManualMerge":false,"AllowRebaseUpdate":true,"DefaultDeleteBranchAfterMerge":false,"DefaultMergeStyle":"merge","DefaultUpdateStyle":"merge","DefaultAllowMaintainerEdit":false}	1769498161	0
108	14	4	\N	1769498161	0
109	14	5	\N	1769498161	0
110	14	8	\N	1769498161	0
111	14	9	\N	1769498161	0
112	14	10	\N	1769498161	0
113	15	1	\N	1769498176	0
114	15	2	{"EnableTimetracker":true,"AllowOnlyContributorsToTrackTime":true,"EnableDependencies":true}	1769498176	0
115	15	3	{"IgnoreWhitespaceConflicts":false,"AllowMerge":true,"AllowRebase":true,"AllowRebaseMerge":true,"AllowSquash":true,"AllowFastForwardOnly":true,"AllowManualMerge":false,"AutodetectManualMerge":false,"AllowRebaseUpdate":true,"DefaultDeleteBranchAfterMerge":false,"DefaultMergeStyle":"merge","DefaultUpdateStyle":"merge","DefaultAllowMaintainerEdit":false}	1769498176	0
116	15	4	\N	1769498176	0
117	15	5	\N	1769498176	0
118	15	8	\N	1769498176	0
119	15	9	\N	1769498176	0
120	15	10	\N	1769498176	0
121	16	1	\N	1769498192	0
122	16	2	{"EnableTimetracker":true,"AllowOnlyContributorsToTrackTime":true,"EnableDependencies":true}	1769498192	0
123	16	3	{"IgnoreWhitespaceConflicts":false,"AllowMerge":true,"AllowRebase":true,"AllowRebaseMerge":true,"AllowSquash":true,"AllowFastForwardOnly":true,"AllowManualMerge":false,"AutodetectManualMerge":false,"AllowRebaseUpdate":true,"DefaultDeleteBranchAfterMerge":false,"DefaultMergeStyle":"merge","DefaultUpdateStyle":"merge","DefaultAllowMaintainerEdit":false}	1769498192	0
124	16	4	\N	1769498192	0
125	16	5	\N	1769498192	0
126	16	8	\N	1769498192	0
127	16	9	\N	1769498192	0
128	16	10	\N	1769498192	0
129	17	1	\N	1769498208	0
130	17	2	{"EnableTimetracker":true,"AllowOnlyContributorsToTrackTime":true,"EnableDependencies":true}	1769498208	0
131	17	3	{"IgnoreWhitespaceConflicts":false,"AllowMerge":true,"AllowRebase":true,"AllowRebaseMerge":true,"AllowSquash":true,"AllowFastForwardOnly":true,"AllowManualMerge":false,"AutodetectManualMerge":false,"AllowRebaseUpdate":true,"DefaultDeleteBranchAfterMerge":false,"DefaultMergeStyle":"merge","DefaultUpdateStyle":"merge","DefaultAllowMaintainerEdit":false}	1769498208	0
132	17	4	\N	1769498208	0
133	17	5	\N	1769498208	0
134	17	8	\N	1769498208	0
135	17	9	\N	1769498208	0
136	17	10	\N	1769498208	0
137	18	1	\N	1769498236	0
138	18	2	{"EnableTimetracker":true,"AllowOnlyContributorsToTrackTime":true,"EnableDependencies":true}	1769498236	0
139	18	3	{"IgnoreWhitespaceConflicts":false,"AllowMerge":true,"AllowRebase":true,"AllowRebaseMerge":true,"AllowSquash":true,"AllowFastForwardOnly":true,"AllowManualMerge":false,"AutodetectManualMerge":false,"AllowRebaseUpdate":true,"DefaultDeleteBranchAfterMerge":false,"DefaultMergeStyle":"merge","DefaultUpdateStyle":"merge","DefaultAllowMaintainerEdit":false}	1769498236	0
140	18	4	\N	1769498236	0
141	18	5	\N	1769498236	0
142	18	8	\N	1769498236	0
143	18	9	\N	1769498236	0
144	18	10	\N	1769498236	0
\.


--
-- Data for Name: repository; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.repository (id, owner_id, owner_name, lower_name, name, description, website, original_service_type, original_url, default_branch, wiki_branch, num_watches, num_stars, num_forks, num_issues, num_closed_issues, num_pulls, num_closed_pulls, num_milestones, num_closed_milestones, num_projects, num_closed_projects, num_action_runs, num_closed_action_runs, is_private, is_empty, is_archived, is_mirror, status, is_fork, fork_id, is_template, template_id, size, git_size, lfs_size, is_fsck_enabled, close_issues_via_commit_in_any_branch, topics, object_format_name, trust_model, avatar, created_unix, updated_unix, archived_unix) FROM stdin;
15	1	creylopez	peritajes	peritajes			9	https://gitserver-vm.reymota.es/creylopez/peritajes.git	main	main	1	0	0	0	0	0	0	0	0	0	0	0	0	f	f	f	f	0	f	0	f	0	2296236	2296236	0	t	f	[]	sha1	0		1769498176	1769616266	0
4	1	creylopez	virtmanager	virtmanager	API para gestión de máquinas virtuales		9	https://gitserver-vm.reymota.es/creylopez/virtmanager.git	main	main	1	0	0	0	0	0	0	0	0	0	0	0	0	f	f	f	f	0	f	0	f	0	358613	358613	0	t	f	[]	sha1	0		1769497916	1769497918	0
2	1	creylopez	misfinanzas	misfinanzas			9	https://gitserver-vm.reymota.es/creylopez/misfinanzas.git	main	main	1	0	0	0	0	0	0	0	0	0	0	10	9	f	f	f	f	0	f	0	f	0	20936586	20936586	0	t	f	[]	sha1	0		1769497863	1769680568	0
17	1	creylopez	accionesk8s	AccionesK8S	Versión para kubernetes		9	https://gitserver-vm.reymota.es/creylopez/AccionesK8S.git	main	main	1	0	0	0	0	0	0	0	0	0	0	0	0	f	f	f	f	0	f	0	f	0	196520	196520	0	t	f	[]	sha1	0		1769498208	1769498209	0
3	1	creylopez	reymotaappsoc	ReyMotaAppsOC			9	https://gitserver-vm.reymota.es/creylopez/ReyMotaAppsOC.git	main	main	1	0	0	0	0	0	0	0	0	0	0	0	0	f	f	f	f	0	f	0	f	0	14494642	14494642	0	t	f	[]	sha1	0		1769497896	1769497899	0
9	1	creylopez	jenkins-cicd	jenkins-cicd	Configuraciones e instrucciones para desplegar aplicaciones en Kubernetes con Jenkins		9	https://gitserver-vm.reymota.es/creylopez/jenkins-cicd.git	main	main	1	0	0	0	0	0	0	0	0	0	0	0	0	f	f	f	f	0	f	0	f	0	52984	52984	0	t	f	[]	sha1	0		1769498071	1769498072	0
13	1	creylopez	rancher-desktop	rancher-desktop			9	https://gitserver-vm.reymota.es/creylopez/rancher-desktop.git	main	main	1	0	0	0	0	0	0	0	0	0	0	0	0	f	f	f	f	0	f	0	f	0	36253	36253	0	t	f	[]	sha1	0		1769498141	1769498143	0
5	1	creylopez	prueba-ramas	prueba-ramas			9	https://gitserver-vm.reymota.es/creylopez/prueba-ramas.git	main	main	1	0	0	0	0	0	0	0	0	0	0	0	0	f	f	f	f	0	f	0	f	0	29750	29750	0	t	f	[]	sha1	0		1769497934	1769497935	0
6	1	creylopez	rancher-install	rancher-install			9	https://gitserver-vm.reymota.es/creylopez/rancher-install.git	main	main	1	0	0	0	0	0	0	0	0	0	0	0	0	f	f	f	f	0	f	0	f	0	305533	305533	0	t	f	[]	sha1	0		1769498019	1769498021	0
12	1	creylopez	jugaralpadeloc	JugarAlPadelOC			9	https://gitserver-vm.reymota.es/creylopez/JugarAlPadelOC.git	main	main	1	0	0	0	0	0	0	0	0	0	0	0	0	f	f	f	f	0	f	0	f	0	8990005	8990005	0	t	f	[]	sha1	0		1769498121	1769498123	0
7	1	creylopez	virtualization	virtualization			9	https://gitserver-vm.reymota.es/creylopez/virtualization.git	main	main	1	0	0	0	0	0	0	0	0	0	0	0	0	f	f	f	f	0	f	0	f	0	44344	44344	0	t	f	[]	sha1	0		1769498035	1769498036	0
10	1	creylopez	registry-privado	registry-privado			9	https://gitserver-vm.reymota.es/creylopez/registry-privado.git	main	main	1	0	0	0	0	0	0	0	0	0	0	0	0	f	f	f	f	0	f	0	f	0	28960	28960	0	t	f	[]	sha1	0		1769498088	1769498089	0
8	1	creylopez	llamadas	llamadas			9	https://gitserver-vm.reymota.es/creylopez/llamadas.git	master	main	1	0	0	0	0	0	0	0	0	0	0	0	0	f	f	f	f	0	f	0	f	0	44519493	44519493	0	t	f	[]	sha1	0		1769498050	1769498055	0
11	1	creylopez	acciones	acciones			9	https://gitserver-vm.reymota.es/creylopez/acciones.git	main	main	1	0	0	0	0	0	0	0	0	0	0	0	0	f	f	f	f	0	f	0	f	0	160092	160092	0	t	f	[]	sha1	0		1769498103	1769498104	0
18	1	creylopez	openvpn	openvpn			9	https://gitserver-vm.reymota.es/creylopez/openvpn.git	main	main	1	0	0	0	0	0	0	0	0	0	0	0	0	f	f	f	f	0	f	0	f	0	34053	34053	0	t	f	[]	sha1	0		1769498236	1769498237	0
16	1	creylopez	jenkins-install	jenkins-install			9	https://gitserver-vm.reymota.es/creylopez/jenkins-install.git	main	main	1	0	0	0	0	0	0	0	0	0	0	0	0	f	f	f	f	0	f	0	f	0	57350	57350	0	t	f	[]	sha1	0		1769498192	1769498192	0
14	1	creylopez	reevolution	reevolution			9	https://gitserver-vm.reymota.es/creylopez/reevolution.git	main	main	1	0	0	0	0	0	0	0	0	0	0	0	0	f	f	f	f	0	f	0	f	0	35346	35346	0	t	f	[]	sha1	0		1769498161	1769612688	0
1	1	creylopez	cloudnativepg	CloudnativePG			9	https://gitserver-vm.reymota.es/creylopez/CloudnativePG.git	main	main	1	0	0	0	0	0	0	0	0	0	0	0	0	f	f	f	f	0	f	0	f	0	190867	190867	0	t	f	[]	sha1	0		1769497745	1769611451	0
\.


--
-- Data for Name: review; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.review (id, type, reviewer_id, reviewer_team_id, original_author, original_author_id, issue_id, content, official, commit_id, stale, dismissed, created_unix, updated_unix) FROM stdin;
\.


--
-- Data for Name: review_state; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.review_state (id, user_id, pull_id, commit_sha, updated_files, updated_unix) FROM stdin;
\.


--
-- Data for Name: secret; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.secret (id, owner_id, repo_id, name, data, created_unix) FROM stdin;
\.


--
-- Data for Name: session; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.session (key, data, expiry) FROM stdin;
\.


--
-- Data for Name: star; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.star (id, uid, repo_id, created_unix) FROM stdin;
\.


--
-- Data for Name: stopwatch; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.stopwatch (id, issue_id, user_id, created_unix) FROM stdin;
\.


--
-- Data for Name: system_setting; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.system_setting (id, setting_key, setting_value, version, created, updated) FROM stdin;
1	revision		2	1769497658	1769497658
2	picture.disable_gravatar	true	0	1769497658	1769497658
3	picture.enable_federated_avatar	false	0	1769497658	1769497658
\.


--
-- Data for Name: task; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.task (id, doer_id, owner_id, repo_id, type, status, start_time, end_time, payload_content, message, created) FROM stdin;
18	1	1	18	0	4	1769498236	1769498237	{"clone_addr":"https://gitserver-vm.reymota.es/creylopez/openvpn.git","auth_username":"","uid":0,"repo_name":"openvpn","mirror":false,"lfs":false,"lfs_endpoint":"","private":false,"description":"","OriginalURL":"https://gitserver-vm.reymota.es/creylopez/openvpn.git","GitServiceType":9,"Wiki":false,"Issues":false,"Milestones":false,"Labels":false,"Releases":false,"Comments":false,"PullRequests":false,"ReleaseAssets":false,"MigrateToRepoID":0,"mirror_interval":""}	{"Format":"repo.migrate.migrating_topics"}	1769498236
3	1	1	3	0	4	1769497897	1769497899	{"clone_addr":"https://gitserver-vm.reymota.es/creylopez/ReyMotaAppsOC.git","auth_username":"","uid":0,"repo_name":"ReyMotaAppsOC","mirror":false,"lfs":false,"lfs_endpoint":"","private":false,"description":"","OriginalURL":"https://gitserver-vm.reymota.es/creylopez/ReyMotaAppsOC.git","GitServiceType":9,"Wiki":false,"Issues":false,"Milestones":false,"Labels":false,"Releases":false,"Comments":false,"PullRequests":false,"ReleaseAssets":false,"MigrateToRepoID":0,"mirror_interval":""}	{"Format":"repo.migrate.migrating_topics"}	1769497896
1	1	1	1	0	4	1769497747	1769497747	{"clone_addr":"https://gitserver-vm.reymota.es/creylopez/CloudnativePG.git","auth_username":"","uid":0,"repo_name":"CloudnativePG","mirror":false,"lfs":false,"lfs_endpoint":"","private":false,"description":"","OriginalURL":"https://gitserver-vm.reymota.es/creylopez/CloudnativePG.git","GitServiceType":9,"Wiki":false,"Issues":false,"Milestones":false,"Labels":false,"Releases":false,"Comments":false,"PullRequests":false,"ReleaseAssets":false,"MigrateToRepoID":0,"mirror_interval":""}	{"Format":"repo.migrate.migrating_topics"}	1769497745
2	1	1	2	0	4	1769497864	1769497866	{"clone_addr":"https://gitserver-vm.reymota.es/creylopez/misfinanzas.git","auth_username":"","uid":0,"repo_name":"misfinanzas","mirror":false,"lfs":false,"lfs_endpoint":"","private":false,"description":"","OriginalURL":"https://gitserver-vm.reymota.es/creylopez/misfinanzas.git","GitServiceType":9,"Wiki":false,"Issues":false,"Milestones":false,"Labels":false,"Releases":false,"Comments":false,"PullRequests":false,"ReleaseAssets":false,"MigrateToRepoID":0,"mirror_interval":""}	{"Format":"repo.migrate.migrating_topics"}	1769497863
4	1	1	4	0	4	1769497918	1769497918	{"clone_addr":"https://gitserver-vm.reymota.es/creylopez/virtmanager.git","auth_username":"","uid":0,"repo_name":"virtmanager","mirror":false,"lfs":false,"lfs_endpoint":"","private":false,"description":"","OriginalURL":"https://gitserver-vm.reymota.es/creylopez/virtmanager.git","GitServiceType":9,"Wiki":false,"Issues":false,"Milestones":false,"Labels":false,"Releases":false,"Comments":false,"PullRequests":false,"ReleaseAssets":false,"MigrateToRepoID":0,"mirror_interval":""}	{"Format":"repo.migrate.migrating_topics"}	1769497916
5	1	1	5	0	4	1769497935	1769497935	{"clone_addr":"https://gitserver-vm.reymota.es/creylopez/prueba-ramas.git","auth_username":"","uid":0,"repo_name":"prueba-ramas","mirror":false,"lfs":false,"lfs_endpoint":"","private":false,"description":"","OriginalURL":"https://gitserver-vm.reymota.es/creylopez/prueba-ramas.git","GitServiceType":9,"Wiki":false,"Issues":false,"Milestones":false,"Labels":false,"Releases":false,"Comments":false,"PullRequests":false,"ReleaseAssets":false,"MigrateToRepoID":0,"mirror_interval":""}	{"Format":"repo.migrate.migrating_topics"}	1769497934
6	1	1	6	0	4	1769498020	1769498021	{"clone_addr":"https://gitserver-vm.reymota.es/creylopez/rancher-install.git","auth_username":"","uid":0,"repo_name":"rancher-install","mirror":false,"lfs":false,"lfs_endpoint":"","private":false,"description":"","OriginalURL":"https://gitserver-vm.reymota.es/creylopez/rancher-install.git","GitServiceType":9,"Wiki":false,"Issues":false,"Milestones":false,"Labels":false,"Releases":false,"Comments":false,"PullRequests":false,"ReleaseAssets":false,"MigrateToRepoID":0,"mirror_interval":""}	{"Format":"repo.migrate.migrating_topics"}	1769498019
7	1	1	7	0	4	1769498036	1769498036	{"clone_addr":"https://gitserver-vm.reymota.es/creylopez/virtualization.git","auth_username":"","uid":0,"repo_name":"virtualization","mirror":false,"lfs":false,"lfs_endpoint":"","private":false,"description":"","OriginalURL":"https://gitserver-vm.reymota.es/creylopez/virtualization.git","GitServiceType":9,"Wiki":false,"Issues":false,"Milestones":false,"Labels":false,"Releases":false,"Comments":false,"PullRequests":false,"ReleaseAssets":false,"MigrateToRepoID":0,"mirror_interval":""}	{"Format":"repo.migrate.migrating_topics"}	1769498035
11	1	1	11	0	4	1769498104	1769498104	{"clone_addr":"https://gitserver-vm.reymota.es/creylopez/acciones.git","auth_username":"","uid":0,"repo_name":"acciones","mirror":false,"lfs":false,"lfs_endpoint":"","private":false,"description":"","OriginalURL":"https://gitserver-vm.reymota.es/creylopez/acciones.git","GitServiceType":9,"Wiki":false,"Issues":false,"Milestones":false,"Labels":false,"Releases":false,"Comments":false,"PullRequests":false,"ReleaseAssets":false,"MigrateToRepoID":0,"mirror_interval":""}	{"Format":"repo.migrate.migrating_topics"}	1769498103
10	1	1	10	0	4	1769498089	1769498089	{"clone_addr":"https://gitserver-vm.reymota.es/creylopez/registry-privado.git","auth_username":"","uid":0,"repo_name":"registry-privado","mirror":false,"lfs":false,"lfs_endpoint":"","private":false,"description":"","OriginalURL":"https://gitserver-vm.reymota.es/creylopez/registry-privado.git","GitServiceType":9,"Wiki":false,"Issues":false,"Milestones":false,"Labels":false,"Releases":false,"Comments":false,"PullRequests":false,"ReleaseAssets":false,"MigrateToRepoID":0,"mirror_interval":""}	{"Format":"repo.migrate.migrating_topics"}	1769498088
9	1	1	9	0	4	1769498072	1769498072	{"clone_addr":"https://gitserver-vm.reymota.es/creylopez/jenkins-cicd.git","auth_username":"","uid":0,"repo_name":"jenkins-cicd","mirror":false,"lfs":false,"lfs_endpoint":"","private":false,"description":"","OriginalURL":"https://gitserver-vm.reymota.es/creylopez/jenkins-cicd.git","GitServiceType":9,"Wiki":false,"Issues":false,"Milestones":false,"Labels":false,"Releases":false,"Comments":false,"PullRequests":false,"ReleaseAssets":false,"MigrateToRepoID":0,"mirror_interval":""}	{"Format":"repo.migrate.migrating_topics"}	1769498071
8	1	1	8	0	4	1769498051	1769498055	{"clone_addr":"https://gitserver-vm.reymota.es/creylopez/llamadas.git","auth_username":"","uid":0,"repo_name":"llamadas","mirror":false,"lfs":false,"lfs_endpoint":"","private":false,"description":"","OriginalURL":"https://gitserver-vm.reymota.es/creylopez/llamadas.git","GitServiceType":9,"Wiki":false,"Issues":false,"Milestones":false,"Labels":false,"Releases":false,"Comments":false,"PullRequests":false,"ReleaseAssets":false,"MigrateToRepoID":0,"mirror_interval":""}	{"Format":"repo.migrate.migrating_topics"}	1769498050
12	1	1	12	0	4	1769498121	1769498123	{"clone_addr":"https://gitserver-vm.reymota.es/creylopez/JugarAlPadelOC.git","auth_username":"","uid":0,"repo_name":"JugarAlPadelOC","mirror":false,"lfs":false,"lfs_endpoint":"","private":false,"description":"","OriginalURL":"https://gitserver-vm.reymota.es/creylopez/JugarAlPadelOC.git","GitServiceType":9,"Wiki":false,"Issues":false,"Milestones":false,"Labels":false,"Releases":false,"Comments":false,"PullRequests":false,"ReleaseAssets":false,"MigrateToRepoID":0,"mirror_interval":""}	{"Format":"repo.migrate.migrating_topics"}	1769498121
13	1	1	13	0	4	1769498143	1769498143	{"clone_addr":"https://gitserver-vm.reymota.es/creylopez/rancher-desktop.git","auth_username":"","uid":0,"repo_name":"rancher-desktop","mirror":false,"lfs":false,"lfs_endpoint":"","private":false,"description":"","OriginalURL":"https://gitserver-vm.reymota.es/creylopez/rancher-desktop.git","GitServiceType":9,"Wiki":false,"Issues":false,"Milestones":false,"Labels":false,"Releases":false,"Comments":false,"PullRequests":false,"ReleaseAssets":false,"MigrateToRepoID":0,"mirror_interval":""}	{"Format":"repo.migrate.migrating_topics"}	1769498141
14	1	1	14	0	4	1769498162	1769498162	{"clone_addr":"https://gitserver-vm.reymota.es/creylopez/reevolution.git","auth_username":"","uid":0,"repo_name":"reevolution","mirror":false,"lfs":false,"lfs_endpoint":"","private":false,"description":"","OriginalURL":"https://gitserver-vm.reymota.es/creylopez/reevolution.git","GitServiceType":9,"Wiki":false,"Issues":false,"Milestones":false,"Labels":false,"Releases":false,"Comments":false,"PullRequests":false,"ReleaseAssets":false,"MigrateToRepoID":0,"mirror_interval":""}	{"Format":"repo.migrate.migrating_topics"}	1769498161
15	1	1	15	0	4	1769498177	1769498177	{"clone_addr":"https://gitserver-vm.reymota.es/creylopez/peritajes.git","auth_username":"","uid":0,"repo_name":"peritajes","mirror":false,"lfs":false,"lfs_endpoint":"","private":false,"description":"","OriginalURL":"https://gitserver-vm.reymota.es/creylopez/peritajes.git","GitServiceType":9,"Wiki":false,"Issues":false,"Milestones":false,"Labels":false,"Releases":false,"Comments":false,"PullRequests":false,"ReleaseAssets":false,"MigrateToRepoID":0,"mirror_interval":""}	{"Format":"repo.migrate.migrating_topics"}	1769498176
16	1	1	16	0	4	1769498192	1769498192	{"clone_addr":"https://gitserver-vm.reymota.es/creylopez/jenkins-install.git","auth_username":"","uid":0,"repo_name":"jenkins-install","mirror":false,"lfs":false,"lfs_endpoint":"","private":false,"description":"","OriginalURL":"https://gitserver-vm.reymota.es/creylopez/jenkins-install.git","GitServiceType":9,"Wiki":false,"Issues":false,"Milestones":false,"Labels":false,"Releases":false,"Comments":false,"PullRequests":false,"ReleaseAssets":false,"MigrateToRepoID":0,"mirror_interval":""}	{"Format":"repo.migrate.migrating_topics"}	1769498192
17	1	1	17	0	4	1769498209	1769498209	{"clone_addr":"https://gitserver-vm.reymota.es/creylopez/AccionesK8S.git","auth_username":"","uid":0,"repo_name":"AccionesK8S","mirror":false,"lfs":false,"lfs_endpoint":"","private":false,"description":"","OriginalURL":"https://gitserver-vm.reymota.es/creylopez/AccionesK8S.git","GitServiceType":9,"Wiki":false,"Issues":false,"Milestones":false,"Labels":false,"Releases":false,"Comments":false,"PullRequests":false,"ReleaseAssets":false,"MigrateToRepoID":0,"mirror_interval":""}	{"Format":"repo.migrate.migrating_topics"}	1769498208
\.


--
-- Data for Name: team; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.team (id, org_id, lower_name, name, description, authorize, num_repos, num_members, includes_all_repositories, can_create_org_repo) FROM stdin;
\.


--
-- Data for Name: team_invite; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.team_invite (id, token, inviter_id, org_id, team_id, email, created_unix, updated_unix) FROM stdin;
\.


--
-- Data for Name: team_repo; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.team_repo (id, org_id, team_id, repo_id) FROM stdin;
\.


--
-- Data for Name: team_unit; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.team_unit (id, org_id, team_id, type, access_mode) FROM stdin;
\.


--
-- Data for Name: team_user; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.team_user (id, org_id, team_id, uid) FROM stdin;
\.


--
-- Data for Name: topic; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.topic (id, name, repo_count, created_unix, updated_unix) FROM stdin;
\.


--
-- Data for Name: tracked_time; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.tracked_time (id, issue_id, user_id, created_unix, "time", deleted) FROM stdin;
\.


--
-- Data for Name: two_factor; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.two_factor (id, uid, secret, scratch_salt, scratch_hash, last_used_passcode, created_unix, updated_unix) FROM stdin;
\.


--
-- Data for Name: upload; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.upload (id, uuid, name) FROM stdin;
\.


--
-- Data for Name: user; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver."user" (id, lower_name, name, full_name, email, keep_email_private, email_notifications_preference, passwd, passwd_hash_algo, must_change_password, login_type, login_source, login_name, type, location, website, pronouns, rands, salt, language, description, created_unix, updated_unix, last_login_unix, last_repo_visibility, max_repo_creation, is_active, is_admin, is_restricted, allow_git_hook, allow_import_local, allow_create_organization, prohibit_login, avatar, avatar_email, use_custom_avatar, num_followers, num_following, num_stars, num_repos, num_teams, num_members, visibility, repo_admin_change_team_access, diff_view_style, theme, keep_activity_private, keep_pronouns_private, enable_repo_unit_hints) FROM stdin;
1	creylopez	creylopez		creylopez@yahoo.es	f	enabled	1ba96fbf7a4746cc193f679c425320e905cf8e1b2d4e58716d474ec458597ec95cf38f025f5404a856ef239d465716b26d29	pbkdf2$320000$50	f	0	0		0				cd1cd5f80d32f6f07633c2491ee04244	20ac62975e6ed40f2eba9f951ce852c3	es-ES		1769497704	1769683646	1769680285	f	-1	t	t	f	f	f	t	f	ac1f46440b9e0abb7d281359728c9f11fae20602879084a67141336234ab071f	creylopez@yahoo.es	t	0	0	0	18	0	0	0	f		forgejo-auto	f	f	f
\.


--
-- Data for Name: user_badge; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.user_badge (id, badge_id, user_id) FROM stdin;
\.


--
-- Data for Name: user_open_id; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.user_open_id (id, uid, uri, show) FROM stdin;
\.


--
-- Data for Name: user_redirect; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.user_redirect (id, lower_name, redirect_user_id, created_unix) FROM stdin;
\.


--
-- Data for Name: user_setting; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.user_setting (id, user_id, setting_key, setting_value) FROM stdin;
\.


--
-- Data for Name: version; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.version (id, version) FROM stdin;
1	305
\.


--
-- Data for Name: watch; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.watch (id, user_id, repo_id, mode, created_unix, updated_unix) FROM stdin;
1	1	1	1	1769497745	1769497745
2	1	2	1	1769497863	1769497863
3	1	3	1	1769497896	1769497896
4	1	4	1	1769497916	1769497916
5	1	5	1	1769497934	1769497934
6	1	6	1	1769498019	1769498019
7	1	7	1	1769498035	1769498035
8	1	8	1	1769498050	1769498050
9	1	9	1	1769498071	1769498071
10	1	10	1	1769498088	1769498088
11	1	11	1	1769498103	1769498103
12	1	12	1	1769498121	1769498121
13	1	13	1	1769498141	1769498141
14	1	14	1	1769498161	1769498161
15	1	15	1	1769498176	1769498176
16	1	16	1	1769498192	1769498192
17	1	17	1	1769498208	1769498208
18	1	18	1	1769498236	1769498236
\.


--
-- Data for Name: webauthn_credential; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.webauthn_credential (id, name, lower_name, user_id, credential_id, public_key, attestation_type, aaguid, sign_count, clone_warning, backup_eligible, backup_state, legacy, created_unix, updated_unix) FROM stdin;
\.


--
-- Data for Name: webhook; Type: TABLE DATA; Schema: gitserver; Owner: creylopez
--

COPY gitserver.webhook (id, repo_id, owner_id, is_system_webhook, url, http_method, content_type, secret, events, is_active, type, meta, last_status, header_authorization_encrypted, created_unix, updated_unix) FROM stdin;
\.


--
-- Name: abuse_report_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.abuse_report_id_seq', 1, false);


--
-- Name: abuse_report_shadow_copy_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.abuse_report_shadow_copy_id_seq', 1, false);


--
-- Name: access_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.access_id_seq', 1, false);


--
-- Name: access_token_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.access_token_id_seq', 1, false);


--
-- Name: action_artifact_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.action_artifact_id_seq', 1, false);


--
-- Name: action_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.action_id_seq', 22, true);


--
-- Name: action_run_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.action_run_id_seq', 10, true);


--
-- Name: action_run_job_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.action_run_job_id_seq', 10, true);


--
-- Name: action_runner_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.action_runner_id_seq', 1, false);


--
-- Name: action_runner_token_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.action_runner_token_id_seq', 1, false);


--
-- Name: action_schedule_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.action_schedule_id_seq', 1, false);


--
-- Name: action_schedule_spec_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.action_schedule_spec_id_seq', 1, false);


--
-- Name: action_task_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.action_task_id_seq', 1, false);


--
-- Name: action_task_output_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.action_task_output_id_seq', 1, false);


--
-- Name: action_task_step_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.action_task_step_id_seq', 1, false);


--
-- Name: action_tasks_version_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.action_tasks_version_id_seq', 3, true);


--
-- Name: action_variable_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.action_variable_id_seq', 1, false);


--
-- Name: attachment_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.attachment_id_seq', 1, false);


--
-- Name: badge_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.badge_id_seq', 1, false);


--
-- Name: branch_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.branch_id_seq', 26, true);


--
-- Name: collaboration_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.collaboration_id_seq', 1, false);


--
-- Name: comment_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.comment_id_seq', 1, false);


--
-- Name: commit_status_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.commit_status_id_seq', 13, true);


--
-- Name: commit_status_index_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.commit_status_index_id_seq', 13, true);


--
-- Name: commit_status_summary_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.commit_status_summary_id_seq', 9, true);


--
-- Name: dbfs_data_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.dbfs_data_id_seq', 1, false);


--
-- Name: dbfs_meta_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.dbfs_meta_id_seq', 1, false);


--
-- Name: deploy_key_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.deploy_key_id_seq', 1, false);


--
-- Name: email_address_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.email_address_id_seq', 1, true);


--
-- Name: federated_user_activity_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.federated_user_activity_id_seq', 1, false);


--
-- Name: federated_user_follower_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.federated_user_follower_id_seq', 1, false);


--
-- Name: federated_user_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.federated_user_id_seq', 1, false);


--
-- Name: federation_host_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.federation_host_id_seq', 1, false);


--
-- Name: follow_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.follow_id_seq', 1, false);


--
-- Name: following_repo_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.following_repo_id_seq', 1, false);


--
-- Name: forgejo_auth_token_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.forgejo_auth_token_id_seq', 1, false);


--
-- Name: forgejo_blocked_user_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.forgejo_blocked_user_id_seq', 1, false);


--
-- Name: forgejo_repo_flag_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.forgejo_repo_flag_id_seq', 1, false);


--
-- Name: forgejo_version_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.forgejo_version_id_seq', 1, true);


--
-- Name: gpg_key_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.gpg_key_id_seq', 1, false);


--
-- Name: hook_task_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.hook_task_id_seq', 1, false);


--
-- Name: issue_assignees_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.issue_assignees_id_seq', 1, false);


--
-- Name: issue_content_history_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.issue_content_history_id_seq', 1, false);


--
-- Name: issue_dependency_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.issue_dependency_id_seq', 1, false);


--
-- Name: issue_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.issue_id_seq', 1, false);


--
-- Name: issue_label_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.issue_label_id_seq', 1, false);


--
-- Name: issue_user_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.issue_user_id_seq', 1, false);


--
-- Name: issue_watch_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.issue_watch_id_seq', 1, false);


--
-- Name: label_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.label_id_seq', 1, false);


--
-- Name: language_stat_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.language_stat_id_seq', 57, true);


--
-- Name: lfs_lock_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.lfs_lock_id_seq', 1, false);


--
-- Name: lfs_meta_object_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.lfs_meta_object_id_seq', 1, false);


--
-- Name: login_source_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.login_source_id_seq', 1, false);


--
-- Name: milestone_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.milestone_id_seq', 1, false);


--
-- Name: mirror_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.mirror_id_seq', 1, false);


--
-- Name: notice_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.notice_id_seq', 1, false);


--
-- Name: notification_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.notification_id_seq', 1, false);


--
-- Name: oauth2_application_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.oauth2_application_id_seq', 3, true);


--
-- Name: oauth2_authorization_code_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.oauth2_authorization_code_id_seq', 1, false);


--
-- Name: oauth2_grant_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.oauth2_grant_id_seq', 1, false);


--
-- Name: org_user_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.org_user_id_seq', 1, false);


--
-- Name: package_blob_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.package_blob_id_seq', 1, false);


--
-- Name: package_cleanup_rule_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.package_cleanup_rule_id_seq', 1, false);


--
-- Name: package_file_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.package_file_id_seq', 1, false);


--
-- Name: package_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.package_id_seq', 1, false);


--
-- Name: package_property_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.package_property_id_seq', 1, false);


--
-- Name: package_version_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.package_version_id_seq', 1, false);


--
-- Name: project_board_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.project_board_id_seq', 1, false);


--
-- Name: project_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.project_id_seq', 1, false);


--
-- Name: project_issue_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.project_issue_id_seq', 1, false);


--
-- Name: protected_branch_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.protected_branch_id_seq', 1, false);


--
-- Name: protected_tag_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.protected_tag_id_seq', 1, false);


--
-- Name: public_key_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.public_key_id_seq', 1, false);


--
-- Name: pull_auto_merge_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.pull_auto_merge_id_seq', 1, false);


--
-- Name: pull_request_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.pull_request_id_seq', 1, false);


--
-- Name: push_mirror_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.push_mirror_id_seq', 1, false);


--
-- Name: quota_group_mapping_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.quota_group_mapping_id_seq', 1, false);


--
-- Name: quota_group_rule_mapping_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.quota_group_rule_mapping_id_seq', 1, false);


--
-- Name: reaction_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.reaction_id_seq', 1, false);


--
-- Name: release_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.release_id_seq', 1, false);


--
-- Name: renamed_branch_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.renamed_branch_id_seq', 1, false);


--
-- Name: repo_archive_download_count_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.repo_archive_download_count_id_seq', 1, false);


--
-- Name: repo_archiver_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.repo_archiver_id_seq', 8, true);


--
-- Name: repo_indexer_status_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.repo_indexer_status_id_seq', 18, true);


--
-- Name: repo_redirect_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.repo_redirect_id_seq', 1, false);


--
-- Name: repo_transfer_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.repo_transfer_id_seq', 1, false);


--
-- Name: repo_unit_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.repo_unit_id_seq', 144, true);


--
-- Name: repository_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.repository_id_seq', 18, true);


--
-- Name: review_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.review_id_seq', 1, false);


--
-- Name: review_state_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.review_state_id_seq', 1, false);


--
-- Name: secret_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.secret_id_seq', 1, false);


--
-- Name: star_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.star_id_seq', 1, false);


--
-- Name: stopwatch_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.stopwatch_id_seq', 1, false);


--
-- Name: system_setting_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.system_setting_id_seq', 3, true);


--
-- Name: task_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.task_id_seq', 18, true);


--
-- Name: team_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.team_id_seq', 1, false);


--
-- Name: team_invite_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.team_invite_id_seq', 1, false);


--
-- Name: team_repo_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.team_repo_id_seq', 1, false);


--
-- Name: team_unit_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.team_unit_id_seq', 1, false);


--
-- Name: team_user_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.team_user_id_seq', 1, false);


--
-- Name: topic_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.topic_id_seq', 1, false);


--
-- Name: tracked_time_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.tracked_time_id_seq', 1, false);


--
-- Name: two_factor_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.two_factor_id_seq', 1, false);


--
-- Name: upload_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.upload_id_seq', 1, false);


--
-- Name: user_badge_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.user_badge_id_seq', 1, false);


--
-- Name: user_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.user_id_seq', 1, true);


--
-- Name: user_open_id_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.user_open_id_id_seq', 1, false);


--
-- Name: user_redirect_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.user_redirect_id_seq', 1, false);


--
-- Name: user_setting_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.user_setting_id_seq', 1, false);


--
-- Name: version_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.version_id_seq', 1, true);


--
-- Name: watch_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.watch_id_seq', 18, true);


--
-- Name: webauthn_credential_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.webauthn_credential_id_seq', 1, false);


--
-- Name: webhook_id_seq; Type: SEQUENCE SET; Schema: gitserver; Owner: creylopez
--

SELECT pg_catalog.setval('gitserver.webhook_id_seq', 1, false);


--
-- Name: abuse_report abuse_report_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.abuse_report
    ADD CONSTRAINT abuse_report_pkey PRIMARY KEY (id);


--
-- Name: abuse_report_shadow_copy abuse_report_shadow_copy_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.abuse_report_shadow_copy
    ADD CONSTRAINT abuse_report_shadow_copy_pkey PRIMARY KEY (id);


--
-- Name: access access_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.access
    ADD CONSTRAINT access_pkey PRIMARY KEY (id);


--
-- Name: access_token access_token_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.access_token
    ADD CONSTRAINT access_token_pkey PRIMARY KEY (id);


--
-- Name: action_artifact action_artifact_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.action_artifact
    ADD CONSTRAINT action_artifact_pkey PRIMARY KEY (id);


--
-- Name: action action_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.action
    ADD CONSTRAINT action_pkey PRIMARY KEY (id);


--
-- Name: action_run_index action_run_index_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.action_run_index
    ADD CONSTRAINT action_run_index_pkey PRIMARY KEY (group_id);


--
-- Name: action_run_job action_run_job_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.action_run_job
    ADD CONSTRAINT action_run_job_pkey PRIMARY KEY (id);


--
-- Name: action_run action_run_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.action_run
    ADD CONSTRAINT action_run_pkey PRIMARY KEY (id);


--
-- Name: action_runner action_runner_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.action_runner
    ADD CONSTRAINT action_runner_pkey PRIMARY KEY (id);


--
-- Name: action_runner_token action_runner_token_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.action_runner_token
    ADD CONSTRAINT action_runner_token_pkey PRIMARY KEY (id);


--
-- Name: action_schedule action_schedule_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.action_schedule
    ADD CONSTRAINT action_schedule_pkey PRIMARY KEY (id);


--
-- Name: action_schedule_spec action_schedule_spec_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.action_schedule_spec
    ADD CONSTRAINT action_schedule_spec_pkey PRIMARY KEY (id);


--
-- Name: action_task_output action_task_output_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.action_task_output
    ADD CONSTRAINT action_task_output_pkey PRIMARY KEY (id);


--
-- Name: action_task action_task_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.action_task
    ADD CONSTRAINT action_task_pkey PRIMARY KEY (id);


--
-- Name: action_task_step action_task_step_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.action_task_step
    ADD CONSTRAINT action_task_step_pkey PRIMARY KEY (id);


--
-- Name: action_tasks_version action_tasks_version_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.action_tasks_version
    ADD CONSTRAINT action_tasks_version_pkey PRIMARY KEY (id);


--
-- Name: action_variable action_variable_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.action_variable
    ADD CONSTRAINT action_variable_pkey PRIMARY KEY (id);


--
-- Name: app_state app_state_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.app_state
    ADD CONSTRAINT app_state_pkey PRIMARY KEY (id);


--
-- Name: attachment attachment_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.attachment
    ADD CONSTRAINT attachment_pkey PRIMARY KEY (id);


--
-- Name: badge badge_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.badge
    ADD CONSTRAINT badge_pkey PRIMARY KEY (id);


--
-- Name: branch branch_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.branch
    ADD CONSTRAINT branch_pkey PRIMARY KEY (id);


--
-- Name: collaboration collaboration_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.collaboration
    ADD CONSTRAINT collaboration_pkey PRIMARY KEY (id);


--
-- Name: comment comment_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.comment
    ADD CONSTRAINT comment_pkey PRIMARY KEY (id);


--
-- Name: commit_status_index commit_status_index_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.commit_status_index
    ADD CONSTRAINT commit_status_index_pkey PRIMARY KEY (id);


--
-- Name: commit_status commit_status_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.commit_status
    ADD CONSTRAINT commit_status_pkey PRIMARY KEY (id);


--
-- Name: commit_status_summary commit_status_summary_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.commit_status_summary
    ADD CONSTRAINT commit_status_summary_pkey PRIMARY KEY (id);


--
-- Name: dbfs_data dbfs_data_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.dbfs_data
    ADD CONSTRAINT dbfs_data_pkey PRIMARY KEY (id);


--
-- Name: dbfs_meta dbfs_meta_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.dbfs_meta
    ADD CONSTRAINT dbfs_meta_pkey PRIMARY KEY (id);


--
-- Name: deploy_key deploy_key_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.deploy_key
    ADD CONSTRAINT deploy_key_pkey PRIMARY KEY (id);


--
-- Name: email_address email_address_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.email_address
    ADD CONSTRAINT email_address_pkey PRIMARY KEY (id);


--
-- Name: email_hash email_hash_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.email_hash
    ADD CONSTRAINT email_hash_pkey PRIMARY KEY (hash);


--
-- Name: external_login_user external_login_user_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.external_login_user
    ADD CONSTRAINT external_login_user_pkey PRIMARY KEY (external_id, login_source_id);


--
-- Name: federated_user_activity federated_user_activity_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.federated_user_activity
    ADD CONSTRAINT federated_user_activity_pkey PRIMARY KEY (id);


--
-- Name: federated_user_follower federated_user_follower_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.federated_user_follower
    ADD CONSTRAINT federated_user_follower_pkey PRIMARY KEY (id);


--
-- Name: federated_user federated_user_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.federated_user
    ADD CONSTRAINT federated_user_pkey PRIMARY KEY (id);


--
-- Name: federation_host federation_host_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.federation_host
    ADD CONSTRAINT federation_host_pkey PRIMARY KEY (id);


--
-- Name: follow follow_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.follow
    ADD CONSTRAINT follow_pkey PRIMARY KEY (id);


--
-- Name: following_repo following_repo_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.following_repo
    ADD CONSTRAINT following_repo_pkey PRIMARY KEY (id);


--
-- Name: forgejo_auth_token forgejo_auth_token_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.forgejo_auth_token
    ADD CONSTRAINT forgejo_auth_token_pkey PRIMARY KEY (id);


--
-- Name: forgejo_blocked_user forgejo_blocked_user_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.forgejo_blocked_user
    ADD CONSTRAINT forgejo_blocked_user_pkey PRIMARY KEY (id);


--
-- Name: forgejo_repo_flag forgejo_repo_flag_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.forgejo_repo_flag
    ADD CONSTRAINT forgejo_repo_flag_pkey PRIMARY KEY (id);


--
-- Name: forgejo_version forgejo_version_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.forgejo_version
    ADD CONSTRAINT forgejo_version_pkey PRIMARY KEY (id);


--
-- Name: gpg_key_import gpg_key_import_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.gpg_key_import
    ADD CONSTRAINT gpg_key_import_pkey PRIMARY KEY (key_id);


--
-- Name: gpg_key gpg_key_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.gpg_key
    ADD CONSTRAINT gpg_key_pkey PRIMARY KEY (id);


--
-- Name: hook_task hook_task_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.hook_task
    ADD CONSTRAINT hook_task_pkey PRIMARY KEY (id);


--
-- Name: issue_assignees issue_assignees_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.issue_assignees
    ADD CONSTRAINT issue_assignees_pkey PRIMARY KEY (id);


--
-- Name: issue_content_history issue_content_history_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.issue_content_history
    ADD CONSTRAINT issue_content_history_pkey PRIMARY KEY (id);


--
-- Name: issue_dependency issue_dependency_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.issue_dependency
    ADD CONSTRAINT issue_dependency_pkey PRIMARY KEY (id);


--
-- Name: issue_index issue_index_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.issue_index
    ADD CONSTRAINT issue_index_pkey PRIMARY KEY (group_id);


--
-- Name: issue_label issue_label_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.issue_label
    ADD CONSTRAINT issue_label_pkey PRIMARY KEY (id);


--
-- Name: issue issue_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.issue
    ADD CONSTRAINT issue_pkey PRIMARY KEY (id);


--
-- Name: issue_user issue_user_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.issue_user
    ADD CONSTRAINT issue_user_pkey PRIMARY KEY (id);


--
-- Name: issue_watch issue_watch_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.issue_watch
    ADD CONSTRAINT issue_watch_pkey PRIMARY KEY (id);


--
-- Name: label label_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.label
    ADD CONSTRAINT label_pkey PRIMARY KEY (id);


--
-- Name: language_stat language_stat_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.language_stat
    ADD CONSTRAINT language_stat_pkey PRIMARY KEY (id);


--
-- Name: lfs_lock lfs_lock_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.lfs_lock
    ADD CONSTRAINT lfs_lock_pkey PRIMARY KEY (id);


--
-- Name: lfs_meta_object lfs_meta_object_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.lfs_meta_object
    ADD CONSTRAINT lfs_meta_object_pkey PRIMARY KEY (id);


--
-- Name: login_source login_source_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.login_source
    ADD CONSTRAINT login_source_pkey PRIMARY KEY (id);


--
-- Name: milestone milestone_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.milestone
    ADD CONSTRAINT milestone_pkey PRIMARY KEY (id);


--
-- Name: mirror mirror_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.mirror
    ADD CONSTRAINT mirror_pkey PRIMARY KEY (id);


--
-- Name: notice notice_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.notice
    ADD CONSTRAINT notice_pkey PRIMARY KEY (id);


--
-- Name: notification notification_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.notification
    ADD CONSTRAINT notification_pkey PRIMARY KEY (id);


--
-- Name: oauth2_application oauth2_application_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.oauth2_application
    ADD CONSTRAINT oauth2_application_pkey PRIMARY KEY (id);


--
-- Name: oauth2_authorization_code oauth2_authorization_code_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.oauth2_authorization_code
    ADD CONSTRAINT oauth2_authorization_code_pkey PRIMARY KEY (id);


--
-- Name: oauth2_grant oauth2_grant_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.oauth2_grant
    ADD CONSTRAINT oauth2_grant_pkey PRIMARY KEY (id);


--
-- Name: org_user org_user_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.org_user
    ADD CONSTRAINT org_user_pkey PRIMARY KEY (id);


--
-- Name: package_blob package_blob_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.package_blob
    ADD CONSTRAINT package_blob_pkey PRIMARY KEY (id);


--
-- Name: package_blob_upload package_blob_upload_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.package_blob_upload
    ADD CONSTRAINT package_blob_upload_pkey PRIMARY KEY (id);


--
-- Name: package_cleanup_rule package_cleanup_rule_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.package_cleanup_rule
    ADD CONSTRAINT package_cleanup_rule_pkey PRIMARY KEY (id);


--
-- Name: package_file package_file_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.package_file
    ADD CONSTRAINT package_file_pkey PRIMARY KEY (id);


--
-- Name: package package_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.package
    ADD CONSTRAINT package_pkey PRIMARY KEY (id);


--
-- Name: package_property package_property_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.package_property
    ADD CONSTRAINT package_property_pkey PRIMARY KEY (id);


--
-- Name: package_version package_version_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.package_version
    ADD CONSTRAINT package_version_pkey PRIMARY KEY (id);


--
-- Name: project_board project_board_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.project_board
    ADD CONSTRAINT project_board_pkey PRIMARY KEY (id);


--
-- Name: project_issue project_issue_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.project_issue
    ADD CONSTRAINT project_issue_pkey PRIMARY KEY (id);


--
-- Name: project project_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.project
    ADD CONSTRAINT project_pkey PRIMARY KEY (id);


--
-- Name: protected_branch protected_branch_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.protected_branch
    ADD CONSTRAINT protected_branch_pkey PRIMARY KEY (id);


--
-- Name: protected_tag protected_tag_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.protected_tag
    ADD CONSTRAINT protected_tag_pkey PRIMARY KEY (id);


--
-- Name: public_key public_key_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.public_key
    ADD CONSTRAINT public_key_pkey PRIMARY KEY (id);


--
-- Name: pull_auto_merge pull_auto_merge_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.pull_auto_merge
    ADD CONSTRAINT pull_auto_merge_pkey PRIMARY KEY (id);


--
-- Name: pull_request pull_request_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.pull_request
    ADD CONSTRAINT pull_request_pkey PRIMARY KEY (id);


--
-- Name: push_mirror push_mirror_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.push_mirror
    ADD CONSTRAINT push_mirror_pkey PRIMARY KEY (id);


--
-- Name: quota_group_mapping quota_group_mapping_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.quota_group_mapping
    ADD CONSTRAINT quota_group_mapping_pkey PRIMARY KEY (id);


--
-- Name: quota_group quota_group_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.quota_group
    ADD CONSTRAINT quota_group_pkey PRIMARY KEY (name);


--
-- Name: quota_group_rule_mapping quota_group_rule_mapping_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.quota_group_rule_mapping
    ADD CONSTRAINT quota_group_rule_mapping_pkey PRIMARY KEY (id);


--
-- Name: quota_rule quota_rule_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.quota_rule
    ADD CONSTRAINT quota_rule_pkey PRIMARY KEY (name);


--
-- Name: reaction reaction_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.reaction
    ADD CONSTRAINT reaction_pkey PRIMARY KEY (id);


--
-- Name: release release_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.release
    ADD CONSTRAINT release_pkey PRIMARY KEY (id);


--
-- Name: renamed_branch renamed_branch_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.renamed_branch
    ADD CONSTRAINT renamed_branch_pkey PRIMARY KEY (id);


--
-- Name: repo_archive_download_count repo_archive_download_count_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.repo_archive_download_count
    ADD CONSTRAINT repo_archive_download_count_pkey PRIMARY KEY (id);


--
-- Name: repo_archiver repo_archiver_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.repo_archiver
    ADD CONSTRAINT repo_archiver_pkey PRIMARY KEY (id);


--
-- Name: repo_indexer_status repo_indexer_status_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.repo_indexer_status
    ADD CONSTRAINT repo_indexer_status_pkey PRIMARY KEY (id);


--
-- Name: repo_redirect repo_redirect_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.repo_redirect
    ADD CONSTRAINT repo_redirect_pkey PRIMARY KEY (id);


--
-- Name: repo_topic repo_topic_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.repo_topic
    ADD CONSTRAINT repo_topic_pkey PRIMARY KEY (repo_id, topic_id);


--
-- Name: repo_transfer repo_transfer_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.repo_transfer
    ADD CONSTRAINT repo_transfer_pkey PRIMARY KEY (id);


--
-- Name: repo_unit repo_unit_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.repo_unit
    ADD CONSTRAINT repo_unit_pkey PRIMARY KEY (id);


--
-- Name: repository repository_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.repository
    ADD CONSTRAINT repository_pkey PRIMARY KEY (id);


--
-- Name: review review_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.review
    ADD CONSTRAINT review_pkey PRIMARY KEY (id);


--
-- Name: review_state review_state_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.review_state
    ADD CONSTRAINT review_state_pkey PRIMARY KEY (id);


--
-- Name: secret secret_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.secret
    ADD CONSTRAINT secret_pkey PRIMARY KEY (id);


--
-- Name: session session_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.session
    ADD CONSTRAINT session_pkey PRIMARY KEY (key);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (id);


--
-- Name: stopwatch stopwatch_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.stopwatch
    ADD CONSTRAINT stopwatch_pkey PRIMARY KEY (id);


--
-- Name: system_setting system_setting_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.system_setting
    ADD CONSTRAINT system_setting_pkey PRIMARY KEY (id);


--
-- Name: task task_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.task
    ADD CONSTRAINT task_pkey PRIMARY KEY (id);


--
-- Name: team_invite team_invite_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.team_invite
    ADD CONSTRAINT team_invite_pkey PRIMARY KEY (id);


--
-- Name: team team_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.team
    ADD CONSTRAINT team_pkey PRIMARY KEY (id);


--
-- Name: team_repo team_repo_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.team_repo
    ADD CONSTRAINT team_repo_pkey PRIMARY KEY (id);


--
-- Name: team_unit team_unit_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.team_unit
    ADD CONSTRAINT team_unit_pkey PRIMARY KEY (id);


--
-- Name: team_user team_user_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.team_user
    ADD CONSTRAINT team_user_pkey PRIMARY KEY (id);


--
-- Name: topic topic_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.topic
    ADD CONSTRAINT topic_pkey PRIMARY KEY (id);


--
-- Name: tracked_time tracked_time_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.tracked_time
    ADD CONSTRAINT tracked_time_pkey PRIMARY KEY (id);


--
-- Name: two_factor two_factor_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.two_factor
    ADD CONSTRAINT two_factor_pkey PRIMARY KEY (id);


--
-- Name: upload upload_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.upload
    ADD CONSTRAINT upload_pkey PRIMARY KEY (id);


--
-- Name: user_badge user_badge_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.user_badge
    ADD CONSTRAINT user_badge_pkey PRIMARY KEY (id);


--
-- Name: user_open_id user_open_id_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.user_open_id
    ADD CONSTRAINT user_open_id_pkey PRIMARY KEY (id);


--
-- Name: user user_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver."user"
    ADD CONSTRAINT user_pkey PRIMARY KEY (id);


--
-- Name: user_redirect user_redirect_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.user_redirect
    ADD CONSTRAINT user_redirect_pkey PRIMARY KEY (id);


--
-- Name: user_setting user_setting_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.user_setting
    ADD CONSTRAINT user_setting_pkey PRIMARY KEY (id);


--
-- Name: version version_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.version
    ADD CONSTRAINT version_pkey PRIMARY KEY (id);


--
-- Name: watch watch_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.watch
    ADD CONSTRAINT watch_pkey PRIMARY KEY (id);


--
-- Name: webauthn_credential webauthn_credential_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.webauthn_credential
    ADD CONSTRAINT webauthn_credential_pkey PRIMARY KEY (id);


--
-- Name: webhook webhook_pkey; Type: CONSTRAINT; Schema: gitserver; Owner: creylopez
--

ALTER TABLE ONLY gitserver.webhook
    ADD CONSTRAINT webhook_pkey PRIMARY KEY (id);


--
-- Name: IDX_abuse_report_category; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_abuse_report_category" ON gitserver.abuse_report USING btree (category);


--
-- Name: IDX_abuse_report_content_type; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_abuse_report_content_type" ON gitserver.abuse_report USING btree (content_type);


--
-- Name: IDX_abuse_report_status; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_abuse_report_status" ON gitserver.abuse_report USING btree (status);


--
-- Name: IDX_access_token_created_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_access_token_created_unix" ON gitserver.access_token USING btree (created_unix);


--
-- Name: IDX_access_token_token_last_eight; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_access_token_token_last_eight" ON gitserver.access_token USING btree (token_last_eight);


--
-- Name: IDX_access_token_uid; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_access_token_uid" ON gitserver.access_token USING btree (uid);


--
-- Name: IDX_access_token_updated_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_access_token_updated_unix" ON gitserver.access_token USING btree (updated_unix);


--
-- Name: IDX_action_artifact_artifact_name; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_artifact_artifact_name" ON gitserver.action_artifact USING btree (artifact_name);


--
-- Name: IDX_action_artifact_artifact_path; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_artifact_artifact_path" ON gitserver.action_artifact USING btree (artifact_path);


--
-- Name: IDX_action_artifact_expired_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_artifact_expired_unix" ON gitserver.action_artifact USING btree (expired_unix);


--
-- Name: IDX_action_artifact_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_artifact_repo_id" ON gitserver.action_artifact USING btree (repo_id);


--
-- Name: IDX_action_artifact_run_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_artifact_run_id" ON gitserver.action_artifact USING btree (run_id);


--
-- Name: IDX_action_artifact_status; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_artifact_status" ON gitserver.action_artifact USING btree (status);


--
-- Name: IDX_action_artifact_updated_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_artifact_updated_unix" ON gitserver.action_artifact USING btree (updated_unix);


--
-- Name: IDX_action_au_r_c_u_d; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_au_r_c_u_d" ON gitserver.action USING btree (act_user_id, repo_id, created_unix, user_id, is_deleted);


--
-- Name: IDX_action_c_u_d; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_c_u_d" ON gitserver.action USING btree (created_unix, user_id, is_deleted);


--
-- Name: IDX_action_comment_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_comment_id" ON gitserver.action USING btree (comment_id);


--
-- Name: IDX_action_r_u_d; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_r_u_d" ON gitserver.action USING btree (repo_id, user_id, is_deleted);


--
-- Name: IDX_action_run_approved_by; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_run_approved_by" ON gitserver.action_run USING btree (approved_by);


--
-- Name: IDX_action_run_index; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_run_index" ON gitserver.action_run USING btree (index);


--
-- Name: IDX_action_run_index_max_index; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_run_index_max_index" ON gitserver.action_run_index USING btree (max_index);


--
-- Name: IDX_action_run_job_commit_sha; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_run_job_commit_sha" ON gitserver.action_run_job USING btree (commit_sha);


--
-- Name: IDX_action_run_job_owner_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_run_job_owner_id" ON gitserver.action_run_job USING btree (owner_id);


--
-- Name: IDX_action_run_job_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_run_job_repo_id" ON gitserver.action_run_job USING btree (repo_id);


--
-- Name: IDX_action_run_job_run_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_run_job_run_id" ON gitserver.action_run_job USING btree (run_id);


--
-- Name: IDX_action_run_job_status; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_run_job_status" ON gitserver.action_run_job USING btree (status);


--
-- Name: IDX_action_run_job_updated; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_run_job_updated" ON gitserver.action_run_job USING btree (updated);


--
-- Name: IDX_action_run_owner_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_run_owner_id" ON gitserver.action_run USING btree (owner_id);


--
-- Name: IDX_action_run_ref; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_run_ref" ON gitserver.action_run USING btree (ref);


--
-- Name: IDX_action_run_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_run_repo_id" ON gitserver.action_run USING btree (repo_id);


--
-- Name: IDX_action_run_status; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_run_status" ON gitserver.action_run USING btree (status);


--
-- Name: IDX_action_run_trigger_user_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_run_trigger_user_id" ON gitserver.action_run USING btree (trigger_user_id);


--
-- Name: IDX_action_run_workflow_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_run_workflow_id" ON gitserver.action_run USING btree (workflow_id);


--
-- Name: IDX_action_runner_last_active; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_runner_last_active" ON gitserver.action_runner USING btree (last_active);


--
-- Name: IDX_action_runner_last_online; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_runner_last_online" ON gitserver.action_runner USING btree (last_online);


--
-- Name: IDX_action_runner_owner_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_runner_owner_id" ON gitserver.action_runner USING btree (owner_id);


--
-- Name: IDX_action_runner_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_runner_repo_id" ON gitserver.action_runner USING btree (repo_id);


--
-- Name: IDX_action_runner_token_owner_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_runner_token_owner_id" ON gitserver.action_runner_token USING btree (owner_id);


--
-- Name: IDX_action_runner_token_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_runner_token_repo_id" ON gitserver.action_runner_token USING btree (repo_id);


--
-- Name: IDX_action_schedule_owner_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_schedule_owner_id" ON gitserver.action_schedule USING btree (owner_id);


--
-- Name: IDX_action_schedule_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_schedule_repo_id" ON gitserver.action_schedule USING btree (repo_id);


--
-- Name: IDX_action_schedule_spec_next; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_schedule_spec_next" ON gitserver.action_schedule_spec USING btree (next);


--
-- Name: IDX_action_schedule_spec_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_schedule_spec_repo_id" ON gitserver.action_schedule_spec USING btree (repo_id);


--
-- Name: IDX_action_schedule_spec_schedule_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_schedule_spec_schedule_id" ON gitserver.action_schedule_spec USING btree (schedule_id);


--
-- Name: IDX_action_task_commit_sha; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_task_commit_sha" ON gitserver.action_task USING btree (commit_sha);


--
-- Name: IDX_action_task_output_task_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_task_output_task_id" ON gitserver.action_task_output USING btree (task_id);


--
-- Name: IDX_action_task_owner_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_task_owner_id" ON gitserver.action_task USING btree (owner_id);


--
-- Name: IDX_action_task_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_task_repo_id" ON gitserver.action_task USING btree (repo_id);


--
-- Name: IDX_action_task_runner_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_task_runner_id" ON gitserver.action_task USING btree (runner_id);


--
-- Name: IDX_action_task_started; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_task_started" ON gitserver.action_task USING btree (started);


--
-- Name: IDX_action_task_status; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_task_status" ON gitserver.action_task USING btree (status);


--
-- Name: IDX_action_task_step_index; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_task_step_index" ON gitserver.action_task_step USING btree (index);


--
-- Name: IDX_action_task_step_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_task_step_repo_id" ON gitserver.action_task_step USING btree (repo_id);


--
-- Name: IDX_action_task_step_status; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_task_step_status" ON gitserver.action_task_step USING btree (status);


--
-- Name: IDX_action_task_step_task_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_task_step_task_id" ON gitserver.action_task_step USING btree (task_id);


--
-- Name: IDX_action_task_stopped_log_expired; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_task_stopped_log_expired" ON gitserver.action_task USING btree (stopped, log_expired);


--
-- Name: IDX_action_task_token_last_eight; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_task_token_last_eight" ON gitserver.action_task USING btree (token_last_eight);


--
-- Name: IDX_action_task_updated; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_task_updated" ON gitserver.action_task USING btree (updated);


--
-- Name: IDX_action_tasks_version_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_tasks_version_repo_id" ON gitserver.action_tasks_version USING btree (repo_id);


--
-- Name: IDX_action_user_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_user_id" ON gitserver.action USING btree (user_id);


--
-- Name: IDX_action_variable_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_action_variable_repo_id" ON gitserver.action_variable USING btree (repo_id);


--
-- Name: IDX_attachment_comment_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_attachment_comment_id" ON gitserver.attachment USING btree (comment_id);


--
-- Name: IDX_attachment_issue_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_attachment_issue_id" ON gitserver.attachment USING btree (issue_id);


--
-- Name: IDX_attachment_release_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_attachment_release_id" ON gitserver.attachment USING btree (release_id);


--
-- Name: IDX_attachment_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_attachment_repo_id" ON gitserver.attachment USING btree (repo_id);


--
-- Name: IDX_attachment_uploader_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_attachment_uploader_id" ON gitserver.attachment USING btree (uploader_id);


--
-- Name: IDX_branch_deleted_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_branch_deleted_unix" ON gitserver.branch USING btree (deleted_unix);


--
-- Name: IDX_branch_is_deleted; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_branch_is_deleted" ON gitserver.branch USING btree (is_deleted);


--
-- Name: IDX_collaboration_created_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_collaboration_created_unix" ON gitserver.collaboration USING btree (created_unix);


--
-- Name: IDX_collaboration_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_collaboration_repo_id" ON gitserver.collaboration USING btree (repo_id);


--
-- Name: IDX_collaboration_updated_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_collaboration_updated_unix" ON gitserver.collaboration USING btree (updated_unix);


--
-- Name: IDX_collaboration_user_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_collaboration_user_id" ON gitserver.collaboration USING btree (user_id);


--
-- Name: IDX_comment_created_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_comment_created_unix" ON gitserver.comment USING btree (created_unix);


--
-- Name: IDX_comment_dependent_issue_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_comment_dependent_issue_id" ON gitserver.comment USING btree (dependent_issue_id);


--
-- Name: IDX_comment_issue_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_comment_issue_id" ON gitserver.comment USING btree (issue_id);


--
-- Name: IDX_comment_poster_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_comment_poster_id" ON gitserver.comment USING btree (poster_id);


--
-- Name: IDX_comment_ref_comment_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_comment_ref_comment_id" ON gitserver.comment USING btree (ref_comment_id);


--
-- Name: IDX_comment_ref_issue_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_comment_ref_issue_id" ON gitserver.comment USING btree (ref_issue_id);


--
-- Name: IDX_comment_ref_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_comment_ref_repo_id" ON gitserver.comment USING btree (ref_repo_id);


--
-- Name: IDX_comment_review_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_comment_review_id" ON gitserver.comment USING btree (review_id);


--
-- Name: IDX_comment_type; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_comment_type" ON gitserver.comment USING btree (type);


--
-- Name: IDX_comment_updated_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_comment_updated_unix" ON gitserver.comment USING btree (updated_unix);


--
-- Name: IDX_commit_status_context_hash; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_commit_status_context_hash" ON gitserver.commit_status USING btree (context_hash);


--
-- Name: IDX_commit_status_created_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_commit_status_created_unix" ON gitserver.commit_status USING btree (created_unix);


--
-- Name: IDX_commit_status_index; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_commit_status_index" ON gitserver.commit_status USING btree (index);


--
-- Name: IDX_commit_status_index_max_index; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_commit_status_index_max_index" ON gitserver.commit_status_index USING btree (max_index);


--
-- Name: IDX_commit_status_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_commit_status_repo_id" ON gitserver.commit_status USING btree (repo_id);


--
-- Name: IDX_commit_status_sha; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_commit_status_sha" ON gitserver.commit_status USING btree (sha);


--
-- Name: IDX_commit_status_summary_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_commit_status_summary_repo_id" ON gitserver.commit_status_summary USING btree (repo_id);


--
-- Name: IDX_commit_status_summary_sha; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_commit_status_summary_sha" ON gitserver.commit_status_summary USING btree (sha);


--
-- Name: IDX_commit_status_updated_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_commit_status_updated_unix" ON gitserver.commit_status USING btree (updated_unix);


--
-- Name: IDX_dbfs_data_meta_offset; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_dbfs_data_meta_offset" ON gitserver.dbfs_data USING btree (meta_id, blob_offset);


--
-- Name: IDX_deploy_key_key_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_deploy_key_key_id" ON gitserver.deploy_key USING btree (key_id);


--
-- Name: IDX_deploy_key_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_deploy_key_repo_id" ON gitserver.deploy_key USING btree (repo_id);


--
-- Name: IDX_email_address_uid; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_email_address_uid" ON gitserver.email_address USING btree (uid);


--
-- Name: IDX_external_login_user_provider; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_external_login_user_provider" ON gitserver.external_login_user USING btree (provider);


--
-- Name: IDX_external_login_user_user_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_external_login_user_user_id" ON gitserver.external_login_user USING btree (user_id);


--
-- Name: IDX_federated_user_user_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_federated_user_user_id" ON gitserver.federated_user USING btree (user_id);


--
-- Name: IDX_federation_host_host_fqdn; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_federation_host_host_fqdn" ON gitserver.federation_host USING btree (host_fqdn);


--
-- Name: IDX_federation_host_host_port; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_federation_host_host_port" ON gitserver.federation_host USING btree (host_port);


--
-- Name: IDX_follow_created_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_follow_created_unix" ON gitserver.follow USING btree (created_unix);


--
-- Name: IDX_forgejo_auth_token_uid; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_forgejo_auth_token_uid" ON gitserver.forgejo_auth_token USING btree (uid);


--
-- Name: IDX_forgejo_blocked_user_block_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_forgejo_blocked_user_block_id" ON gitserver.forgejo_blocked_user USING btree (block_id);


--
-- Name: IDX_forgejo_blocked_user_user_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_forgejo_blocked_user_user_id" ON gitserver.forgejo_blocked_user USING btree (user_id);


--
-- Name: IDX_forgejo_repo_flag_name; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_forgejo_repo_flag_name" ON gitserver.forgejo_repo_flag USING btree (name);


--
-- Name: IDX_forgejo_repo_flag_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_forgejo_repo_flag_repo_id" ON gitserver.forgejo_repo_flag USING btree (repo_id);


--
-- Name: IDX_gpg_key_key_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_gpg_key_key_id" ON gitserver.gpg_key USING btree (key_id);


--
-- Name: IDX_gpg_key_owner_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_gpg_key_owner_id" ON gitserver.gpg_key USING btree (owner_id);


--
-- Name: IDX_hook_task_hook_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_hook_task_hook_id" ON gitserver.hook_task USING btree (hook_id);


--
-- Name: IDX_issue_assignees_assignee_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_issue_assignees_assignee_id" ON gitserver.issue_assignees USING btree (assignee_id);


--
-- Name: IDX_issue_assignees_issue_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_issue_assignees_issue_id" ON gitserver.issue_assignees USING btree (issue_id);


--
-- Name: IDX_issue_closed_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_issue_closed_unix" ON gitserver.issue USING btree (closed_unix);


--
-- Name: IDX_issue_content_history_comment_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_issue_content_history_comment_id" ON gitserver.issue_content_history USING btree (comment_id);


--
-- Name: IDX_issue_content_history_edited_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_issue_content_history_edited_unix" ON gitserver.issue_content_history USING btree (edited_unix);


--
-- Name: IDX_issue_content_history_issue_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_issue_content_history_issue_id" ON gitserver.issue_content_history USING btree (issue_id);


--
-- Name: IDX_issue_created_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_issue_created_unix" ON gitserver.issue USING btree (created_unix);


--
-- Name: IDX_issue_deadline_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_issue_deadline_unix" ON gitserver.issue USING btree (deadline_unix);


--
-- Name: IDX_issue_index_max_index; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_issue_index_max_index" ON gitserver.issue_index USING btree (max_index);


--
-- Name: IDX_issue_is_closed; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_issue_is_closed" ON gitserver.issue USING btree (is_closed);


--
-- Name: IDX_issue_is_pull; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_issue_is_pull" ON gitserver.issue USING btree (is_pull);


--
-- Name: IDX_issue_milestone_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_issue_milestone_id" ON gitserver.issue USING btree (milestone_id);


--
-- Name: IDX_issue_original_author_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_issue_original_author_id" ON gitserver.issue USING btree (original_author_id);


--
-- Name: IDX_issue_poster_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_issue_poster_id" ON gitserver.issue USING btree (poster_id);


--
-- Name: IDX_issue_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_issue_repo_id" ON gitserver.issue USING btree (repo_id);


--
-- Name: IDX_issue_updated_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_issue_updated_unix" ON gitserver.issue USING btree (updated_unix);


--
-- Name: IDX_issue_user_issue_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_issue_user_issue_id" ON gitserver.issue_user USING btree (issue_id);


--
-- Name: IDX_issue_user_uid; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_issue_user_uid" ON gitserver.issue_user USING btree (uid);


--
-- Name: IDX_label_created_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_label_created_unix" ON gitserver.label USING btree (created_unix);


--
-- Name: IDX_label_org_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_label_org_id" ON gitserver.label USING btree (org_id);


--
-- Name: IDX_label_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_label_repo_id" ON gitserver.label USING btree (repo_id);


--
-- Name: IDX_label_updated_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_label_updated_unix" ON gitserver.label USING btree (updated_unix);


--
-- Name: IDX_language_stat_created_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_language_stat_created_unix" ON gitserver.language_stat USING btree (created_unix);


--
-- Name: IDX_language_stat_language; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_language_stat_language" ON gitserver.language_stat USING btree (language);


--
-- Name: IDX_language_stat_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_language_stat_repo_id" ON gitserver.language_stat USING btree (repo_id);


--
-- Name: IDX_lfs_lock_owner_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_lfs_lock_owner_id" ON gitserver.lfs_lock USING btree (owner_id);


--
-- Name: IDX_lfs_lock_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_lfs_lock_repo_id" ON gitserver.lfs_lock USING btree (repo_id);


--
-- Name: IDX_lfs_meta_object_oid; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_lfs_meta_object_oid" ON gitserver.lfs_meta_object USING btree (oid);


--
-- Name: IDX_lfs_meta_object_repository_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_lfs_meta_object_repository_id" ON gitserver.lfs_meta_object USING btree (repository_id);


--
-- Name: IDX_lfs_meta_object_updated_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_lfs_meta_object_updated_unix" ON gitserver.lfs_meta_object USING btree (updated_unix);


--
-- Name: IDX_login_source_created_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_login_source_created_unix" ON gitserver.login_source USING btree (created_unix);


--
-- Name: IDX_login_source_is_active; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_login_source_is_active" ON gitserver.login_source USING btree (is_active);


--
-- Name: IDX_login_source_is_sync_enabled; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_login_source_is_sync_enabled" ON gitserver.login_source USING btree (is_sync_enabled);


--
-- Name: IDX_login_source_updated_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_login_source_updated_unix" ON gitserver.login_source USING btree (updated_unix);


--
-- Name: IDX_milestone_created_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_milestone_created_unix" ON gitserver.milestone USING btree (created_unix);


--
-- Name: IDX_milestone_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_milestone_repo_id" ON gitserver.milestone USING btree (repo_id);


--
-- Name: IDX_milestone_updated_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_milestone_updated_unix" ON gitserver.milestone USING btree (updated_unix);


--
-- Name: IDX_mirror_next_update_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_mirror_next_update_unix" ON gitserver.mirror USING btree (next_update_unix);


--
-- Name: IDX_mirror_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_mirror_repo_id" ON gitserver.mirror USING btree (repo_id);


--
-- Name: IDX_mirror_updated_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_mirror_updated_unix" ON gitserver.mirror USING btree (updated_unix);


--
-- Name: IDX_notice_created_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_notice_created_unix" ON gitserver.notice USING btree (created_unix);


--
-- Name: IDX_notification_commit_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_notification_commit_id" ON gitserver.notification USING btree (commit_id);


--
-- Name: IDX_notification_created_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_notification_created_unix" ON gitserver.notification USING btree (created_unix);


--
-- Name: IDX_notification_issue_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_notification_issue_id" ON gitserver.notification USING btree (issue_id);


--
-- Name: IDX_notification_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_notification_repo_id" ON gitserver.notification USING btree (repo_id);


--
-- Name: IDX_notification_source; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_notification_source" ON gitserver.notification USING btree (source);


--
-- Name: IDX_notification_status; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_notification_status" ON gitserver.notification USING btree (status);


--
-- Name: IDX_notification_updated_by; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_notification_updated_by" ON gitserver.notification USING btree (updated_by);


--
-- Name: IDX_notification_updated_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_notification_updated_unix" ON gitserver.notification USING btree (updated_unix);


--
-- Name: IDX_notification_user_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_notification_user_id" ON gitserver.notification USING btree (user_id);


--
-- Name: IDX_oauth2_application_created_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_oauth2_application_created_unix" ON gitserver.oauth2_application USING btree (created_unix);


--
-- Name: IDX_oauth2_application_uid; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_oauth2_application_uid" ON gitserver.oauth2_application USING btree (uid);


--
-- Name: IDX_oauth2_application_updated_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_oauth2_application_updated_unix" ON gitserver.oauth2_application USING btree (updated_unix);


--
-- Name: IDX_oauth2_authorization_code_valid_until; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_oauth2_authorization_code_valid_until" ON gitserver.oauth2_authorization_code USING btree (valid_until);


--
-- Name: IDX_oauth2_grant_application_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_oauth2_grant_application_id" ON gitserver.oauth2_grant USING btree (application_id);


--
-- Name: IDX_oauth2_grant_user_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_oauth2_grant_user_id" ON gitserver.oauth2_grant USING btree (user_id);


--
-- Name: IDX_org_user_is_public; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_org_user_is_public" ON gitserver.org_user USING btree (is_public);


--
-- Name: IDX_org_user_org_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_org_user_org_id" ON gitserver.org_user USING btree (org_id);


--
-- Name: IDX_org_user_uid; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_org_user_uid" ON gitserver.org_user USING btree (uid);


--
-- Name: IDX_package_blob_created_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_package_blob_created_unix" ON gitserver.package_blob USING btree (created_unix);


--
-- Name: IDX_package_blob_hash_blake2b; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_package_blob_hash_blake2b" ON gitserver.package_blob USING btree (hash_blake2b);


--
-- Name: IDX_package_blob_hash_md5; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_package_blob_hash_md5" ON gitserver.package_blob USING btree (hash_md5);


--
-- Name: IDX_package_blob_hash_sha1; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_package_blob_hash_sha1" ON gitserver.package_blob USING btree (hash_sha1);


--
-- Name: IDX_package_blob_hash_sha256; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_package_blob_hash_sha256" ON gitserver.package_blob USING btree (hash_sha256);


--
-- Name: IDX_package_blob_hash_sha512; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_package_blob_hash_sha512" ON gitserver.package_blob USING btree (hash_sha512);


--
-- Name: IDX_package_blob_upload_updated_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_package_blob_upload_updated_unix" ON gitserver.package_blob_upload USING btree (updated_unix);


--
-- Name: IDX_package_cleanup_rule_enabled; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_package_cleanup_rule_enabled" ON gitserver.package_cleanup_rule USING btree (enabled);


--
-- Name: IDX_package_cleanup_rule_owner_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_package_cleanup_rule_owner_id" ON gitserver.package_cleanup_rule USING btree (owner_id);


--
-- Name: IDX_package_cleanup_rule_type; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_package_cleanup_rule_type" ON gitserver.package_cleanup_rule USING btree (type);


--
-- Name: IDX_package_file_blob_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_package_file_blob_id" ON gitserver.package_file USING btree (blob_id);


--
-- Name: IDX_package_file_composite_key; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_package_file_composite_key" ON gitserver.package_file USING btree (composite_key);


--
-- Name: IDX_package_file_created_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_package_file_created_unix" ON gitserver.package_file USING btree (created_unix);


--
-- Name: IDX_package_file_lower_name; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_package_file_lower_name" ON gitserver.package_file USING btree (lower_name);


--
-- Name: IDX_package_file_version_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_package_file_version_id" ON gitserver.package_file USING btree (version_id);


--
-- Name: IDX_package_lower_name; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_package_lower_name" ON gitserver.package USING btree (lower_name);


--
-- Name: IDX_package_owner_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_package_owner_id" ON gitserver.package USING btree (owner_id);


--
-- Name: IDX_package_property_name; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_package_property_name" ON gitserver.package_property USING btree (name);


--
-- Name: IDX_package_property_ref_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_package_property_ref_id" ON gitserver.package_property USING btree (ref_id);


--
-- Name: IDX_package_property_ref_type; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_package_property_ref_type" ON gitserver.package_property USING btree (ref_type);


--
-- Name: IDX_package_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_package_repo_id" ON gitserver.package USING btree (repo_id);


--
-- Name: IDX_package_type; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_package_type" ON gitserver.package USING btree (type);


--
-- Name: IDX_package_version_created_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_package_version_created_unix" ON gitserver.package_version USING btree (created_unix);


--
-- Name: IDX_package_version_is_internal; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_package_version_is_internal" ON gitserver.package_version USING btree (is_internal);


--
-- Name: IDX_package_version_lower_version; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_package_version_lower_version" ON gitserver.package_version USING btree (lower_version);


--
-- Name: IDX_package_version_package_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_package_version_package_id" ON gitserver.package_version USING btree (package_id);


--
-- Name: IDX_project_board_created_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_project_board_created_unix" ON gitserver.project_board USING btree (created_unix);


--
-- Name: IDX_project_board_project_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_project_board_project_id" ON gitserver.project_board USING btree (project_id);


--
-- Name: IDX_project_board_updated_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_project_board_updated_unix" ON gitserver.project_board USING btree (updated_unix);


--
-- Name: IDX_project_created_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_project_created_unix" ON gitserver.project USING btree (created_unix);


--
-- Name: IDX_project_is_closed; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_project_is_closed" ON gitserver.project USING btree (is_closed);


--
-- Name: IDX_project_issue_issue_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_project_issue_issue_id" ON gitserver.project_issue USING btree (issue_id);


--
-- Name: IDX_project_issue_project_board_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_project_issue_project_board_id" ON gitserver.project_issue USING btree (project_board_id);


--
-- Name: IDX_project_issue_project_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_project_issue_project_id" ON gitserver.project_issue USING btree (project_id);


--
-- Name: IDX_project_owner_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_project_owner_id" ON gitserver.project USING btree (owner_id);


--
-- Name: IDX_project_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_project_repo_id" ON gitserver.project USING btree (repo_id);


--
-- Name: IDX_project_title; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_project_title" ON gitserver.project USING btree (title);


--
-- Name: IDX_project_updated_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_project_updated_unix" ON gitserver.project USING btree (updated_unix);


--
-- Name: IDX_public_key_fingerprint; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_public_key_fingerprint" ON gitserver.public_key USING btree (fingerprint);


--
-- Name: IDX_public_key_owner_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_public_key_owner_id" ON gitserver.public_key USING btree (owner_id);


--
-- Name: IDX_pull_auto_merge_doer_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_pull_auto_merge_doer_id" ON gitserver.pull_auto_merge USING btree (doer_id);


--
-- Name: IDX_pull_request_base_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_pull_request_base_repo_id" ON gitserver.pull_request USING btree (base_repo_id);


--
-- Name: IDX_pull_request_has_merged; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_pull_request_has_merged" ON gitserver.pull_request USING btree (has_merged);


--
-- Name: IDX_pull_request_head_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_pull_request_head_repo_id" ON gitserver.pull_request USING btree (head_repo_id);


--
-- Name: IDX_pull_request_issue_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_pull_request_issue_id" ON gitserver.pull_request USING btree (issue_id);


--
-- Name: IDX_pull_request_merged_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_pull_request_merged_unix" ON gitserver.pull_request USING btree (merged_unix);


--
-- Name: IDX_pull_request_merger_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_pull_request_merger_id" ON gitserver.pull_request USING btree (merger_id);


--
-- Name: IDX_push_mirror_last_update; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_push_mirror_last_update" ON gitserver.push_mirror USING btree (last_update);


--
-- Name: IDX_push_mirror_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_push_mirror_repo_id" ON gitserver.push_mirror USING btree (repo_id);


--
-- Name: IDX_quota_group_mapping_group_name; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_quota_group_mapping_group_name" ON gitserver.quota_group_mapping USING btree (group_name);


--
-- Name: IDX_quota_group_rule_mapping_group_name; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_quota_group_rule_mapping_group_name" ON gitserver.quota_group_rule_mapping USING btree (group_name);


--
-- Name: IDX_reaction_comment_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_reaction_comment_id" ON gitserver.reaction USING btree (comment_id);


--
-- Name: IDX_reaction_created_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_reaction_created_unix" ON gitserver.reaction USING btree (created_unix);


--
-- Name: IDX_reaction_issue_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_reaction_issue_id" ON gitserver.reaction USING btree (issue_id);


--
-- Name: IDX_reaction_original_author; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_reaction_original_author" ON gitserver.reaction USING btree (original_author);


--
-- Name: IDX_reaction_original_author_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_reaction_original_author_id" ON gitserver.reaction USING btree (original_author_id);


--
-- Name: IDX_reaction_type; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_reaction_type" ON gitserver.reaction USING btree (type);


--
-- Name: IDX_reaction_user_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_reaction_user_id" ON gitserver.reaction USING btree (user_id);


--
-- Name: IDX_release_created_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_release_created_unix" ON gitserver.release USING btree (created_unix);


--
-- Name: IDX_release_original_author_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_release_original_author_id" ON gitserver.release USING btree (original_author_id);


--
-- Name: IDX_release_publisher_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_release_publisher_id" ON gitserver.release USING btree (publisher_id);


--
-- Name: IDX_release_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_release_repo_id" ON gitserver.release USING btree (repo_id);


--
-- Name: IDX_release_tag_name; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_release_tag_name" ON gitserver.release USING btree (tag_name);


--
-- Name: IDX_renamed_branch_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_renamed_branch_repo_id" ON gitserver.renamed_branch USING btree (repo_id);


--
-- Name: IDX_repo_archive_download_count_release_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_repo_archive_download_count_release_id" ON gitserver.repo_archive_download_count USING btree (release_id);


--
-- Name: IDX_repo_archive_download_count_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_repo_archive_download_count_repo_id" ON gitserver.repo_archive_download_count USING btree (repo_id);


--
-- Name: IDX_repo_archiver_created_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_repo_archiver_created_unix" ON gitserver.repo_archiver USING btree (created_unix);


--
-- Name: IDX_repo_archiver_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_repo_archiver_repo_id" ON gitserver.repo_archiver USING btree (repo_id);


--
-- Name: IDX_repo_indexer_status_s; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_repo_indexer_status_s" ON gitserver.repo_indexer_status USING btree (repo_id, indexer_type);


--
-- Name: IDX_repo_redirect_lower_name; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_repo_redirect_lower_name" ON gitserver.repo_redirect USING btree (lower_name);


--
-- Name: IDX_repo_transfer_created_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_repo_transfer_created_unix" ON gitserver.repo_transfer USING btree (created_unix);


--
-- Name: IDX_repo_transfer_updated_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_repo_transfer_updated_unix" ON gitserver.repo_transfer USING btree (updated_unix);


--
-- Name: IDX_repo_unit_created_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_repo_unit_created_unix" ON gitserver.repo_unit USING btree (created_unix);


--
-- Name: IDX_repo_unit_s; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_repo_unit_s" ON gitserver.repo_unit USING btree (repo_id, type);


--
-- Name: IDX_repository_created_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_repository_created_unix" ON gitserver.repository USING btree (created_unix);


--
-- Name: IDX_repository_fork_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_repository_fork_id" ON gitserver.repository USING btree (fork_id);


--
-- Name: IDX_repository_is_archived; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_repository_is_archived" ON gitserver.repository USING btree (is_archived);


--
-- Name: IDX_repository_is_empty; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_repository_is_empty" ON gitserver.repository USING btree (is_empty);


--
-- Name: IDX_repository_is_fork; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_repository_is_fork" ON gitserver.repository USING btree (is_fork);


--
-- Name: IDX_repository_is_mirror; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_repository_is_mirror" ON gitserver.repository USING btree (is_mirror);


--
-- Name: IDX_repository_is_private; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_repository_is_private" ON gitserver.repository USING btree (is_private);


--
-- Name: IDX_repository_is_template; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_repository_is_template" ON gitserver.repository USING btree (is_template);


--
-- Name: IDX_repository_lower_name; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_repository_lower_name" ON gitserver.repository USING btree (lower_name);


--
-- Name: IDX_repository_name; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_repository_name" ON gitserver.repository USING btree (name);


--
-- Name: IDX_repository_original_service_type; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_repository_original_service_type" ON gitserver.repository USING btree (original_service_type);


--
-- Name: IDX_repository_owner_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_repository_owner_id" ON gitserver.repository USING btree (owner_id);


--
-- Name: IDX_repository_template_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_repository_template_id" ON gitserver.repository USING btree (template_id);


--
-- Name: IDX_repository_updated_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_repository_updated_unix" ON gitserver.repository USING btree (updated_unix);


--
-- Name: IDX_review_created_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_review_created_unix" ON gitserver.review USING btree (created_unix);


--
-- Name: IDX_review_issue_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_review_issue_id" ON gitserver.review USING btree (issue_id);


--
-- Name: IDX_review_reviewer_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_review_reviewer_id" ON gitserver.review USING btree (reviewer_id);


--
-- Name: IDX_review_state_pull_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_review_state_pull_id" ON gitserver.review_state USING btree (pull_id);


--
-- Name: IDX_review_updated_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_review_updated_unix" ON gitserver.review USING btree (updated_unix);


--
-- Name: IDX_secret_owner_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_secret_owner_id" ON gitserver.secret USING btree (owner_id);


--
-- Name: IDX_secret_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_secret_repo_id" ON gitserver.secret USING btree (repo_id);


--
-- Name: IDX_star_created_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_star_created_unix" ON gitserver.star USING btree (created_unix);


--
-- Name: IDX_stopwatch_issue_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_stopwatch_issue_id" ON gitserver.stopwatch USING btree (issue_id);


--
-- Name: IDX_stopwatch_user_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_stopwatch_user_id" ON gitserver.stopwatch USING btree (user_id);


--
-- Name: IDX_task_doer_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_task_doer_id" ON gitserver.task USING btree (doer_id);


--
-- Name: IDX_task_owner_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_task_owner_id" ON gitserver.task USING btree (owner_id);


--
-- Name: IDX_task_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_task_repo_id" ON gitserver.task USING btree (repo_id);


--
-- Name: IDX_task_status; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_task_status" ON gitserver.task USING btree (status);


--
-- Name: IDX_team_invite_created_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_team_invite_created_unix" ON gitserver.team_invite USING btree (created_unix);


--
-- Name: IDX_team_invite_org_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_team_invite_org_id" ON gitserver.team_invite USING btree (org_id);


--
-- Name: IDX_team_invite_team_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_team_invite_team_id" ON gitserver.team_invite USING btree (team_id);


--
-- Name: IDX_team_invite_token; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_team_invite_token" ON gitserver.team_invite USING btree (token);


--
-- Name: IDX_team_invite_updated_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_team_invite_updated_unix" ON gitserver.team_invite USING btree (updated_unix);


--
-- Name: IDX_team_org_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_team_org_id" ON gitserver.team USING btree (org_id);


--
-- Name: IDX_team_repo_org_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_team_repo_org_id" ON gitserver.team_repo USING btree (org_id);


--
-- Name: IDX_team_unit_org_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_team_unit_org_id" ON gitserver.team_unit USING btree (org_id);


--
-- Name: IDX_team_user_org_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_team_user_org_id" ON gitserver.team_user USING btree (org_id);


--
-- Name: IDX_topic_created_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_topic_created_unix" ON gitserver.topic USING btree (created_unix);


--
-- Name: IDX_topic_updated_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_topic_updated_unix" ON gitserver.topic USING btree (updated_unix);


--
-- Name: IDX_tracked_time_issue_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_tracked_time_issue_id" ON gitserver.tracked_time USING btree (issue_id);


--
-- Name: IDX_tracked_time_user_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_tracked_time_user_id" ON gitserver.tracked_time USING btree (user_id);


--
-- Name: IDX_two_factor_created_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_two_factor_created_unix" ON gitserver.two_factor USING btree (created_unix);


--
-- Name: IDX_two_factor_updated_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_two_factor_updated_unix" ON gitserver.two_factor USING btree (updated_unix);


--
-- Name: IDX_user_badge_user_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_user_badge_user_id" ON gitserver.user_badge USING btree (user_id);


--
-- Name: IDX_user_created_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_user_created_unix" ON gitserver."user" USING btree (created_unix);


--
-- Name: IDX_user_is_active; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_user_is_active" ON gitserver."user" USING btree (is_active);


--
-- Name: IDX_user_last_login_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_user_last_login_unix" ON gitserver."user" USING btree (last_login_unix);


--
-- Name: IDX_user_open_id_uid; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_user_open_id_uid" ON gitserver.user_open_id USING btree (uid);


--
-- Name: IDX_user_redirect_lower_name; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_user_redirect_lower_name" ON gitserver.user_redirect USING btree (lower_name);


--
-- Name: IDX_user_setting_setting_key; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_user_setting_setting_key" ON gitserver.user_setting USING btree (setting_key);


--
-- Name: IDX_user_setting_user_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_user_setting_user_id" ON gitserver.user_setting USING btree (user_id);


--
-- Name: IDX_user_updated_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_user_updated_unix" ON gitserver."user" USING btree (updated_unix);


--
-- Name: IDX_watch_created_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_watch_created_unix" ON gitserver.watch USING btree (created_unix);


--
-- Name: IDX_watch_updated_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_watch_updated_unix" ON gitserver.watch USING btree (updated_unix);


--
-- Name: IDX_webauthn_credential_created_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_webauthn_credential_created_unix" ON gitserver.webauthn_credential USING btree (created_unix);


--
-- Name: IDX_webauthn_credential_credential_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_webauthn_credential_credential_id" ON gitserver.webauthn_credential USING btree (credential_id);


--
-- Name: IDX_webauthn_credential_updated_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_webauthn_credential_updated_unix" ON gitserver.webauthn_credential USING btree (updated_unix);


--
-- Name: IDX_webauthn_credential_user_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_webauthn_credential_user_id" ON gitserver.webauthn_credential USING btree (user_id);


--
-- Name: IDX_webhook_created_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_webhook_created_unix" ON gitserver.webhook USING btree (created_unix);


--
-- Name: IDX_webhook_is_active; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_webhook_is_active" ON gitserver.webhook USING btree (is_active);


--
-- Name: IDX_webhook_owner_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_webhook_owner_id" ON gitserver.webhook USING btree (owner_id);


--
-- Name: IDX_webhook_repo_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_webhook_repo_id" ON gitserver.webhook USING btree (repo_id);


--
-- Name: IDX_webhook_updated_unix; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE INDEX "IDX_webhook_updated_unix" ON gitserver.webhook USING btree (updated_unix);


--
-- Name: UQE_access_s; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_access_s" ON gitserver.access USING btree (user_id, repo_id);


--
-- Name: UQE_access_token_token_hash; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_access_token_token_hash" ON gitserver.access_token USING btree (token_hash);


--
-- Name: UQE_action_artifact_runid_name_path; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_action_artifact_runid_name_path" ON gitserver.action_artifact USING btree (run_id, artifact_path, artifact_name);


--
-- Name: UQE_action_run_repo_index; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_action_run_repo_index" ON gitserver.action_run USING btree (repo_id, index);


--
-- Name: UQE_action_runner_token_hash; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_action_runner_token_hash" ON gitserver.action_runner USING btree (token_hash);


--
-- Name: UQE_action_runner_token_token; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_action_runner_token_token" ON gitserver.action_runner_token USING btree (token);


--
-- Name: UQE_action_runner_uuid; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_action_runner_uuid" ON gitserver.action_runner USING btree (uuid);


--
-- Name: UQE_action_task_output_task_id_output_key; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_action_task_output_task_id_output_key" ON gitserver.action_task_output USING btree (task_id, output_key);


--
-- Name: UQE_action_task_step_task_index; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_action_task_step_task_index" ON gitserver.action_task_step USING btree (task_id, index);


--
-- Name: UQE_action_task_token_hash; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_action_task_token_hash" ON gitserver.action_task USING btree (token_hash);


--
-- Name: UQE_action_tasks_version_owner_repo; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_action_tasks_version_owner_repo" ON gitserver.action_tasks_version USING btree (owner_id, repo_id);


--
-- Name: UQE_action_variable_owner_repo_name; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_action_variable_owner_repo_name" ON gitserver.action_variable USING btree (owner_id, repo_id, name);


--
-- Name: UQE_attachment_uuid; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_attachment_uuid" ON gitserver.attachment USING btree (uuid);


--
-- Name: UQE_branch_s; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_branch_s" ON gitserver.branch USING btree (repo_id, name);


--
-- Name: UQE_collaboration_s; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_collaboration_s" ON gitserver.collaboration USING btree (repo_id, user_id);


--
-- Name: UQE_commit_status_index_repo_sha; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_commit_status_index_repo_sha" ON gitserver.commit_status_index USING btree (repo_id, sha);


--
-- Name: UQE_commit_status_repo_sha_index; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_commit_status_repo_sha_index" ON gitserver.commit_status USING btree (index, repo_id, sha);


--
-- Name: UQE_commit_status_summary_repo_id_sha; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_commit_status_summary_repo_id_sha" ON gitserver.commit_status_summary USING btree (repo_id, sha);


--
-- Name: UQE_dbfs_meta_full_path; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_dbfs_meta_full_path" ON gitserver.dbfs_meta USING btree (full_path);


--
-- Name: UQE_deploy_key_s; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_deploy_key_s" ON gitserver.deploy_key USING btree (key_id, repo_id);


--
-- Name: UQE_email_address_email; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_email_address_email" ON gitserver.email_address USING btree (email);


--
-- Name: UQE_email_address_lower_email; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_email_address_lower_email" ON gitserver.email_address USING btree (lower_email);


--
-- Name: UQE_email_hash_email; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_email_hash_email" ON gitserver.email_hash USING btree (email);


--
-- Name: UQE_federated_user_federation_user_mapping; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_federated_user_federation_user_mapping" ON gitserver.federated_user USING btree (external_id, federation_host_id);


--
-- Name: UQE_federated_user_follower_fuf_rel; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_federated_user_follower_fuf_rel" ON gitserver.federated_user_follower USING btree (followed_user_id, following_user_id);


--
-- Name: UQE_federated_user_key_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_federated_user_key_id" ON gitserver.federated_user USING btree (key_id);


--
-- Name: UQE_federation_host_federation_host; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_federation_host_federation_host" ON gitserver.federation_host USING btree (host_fqdn, host_port);


--
-- Name: UQE_federation_host_key_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_federation_host_key_id" ON gitserver.federation_host USING btree (key_id);


--
-- Name: UQE_follow_follow; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_follow_follow" ON gitserver.follow USING btree (user_id, follow_id);


--
-- Name: UQE_following_repo_federation_repo_mapping; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_following_repo_federation_repo_mapping" ON gitserver.following_repo USING btree (repo_id, external_id, federation_host_id);


--
-- Name: UQE_forgejo_auth_token_lookup_key; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_forgejo_auth_token_lookup_key" ON gitserver.forgejo_auth_token USING btree (lookup_key);


--
-- Name: UQE_forgejo_repo_flag_s; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_forgejo_repo_flag_s" ON gitserver.forgejo_repo_flag USING btree (repo_id, name);


--
-- Name: UQE_hook_task_uuid; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_hook_task_uuid" ON gitserver.hook_task USING btree (uuid);


--
-- Name: UQE_issue_dependency_issue_dependency; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_issue_dependency_issue_dependency" ON gitserver.issue_dependency USING btree (issue_id, dependency_id);


--
-- Name: UQE_issue_label_s; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_issue_label_s" ON gitserver.issue_label USING btree (issue_id, label_id);


--
-- Name: UQE_issue_repo_index; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_issue_repo_index" ON gitserver.issue USING btree (repo_id, index);


--
-- Name: UQE_issue_user_uid_to_issue; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_issue_user_uid_to_issue" ON gitserver.issue_user USING btree (uid, issue_id);


--
-- Name: UQE_issue_watch_watch; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_issue_watch_watch" ON gitserver.issue_watch USING btree (user_id, issue_id);


--
-- Name: UQE_language_stat_s; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_language_stat_s" ON gitserver.language_stat USING btree (repo_id, language);


--
-- Name: UQE_lfs_meta_object_s; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_lfs_meta_object_s" ON gitserver.lfs_meta_object USING btree (oid, repository_id);


--
-- Name: UQE_login_source_name; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_login_source_name" ON gitserver.login_source USING btree (name);


--
-- Name: UQE_oauth2_application_client_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_oauth2_application_client_id" ON gitserver.oauth2_application USING btree (client_id);


--
-- Name: UQE_oauth2_authorization_code_code; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_oauth2_authorization_code_code" ON gitserver.oauth2_authorization_code USING btree (code);


--
-- Name: UQE_oauth2_grant_user_application; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_oauth2_grant_user_application" ON gitserver.oauth2_grant USING btree (user_id, application_id);


--
-- Name: UQE_org_user_s; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_org_user_s" ON gitserver.org_user USING btree (uid, org_id);


--
-- Name: UQE_package_blob_blake2b; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_package_blob_blake2b" ON gitserver.package_blob USING btree (hash_blake2b);


--
-- Name: UQE_package_blob_md5; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_package_blob_md5" ON gitserver.package_blob USING btree (hash_md5);


--
-- Name: UQE_package_blob_sha1; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_package_blob_sha1" ON gitserver.package_blob USING btree (hash_sha1);


--
-- Name: UQE_package_blob_sha256; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_package_blob_sha256" ON gitserver.package_blob USING btree (hash_sha256);


--
-- Name: UQE_package_blob_sha512; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_package_blob_sha512" ON gitserver.package_blob USING btree (hash_sha512);


--
-- Name: UQE_package_cleanup_rule_s; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_package_cleanup_rule_s" ON gitserver.package_cleanup_rule USING btree (owner_id, type);


--
-- Name: UQE_package_file_s; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_package_file_s" ON gitserver.package_file USING btree (version_id, lower_name, composite_key);


--
-- Name: UQE_package_s; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_package_s" ON gitserver.package USING btree (owner_id, type, lower_name);


--
-- Name: UQE_package_version_s; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_package_version_s" ON gitserver.package_version USING btree (package_id, lower_version);


--
-- Name: UQE_protected_branch_s; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_protected_branch_s" ON gitserver.protected_branch USING btree (repo_id, branch_name);


--
-- Name: UQE_pull_auto_merge_pull_id; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_pull_auto_merge_pull_id" ON gitserver.pull_auto_merge USING btree (pull_id);


--
-- Name: UQE_quota_group_mapping_qgm_kmg; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_quota_group_mapping_qgm_kmg" ON gitserver.quota_group_mapping USING btree (kind, mapped_id, group_name);


--
-- Name: UQE_quota_group_rule_mapping_qgrm_gr; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_quota_group_rule_mapping_qgrm_gr" ON gitserver.quota_group_rule_mapping USING btree (group_name, rule_name);


--
-- Name: UQE_reaction_s; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_reaction_s" ON gitserver.reaction USING btree (type, issue_id, comment_id, user_id, original_author_id, original_author);


--
-- Name: UQE_release_n; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_release_n" ON gitserver.release USING btree (repo_id, tag_name);


--
-- Name: UQE_repo_archive_download_count_s; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_repo_archive_download_count_s" ON gitserver.repo_archive_download_count USING btree (repo_id, release_id, type);


--
-- Name: UQE_repo_archiver_s; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_repo_archiver_s" ON gitserver.repo_archiver USING btree (repo_id, type, commit_id);


--
-- Name: UQE_repo_redirect_s; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_repo_redirect_s" ON gitserver.repo_redirect USING btree (owner_id, lower_name);


--
-- Name: UQE_repository_s; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_repository_s" ON gitserver.repository USING btree (owner_id, lower_name);


--
-- Name: UQE_review_state_pull_commit_user; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_review_state_pull_commit_user" ON gitserver.review_state USING btree (user_id, pull_id, commit_sha);


--
-- Name: UQE_secret_owner_repo_name; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_secret_owner_repo_name" ON gitserver.secret USING btree (owner_id, repo_id, name);


--
-- Name: UQE_star_s; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_star_s" ON gitserver.star USING btree (uid, repo_id);


--
-- Name: UQE_system_setting_setting_key; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_system_setting_setting_key" ON gitserver.system_setting USING btree (setting_key);


--
-- Name: UQE_team_invite_team_mail; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_team_invite_team_mail" ON gitserver.team_invite USING btree (team_id, email);


--
-- Name: UQE_team_repo_s; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_team_repo_s" ON gitserver.team_repo USING btree (team_id, repo_id);


--
-- Name: UQE_team_unit_s; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_team_unit_s" ON gitserver.team_unit USING btree (team_id, type);


--
-- Name: UQE_team_user_s; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_team_user_s" ON gitserver.team_user USING btree (team_id, uid);


--
-- Name: UQE_topic_name; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_topic_name" ON gitserver.topic USING btree (name);


--
-- Name: UQE_two_factor_uid; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_two_factor_uid" ON gitserver.two_factor USING btree (uid);


--
-- Name: UQE_upload_uuid; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_upload_uuid" ON gitserver.upload USING btree (uuid);


--
-- Name: UQE_user_lower_name; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_user_lower_name" ON gitserver."user" USING btree (lower_name);


--
-- Name: UQE_user_name; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_user_name" ON gitserver."user" USING btree (name);


--
-- Name: UQE_user_open_id_uri; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_user_open_id_uri" ON gitserver.user_open_id USING btree (uri);


--
-- Name: UQE_user_redirect_s; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_user_redirect_s" ON gitserver.user_redirect USING btree (lower_name);


--
-- Name: UQE_user_setting_key_userid; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_user_setting_key_userid" ON gitserver.user_setting USING btree (user_id, setting_key);


--
-- Name: UQE_watch_watch; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_watch_watch" ON gitserver.watch USING btree (user_id, repo_id);


--
-- Name: UQE_webauthn_credential_s; Type: INDEX; Schema: gitserver; Owner: creylopez
--

CREATE UNIQUE INDEX "UQE_webauthn_credential_s" ON gitserver.webauthn_credential USING btree (lower_name, user_id);


--
-- PostgreSQL database dump complete
--

\unrestrict RMlYcgkJSz5g1g4bLePYCZP26XoQXOkmZS294HYd7oNWCICNfeIC0K4G7N1H1cz

