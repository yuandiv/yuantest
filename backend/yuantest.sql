--
-- PostgreSQL database dump
--

-- Dumped from database version 14.2
-- Dumped by pg_dump version 14.2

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
-- Name: api_monitor_online; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_monitor_online (
    id bigint NOT NULL,
    "createTime" timestamp with time zone,
    "updateTime" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    browser character varying(64) NOT NULL,
    os character varying(64) NOT NULL,
    ipaddr character varying(64) NOT NULL,
    location text,
    creator_id bigint
);


ALTER TABLE public.api_monitor_online OWNER TO postgres;

--
-- Name: TABLE api_monitor_online; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_monitor_online IS '监控在线用户表';


--
-- Name: COLUMN api_monitor_online.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_online.id IS 'Id';


--
-- Name: COLUMN api_monitor_online."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_online."createTime" IS '创建时间';


--
-- Name: COLUMN api_monitor_online."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_online."updateTime" IS '修改时间';


--
-- Name: COLUMN api_monitor_online.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_online.modifier IS '修改人';


--
-- Name: COLUMN api_monitor_online.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_online.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_monitor_online.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_online.status IS '状态';


--
-- Name: COLUMN api_monitor_online.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_online.sort IS '显示排序';


--
-- Name: COLUMN api_monitor_online."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_online."searchValue" IS '查询';


--
-- Name: COLUMN api_monitor_online.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_online.params IS '参数';


--
-- Name: COLUMN api_monitor_online.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_online.remark IS '备注信息';


--
-- Name: COLUMN api_monitor_online.browser; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_online.browser IS '浏览器';


--
-- Name: COLUMN api_monitor_online.os; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_online.os IS '操作系统';


--
-- Name: COLUMN api_monitor_online.ipaddr; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_online.ipaddr IS '登录IP';


--
-- Name: COLUMN api_monitor_online.location; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_online.location IS '登录地点';


--
-- Name: COLUMN api_monitor_online.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_online.creator_id IS '创建人';


--
-- Name: api_monitor_online_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_monitor_online_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_monitor_online_id_seq OWNER TO postgres;

--
-- Name: api_monitor_online_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_monitor_online_id_seq OWNED BY public.api_monitor_online.id;


--
-- Name: api_ptms_job; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_ptms_job (
    id bigint NOT NULL,
    "createTime" timestamp with time zone,
    "updateTime" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    name character varying(128) NOT NULL,
    "group" character varying(128) NOT NULL,
    concurrent character varying(64) NOT NULL,
    "cronExpression" text,
    "invokeTarget" character varying(256) NOT NULL,
    "misfirePolicy" character varying(64) NOT NULL,
    "nextValidTime" timestamp with time zone,
    creator_id bigint
);


ALTER TABLE public.api_ptms_job OWNER TO postgres;

--
-- Name: TABLE api_ptms_job; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_ptms_job IS '定时任务表';


--
-- Name: COLUMN api_ptms_job.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job.id IS 'Id';


--
-- Name: COLUMN api_ptms_job."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job."createTime" IS '创建时间';


--
-- Name: COLUMN api_ptms_job."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job."updateTime" IS '修改时间';


--
-- Name: COLUMN api_ptms_job.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job.modifier IS '修改人';


--
-- Name: COLUMN api_ptms_job.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_ptms_job.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job.status IS '状态';


--
-- Name: COLUMN api_ptms_job.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job.sort IS '显示排序';


--
-- Name: COLUMN api_ptms_job."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job."searchValue" IS '查询';


--
-- Name: COLUMN api_ptms_job.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job.params IS '参数';


--
-- Name: COLUMN api_ptms_job.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job.remark IS '备注信息';


--
-- Name: COLUMN api_ptms_job.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job.name IS '任务名称';


--
-- Name: COLUMN api_ptms_job."group"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job."group" IS '任务组名';


--
-- Name: COLUMN api_ptms_job.concurrent; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job.concurrent IS '任务组名';


--
-- Name: COLUMN api_ptms_job."cronExpression"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job."cronExpression" IS 'corn执行表达式';


--
-- Name: COLUMN api_ptms_job."invokeTarget"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job."invokeTarget" IS '调用目标字符串';


--
-- Name: COLUMN api_ptms_job."misfirePolicy"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job."misfirePolicy" IS '执行策略';


--
-- Name: COLUMN api_ptms_job."nextValidTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job."nextValidTime" IS '下次生效时间';


--
-- Name: COLUMN api_ptms_job.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job.creator_id IS '创建人';


--
-- Name: api_ptms_job_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_ptms_job_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_ptms_job_id_seq OWNER TO postgres;

--
-- Name: api_ptms_job_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_ptms_job_id_seq OWNED BY public.api_ptms_job.id;


--
-- Name: api_ptms_joblog; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_ptms_joblog (
    id bigint NOT NULL,
    "createTime" timestamp with time zone,
    "updateTime" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    result character varying(32) NOT NULL,
    actual text NOT NULL,
    detail text NOT NULL,
    creator_id bigint,
    job_id bigint NOT NULL,
    testcase_id bigint NOT NULL
);


ALTER TABLE public.api_ptms_joblog OWNER TO postgres;

--
-- Name: TABLE api_ptms_joblog; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_ptms_joblog IS '执行日志表';


--
-- Name: COLUMN api_ptms_joblog.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_joblog.id IS 'Id';


--
-- Name: COLUMN api_ptms_joblog."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_joblog."createTime" IS '创建时间';


--
-- Name: COLUMN api_ptms_joblog."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_joblog."updateTime" IS '修改时间';


--
-- Name: COLUMN api_ptms_joblog.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_joblog.modifier IS '修改人';


--
-- Name: COLUMN api_ptms_joblog.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_joblog.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_ptms_joblog.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_joblog.status IS '状态';


--
-- Name: COLUMN api_ptms_joblog.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_joblog.sort IS '显示排序';


--
-- Name: COLUMN api_ptms_joblog."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_joblog."searchValue" IS '查询';


--
-- Name: COLUMN api_ptms_joblog.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_joblog.params IS '参数';


--
-- Name: COLUMN api_ptms_joblog.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_joblog.remark IS '备注信息';


--
-- Name: COLUMN api_ptms_joblog.result; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_joblog.result IS '执行结果';


--
-- Name: COLUMN api_ptms_joblog.actual; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_joblog.actual IS '实际值';


--
-- Name: COLUMN api_ptms_joblog.detail; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_joblog.detail IS '详细日志';


--
-- Name: COLUMN api_ptms_joblog.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_joblog.creator_id IS '创建人';


--
-- Name: COLUMN api_ptms_joblog.job_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_joblog.job_id IS '定时任务';


--
-- Name: COLUMN api_ptms_joblog.testcase_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_joblog.testcase_id IS '测试用例';


--
-- Name: api_ptms_joblog_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_ptms_joblog_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_ptms_joblog_id_seq OWNER TO postgres;

--
-- Name: api_ptms_joblog_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_ptms_joblog_id_seq OWNED BY public.api_ptms_joblog.id;


--
-- Name: api_ptms_protocol_field; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_ptms_protocol_field (
    id bigint NOT NULL,
    "createTime" timestamp with time zone,
    "updateTime" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    name character varying(128) NOT NULL,
    type character varying(128),
    tags character varying(128),
    tshark character varying(256),
    length integer,
    "desc" character varying(256),
    istl character varying(32) NOT NULL,
    issx character varying(32) NOT NULL,
    creator_id bigint,
    protocol_id bigint NOT NULL
);


ALTER TABLE public.api_ptms_protocol_field OWNER TO postgres;

--
-- Name: TABLE api_ptms_protocol_field; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_ptms_protocol_field IS '字段信息表';


--
-- Name: COLUMN api_ptms_protocol_field.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_field.id IS 'Id';


--
-- Name: COLUMN api_ptms_protocol_field."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_field."createTime" IS '创建时间';


--
-- Name: COLUMN api_ptms_protocol_field."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_field."updateTime" IS '修改时间';


--
-- Name: COLUMN api_ptms_protocol_field.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_field.modifier IS '修改人';


--
-- Name: COLUMN api_ptms_protocol_field.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_field.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_ptms_protocol_field.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_field.status IS '状态';


--
-- Name: COLUMN api_ptms_protocol_field.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_field.sort IS '显示排序';


--
-- Name: COLUMN api_ptms_protocol_field."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_field."searchValue" IS '查询';


--
-- Name: COLUMN api_ptms_protocol_field.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_field.params IS '参数';


--
-- Name: COLUMN api_ptms_protocol_field.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_field.remark IS '备注信息';


--
-- Name: COLUMN api_ptms_protocol_field.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_field.name IS '字段名称';


--
-- Name: COLUMN api_ptms_protocol_field.type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_field.type IS '字段类型';


--
-- Name: COLUMN api_ptms_protocol_field.tags; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_field.tags IS '字段标签';


--
-- Name: COLUMN api_ptms_protocol_field.tshark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_field.tshark IS '过滤条件';


--
-- Name: COLUMN api_ptms_protocol_field.length; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_field.length IS '字段长度';


--
-- Name: COLUMN api_ptms_protocol_field."desc"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_field."desc" IS '字段描述';


--
-- Name: COLUMN api_ptms_protocol_field.istl; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_field.istl IS '是否通联';


--
-- Name: COLUMN api_ptms_protocol_field.issx; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_field.issx IS '是否筛选';


--
-- Name: COLUMN api_ptms_protocol_field.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_field.creator_id IS '创建人';


--
-- Name: COLUMN api_ptms_protocol_field.protocol_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_field.protocol_id IS '网络协议';


--
-- Name: api_ptms_protocol_field_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_ptms_protocol_field_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_ptms_protocol_field_id_seq OWNER TO postgres;

--
-- Name: api_ptms_protocol_field_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_ptms_protocol_field_id_seq OWNED BY public.api_ptms_protocol_field.id;


--
-- Name: api_ptms_protocol_type; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_ptms_protocol_type (
    id bigint NOT NULL,
    "createTime" timestamp with time zone,
    "updateTime" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    name character varying(64) NOT NULL,
    type character varying(128),
    "desc" character varying(256),
    creator_id bigint
);


ALTER TABLE public.api_ptms_protocol_type OWNER TO postgres;

--
-- Name: TABLE api_ptms_protocol_type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_ptms_protocol_type IS '协议信息表';


--
-- Name: COLUMN api_ptms_protocol_type.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_type.id IS 'Id';


--
-- Name: COLUMN api_ptms_protocol_type."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_type."createTime" IS '创建时间';


--
-- Name: COLUMN api_ptms_protocol_type."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_type."updateTime" IS '修改时间';


--
-- Name: COLUMN api_ptms_protocol_type.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_type.modifier IS '修改人';


--
-- Name: COLUMN api_ptms_protocol_type.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_type.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_ptms_protocol_type.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_type.status IS '状态';


--
-- Name: COLUMN api_ptms_protocol_type.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_type.sort IS '显示排序';


--
-- Name: COLUMN api_ptms_protocol_type."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_type."searchValue" IS '查询';


--
-- Name: COLUMN api_ptms_protocol_type.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_type.params IS '参数';


--
-- Name: COLUMN api_ptms_protocol_type.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_type.remark IS '备注信息';


--
-- Name: COLUMN api_ptms_protocol_type.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_type.name IS '协议名称';


--
-- Name: COLUMN api_ptms_protocol_type.type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_type.type IS '协议类别';


--
-- Name: COLUMN api_ptms_protocol_type."desc"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_type."desc" IS '协议描述';


--
-- Name: COLUMN api_ptms_protocol_type.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_type.creator_id IS '创建人';


--
-- Name: api_ptms_protocol_type_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_ptms_protocol_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_ptms_protocol_type_id_seq OWNER TO postgres;

--
-- Name: api_ptms_protocol_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_ptms_protocol_type_id_seq OWNED BY public.api_ptms_protocol_type.id;


--
-- Name: api_ptms_testcase; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_ptms_testcase (
    id bigint NOT NULL,
    "createTime" timestamp with time zone,
    "updateTime" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    pcap character varying(256),
    expect text,
    creator_id bigint,
    field_id bigint NOT NULL,
    number character varying(256) NOT NULL,
    target character varying(256)
);


ALTER TABLE public.api_ptms_testcase OWNER TO postgres;

--
-- Name: TABLE api_ptms_testcase; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_ptms_testcase IS '用例信息表';


--
-- Name: COLUMN api_ptms_testcase.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testcase.id IS 'Id';


--
-- Name: COLUMN api_ptms_testcase."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testcase."createTime" IS '创建时间';


--
-- Name: COLUMN api_ptms_testcase."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testcase."updateTime" IS '修改时间';


--
-- Name: COLUMN api_ptms_testcase.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testcase.modifier IS '修改人';


--
-- Name: COLUMN api_ptms_testcase.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testcase.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_ptms_testcase.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testcase.status IS '状态';


--
-- Name: COLUMN api_ptms_testcase.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testcase.sort IS '显示排序';


--
-- Name: COLUMN api_ptms_testcase."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testcase."searchValue" IS '查询';


--
-- Name: COLUMN api_ptms_testcase.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testcase.params IS '参数';


--
-- Name: COLUMN api_ptms_testcase.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testcase.remark IS '备注信息';


--
-- Name: COLUMN api_ptms_testcase.pcap; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testcase.pcap IS 'Pcap路径';


--
-- Name: COLUMN api_ptms_testcase.expect; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testcase.expect IS '字段值';


--
-- Name: COLUMN api_ptms_testcase.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testcase.creator_id IS '创建人';


--
-- Name: COLUMN api_ptms_testcase.field_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testcase.field_id IS '协议字段';


--
-- Name: COLUMN api_ptms_testcase.number; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testcase.number IS '用例编号';


--
-- Name: COLUMN api_ptms_testcase.target; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testcase.target IS '目标Json';


--
-- Name: api_ptms_testcase_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_ptms_testcase_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_ptms_testcase_id_seq OWNER TO postgres;

--
-- Name: api_ptms_testcase_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_ptms_testcase_id_seq OWNED BY public.api_ptms_testcase.id;


--
-- Name: api_system_config; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_config (
    id bigint NOT NULL,
    "createTime" timestamp with time zone,
    "updateTime" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    name character varying(100) NOT NULL,
    key character varying(100) NOT NULL,
    value character varying(50) NOT NULL,
    type character varying(50) NOT NULL,
    creator_id bigint
);


ALTER TABLE public.api_system_config OWNER TO postgres;

--
-- Name: TABLE api_system_config; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_system_config IS '系统配置表';


--
-- Name: COLUMN api_system_config.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.id IS 'Id';


--
-- Name: COLUMN api_system_config."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config."createTime" IS '创建时间';


--
-- Name: COLUMN api_system_config."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config."updateTime" IS '修改时间';


--
-- Name: COLUMN api_system_config.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.modifier IS '修改人';


--
-- Name: COLUMN api_system_config.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_config.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.status IS '状态';


--
-- Name: COLUMN api_system_config.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.sort IS '显示排序';


--
-- Name: COLUMN api_system_config."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config."searchValue" IS '查询';


--
-- Name: COLUMN api_system_config.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.params IS '参数';


--
-- Name: COLUMN api_system_config.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.remark IS '备注信息';


--
-- Name: COLUMN api_system_config.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.name IS '参数名称';


--
-- Name: COLUMN api_system_config.key; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.key IS '参数键名';


--
-- Name: COLUMN api_system_config.value; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.value IS '参数键值';


--
-- Name: COLUMN api_system_config.type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.type IS '系统内置';


--
-- Name: COLUMN api_system_config.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.creator_id IS '创建人';


--
-- Name: api_system_config_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_system_config_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_system_config_id_seq OWNER TO postgres;

--
-- Name: api_system_config_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_system_config_id_seq OWNED BY public.api_system_config.id;


--
-- Name: api_system_dept; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_dept (
    id bigint NOT NULL,
    "createTime" timestamp with time zone,
    "updateTime" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    name character varying(64) NOT NULL,
    owner character varying(32),
    phone character varying(32),
    email character varying(32),
    ancestors character varying(100),
    creator_id bigint,
    parent_id bigint
);


ALTER TABLE public.api_system_dept OWNER TO postgres;

--
-- Name: TABLE api_system_dept; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_system_dept IS '部门表';


--
-- Name: COLUMN api_system_dept.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept.id IS 'Id';


--
-- Name: COLUMN api_system_dept."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept."createTime" IS '创建时间';


--
-- Name: COLUMN api_system_dept."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept."updateTime" IS '修改时间';


--
-- Name: COLUMN api_system_dept.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept.modifier IS '修改人';


--
-- Name: COLUMN api_system_dept.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_dept.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept.status IS '状态';


--
-- Name: COLUMN api_system_dept.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept.sort IS '显示排序';


--
-- Name: COLUMN api_system_dept."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept."searchValue" IS '查询';


--
-- Name: COLUMN api_system_dept.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept.params IS '参数';


--
-- Name: COLUMN api_system_dept.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept.remark IS '备注信息';


--
-- Name: COLUMN api_system_dept.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept.name IS '部门名称';


--
-- Name: COLUMN api_system_dept.owner; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept.owner IS '负责人';


--
-- Name: COLUMN api_system_dept.phone; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept.phone IS '联系电话';


--
-- Name: COLUMN api_system_dept.email; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept.email IS '邮箱';


--
-- Name: COLUMN api_system_dept.ancestors; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept.ancestors IS '参数';


--
-- Name: COLUMN api_system_dept.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept.creator_id IS '创建人';


--
-- Name: COLUMN api_system_dept.parent_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept.parent_id IS '上级部门';


--
-- Name: api_system_dept_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_system_dept_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_system_dept_id_seq OWNER TO postgres;

--
-- Name: api_system_dept_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_system_dept_id_seq OWNED BY public.api_system_dept.id;


--
-- Name: api_system_dict_data; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_dict_data (
    id bigint NOT NULL,
    "createTime" timestamp with time zone,
    "updateTime" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    type character varying(100) NOT NULL,
    "tagClass" character varying(100),
    "default" boolean,
    label character varying(100),
    value character varying(100),
    "isDefault" character varying(100),
    "tagType" character varying(100),
    creator_id bigint
);


ALTER TABLE public.api_system_dict_data OWNER TO postgres;

--
-- Name: TABLE api_system_dict_data; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_system_dict_data IS '字典表';


--
-- Name: COLUMN api_system_dict_data.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data.id IS 'Id';


--
-- Name: COLUMN api_system_dict_data."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data."createTime" IS '创建时间';


--
-- Name: COLUMN api_system_dict_data."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data."updateTime" IS '修改时间';


--
-- Name: COLUMN api_system_dict_data.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data.modifier IS '修改人';


--
-- Name: COLUMN api_system_dict_data.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_dict_data.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data.status IS '状态';


--
-- Name: COLUMN api_system_dict_data.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data.sort IS '显示排序';


--
-- Name: COLUMN api_system_dict_data."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data."searchValue" IS '查询';


--
-- Name: COLUMN api_system_dict_data.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data.params IS '参数';


--
-- Name: COLUMN api_system_dict_data.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data.remark IS '备注信息';


--
-- Name: COLUMN api_system_dict_data.type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data.type IS '类型';


--
-- Name: COLUMN api_system_dict_data."tagClass"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data."tagClass" IS 'CSS';


--
-- Name: COLUMN api_system_dict_data."default"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data."default" IS '默认状态';


--
-- Name: COLUMN api_system_dict_data.label; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data.label IS '描述';


--
-- Name: COLUMN api_system_dict_data.value; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data.value IS '值';


--
-- Name: COLUMN api_system_dict_data."isDefault"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data."isDefault" IS '是否默认';


--
-- Name: COLUMN api_system_dict_data."tagType"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data."tagType" IS '类列表';


--
-- Name: COLUMN api_system_dict_data.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data.creator_id IS '创建人';


--
-- Name: api_system_dict_data_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_system_dict_data_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_system_dict_data_id_seq OWNER TO postgres;

--
-- Name: api_system_dict_data_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_system_dict_data_id_seq OWNED BY public.api_system_dict_data.id;


--
-- Name: api_system_dict_type; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_dict_type (
    id bigint NOT NULL,
    "createTime" timestamp with time zone,
    "updateTime" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    name character varying(100),
    type character varying(100) NOT NULL,
    creator_id bigint
);


ALTER TABLE public.api_system_dict_type OWNER TO postgres;

--
-- Name: TABLE api_system_dict_type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_system_dict_type IS '字典类型表';


--
-- Name: COLUMN api_system_dict_type.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type.id IS 'Id';


--
-- Name: COLUMN api_system_dict_type."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type."createTime" IS '创建时间';


--
-- Name: COLUMN api_system_dict_type."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type."updateTime" IS '修改时间';


--
-- Name: COLUMN api_system_dict_type.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type.modifier IS '修改人';


--
-- Name: COLUMN api_system_dict_type.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_dict_type.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type.status IS '状态';


--
-- Name: COLUMN api_system_dict_type.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type.sort IS '显示排序';


--
-- Name: COLUMN api_system_dict_type."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type."searchValue" IS '查询';


--
-- Name: COLUMN api_system_dict_type.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type.params IS '参数';


--
-- Name: COLUMN api_system_dict_type.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type.remark IS '备注信息';


--
-- Name: COLUMN api_system_dict_type.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type.name IS '名称';


--
-- Name: COLUMN api_system_dict_type.type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type.type IS '类型';


--
-- Name: COLUMN api_system_dict_type.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type.creator_id IS '创建人';


--
-- Name: api_system_dict_type_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_system_dict_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_system_dict_type_id_seq OWNER TO postgres;

--
-- Name: api_system_dict_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_system_dict_type_id_seq OWNED BY public.api_system_dict_type.id;


--
-- Name: api_system_file_list; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_file_list (
    id bigint NOT NULL,
    "createTime" timestamp with time zone,
    "updateTime" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    name character varying(50),
    url character varying(100) NOT NULL,
    md5sum character varying(36) NOT NULL,
    creator_id bigint
);


ALTER TABLE public.api_system_file_list OWNER TO postgres;

--
-- Name: TABLE api_system_file_list; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_system_file_list IS '文件管理';


--
-- Name: COLUMN api_system_file_list.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_file_list.id IS 'Id';


--
-- Name: COLUMN api_system_file_list."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_file_list."createTime" IS '创建时间';


--
-- Name: COLUMN api_system_file_list."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_file_list."updateTime" IS '修改时间';


--
-- Name: COLUMN api_system_file_list.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_file_list.modifier IS '修改人';


--
-- Name: COLUMN api_system_file_list.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_file_list.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_file_list.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_file_list.status IS '状态';


--
-- Name: COLUMN api_system_file_list.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_file_list.sort IS '显示排序';


--
-- Name: COLUMN api_system_file_list."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_file_list."searchValue" IS '查询';


--
-- Name: COLUMN api_system_file_list.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_file_list.params IS '参数';


--
-- Name: COLUMN api_system_file_list.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_file_list.remark IS '备注信息';


--
-- Name: COLUMN api_system_file_list.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_file_list.name IS '名称';


--
-- Name: COLUMN api_system_file_list.md5sum; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_file_list.md5sum IS '文件md5';


--
-- Name: COLUMN api_system_file_list.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_file_list.creator_id IS '创建人';


--
-- Name: api_system_file_list_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_system_file_list_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_system_file_list_id_seq OWNER TO postgres;

--
-- Name: api_system_file_list_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_system_file_list_id_seq OWNED BY public.api_system_file_list.id;


--
-- Name: api_system_login_log; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_login_log (
    id bigint NOT NULL,
    "createTime" timestamp with time zone,
    "updateTime" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    username character varying(32),
    ip character varying(32),
    agent text,
    browser character varying(200),
    os character varying(200),
    continent character varying(50),
    country character varying(50),
    province character varying(50),
    city character varying(50),
    district character varying(50),
    isp character varying(50),
    area_code character varying(50),
    country_english character varying(50),
    country_code character varying(50),
    longitude character varying(50),
    latitude character varying(50),
    login_type integer NOT NULL,
    creator_id bigint
);


ALTER TABLE public.api_system_login_log OWNER TO postgres;

--
-- Name: TABLE api_system_login_log; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_system_login_log IS '登录日志';


--
-- Name: COLUMN api_system_login_log.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log.id IS 'Id';


--
-- Name: COLUMN api_system_login_log."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log."createTime" IS '创建时间';


--
-- Name: COLUMN api_system_login_log."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log."updateTime" IS '修改时间';


--
-- Name: COLUMN api_system_login_log.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log.modifier IS '修改人';


--
-- Name: COLUMN api_system_login_log.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_login_log.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log.status IS '状态';


--
-- Name: COLUMN api_system_login_log.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log.sort IS '显示排序';


--
-- Name: COLUMN api_system_login_log."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log."searchValue" IS '查询';


--
-- Name: COLUMN api_system_login_log.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log.params IS '参数';


--
-- Name: COLUMN api_system_login_log.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log.remark IS '备注信息';


--
-- Name: COLUMN api_system_login_log.username; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log.username IS '登录用户名';


--
-- Name: COLUMN api_system_login_log.ip; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log.ip IS '登录ip';


--
-- Name: COLUMN api_system_login_log.agent; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log.agent IS 'agent信息';


--
-- Name: COLUMN api_system_login_log.browser; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log.browser IS '浏览器名';


--
-- Name: COLUMN api_system_login_log.os; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log.os IS '操作系统';


--
-- Name: COLUMN api_system_login_log.continent; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log.continent IS '州';


--
-- Name: COLUMN api_system_login_log.country; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log.country IS '国家';


--
-- Name: COLUMN api_system_login_log.province; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log.province IS '省份';


--
-- Name: COLUMN api_system_login_log.city; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log.city IS '城市';


--
-- Name: COLUMN api_system_login_log.district; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log.district IS '县区';


--
-- Name: COLUMN api_system_login_log.isp; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log.isp IS '运营商';


--
-- Name: COLUMN api_system_login_log.area_code; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log.area_code IS '区域代码';


--
-- Name: COLUMN api_system_login_log.country_english; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log.country_english IS '英文全称';


--
-- Name: COLUMN api_system_login_log.country_code; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log.country_code IS '简称';


--
-- Name: COLUMN api_system_login_log.longitude; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log.longitude IS '经度';


--
-- Name: COLUMN api_system_login_log.latitude; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log.latitude IS '纬度';


--
-- Name: COLUMN api_system_login_log.login_type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log.login_type IS '登录类型';


--
-- Name: COLUMN api_system_login_log.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log.creator_id IS '创建人';


--
-- Name: api_system_login_log_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_system_login_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_system_login_log_id_seq OWNER TO postgres;

--
-- Name: api_system_login_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_system_login_log_id_seq OWNED BY public.api_system_login_log.id;


--
-- Name: api_system_menu; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_menu (
    id bigint NOT NULL,
    "createTime" timestamp with time zone,
    "updateTime" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    icon character varying(64),
    name character varying(64) NOT NULL,
    type character varying(64) NOT NULL,
    link character varying(64),
    path character varying(128),
    component character varying(128),
    cache character varying(32) NOT NULL,
    visible character varying(64),
    query character varying(64),
    perms character varying(128),
    nesting boolean,
    redirect character varying(128),
    creator_id bigint,
    parent_id bigint
);


ALTER TABLE public.api_system_menu OWNER TO postgres;

--
-- Name: TABLE api_system_menu; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_system_menu IS '菜单表';


--
-- Name: COLUMN api_system_menu.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.id IS 'Id';


--
-- Name: COLUMN api_system_menu."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu."createTime" IS '创建时间';


--
-- Name: COLUMN api_system_menu."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu."updateTime" IS '修改时间';


--
-- Name: COLUMN api_system_menu.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.modifier IS '修改人';


--
-- Name: COLUMN api_system_menu.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_menu.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.status IS '状态';


--
-- Name: COLUMN api_system_menu.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.sort IS '显示排序';


--
-- Name: COLUMN api_system_menu."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu."searchValue" IS '查询';


--
-- Name: COLUMN api_system_menu.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.params IS '参数';


--
-- Name: COLUMN api_system_menu.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.remark IS '备注信息';


--
-- Name: COLUMN api_system_menu.icon; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.icon IS '菜单图标';


--
-- Name: COLUMN api_system_menu.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.name IS '菜单名称';


--
-- Name: COLUMN api_system_menu.type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.type IS '菜单类型';


--
-- Name: COLUMN api_system_menu.link; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.link IS '是否外链';


--
-- Name: COLUMN api_system_menu.path; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.path IS '路由地址';


--
-- Name: COLUMN api_system_menu.component; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.component IS '组件地址';


--
-- Name: COLUMN api_system_menu.cache; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.cache IS '缓存状态';


--
-- Name: COLUMN api_system_menu.visible; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.visible IS '显示状态';


--
-- Name: COLUMN api_system_menu.query; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.query IS '查询';


--
-- Name: COLUMN api_system_menu.perms; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.perms IS '权限标识';


--
-- Name: COLUMN api_system_menu.nesting; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.nesting IS '是否嵌套';


--
-- Name: COLUMN api_system_menu.redirect; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.redirect IS '是否重定向';


--
-- Name: COLUMN api_system_menu.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.creator_id IS '创建人';


--
-- Name: COLUMN api_system_menu.parent_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.parent_id IS '上级菜单';


--
-- Name: api_system_menu_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_system_menu_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_system_menu_id_seq OWNER TO postgres;

--
-- Name: api_system_menu_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_system_menu_id_seq OWNED BY public.api_system_menu.id;


--
-- Name: api_system_notice; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_notice (
    id bigint NOT NULL,
    "createTime" timestamp with time zone,
    "updateTime" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    "noticeTitle" character varying(64) NOT NULL,
    "noticeType" character varying(32) NOT NULL,
    "noticeContent" text,
    creator_id bigint
);


ALTER TABLE public.api_system_notice OWNER TO postgres;

--
-- Name: TABLE api_system_notice; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_system_notice IS '系统公告表';


--
-- Name: COLUMN api_system_notice.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_notice.id IS 'Id';


--
-- Name: COLUMN api_system_notice."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_notice."createTime" IS '创建时间';


--
-- Name: COLUMN api_system_notice."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_notice."updateTime" IS '修改时间';


--
-- Name: COLUMN api_system_notice.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_notice.modifier IS '修改人';


--
-- Name: COLUMN api_system_notice.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_notice.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_notice.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_notice.status IS '状态';


--
-- Name: COLUMN api_system_notice.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_notice.sort IS '显示排序';


--
-- Name: COLUMN api_system_notice."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_notice."searchValue" IS '查询';


--
-- Name: COLUMN api_system_notice.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_notice.params IS '参数';


--
-- Name: COLUMN api_system_notice.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_notice.remark IS '备注信息';


--
-- Name: COLUMN api_system_notice."noticeTitle"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_notice."noticeTitle" IS '公告标题';


--
-- Name: COLUMN api_system_notice."noticeType"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_notice."noticeType" IS '公告类型';


--
-- Name: COLUMN api_system_notice."noticeContent"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_notice."noticeContent" IS '公告内容';


--
-- Name: COLUMN api_system_notice.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_notice.creator_id IS '创建人';


--
-- Name: api_system_notice_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_system_notice_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_system_notice_id_seq OWNER TO postgres;

--
-- Name: api_system_notice_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_system_notice_id_seq OWNED BY public.api_system_notice.id;


--
-- Name: api_system_operation_log; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_operation_log (
    id bigint NOT NULL,
    "createTime" timestamp with time zone,
    "updateTime" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    request_modular character varying(64),
    request_path character varying(400),
    request_body text,
    request_method character varying(8),
    request_msg text,
    request_ip character varying(32),
    request_browser character varying(64),
    response_code character varying(32),
    request_os character varying(64),
    json_result text,
    creator_id bigint
);


ALTER TABLE public.api_system_operation_log OWNER TO postgres;

--
-- Name: TABLE api_system_operation_log; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_system_operation_log IS '操作日志';


--
-- Name: COLUMN api_system_operation_log.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log.id IS 'Id';


--
-- Name: COLUMN api_system_operation_log."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log."createTime" IS '创建时间';


--
-- Name: COLUMN api_system_operation_log."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log."updateTime" IS '修改时间';


--
-- Name: COLUMN api_system_operation_log.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log.modifier IS '修改人';


--
-- Name: COLUMN api_system_operation_log.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_operation_log.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log.status IS '状态';


--
-- Name: COLUMN api_system_operation_log.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log.sort IS '显示排序';


--
-- Name: COLUMN api_system_operation_log."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log."searchValue" IS '查询';


--
-- Name: COLUMN api_system_operation_log.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log.params IS '参数';


--
-- Name: COLUMN api_system_operation_log.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log.remark IS '备注信息';


--
-- Name: COLUMN api_system_operation_log.request_modular; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log.request_modular IS '请求模块';


--
-- Name: COLUMN api_system_operation_log.request_path; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log.request_path IS '请求地址';


--
-- Name: COLUMN api_system_operation_log.request_body; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log.request_body IS '请求参数';


--
-- Name: COLUMN api_system_operation_log.request_method; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log.request_method IS '请求方式';


--
-- Name: COLUMN api_system_operation_log.request_msg; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log.request_msg IS '操作说明';


--
-- Name: COLUMN api_system_operation_log.request_ip; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log.request_ip IS '请求ip地址';


--
-- Name: COLUMN api_system_operation_log.request_browser; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log.request_browser IS '请求浏览器';


--
-- Name: COLUMN api_system_operation_log.response_code; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log.response_code IS '响应状态码';


--
-- Name: COLUMN api_system_operation_log.request_os; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log.request_os IS '操作系统';


--
-- Name: COLUMN api_system_operation_log.json_result; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log.json_result IS '返回信息';


--
-- Name: COLUMN api_system_operation_log.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log.creator_id IS '创建人';


--
-- Name: api_system_operation_log_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_system_operation_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_system_operation_log_id_seq OWNER TO postgres;

--
-- Name: api_system_operation_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_system_operation_log_id_seq OWNED BY public.api_system_operation_log.id;


--
-- Name: api_system_post; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_post (
    id bigint NOT NULL,
    "createTime" timestamp with time zone,
    "updateTime" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    name character varying(64) NOT NULL,
    code character varying(32) NOT NULL,
    creator_id bigint
);


ALTER TABLE public.api_system_post OWNER TO postgres;

--
-- Name: TABLE api_system_post; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_system_post IS '岗位表';


--
-- Name: COLUMN api_system_post.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post.id IS 'Id';


--
-- Name: COLUMN api_system_post."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post."createTime" IS '创建时间';


--
-- Name: COLUMN api_system_post."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post."updateTime" IS '修改时间';


--
-- Name: COLUMN api_system_post.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post.modifier IS '修改人';


--
-- Name: COLUMN api_system_post.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_post.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post.status IS '状态';


--
-- Name: COLUMN api_system_post.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post.sort IS '显示排序';


--
-- Name: COLUMN api_system_post."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post."searchValue" IS '查询';


--
-- Name: COLUMN api_system_post.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post.params IS '参数';


--
-- Name: COLUMN api_system_post.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post.remark IS '备注信息';


--
-- Name: COLUMN api_system_post.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post.name IS '岗位名称';


--
-- Name: COLUMN api_system_post.code; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post.code IS '岗位编码';


--
-- Name: COLUMN api_system_post.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post.creator_id IS '创建人';


--
-- Name: api_system_post_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_system_post_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_system_post_id_seq OWNER TO postgres;

--
-- Name: api_system_post_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_system_post_id_seq OWNED BY public.api_system_post.id;


--
-- Name: api_system_role; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_role (
    id bigint NOT NULL,
    "createTime" timestamp with time zone,
    "updateTime" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    name character varying(64) NOT NULL,
    key character varying(64) NOT NULL,
    admin boolean NOT NULL,
    data_scope integer NOT NULL,
    dept_check_strictly boolean NOT NULL,
    menu_check_strictly boolean NOT NULL,
    del_flag character varying(32),
    creator_id bigint
);


ALTER TABLE public.api_system_role OWNER TO postgres;

--
-- Name: TABLE api_system_role; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_system_role IS '角色表';


--
-- Name: COLUMN api_system_role.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.id IS 'Id';


--
-- Name: COLUMN api_system_role."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role."createTime" IS '创建时间';


--
-- Name: COLUMN api_system_role."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role."updateTime" IS '修改时间';


--
-- Name: COLUMN api_system_role.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.modifier IS '修改人';


--
-- Name: COLUMN api_system_role.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_role.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.status IS '状态';


--
-- Name: COLUMN api_system_role.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.sort IS '显示排序';


--
-- Name: COLUMN api_system_role."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role."searchValue" IS '查询';


--
-- Name: COLUMN api_system_role.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.params IS '参数';


--
-- Name: COLUMN api_system_role.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.remark IS '备注信息';


--
-- Name: COLUMN api_system_role.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.name IS '角色名称';


--
-- Name: COLUMN api_system_role.key; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.key IS '权限字符';


--
-- Name: COLUMN api_system_role.admin; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.admin IS '是否为admin';


--
-- Name: COLUMN api_system_role.data_scope; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.data_scope IS '数据权限范围';


--
-- Name: COLUMN api_system_role.dept_check_strictly; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.dept_check_strictly IS '是否父子联动';


--
-- Name: COLUMN api_system_role.menu_check_strictly; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.menu_check_strictly IS '是否父子联动';


--
-- Name: COLUMN api_system_role.del_flag; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.del_flag IS '删除标记';


--
-- Name: COLUMN api_system_role.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.creator_id IS '创建人';


--
-- Name: api_system_role_dept; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_role_dept (
    id integer NOT NULL,
    role_id bigint NOT NULL,
    dept_id bigint NOT NULL
);


ALTER TABLE public.api_system_role_dept OWNER TO postgres;

--
-- Name: api_system_role_dept_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_system_role_dept_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_system_role_dept_id_seq OWNER TO postgres;

--
-- Name: api_system_role_dept_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_system_role_dept_id_seq OWNED BY public.api_system_role_dept.id;


--
-- Name: api_system_role_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_system_role_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_system_role_id_seq OWNER TO postgres;

--
-- Name: api_system_role_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_system_role_id_seq OWNED BY public.api_system_role.id;


--
-- Name: api_system_role_menu; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_role_menu (
    id integer NOT NULL,
    role_id bigint NOT NULL,
    menu_id bigint NOT NULL
);


ALTER TABLE public.api_system_role_menu OWNER TO postgres;

--
-- Name: api_system_role_menu_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_system_role_menu_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_system_role_menu_id_seq OWNER TO postgres;

--
-- Name: api_system_role_menu_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_system_role_menu_id_seq OWNED BY public.api_system_role_menu.id;


--
-- Name: api_system_users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_users (
    password character varying(128) NOT NULL,
    last_login timestamp with time zone,
    is_superuser boolean NOT NULL,
    first_name character varying(150) NOT NULL,
    last_name character varying(150) NOT NULL,
    is_staff boolean NOT NULL,
    is_active boolean NOT NULL,
    date_joined timestamp with time zone NOT NULL,
    id bigint NOT NULL,
    "createTime" timestamp with time zone,
    "updateTime" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    username character varying(150) NOT NULL,
    email character varying(255),
    mobile character varying(255),
    avatar character varying(255),
    name character varying(40) NOT NULL,
    gender character varying(32) NOT NULL,
    creator_id bigint,
    dept_id bigint
);


ALTER TABLE public.api_system_users OWNER TO postgres;

--
-- Name: TABLE api_system_users; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_system_users IS '用户表';


--
-- Name: COLUMN api_system_users.is_superuser; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.is_superuser IS 'Designates that this user has all permissions without explicitly assigning them.';


--
-- Name: COLUMN api_system_users.is_staff; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.is_staff IS 'Designates whether the user can log into this admin site.';


--
-- Name: COLUMN api_system_users.is_active; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.is_active IS 'Designates whether this user should be treated as active. Unselect this instead of deleting accounts.';


--
-- Name: COLUMN api_system_users.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.id IS 'Id';


--
-- Name: COLUMN api_system_users."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users."createTime" IS '创建时间';


--
-- Name: COLUMN api_system_users."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users."updateTime" IS '修改时间';


--
-- Name: COLUMN api_system_users.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.modifier IS '修改人';


--
-- Name: COLUMN api_system_users.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_users.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.status IS '状态';


--
-- Name: COLUMN api_system_users.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.sort IS '显示排序';


--
-- Name: COLUMN api_system_users."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users."searchValue" IS '查询';


--
-- Name: COLUMN api_system_users.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.params IS '参数';


--
-- Name: COLUMN api_system_users.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.remark IS '备注信息';


--
-- Name: COLUMN api_system_users.username; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.username IS '用户账号';


--
-- Name: COLUMN api_system_users.email; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.email IS '邮箱';


--
-- Name: COLUMN api_system_users.mobile; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.mobile IS '电话';


--
-- Name: COLUMN api_system_users.avatar; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.avatar IS '头像';


--
-- Name: COLUMN api_system_users.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.name IS '姓名';


--
-- Name: COLUMN api_system_users.gender; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.gender IS '性别';


--
-- Name: COLUMN api_system_users.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.creator_id IS '创建人';


--
-- Name: COLUMN api_system_users.dept_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.dept_id IS '关联部门';


--
-- Name: api_system_users_groups; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_users_groups (
    id integer NOT NULL,
    users_id bigint NOT NULL,
    group_id integer NOT NULL
);


ALTER TABLE public.api_system_users_groups OWNER TO postgres;

--
-- Name: api_system_users_groups_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_system_users_groups_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_system_users_groups_id_seq OWNER TO postgres;

--
-- Name: api_system_users_groups_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_system_users_groups_id_seq OWNED BY public.api_system_users_groups.id;


--
-- Name: api_system_users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_system_users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_system_users_id_seq OWNER TO postgres;

--
-- Name: api_system_users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_system_users_id_seq OWNED BY public.api_system_users.id;


--
-- Name: api_system_users_post; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_users_post (
    id integer NOT NULL,
    users_id bigint NOT NULL,
    post_id bigint NOT NULL
);


ALTER TABLE public.api_system_users_post OWNER TO postgres;

--
-- Name: api_system_users_post_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_system_users_post_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_system_users_post_id_seq OWNER TO postgres;

--
-- Name: api_system_users_post_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_system_users_post_id_seq OWNED BY public.api_system_users_post.id;


--
-- Name: api_system_users_role; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_users_role (
    id integer NOT NULL,
    users_id bigint NOT NULL,
    role_id bigint NOT NULL
);


ALTER TABLE public.api_system_users_role OWNER TO postgres;

--
-- Name: api_system_users_role_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_system_users_role_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_system_users_role_id_seq OWNER TO postgres;

--
-- Name: api_system_users_role_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_system_users_role_id_seq OWNED BY public.api_system_users_role.id;


--
-- Name: api_system_users_user_permissions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_users_user_permissions (
    id integer NOT NULL,
    users_id bigint NOT NULL,
    permission_id integer NOT NULL
);


ALTER TABLE public.api_system_users_user_permissions OWNER TO postgres;

--
-- Name: api_system_users_user_permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_system_users_user_permissions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_system_users_user_permissions_id_seq OWNER TO postgres;

--
-- Name: api_system_users_user_permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_system_users_user_permissions_id_seq OWNED BY public.api_system_users_user_permissions.id;


--
-- Name: api_system_white_list; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_white_list (
    id bigint NOT NULL,
    "createTime" timestamp with time zone,
    "updateTime" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    url character varying(200) NOT NULL,
    method integer,
    enable_datasource boolean NOT NULL,
    creator_id bigint
);


ALTER TABLE public.api_system_white_list OWNER TO postgres;

--
-- Name: TABLE api_system_white_list; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_system_white_list IS '接口白名单';


--
-- Name: COLUMN api_system_white_list.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_white_list.id IS 'Id';


--
-- Name: COLUMN api_system_white_list."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_white_list."createTime" IS '创建时间';


--
-- Name: COLUMN api_system_white_list."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_white_list."updateTime" IS '修改时间';


--
-- Name: COLUMN api_system_white_list.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_white_list.modifier IS '修改人';


--
-- Name: COLUMN api_system_white_list.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_white_list.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_white_list.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_white_list.status IS '状态';


--
-- Name: COLUMN api_system_white_list.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_white_list.sort IS '显示排序';


--
-- Name: COLUMN api_system_white_list."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_white_list."searchValue" IS '查询';


--
-- Name: COLUMN api_system_white_list.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_white_list.params IS '参数';


--
-- Name: COLUMN api_system_white_list.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_white_list.remark IS '备注信息';


--
-- Name: COLUMN api_system_white_list.url; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_white_list.url IS 'url地址';


--
-- Name: COLUMN api_system_white_list.method; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_white_list.method IS '接口请求方法';


--
-- Name: COLUMN api_system_white_list.enable_datasource; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_white_list.enable_datasource IS '激活数据权限';


--
-- Name: COLUMN api_system_white_list.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_white_list.creator_id IS '创建人';


--
-- Name: api_system_white_list_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_system_white_list_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_system_white_list_id_seq OWNER TO postgres;

--
-- Name: api_system_white_list_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_system_white_list_id_seq OWNED BY public.api_system_white_list.id;


--
-- Name: auth_group; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.auth_group (
    id integer NOT NULL,
    name character varying(150) NOT NULL
);


ALTER TABLE public.auth_group OWNER TO postgres;

--
-- Name: TABLE auth_group; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.auth_group IS 'group';


--
-- Name: auth_group_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.auth_group_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.auth_group_id_seq OWNER TO postgres;

--
-- Name: auth_group_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.auth_group_id_seq OWNED BY public.auth_group.id;


--
-- Name: auth_group_permissions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.auth_group_permissions (
    id integer NOT NULL,
    group_id integer NOT NULL,
    permission_id integer NOT NULL
);


ALTER TABLE public.auth_group_permissions OWNER TO postgres;

--
-- Name: auth_group_permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.auth_group_permissions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.auth_group_permissions_id_seq OWNER TO postgres;

--
-- Name: auth_group_permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.auth_group_permissions_id_seq OWNED BY public.auth_group_permissions.id;


--
-- Name: auth_permission; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.auth_permission (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    content_type_id integer NOT NULL,
    codename character varying(100) NOT NULL
);


ALTER TABLE public.auth_permission OWNER TO postgres;

--
-- Name: TABLE auth_permission; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.auth_permission IS 'permission';


--
-- Name: auth_permission_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.auth_permission_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.auth_permission_id_seq OWNER TO postgres;

--
-- Name: auth_permission_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.auth_permission_id_seq OWNED BY public.auth_permission.id;


--
-- Name: captcha_captchastore; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.captcha_captchastore (
    id integer NOT NULL,
    challenge character varying(32) NOT NULL,
    response character varying(32) NOT NULL,
    hashkey character varying(40) NOT NULL,
    expiration timestamp with time zone NOT NULL
);


ALTER TABLE public.captcha_captchastore OWNER TO postgres;

--
-- Name: TABLE captcha_captchastore; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.captcha_captchastore IS 'captcha store';


--
-- Name: captcha_captchastore_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.captcha_captchastore_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.captcha_captchastore_id_seq OWNER TO postgres;

--
-- Name: captcha_captchastore_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.captcha_captchastore_id_seq OWNED BY public.captcha_captchastore.id;


--
-- Name: django_content_type; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.django_content_type (
    id integer NOT NULL,
    app_label character varying(100) NOT NULL,
    model character varying(100) NOT NULL
);


ALTER TABLE public.django_content_type OWNER TO postgres;

--
-- Name: TABLE django_content_type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.django_content_type IS 'content type';


--
-- Name: django_content_type_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.django_content_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.django_content_type_id_seq OWNER TO postgres;

--
-- Name: django_content_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.django_content_type_id_seq OWNED BY public.django_content_type.id;


--
-- Name: django_migrations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.django_migrations (
    id integer NOT NULL,
    app character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    applied timestamp with time zone NOT NULL
);


ALTER TABLE public.django_migrations OWNER TO postgres;

--
-- Name: django_migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.django_migrations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.django_migrations_id_seq OWNER TO postgres;

--
-- Name: django_migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.django_migrations_id_seq OWNED BY public.django_migrations.id;


--
-- Name: django_session; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.django_session (
    session_key character varying(40) NOT NULL,
    session_data text NOT NULL,
    expire_date timestamp with time zone NOT NULL
);


ALTER TABLE public.django_session OWNER TO postgres;

--
-- Name: TABLE django_session; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.django_session IS 'session';


--
-- Name: api_monitor_online id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_monitor_online ALTER COLUMN id SET DEFAULT nextval('public.api_monitor_online_id_seq'::regclass);


--
-- Name: api_ptms_job id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_job ALTER COLUMN id SET DEFAULT nextval('public.api_ptms_job_id_seq'::regclass);


--
-- Name: api_ptms_joblog id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_joblog ALTER COLUMN id SET DEFAULT nextval('public.api_ptms_joblog_id_seq'::regclass);


--
-- Name: api_ptms_protocol_field id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_protocol_field ALTER COLUMN id SET DEFAULT nextval('public.api_ptms_protocol_field_id_seq'::regclass);


--
-- Name: api_ptms_protocol_type id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_protocol_type ALTER COLUMN id SET DEFAULT nextval('public.api_ptms_protocol_type_id_seq'::regclass);


--
-- Name: api_ptms_testcase id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_testcase ALTER COLUMN id SET DEFAULT nextval('public.api_ptms_testcase_id_seq'::regclass);


--
-- Name: api_system_config id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_config ALTER COLUMN id SET DEFAULT nextval('public.api_system_config_id_seq'::regclass);


--
-- Name: api_system_dept id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_dept ALTER COLUMN id SET DEFAULT nextval('public.api_system_dept_id_seq'::regclass);


--
-- Name: api_system_dict_data id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_dict_data ALTER COLUMN id SET DEFAULT nextval('public.api_system_dict_data_id_seq'::regclass);


--
-- Name: api_system_dict_type id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_dict_type ALTER COLUMN id SET DEFAULT nextval('public.api_system_dict_type_id_seq'::regclass);


--
-- Name: api_system_file_list id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_file_list ALTER COLUMN id SET DEFAULT nextval('public.api_system_file_list_id_seq'::regclass);


--
-- Name: api_system_login_log id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_login_log ALTER COLUMN id SET DEFAULT nextval('public.api_system_login_log_id_seq'::regclass);


--
-- Name: api_system_menu id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_menu ALTER COLUMN id SET DEFAULT nextval('public.api_system_menu_id_seq'::regclass);


--
-- Name: api_system_notice id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_notice ALTER COLUMN id SET DEFAULT nextval('public.api_system_notice_id_seq'::regclass);


--
-- Name: api_system_operation_log id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_operation_log ALTER COLUMN id SET DEFAULT nextval('public.api_system_operation_log_id_seq'::regclass);


--
-- Name: api_system_post id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_post ALTER COLUMN id SET DEFAULT nextval('public.api_system_post_id_seq'::regclass);


--
-- Name: api_system_role id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_role ALTER COLUMN id SET DEFAULT nextval('public.api_system_role_id_seq'::regclass);


--
-- Name: api_system_role_dept id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_role_dept ALTER COLUMN id SET DEFAULT nextval('public.api_system_role_dept_id_seq'::regclass);


--
-- Name: api_system_role_menu id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_role_menu ALTER COLUMN id SET DEFAULT nextval('public.api_system_role_menu_id_seq'::regclass);


--
-- Name: api_system_users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_users ALTER COLUMN id SET DEFAULT nextval('public.api_system_users_id_seq'::regclass);


--
-- Name: api_system_users_groups id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_users_groups ALTER COLUMN id SET DEFAULT nextval('public.api_system_users_groups_id_seq'::regclass);


--
-- Name: api_system_users_post id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_users_post ALTER COLUMN id SET DEFAULT nextval('public.api_system_users_post_id_seq'::regclass);


--
-- Name: api_system_users_role id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_users_role ALTER COLUMN id SET DEFAULT nextval('public.api_system_users_role_id_seq'::regclass);


--
-- Name: api_system_users_user_permissions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_users_user_permissions ALTER COLUMN id SET DEFAULT nextval('public.api_system_users_user_permissions_id_seq'::regclass);


--
-- Name: api_system_white_list id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_white_list ALTER COLUMN id SET DEFAULT nextval('public.api_system_white_list_id_seq'::regclass);


--
-- Name: auth_group id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_group ALTER COLUMN id SET DEFAULT nextval('public.auth_group_id_seq'::regclass);


--
-- Name: auth_group_permissions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_group_permissions ALTER COLUMN id SET DEFAULT nextval('public.auth_group_permissions_id_seq'::regclass);


--
-- Name: auth_permission id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_permission ALTER COLUMN id SET DEFAULT nextval('public.auth_permission_id_seq'::regclass);


--
-- Name: captcha_captchastore id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.captcha_captchastore ALTER COLUMN id SET DEFAULT nextval('public.captcha_captchastore_id_seq'::regclass);


--
-- Name: django_content_type id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.django_content_type ALTER COLUMN id SET DEFAULT nextval('public.django_content_type_id_seq'::regclass);


--
-- Name: django_migrations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.django_migrations ALTER COLUMN id SET DEFAULT nextval('public.django_migrations_id_seq'::regclass);


--
-- Data for Name: api_monitor_online; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_monitor_online (id, "createTime", "updateTime", modifier, dept_belong_id, status, sort, "searchValue", params, remark, browser, os, ipaddr, location, creator_id) FROM stdin;
\.


--
-- Data for Name: api_ptms_job; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_ptms_job (id, "createTime", "updateTime", modifier, dept_belong_id, status, sort, "searchValue", params, remark, name, "group", concurrent, "cronExpression", "invokeTarget", "misfirePolicy", "nextValidTime", creator_id) FROM stdin;
\.


--
-- Data for Name: api_ptms_joblog; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_ptms_joblog (id, "createTime", "updateTime", modifier, dept_belong_id, status, sort, "searchValue", params, remark, result, actual, detail, creator_id, job_id, testcase_id) FROM stdin;
\.


--
-- Data for Name: api_ptms_protocol_field; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_ptms_protocol_field (id, "createTime", "updateTime", modifier, dept_belong_id, status, sort, "searchValue", params, remark, name, type, tags, tshark, length, "desc", istl, issx, creator_id, protocol_id) FROM stdin;
2	2022-08-03 09:39:17.009922+08	2022-08-03 09:39:17.009922+08	1	\N	0	0	\N	\N	\N	1	1	1	1	1	\N	N	Y	1	2
\.


--
-- Data for Name: api_ptms_protocol_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_ptms_protocol_type (id, "createTime", "updateTime", modifier, dept_belong_id, status, sort, "searchValue", params, remark, name, type, "desc", creator_id) FROM stdin;
9	2022-08-03 11:37:06.030137+08	2022-08-03 11:37:06.030137+08	2	2	0	1	\N	\N	\N	Eamil	Eamil	\N	2
10	2022-08-03 11:38:59.614953+08	2022-08-03 11:38:59.614953+08	2	2	0	1	\N	\N	a	a	a	\N	2
11	2022-08-03 14:19:58.682892+08	2022-08-03 14:19:58.682892+08	2	2	0	1	\N	\N	123	ftp	ftp	\N	2
8	2022-08-03 11:36:13.467076+08	2022-08-03 14:57:06.708024+08	1	\N	1	1	\N	\N	\N	dnp3	dnp31	\N	1
2	2022-08-03 09:38:44.585711+08	2022-08-03 17:49:00.864194+08	1	\N	0	1	\N	\N	\N	http1	http12	\N	1
12	2022-08-03 17:49:14.16685+08	2022-08-03 17:49:14.16685+08	1	\N	0	1	\N	\N	\N	http12	http1	\N	1
13	2022-08-03 17:49:49.834508+08	2022-08-03 17:49:49.834508+08	1	\N	0	1	\N	\N	\N	l2tp	l2tp	\N	1
\.


--
-- Data for Name: api_ptms_testcase; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_ptms_testcase (id, "createTime", "updateTime", modifier, dept_belong_id, status, sort, "searchValue", params, remark, pcap, expect, creator_id, field_id, number, target) FROM stdin;
2	2022-08-03 14:29:34.468166+08	2022-08-03 14:29:41.267927+08	1	\N	0	1	\N	\N	a	a	a	1	2	a	a
3	2022-08-03 14:31:08.02251+08	2022-08-03 14:31:08.02251+08	1	\N	0	1	\N	\N	b	b	b	1	2	b	b
4	2022-08-03 14:48:29.660926+08	2022-08-03 14:48:29.660926+08	1	\N	0	1	\N	\N	c	c	c	1	2	c	c
6	2022-08-03 15:20:15.565057+08	2022-08-03 15:20:15.565057+08	2	2	0	1	\N	\N	a	a	a	2	2	aa	a
\.


--
-- Data for Name: api_system_config; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_config (id, "createTime", "updateTime", modifier, dept_belong_id, status, sort, "searchValue", params, remark, name, key, value, type, creator_id) FROM stdin;
1	2022-08-03 16:17:27.901421+08	2022-08-03 16:17:27.901421+08	1	\N	0	1	\N	\N	蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow	主框架页-默认皮肤样式名称	sys.index.skinName	skin-blue	Y	1
2	2022-08-03 16:17:55.451879+08	2022-08-03 16:17:55.451879+08	1	\N	0	1	\N	\N	初始化密码 123456	用户管理-账号初始密码	sys.user.initPassword	123456	Y	1
3	2022-08-03 16:18:20.376703+08	2022-08-03 16:18:20.376703+08	1	\N	0	1	\N	\N	深色主题theme-dark，浅色主题theme-light	主框架页-侧边栏主题	sys.index.sideTheme	theme-dark	Y	1
4	2022-08-03 16:18:45.206739+08	2022-08-03 16:18:45.206739+08	1	\N	0	1	\N	\N	是否开启验证码功能（true开启，false关闭）	账号自助-验证码开关	sys.account.captchaEnabled	true	Y	1
5	2022-08-03 16:19:09.326927+08	2022-08-03 16:19:09.326927+08	1	\N	0	1	\N	\N	是否开启注册用户功能（true开启，false关闭）	账号自助-是否开启用户注册功能	sys.account.registerUser	false	Y	1
\.


--
-- Data for Name: api_system_dept; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_dept (id, "createTime", "updateTime", modifier, dept_belong_id, status, sort, "searchValue", params, remark, name, owner, phone, email, ancestors, creator_id, parent_id) FROM stdin;
1	\N	\N	\N	\N	0	\N	\N	\N	\N	天元特通	\N	\N	\N	\N	\N	\N
2	2022-08-03 09:23:44.63045+08	2022-08-03 09:23:44.631415+08	1	2	0	1	\N	\N	\N	产品测试	\N	\N	\N	\N	1	1
\.


--
-- Data for Name: api_system_dict_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_dict_data (id, "createTime", "updateTime", modifier, dept_belong_id, status, sort, "searchValue", params, remark, type, "tagClass", "default", label, value, "isDefault", "tagType", creator_id) FROM stdin;
1	2022-08-02 19:38:11.307735+08	2022-08-02 19:38:11.307735+08	1	\N	0	1	\N	\N	性别男	sys_user_sex	\N	t	男	0	\N	default	1
2	2022-08-02 19:38:54.566161+08	2022-08-02 19:38:54.566161+08	1	\N	0	2	\N	\N	性别女	sys_user_sex	\N	t	女	1	\N	default	1
3	2022-08-02 19:39:16.572996+08	2022-08-02 19:39:16.572996+08	1	\N	0	3	\N	\N	性别未知	sys_user_sex	\N	t	未知	3	\N	default	1
4	2022-08-02 19:40:26.686773+08	2022-08-02 19:40:38.027509+08	1	\N	0	1	\N	\N	显示菜单	sys_show_hide	\N	t	显示	0	\N	primary	1
5	2022-08-02 19:41:09.54615+08	2022-08-02 19:41:09.54615+08	1	\N	0	2	\N	\N	隐藏菜单	sys_show_hide	\N	t	隐藏	1	\N	danger	1
6	2022-08-02 19:41:52.047253+08	2022-08-02 19:41:52.047253+08	1	\N	0	1	\N	\N	正常状态	sys_normal_disable	\N	t	正常	0	\N	primary	1
7	2022-08-02 19:42:13.834229+08	2022-08-02 19:42:13.834229+08	1	\N	0	2	\N	\N	停用状态	sys_normal_disable	\N	t	停用	1	\N	danger	1
8	2022-08-02 19:44:31.076597+08	2022-08-02 19:44:31.076597+08	1	\N	0	1	\N	\N	正常状态	sys_job_status	\N	t	正常	0	\N	primary	1
9	2022-08-02 19:47:42.40827+08	2022-08-02 19:47:42.40827+08	1	\N	0	2	\N	\N	失败状态	sys_job_status	\N	t	失败	1	\N	danger	1
10	2022-08-02 19:48:24.872991+08	2022-08-02 19:48:24.873987+08	1	\N	0	3	\N	\N	完成状态	sys_job_status	\N	t	完成	2	\N	success	1
11	2022-08-02 19:50:15.482021+08	2022-08-02 19:50:15.482021+08	1	\N	0	1	\N	\N	协议解析	sys_job_group	\N	t	协议解析	0	\N	info	1
12	2022-08-02 19:50:49.555272+08	2022-08-02 19:50:49.555272+08	1	\N	0	2	\N	\N	规则筛选	sys_job_group	\N	t	规则筛选	1	\N	info	1
13	2022-08-02 19:51:48.715688+08	2022-08-02 19:51:48.715688+08	1	\N	0	1	\N	\N	系统默认是	sys_yes_no	\N	t	是	Y	\N	primary	1
14	2022-08-02 19:52:11.075736+08	2022-08-02 19:52:17.589421+08	1	\N	0	2	\N	\N	系统默认否	sys_yes_no	\N	t	否	N	\N	danger	1
15	2022-08-02 19:53:08.198539+08	2022-08-02 19:54:44.163861+08	1	\N	0	1	\N	\N	系统通知	sys_notice_type	\N	t	通知	1	\N	warning	1
16	2022-08-02 19:54:12.692013+08	2022-08-02 19:54:48.767167+08	1	\N	0	3	\N	\N	系统公告	sys_notice_type	\N	t	公告	2	\N	success	1
17	2022-08-02 19:55:19.128312+08	2022-08-02 19:55:26.923289+08	1	\N	0	1	\N	\N	正常状态	sys_notice_status	\N	t	正常	0	\N	primary	1
18	2022-08-02 19:55:51.708727+08	2022-08-02 19:55:51.708727+08	1	\N	0	2	\N	\N	关闭状态	sys_notice_status	\N	t	关闭	1	\N	danger	1
19	2022-08-02 19:56:34.177891+08	2022-08-02 19:56:34.177891+08	1	\N	0	1	\N	\N	新增操作	sys_oper_type	\N	t	新增	1	\N	info	1
20	2022-08-02 19:57:00.173718+08	2022-08-02 19:57:00.173718+08	1	\N	0	2	\N	\N	修改操作	sys_oper_type	\N	t	修改	2	\N	info	1
21	2022-08-02 19:57:20.668825+08	2022-08-02 19:57:20.668825+08	1	\N	0	3	\N	\N	删除操作	sys_oper_type	\N	t	删除	3	\N	danger	1
22	2022-08-02 19:57:50.103114+08	2022-08-02 19:57:50.103114+08	1	\N	0	4	\N	\N	授权操作	sys_oper_type	\N	t	授权	4	\N	primary	1
23	2022-08-02 19:58:11.180091+08	2022-08-02 19:58:11.180091+08	1	\N	0	5	\N	\N	导出操作	sys_oper_type	\N	t	导出	5	\N	warning	1
24	2022-08-02 19:58:36.084933+08	2022-08-02 19:58:36.084933+08	1	\N	0	6	\N	\N	导入操作	sys_oper_type	\N	t	导入	6	\N	warning	1
25	2022-08-02 19:58:55.160917+08	2022-08-02 19:58:55.160917+08	1	\N	0	7	\N	\N	强退操作	sys_oper_type	\N	t	强退	7	\N	danger	1
26	2022-08-02 19:59:23.006915+08	2022-08-02 19:59:23.006915+08	1	\N	0	8	\N	\N	生成代码操作	sys_oper_type	\N	t	生成代码	8	\N	warning	1
27	2022-08-02 19:59:42.134983+08	2022-08-02 19:59:42.134983+08	1	\N	0	9	\N	\N	清空数据操作	sys_oper_type	\N	t	清空数据	9	\N	danger	1
28	2022-08-02 20:00:19.938504+08	2022-08-02 20:00:19.938504+08	1	\N	0	1	\N	\N	正常状态	sys_common_status	\N	t	成功	0	\N	primary	1
29	2022-08-02 20:01:35.583968+08	2022-08-02 20:01:35.583968+08	1	\N	0	2	\N	\N	失败状态	sys_common_status	\N	t	失败	1	\N	danger	1
\.


--
-- Data for Name: api_system_dict_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_dict_type (id, "createTime", "updateTime", modifier, dept_belong_id, status, sort, "searchValue", params, remark, name, type, creator_id) FROM stdin;
1	2022-08-02 19:34:03.609231+08	2022-08-02 19:34:03.609231+08	1	\N	0	1	\N	\N	用户性别列表	用户性别	sys_user_sex	1
2	2022-08-02 19:34:23.658136+08	2022-08-02 19:34:23.658136+08	1	\N	0	1	\N	\N	菜单状态列表	菜单状态	sys_show_hide	1
3	2022-08-02 19:34:50.143975+08	2022-08-02 19:34:50.143975+08	1	\N	0	1	\N	\N	系统开关列表	系统开关	sys_normal_disable	1
4	2022-08-02 19:35:10.899978+08	2022-08-02 19:35:10.899978+08	1	\N	0	1	\N	\N	任务状态列表	任务状态	sys_job_status	1
5	2022-08-02 19:35:26.027729+08	2022-08-02 19:35:26.027729+08	1	\N	0	1	\N	\N	任务分组列表	任务分组	sys_job_group	1
6	2022-08-02 19:35:40.925727+08	2022-08-02 19:35:40.925727+08	1	\N	0	1	\N	\N	系统是否列表	系统是否	sys_yes_no	1
7	2022-08-02 19:36:00.180433+08	2022-08-02 19:36:00.180433+08	1	\N	0	1	\N	\N	通知类型列表	通知类型	sys_notice_type	1
8	2022-08-02 19:36:24.410317+08	2022-08-02 19:36:24.410317+08	1	\N	0	1	\N	\N	通知状态列表	通知状态	sys_notice_status	1
9	2022-08-02 19:36:41.446334+08	2022-08-02 19:36:41.446334+08	1	\N	0	1	\N	\N	操作类型列表	操作类型	sys_oper_type	1
10	2022-08-02 19:37:04.177993+08	2022-08-02 19:37:04.177993+08	1	\N	0	1	\N	\N	登录状态列表	系统状态	sys_common_status	1
\.


--
-- Data for Name: api_system_file_list; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_file_list (id, "createTime", "updateTime", modifier, dept_belong_id, status, sort, "searchValue", params, remark, name, url, md5sum, creator_id) FROM stdin;
\.


--
-- Data for Name: api_system_login_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_login_log (id, "createTime", "updateTime", modifier, dept_belong_id, status, sort, "searchValue", params, remark, username, ip, agent, browser, os, continent, country, province, city, district, isp, area_code, country_english, country_code, longitude, latitude, login_type, creator_id) FROM stdin;
1	2022-08-02 19:02:51.347271+08	2022-08-02 19:02:51.347271+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
2	2022-08-02 19:14:11.844321+08	2022-08-02 19:14:11.844321+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
3	2022-08-02 19:24:34.84846+08	2022-08-02 19:24:34.84846+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
4	2022-08-02 19:28:45.308048+08	2022-08-02 19:28:45.308048+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
5	2022-08-02 19:32:41.53362+08	2022-08-02 19:32:41.534617+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
6	2022-08-02 19:43:23.009129+08	2022-08-02 19:43:23.009129+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
7	2022-08-02 19:53:40.364611+08	2022-08-02 19:53:40.365609+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
8	2022-08-02 20:03:53.710893+08	2022-08-02 20:03:53.710893+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
9	2022-08-02 20:14:55.628453+08	2022-08-02 20:14:55.628453+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
10	2022-08-02 20:26:57.657642+08	2022-08-02 20:26:57.657642+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
11	2022-08-02 20:37:11.497969+08	2022-08-02 20:37:11.497969+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
12	2022-08-02 20:48:24.841451+08	2022-08-02 20:48:24.841451+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
13	2022-08-02 21:01:30.314811+08	2022-08-02 21:01:30.314811+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
14	2022-08-03 09:15:33.889962+08	2022-08-03 09:15:33.889962+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
15	2022-08-03 09:25:44.318094+08	2022-08-03 09:25:44.318094+08	\N	2	0	1	\N	\N	\N	test01	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	2
16	2022-08-03 09:27:00.293117+08	2022-08-03 09:27:00.293117+08	\N	2	0	1	\N	\N	\N	test01	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	2
17	2022-08-03 09:27:37.582962+08	2022-08-03 09:27:37.582962+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
18	2022-08-03 09:32:38.47295+08	2022-08-03 09:32:38.47295+08	\N	2	0	1	\N	\N	\N	test01	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	2
19	2022-08-03 09:37:54.989758+08	2022-08-03 09:37:54.990755+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1
20	2022-08-03 09:48:29.353285+08	2022-08-03 09:48:29.353285+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1
21	2022-08-03 09:50:18.721806+08	2022-08-03 09:50:18.721806+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
22	2022-08-03 09:51:32.714126+08	2022-08-03 09:51:32.714126+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
23	2022-08-03 09:55:39.14019+08	2022-08-03 09:55:39.14019+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
24	2022-08-03 09:58:28.212922+08	2022-08-03 09:58:28.212922+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
25	2022-08-03 10:02:21.508986+08	2022-08-03 10:02:21.508986+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
26	2022-08-03 10:05:44.006694+08	2022-08-03 10:05:44.00769+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
27	2022-08-03 10:07:49.501913+08	2022-08-03 10:07:49.501913+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
28	2022-08-03 10:09:11.023903+08	2022-08-03 10:09:11.024899+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
29	2022-08-03 10:18:09.751206+08	2022-08-03 10:18:09.751206+08	\N	2	0	1	\N	\N	\N	test01	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	2
30	2022-08-03 10:19:30.016677+08	2022-08-03 10:19:30.016677+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
31	2022-08-03 10:22:05.656725+08	2022-08-03 10:22:05.656725+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
32	2022-08-03 10:24:18.639222+08	2022-08-03 10:24:18.64022+08	\N	2	0	1	\N	\N	\N	test01	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	2
33	2022-08-03 10:51:33.682269+08	2022-08-03 10:51:33.682269+08	\N	2	0	1	\N	\N	\N	test01	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	2
34	2022-08-03 11:23:51.015949+08	2022-08-03 11:23:51.015949+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
35	2022-08-03 11:24:30.534117+08	2022-08-03 11:24:30.534117+08	\N	2	0	1	\N	\N	\N	test01	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	2
36	2022-08-03 11:25:57.106824+08	2022-08-03 11:25:57.106824+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
37	2022-08-03 11:36:50.572383+08	2022-08-03 11:36:50.572383+08	\N	2	0	1	\N	\N	\N	test01	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	2
38	2022-08-03 13:51:57.664796+08	2022-08-03 13:51:57.664796+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
39	2022-08-03 13:57:21.774073+08	2022-08-03 13:57:21.774073+08	\N	2	0	1	\N	\N	\N	test01	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	2
40	2022-08-03 13:58:15.996514+08	2022-08-03 13:58:15.996514+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
41	2022-08-03 14:19:37.68785+08	2022-08-03 14:19:37.68785+08	\N	2	0	1	\N	\N	\N	test01	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	2
42	2022-08-03 14:52:58.287328+08	2022-08-03 14:52:58.287328+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
43	2022-08-03 15:17:51.924686+08	2022-08-03 15:17:51.924686+08	\N	2	0	1	\N	\N	\N	test01	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	2
44	2022-08-03 16:11:05.434431+08	2022-08-03 16:11:05.434431+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
45	2022-08-03 16:20:51.842564+08	2022-08-03 16:20:51.842564+08	\N	2	0	1	\N	\N	\N	test01	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	2
46	2022-08-03 16:29:45.944868+08	2022-08-03 16:29:45.944868+08	\N	2	0	1	\N	\N	\N	test02	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	3
47	2022-08-03 16:39:16.956105+08	2022-08-03 16:39:16.956105+08	\N	2	0	1	\N	\N	\N	test02	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	3
48	2022-08-03 16:49:11.861923+08	2022-08-03 16:49:11.861923+08	\N	2	0	1	\N	\N	\N	test02	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	3
49	2022-08-03 16:51:36.777967+08	2022-08-03 16:51:36.778961+08	\N	1	0	1	\N	\N	\N	test01	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	2
50	2022-08-03 16:53:15.564975+08	2022-08-03 16:53:15.564975+08	\N	1	0	1	\N	\N	\N	test01	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	2
51	2022-08-03 16:55:22.748387+08	2022-08-03 16:55:22.748387+08	\N	1	0	1	\N	\N	\N	test01	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	2
52	2022-08-03 17:02:53.222393+08	2022-08-03 17:02:53.222393+08	\N	1	0	1	\N	\N	\N	test01	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	2
53	2022-08-03 17:04:45.786543+08	2022-08-03 17:04:45.786543+08	\N	2	0	1	\N	\N	\N	test01	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	2
54	2022-08-03 17:23:17.364672+08	2022-08-03 17:23:17.364672+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
55	2022-08-03 17:25:29.39526+08	2022-08-03 17:25:29.39526+08	\N	2	0	1	\N	\N	\N	test01	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	2
56	2022-08-03 17:26:09.216452+08	2022-08-03 17:26:09.216452+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1
\.


--
-- Data for Name: api_system_menu; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_menu (id, "createTime", "updateTime", modifier, dept_belong_id, status, sort, "searchValue", params, remark, icon, name, type, link, path, component, cache, visible, query, perms, nesting, redirect, creator_id, parent_id) FROM stdin;
1	2022-07-13 14:20:33.826396+08	2022-07-13 14:20:33.826396+08	\N	1	0	1	\N	\N	\N	system	系统管理	M	\N	/system	Layout	0	0	\N	\N	t	noRedirect	1	\N
2	2022-07-13 14:20:33.826396+08	2022-07-13 14:20:33.826396+08	\N	1	0	1	\N	\N	\N	user	用户管理	C	\N	user	system/user/index	0	0	\N	system:user:list	f	\N	1	1
3	2022-07-13 14:20:33.826396+08	2022-07-13 14:20:33.826396+08	\N	1	0	1	\N	\N	\N	peoples	角色管理	C	\N	role	system/role/index	0	0	\N	system:role:list	f	\N	1	1
4	2022-07-13 14:20:33.826396+08	2022-07-13 14:20:33.826396+08	\N	1	0	1	\N	\N	\N	tree-table	菜单管理	C	\N	menu	system/menu/index	0	0	\N	system:menu:list	f	\N	1	1
5	2022-07-13 14:20:33.826396+08	2022-07-13 14:20:33.826396+08	\N	1	0	1	\N	\N	\N	tree	部门管理	C	\N	dept	system/dept/index	0	0	\N	system:dept:list	f	\N	1	1
6	2022-07-13 14:20:33.826396+08	2022-07-13 14:20:33.826396+08	\N	1	0	1	\N	\N	\N	post	岗位管理	C	\N	post	system/post/index	0	0	\N	system:post:list	f	\N	1	1
7	2022-07-13 14:20:33.826396+08	2022-07-13 14:20:33.826396+08	\N	1	0	1	\N	\N	\N	dict	字典管理	C	\N	dict	system/dict/index	0	0	\N	system:dict:list	f	\N	1	1
8	2022-07-13 14:20:33.826396+08	2022-07-13 14:20:33.826396+08	\N	1	0	1	\N	\N	\N	edit	参数设置	C	\N	config	system/config/index	0	0	\N	system:config:list	f	\N	1	1
9	2022-07-13 14:20:33.826396+08	2022-07-13 14:20:33.826396+08	\N	1	0	1	\N	\N	\N	message	通知公告	C	\N	notice	system/notice/index	0	0	\N	system:notice:list	f	\N	1	1
10	2022-07-13 14:20:33.826396+08	2022-07-13 14:20:33.826396+08	\N	1	0	1	\N	\N	\N	component	协议测试	M	\N	/ptms	Layout	0	0	\N	\N	t	noRedirect	1	\N
58	2022-08-03 17:28:42.433305+08	2022-08-03 17:28:42.433305+08	1	\N	0	1	\N	\N	\N	\N	用例查询	F	1	\N	\N	0	0	\N	ptms:testcase:query	\N	\N	1	12
61	2022-08-03 17:31:14.213793+08	2022-08-03 17:31:14.213793+08	1	\N	0	4	\N	\N	\N	\N	用例删除	F	1	\N	\N	0	0	\N	ptms:testcase:remove	\N	\N	1	12
64	2022-08-03 17:34:32.341144+08	2022-08-03 17:34:32.341144+08	1	\N	0	1	\N	\N	\N	\N	任务查询	F	1	\N	\N	0	0	\N	ptms:job:query	\N	\N	1	13
67	2022-08-03 17:36:31.927643+08	2022-08-03 17:36:31.927643+08	1	\N	0	4	\N	\N	\N	\N	任务删除	F	1	\N	\N	0	0	\N	ptms:job:remove	\N	\N	1	13
59	2022-08-03 17:29:26.400538+08	2022-08-03 17:29:26.400538+08	1	\N	0	2	\N	\N	\N	\N	用例新增	F	1	\N	\N	0	0	\N	ptms:testcase:add	\N	\N	1	12
62	2022-08-03 17:31:54.768302+08	2022-08-03 17:32:33.076997+08	1	\N	0	5	\N	\N	\N	\N	用例导入	F	1	\N	\N	0	0	\N	ptms:testcase:import	\N	\N	1	12
65	2022-08-03 17:35:01.934444+08	2022-08-03 17:35:01.934444+08	1	\N	0	2	\N	\N	\N	\N	任务新增	F	1	\N	\N	0	0	\N	ptms:job:add	\N	\N	1	13
11	2022-08-02 20:03:21.660225+08	2022-08-02 20:06:19.353289+08	1	1	0	1	\N	\N	\N	edit	协议管理	C	1	protocol	ptms/protocol/index	0	0		ptms:protocol:list	\N	\N	1	10
12	2022-08-02 20:07:46.945116+08	2022-08-02 20:07:46.945116+08	1	1	0	2	\N	\N	\N	tree-table	用例管理	C	1	testcase	ptms/testcase/index	0	0	\N	ptms:testcase:list	\N	\N	1	10
13	2022-08-02 20:08:57.117645+08	2022-08-02 20:08:57.117645+08	1	1	0	3	\N	\N	\N	redis-list	任务管理	C	1	job	ptms/job/index	0	0	\N	ptms:job:list	\N	\N	1	10
14	2022-08-03 09:17:24.9747+08	2022-08-03 10:23:58.478729+08	1	1	0	1	\N	\N	\N	\N	用户查询	F	1	\N	\N	0	0	\N	system:user:query	\N	\N	1	2
15	2022-08-03 09:29:24.548782+08	2022-08-03 09:29:24.548782+08	1	1	0	1	\N	\N	\N	\N	用户新增	F	1	\N	\N	0	0	\N	system:user:add	\N	\N	1	2
16	2022-08-03 09:30:11.49202+08	2022-08-03 09:30:46.973129+08	1	1	0	3	\N	\N	\N	\N	用户修改	F	1	\N	\N	0	0	\N	system:user:edit	\N	\N	1	2
17	2022-08-03 09:31:16.08244+08	2022-08-03 09:31:16.08244+08	1	1	0	2	\N	\N	\N	\N	用户删除	F	1	\N	\N	0	0	\N	system:user:remove	\N	\N	1	2
18	2022-08-03 15:19:36.2738+08	2022-08-03 15:19:36.2738+08	1	1	0	1	\N	\N	\N	\N	用户导出	F	1	\N	\N	0	0	\N	system:user:export	\N	\N	1	2
19	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	用户导入	F	1	\N	\N	0	0	\N	system:user:import	\N	\N	1	2
20	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	重置密码	F	1	\N	\N	0	0	\N	system:user:resetPwd	\N	\N	1	2
21	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	角色查询	F	1	\N	\N	0	0	\N	system:role:query	\N	\N	1	3
22	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	角色新增	F	1	\N	\N	0	0	\N	system:role:add	\N	\N	1	3
23	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	角色修改	F	1	\N	\N	0	0	\N	system:role:edit	\N	\N	1	3
24	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	角色删除	F	1	\N	\N	0	0	\N	system:role:remove	\N	\N	1	3
25	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	角色导出	F	1	\N	\N	0	0	\N	system:role:export	\N	\N	1	3
26	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	菜单查询	F	1	\N	\N	0	0	\N	system:menu:query	\N	\N	1	4
27	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	菜单新增	F	1	\N	\N	0	0	\N	system:menu:add	\N	\N	1	4
28	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	菜单修改	F	1	\N	\N	0	0	\N	system:menu:edit	\N	\N	1	4
29	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	菜单删除	F	1	\N	\N	0	0	\N	system:menu:remove	\N	\N	1	4
30	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	部门查询	F	1	\N	\N	0	0	\N	system:dept:query	\N	\N	1	5
31	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	部门新增	F	1	\N	\N	0	0	\N	system:dept:add	\N	\N	1	5
32	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	部门修改	F	1	\N	\N	0	0	\N	system:dept:edit	\N	\N	1	5
33	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	部门删除	F	1	\N	\N	0	0	\N	system:dept:remove	\N	\N	1	5
34	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	岗位查询	F	1	\N	\N	0	0	\N	system:post:query	\N	\N	1	6
35	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	岗位新增	F	1	\N	\N	0	0	\N	system:post:add	\N	\N	1	6
36	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	岗位修改	F	1	\N	\N	0	0	\N	system:post:edit	\N	\N	1	6
37	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	岗位删除	F	1	\N	\N	0	0	\N	system:post:remove	\N	\N	1	6
38	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	岗位导出	F	1	\N	\N	0	0	\N	system:post:export	\N	\N	1	6
39	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	字典查询	F	1	\N	\N	0	0	\N	system:dict:query	\N	\N	1	7
40	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	字典新增	F	1	\N	\N	0	0	\N	system:dict:add	\N	\N	1	7
41	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	字典修改	F	1	\N	\N	0	0	\N	system:dict:edit	\N	\N	1	7
42	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	字典删除	F	1	\N	\N	0	0	\N	system:dict:remove	\N	\N	1	7
43	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	字典导出	F	1	\N	\N	0	0	\N	system:dict:export	\N	\N	1	7
44	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	参数查询	F	1	\N	\N	0	0	\N	system:config:query	\N	\N	1	8
45	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	参数新增	F	1	\N	\N	0	0	\N	system:config:add	\N	\N	1	8
46	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	参数修改	F	1	\N	\N	0	0	\N	system:config:edit	\N	\N	1	8
47	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	参数删除	F	1	\N	\N	0	0	\N	system:config:remove	\N	\N	1	8
48	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	参数导出	F	1	\N	\N	0	0	\N	system:config:export	\N	\N	1	8
49	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	公告查询	F	1	\N	\N	0	0	\N	system:notice:query	\N	\N	1	9
50	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	公告新增	F	1	\N	\N	0	0	\N	system:notice:add	\N	\N	1	9
51	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	公告新增	F	1	\N	\N	0	0	\N	system:notice:add	\N	\N	1	9
52	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	公告修改	F	1	\N	\N	0	0	\N	system:notice:edit	\N	\N	1	9
53	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	\N	公告删除	F	1	\N	\N	0	0	\N	system:notice:remove	\N	\N	1	9
54	2022-08-03 16:13:59.319+08	2022-08-03 16:13:59.319+08	1	1	0	1	\N	\N	\N	\N	协议查询	F	1	\N	\N	0	0	\N	ptms:protocol:query	\N	\N	1	11
55	2022-08-03 16:14:52.624392+08	2022-08-03 16:14:52.624392+08	1	1	0	2	\N	\N	\N	\N	协议新增	F	1	\N	\N	0	0	\N	ptms:protocol:add	\N	\N	1	11
56	2022-08-03 16:15:27.133495+08	2022-08-03 16:15:27.133495+08	1	1	0	3	\N	\N	\N	\N	协议修改	F	1	\N	\N	0	0	\N	ptms:protocol:edit	\N	\N	1	11
57	2022-08-03 16:16:10.056048+08	2022-08-03 16:16:10.057046+08	1	1	0	4	\N	\N	\N	\N	协议删除	F	1	\N	\N	0	0	\N	ptms:protocol:remove	\N	\N	1	11
60	2022-08-03 17:30:18.10733+08	2022-08-03 17:30:18.10733+08	1	\N	0	3	\N	\N	\N	\N	用例修改	F	1	\N	\N	0	0	\N	ptms:testcase:edit	\N	\N	1	12
63	2022-08-03 17:33:05.206817+08	2022-08-03 17:33:05.206817+08	1	\N	0	6	\N	\N	\N	\N	用例导出	F	1	\N	\N	0	0	\N	ptms:testcase:export	\N	\N	1	12
66	2022-08-03 17:35:49.240363+08	2022-08-03 17:35:49.240363+08	1	\N	0	3	\N	\N	\N	\N	任务修改	F	1	\N	\N	0	0	\N	ptms:job:edit	\N	\N	1	13
\.


--
-- Data for Name: api_system_notice; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_notice (id, "createTime", "updateTime", modifier, dept_belong_id, status, sort, "searchValue", params, remark, "noticeTitle", "noticeType", "noticeContent", creator_id) FROM stdin;
\.


--
-- Data for Name: api_system_operation_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_operation_log (id, "createTime", "updateTime", modifier, dept_belong_id, status, sort, "searchValue", params, remark, request_modular, request_path, request_body, request_method, request_msg, request_ip, request_browser, response_code, request_os, json_result, creator_id) FROM stdin;
1	2022-08-02 18:56:35.281979+08	2022-08-02 18:56:35.281979+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	4000	Windows 10	{'code': 4000, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
2	2022-08-02 19:02:50.893115+08	2022-08-02 19:13:57.670679+08	\N	\N	False	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	4000	Windows 10	{'code': 4000, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
3	2022-08-02 19:14:11.402344+08	2022-08-02 19:24:26.880193+08	\N	\N	False	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	4000	Windows 10	{'code': 4000, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
4	2022-08-02 19:24:34.295985+08	2022-08-02 19:24:34.865457+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ejje', 'id': 3}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
5	2022-08-02 19:28:24.79448+08	2022-08-02 19:28:24.863297+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 10, 'name': '协议管理', 'icon': 'edit', 'type': 'C', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'ptms/protocol/index', 'perms': 'ptms:protocol:list', 'path': 'protocol'}	POST	\N	127.0.0.1	Chrome 103.0.0	4000	Windows 10	{'code': 4000, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(1)" 已经存在\\n'}	1
6	2022-08-02 19:28:28.034625+08	2022-08-02 19:28:28.043708+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 10, 'name': '协议管理', 'icon': 'edit', 'type': 'C', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'ptms/protocol/index', 'perms': 'ptms:protocol:list', 'path': 'protocol'}	POST	\N	127.0.0.1	Chrome 103.0.0	4000	Windows 10	{'code': 4000, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
7	2022-08-02 19:28:29.911969+08	2022-08-02 19:28:29.924934+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 10, 'name': '协议管理', 'icon': 'edit', 'type': 'C', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'ptms/protocol/index', 'perms': 'ptms:protocol:list', 'path': 'protocol'}	POST	\N	127.0.0.1	Chrome 103.0.0	4000	Windows 10	{'code': 4000, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
8	2022-08-02 19:28:31.193512+08	2022-08-02 19:28:31.204481+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 10, 'name': '协议管理', 'icon': 'edit', 'type': 'C', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'ptms/protocol/index', 'perms': 'ptms:protocol:list', 'path': 'protocol'}	POST	\N	127.0.0.1	Chrome 103.0.0	4000	Windows 10	{'code': 4000, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
9	2022-08-02 19:28:32.334947+08	2022-08-02 19:28:32.345514+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 10, 'name': '协议管理', 'icon': 'edit', 'type': 'C', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'ptms/protocol/index', 'perms': 'ptms:protocol:list', 'path': 'protocol'}	POST	\N	127.0.0.1	Chrome 103.0.0	4000	Windows 10	{'code': 4000, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
10	2022-08-02 19:28:34.069126+08	2022-08-02 19:28:34.080064+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 10, 'name': '协议管理', 'icon': 'edit', 'type': 'C', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'ptms/protocol/index', 'perms': 'ptms:protocol:list', 'path': 'protocol'}	POST	\N	127.0.0.1	Chrome 103.0.0	4000	Windows 10	{'code': 4000, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
11	2022-08-02 19:28:44.872945+08	2022-08-02 19:28:45.330308+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'obfn', 'id': 4}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
12	2022-08-02 19:29:57.133901+08	2022-08-02 19:29:57.183686+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 10, 'name': '协议管理', 'icon': 'edit', 'type': 'C', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'path': 'protocol', 'component': 'ptms/protocol/index', 'perms': 'ptms:protocol:list'}	POST	\N	127.0.0.1	Chrome 103.0.0	4000	Windows 10	{'code': 4000, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(2)" 已经存在\\n'}	1
13	2022-08-02 19:29:58.50621+08	2022-08-02 19:29:58.516526+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 10, 'name': '协议管理', 'icon': 'edit', 'type': 'C', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'path': 'protocol', 'component': 'ptms/protocol/index', 'perms': 'ptms:protocol:list'}	POST	\N	127.0.0.1	Chrome 103.0.0	4000	Windows 10	{'code': 4000, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
14	2022-08-02 19:30:00.117061+08	2022-08-02 19:30:00.126037+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 10, 'name': '协议管理', 'icon': 'edit', 'type': 'C', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'path': 'protocol', 'component': 'ptms/protocol/index', 'perms': 'ptms:protocol:list'}	POST	\N	127.0.0.1	Chrome 103.0.0	4000	Windows 10	{'code': 4000, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
15	2022-08-02 19:30:01.901229+08	2022-08-02 19:30:01.911202+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 10, 'name': '协议管理', 'icon': 'edit', 'type': 'C', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'path': 'protocol', 'component': 'ptms/protocol/index', 'perms': 'ptms:protocol:list'}	POST	\N	127.0.0.1	Chrome 103.0.0	4000	Windows 10	{'code': 4000, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
16	2022-08-02 19:32:41.055502+08	2022-08-02 19:32:41.542914+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'vkef', 'id': 5}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
17	2022-08-02 19:34:03.59239+08	2022-08-02 19:34:03.619017+08	\N	\N	True	1	\N	\N	\N	字典类型表	/system/dict/type/	{'name': '用户性别', 'type': 'sys_user_sex', 'status': '0', 'remark': '用户性别列表'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
18	2022-08-02 19:34:23.640992+08	2022-08-02 19:34:23.669095+08	\N	\N	True	1	\N	\N	\N	字典类型表	/system/dict/type/	{'name': '菜单状态', 'type': 'sys_show_hide', 'status': '0', 'remark': '菜单状态列表\\n'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
19	2022-08-02 19:34:50.126025+08	2022-08-02 19:34:50.155945+08	\N	\N	True	1	\N	\N	\N	字典类型表	/system/dict/type/	{'name': '系统开关', 'type': 'sys_normal_disable', 'status': '0', 'remark': '系统开关列表\\n'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
20	2022-08-02 19:35:10.883027+08	2022-08-02 19:35:10.909958+08	\N	\N	True	1	\N	\N	\N	字典类型表	/system/dict/type/	{'name': '任务状态', 'type': 'sys_job_status', 'status': '0', 'remark': '任务状态列表'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
21	2022-08-02 19:35:26.006787+08	2022-08-02 19:35:26.041694+08	\N	\N	True	1	\N	\N	\N	字典类型表	/system/dict/type/	{'name': '任务分组', 'type': 'sys_job_group', 'status': '0', 'remark': '任务分组列表\\n'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
108	2022-08-02 21:01:47.3736+08	2022-08-02 21:01:47.3736+08	\N	\N	0	1	\N	\N	\N	用例信息表	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
22	2022-08-02 19:35:40.90819+08	2022-08-02 19:35:40.936629+08	\N	\N	True	1	\N	\N	\N	字典类型表	/system/dict/type/	{'name': '系统是否', 'type': 'sys_yes_no', 'status': '0', 'remark': '\\t\\n系统是否列表\\n'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
75	2022-08-02 20:03:53.259932+08	2022-08-02 20:03:53.71815+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'jtym', 'id': 10}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
23	2022-08-02 19:36:00.163477+08	2022-08-02 19:36:00.191405+08	\N	\N	True	1	\N	\N	\N	字典类型表	/system/dict/type/	{'name': '通知类型', 'type': 'sys_notice_type', 'status': '0', 'remark': '通知类型列表'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
24	2022-08-02 19:36:24.393119+08	2022-08-02 19:36:24.42032+08	\N	\N	True	1	\N	\N	\N	字典类型表	/system/dict/type/	{'name': '通知状态', 'type': 'sys_notice_status', 'status': '0', 'remark': '通知状态列表'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
25	2022-08-02 19:36:41.428097+08	2022-08-02 19:36:41.457625+08	\N	\N	True	1	\N	\N	\N	字典类型表	/system/dict/type/	{'name': '操作类型', 'type': 'sys_oper_type', 'status': '0', 'remark': '操作类型列表\\n'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
26	2022-08-02 19:37:04.160059+08	2022-08-02 19:37:04.188556+08	\N	\N	True	1	\N	\N	\N	字典类型表	/system/dict/type/	{'name': '系统状态', 'type': 'sys_common_status', 'status': '0', 'remark': '登录状态列表'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
27	2022-08-02 19:38:11.285571+08	2022-08-02 19:38:11.319302+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '男', 'value': '0', 'tagType': 'default', 'sort': 1, 'status': '0', 'remark': '性别男', 'type': 'sys_user_sex'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
28	2022-08-02 19:38:54.548978+08	2022-08-02 19:38:54.577914+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '女', 'value': '1', 'tagType': 'default', 'sort': 2, 'status': '0', 'remark': '性别女', 'type': 'sys_user_sex'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
29	2022-08-02 19:39:16.552054+08	2022-08-02 19:39:16.585963+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '未知', 'value': '3', 'tagType': 'default', 'sort': 3, 'status': '0', 'remark': '性别未知', 'type': 'sys_user_sex'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
30	2022-08-02 19:40:26.66706+08	2022-08-02 19:40:26.699513+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '显示', 'value': '0', 'tagType': 'success', 'sort': 1, 'status': '0', 'remark': '显示菜单', 'type': 'sys_show_hide'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
31	2022-08-02 19:40:37.979133+08	2022-08-02 19:40:38.037484+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/4/	{'id': 4, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-02 19:40:26', 'updateTime': '2022-08-02 19:40:26', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': '显示菜单', 'type': 'sys_show_hide', 'tagClass': None, 'default': True, 'label': '显示', 'value': '0', 'isDefault': None, 'tagType': 'primary', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
32	2022-08-02 19:41:09.525912+08	2022-08-02 19:41:09.557046+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '隐藏', 'value': '1', 'tagType': 'danger', 'sort': 2, 'status': '0', 'remark': '隐藏菜单', 'type': 'sys_show_hide'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
33	2022-08-02 19:41:52.024809+08	2022-08-02 19:41:52.058156+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '正常', 'value': '0', 'tagType': 'primary', 'sort': 1, 'status': '0', 'remark': '正常状态', 'type': 'sys_normal_disable'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
34	2022-08-02 19:42:13.81533+08	2022-08-02 19:42:13.855137+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '停用', 'value': '1', 'tagType': 'danger', 'sort': 2, 'status': '0', 'remark': '停用状态', 'type': 'sys_normal_disable'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
35	2022-08-02 19:43:12.987146+08	2022-08-02 19:43:13.005332+08	\N	\N	False	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '正常', 'value': '0', 'tagType': 'primary', 'sort': 1, 'status': '0', 'remark': '正常状态', 'type': 'sys_job_status'}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	\N
36	2022-08-02 19:43:22.568651+08	2022-08-02 19:43:23.028891+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'njes', 'id': 8}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
37	2022-08-02 19:44:31.057647+08	2022-08-02 19:44:31.088565+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '正常', 'value': '0', 'tagType': 'primary', 'sort': 1, 'status': '0', 'remark': '正常状态', 'type': 'sys_job_status'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
38	2022-08-02 19:47:42.389127+08	2022-08-02 19:47:42.419253+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '失败', 'value': '1', 'tagType': 'danger', 'sort': 2, 'status': '0', 'remark': '失败状态', 'type': 'sys_job_status'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
39	2022-08-02 19:48:24.853133+08	2022-08-02 19:48:24.883944+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '完成', 'value': '2', 'tagType': 'success', 'sort': 3, 'status': '0', 'remark': '完成状态', 'type': 'sys_job_status'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
40	2022-08-02 19:50:15.461028+08	2022-08-02 19:50:15.493468+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '协议解析', 'value': '0', 'tagType': 'info', 'sort': 1, 'status': '0', 'remark': '协议解析', 'type': 'sys_job_group'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
41	2022-08-02 19:50:49.535326+08	2022-08-02 19:50:49.568238+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '规则筛选', 'value': '1', 'tagType': 'info', 'sort': 2, 'status': '0', 'remark': '规则筛选', 'type': 'sys_job_group'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
42	2022-08-02 19:51:48.695816+08	2022-08-02 19:51:48.72605+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '是', 'value': 'Y', 'tagType': 'primary', 'sort': 1, 'status': '0', 'remark': '系统默认是', 'type': 'sys_yes_no'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
43	2022-08-02 19:52:11.054712+08	2022-08-02 19:52:11.087634+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '否', 'value': 'N', 'tagType': 'default', 'sort': 2, 'status': '0', 'remark': '系统默认否\\n', 'type': 'sys_yes_no'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
44	2022-08-02 19:52:17.543607+08	2022-08-02 19:52:17.599526+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/14/	{'id': 14, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-02 19:52:11', 'updateTime': '2022-08-02 19:52:11', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 2, 'searchValue': None, 'params': None, 'remark': '系统默认否', 'type': 'sys_yes_no', 'tagClass': None, 'default': True, 'label': '否', 'value': 'N', 'isDefault': None, 'tagType': 'danger', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
45	2022-08-02 19:53:08.179765+08	2022-08-02 19:53:08.211734+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '通知', 'value': '1', 'tagType': 'warning', 'sort': 1, 'status': '0', 'remark': '系统通知', 'type': 'sys_notice_type'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
46	2022-08-02 19:53:33.472533+08	2022-08-02 19:53:33.484499+08	\N	\N	False	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '公告', 'value': '2', 'tagType': 'danger', 'sort': 2, 'status': '0', 'remark': '系统公告', 'type': 'sys_notice_type'}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	\N
47	2022-08-02 19:53:39.935956+08	2022-08-02 19:53:40.37259+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'kgza', 'id': 9}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
48	2022-08-02 19:54:12.673064+08	2022-08-02 19:54:12.703989+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '公告', 'value': '2', 'tagType': 'danger', 'sort': 3, 'status': '0', 'remark': '系统公告', 'type': 'sys_notice_type'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
49	2022-08-02 19:54:23.509887+08	2022-08-02 19:54:23.566745+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/15/	{'id': 15, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-02 19:53:08', 'updateTime': '2022-08-02 19:53:08', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': '系统通知', 'type': 'sys_notice_type', 'tagClass': None, 'default': True, 'label': '通知', 'value': '1', 'isDefault': None, 'tagType': 'info', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
50	2022-08-02 19:54:44.118983+08	2022-08-02 19:54:44.17583+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/15/	{'id': 15, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-02 19:53:08', 'updateTime': '2022-08-02 19:54:23', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': '系统通知', 'type': 'sys_notice_type', 'tagClass': None, 'default': True, 'label': '通知', 'value': '1', 'isDefault': None, 'tagType': 'warning', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
51	2022-08-02 19:54:48.718886+08	2022-08-02 19:54:48.778029+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/16/	{'id': 16, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-02 19:54:12', 'updateTime': '2022-08-02 19:54:12', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '系统公告', 'type': 'sys_notice_type', 'tagClass': None, 'default': True, 'label': '公告', 'value': '2', 'isDefault': None, 'tagType': 'success', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
52	2022-08-02 19:55:19.109059+08	2022-08-02 19:55:19.140107+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '正常', 'value': '0', 'tagType': 'default', 'sort': 1, 'status': '0', 'remark': '正常状态', 'type': 'sys_notice_status'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
53	2022-08-02 19:55:26.877789+08	2022-08-02 19:55:26.934036+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/17/	{'id': 17, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-02 19:55:19', 'updateTime': '2022-08-02 19:55:19', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': '正常状态', 'type': 'sys_notice_status', 'tagClass': None, 'default': True, 'label': '正常', 'value': '0', 'isDefault': None, 'tagType': 'primary', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
54	2022-08-02 19:55:51.689385+08	2022-08-02 19:55:51.719869+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '关闭', 'value': '1', 'tagType': 'danger', 'sort': 2, 'status': '0', 'remark': '关闭状态', 'type': 'sys_notice_status'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
55	2022-08-02 19:56:34.159324+08	2022-08-02 19:56:34.189447+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '新增', 'value': '1', 'tagType': 'info', 'sort': 1, 'status': '0', 'remark': '新增操作', 'type': 'sys_oper_type'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
56	2022-08-02 19:57:00.152718+08	2022-08-02 19:57:00.184741+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '修改', 'value': '2', 'tagType': 'info', 'sort': 2, 'status': '0', 'remark': '修改操作', 'type': 'sys_oper_type'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
57	2022-08-02 19:57:20.649466+08	2022-08-02 19:57:20.679583+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '删除', 'value': '3', 'tagType': 'danger', 'sort': 3, 'status': '0', 'remark': '删除操作', 'type': 'sys_oper_type'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
58	2022-08-02 19:57:50.07416+08	2022-08-02 19:57:50.116045+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '授权', 'value': '4', 'tagType': 'primary', 'sort': 4, 'status': '0', 'remark': '授权操作', 'type': 'sys_oper_type'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
59	2022-08-02 19:58:11.160462+08	2022-08-02 19:58:11.191332+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '导出', 'value': '5', 'tagType': 'warning', 'sort': 5, 'status': '0', 'remark': '导出操作', 'type': 'sys_oper_type'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
60	2022-08-02 19:58:36.065641+08	2022-08-02 19:58:36.098244+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '导入', 'value': '6', 'tagType': 'warning', 'sort': 6, 'status': '0', 'remark': '导入操作', 'type': 'sys_oper_type'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
61	2022-08-02 19:58:55.142756+08	2022-08-02 19:58:55.17083+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '强退', 'value': '7', 'tagType': 'danger', 'sort': 7, 'status': '0', 'remark': '强退操作', 'type': 'sys_oper_type'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
76	2022-08-02 20:05:25.21817+08	2022-08-02 20:05:25.267079+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/11/	{'id': 11, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-02 20:03:21', 'updateTime': '2022-08-02 20:03:21', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'edit', 'name': '协议管理', 'type': 'C', 'link': '1', 'path': 'protocol', 'component': '协议管理', 'component_name': None, 'cache': '0', 'visible': '0', 'query': 'ptms/protocol/index', 'perms': 'ptms:protocol:list', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 10}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
62	2022-08-02 19:59:22.987853+08	2022-08-02 19:59:23.018572+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '生成代码', 'value': '8', 'tagType': 'warning', 'sort': 8, 'status': '0', 'remark': '生成代码操作', 'type': 'sys_oper_type'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
77	2022-08-02 20:06:19.315444+08	2022-08-02 20:06:19.364399+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/11/	{'id': 11, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-02 20:03:21', 'updateTime': '2022-08-02 20:05:25', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'edit', 'name': '协议管理', 'type': 'C', 'link': '1', 'path': 'protocol', 'component': 'ptms/protocol/index', 'component_name': None, 'cache': '0', 'visible': '0', 'query': '', 'perms': 'ptms:protocol:list', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 10}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
63	2022-08-02 19:59:42.115955+08	2022-08-02 19:59:42.14576+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '清空数据', 'value': '9', 'tagType': 'danger', 'sort': 9, 'status': '0', 'remark': '清空数据操作', 'type': 'sys_oper_type'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
64	2022-08-02 20:00:19.918626+08	2022-08-02 20:00:19.950483+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '成功', 'value': '0', 'tagType': 'primary', 'sort': 1, 'status': '0', 'remark': '正常状态', 'type': 'sys_common_status'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
65	2022-08-02 20:01:35.561699+08	2022-08-02 20:01:35.598692+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '失败', 'value': '1', 'tagType': 'danger', 'sort': 2, 'status': '0', 'remark': '失败状态', 'type': 'sys_common_status'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
66	2022-08-02 20:03:11.595816+08	2022-08-02 20:03:11.652666+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 10, 'name': '协议管理', 'icon': 'edit', 'type': 'C', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': '协议管理', 'path': 'protocol', 'query': 'ptms/protocol/index', 'perms': 'ptms:protocol:list'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(3)" 已经存在\\n'}	1
67	2022-08-02 20:03:13.352172+08	2022-08-02 20:03:13.408022+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 10, 'name': '协议管理', 'icon': 'edit', 'type': 'C', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': '协议管理', 'path': 'protocol', 'query': 'ptms/protocol/index', 'perms': 'ptms:protocol:list'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(4)" 已经存在\\n'}	1
68	2022-08-02 20:03:14.971975+08	2022-08-02 20:03:15.026307+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 10, 'name': '协议管理', 'icon': 'edit', 'type': 'C', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': '协议管理', 'path': 'protocol', 'query': 'ptms/protocol/index', 'perms': 'ptms:protocol:list'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(5)" 已经存在\\n'}	1
69	2022-08-02 20:03:16.300242+08	2022-08-02 20:03:16.355755+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 10, 'name': '协议管理', 'icon': 'edit', 'type': 'C', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': '协议管理', 'path': 'protocol', 'query': 'ptms/protocol/index', 'perms': 'ptms:protocol:list'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(6)" 已经存在\\n'}	1
70	2022-08-02 20:03:17.373684+08	2022-08-02 20:03:17.427293+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 10, 'name': '协议管理', 'icon': 'edit', 'type': 'C', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': '协议管理', 'path': 'protocol', 'query': 'ptms/protocol/index', 'perms': 'ptms:protocol:list'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(7)" 已经存在\\n'}	1
71	2022-08-02 20:03:18.448869+08	2022-08-02 20:03:18.508706+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 10, 'name': '协议管理', 'icon': 'edit', 'type': 'C', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': '协议管理', 'path': 'protocol', 'query': 'ptms/protocol/index', 'perms': 'ptms:protocol:list'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(8)" 已经存在\\n'}	1
72	2022-08-02 20:03:19.475502+08	2022-08-02 20:03:19.532309+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 10, 'name': '协议管理', 'icon': 'edit', 'type': 'C', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': '协议管理', 'path': 'protocol', 'query': 'ptms/protocol/index', 'perms': 'ptms:protocol:list'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(9)" 已经存在\\n'}	1
73	2022-08-02 20:03:20.556502+08	2022-08-02 20:03:20.630305+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 10, 'name': '协议管理', 'icon': 'edit', 'type': 'C', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': '协议管理', 'path': 'protocol', 'query': 'ptms/protocol/index', 'perms': 'ptms:protocol:list'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(10)" 已经存在\\n'}	1
74	2022-08-02 20:03:21.630097+08	2022-08-02 20:03:21.671621+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 10, 'name': '协议管理', 'icon': 'edit', 'type': 'C', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': '协议管理', 'path': 'protocol', 'query': 'ptms/protocol/index', 'perms': 'ptms:protocol:list'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
78	2022-08-02 20:07:46.917191+08	2022-08-02 20:07:46.958082+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 10, 'name': '用例管理', 'icon': 'tree-table', 'type': 'C', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'path': 'testcase', 'component': 'ptms/testcase/index', 'perms': 'ptms:testcase:list'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
152	2022-08-03 10:19:29.339225+08	2022-08-03 10:19:30.025653+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'cdgf', 'id': 42}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
190	2022-08-03 14:25:47.222165+08	2022-08-03 14:25:47.288697+08	\N	\N	True	1	\N	\N	\N	用例信息表	/ptms/testcase/1/	{}	DELETE	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
228	2022-08-03 16:13:22.891531+08	2022-08-03 16:13:22.948377+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(33)" 已经存在\\n'}	1
250	2022-08-03 16:14:52.596072+08	2022-08-03 16:14:52.636487+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议新增', 'type': 'F', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:add'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
288	2022-08-03 17:29:26.37486+08	2022-08-03 17:29:26.412102+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 12, 'name': '用例新增', 'type': 'F', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:testcase:add'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
79	2022-08-02 20:08:57.087935+08	2022-08-02 20:14:47.696496+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
153	2022-08-03 10:22:05.192242+08	2022-08-03 10:22:05.665694+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'prup', 'id': 43}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
251	2022-08-03 16:15:27.104575+08	2022-08-03 16:15:27.14556+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议修改', 'type': 'F', 'sort': 3, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:edit'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
191	2022-08-03 14:29:34.447222+08	2022-08-03 14:29:34.499085+08	\N	\N	True	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'field_id': 2, 'pcap': 'a', 'expect': 'a', 'status': '0', 'remark': 'a', 'number': 'a', 'target': 'a'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
229	2022-08-03 16:13:23.884097+08	2022-08-03 16:13:23.952724+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(34)" 已经存在\\n'}	1
289	2022-08-03 17:29:48.488295+08	2022-08-03 17:29:48.510252+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'a', 'type': 'a', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '协议名称必须唯一'}	1
80	2022-08-02 20:14:55.187781+08	2022-08-02 20:26:49.321543+08	\N	\N	False	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
154	2022-08-03 10:23:58.441827+08	2022-08-03 10:23:58.491693+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/14/	{'id': 14, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:17:24', 'updateTime': '2022-08-03 09:17:24', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'icon': '#', 'name': '用户查询', 'type': 'F', 'link': '1', 'path': None, 'component': None, 'component_name': None, 'cache': '0', 'visible': '0', 'query': None, 'perms': 'system:user:query', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 2}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
252	2022-08-03 16:16:10.031248+08	2022-08-03 16:16:10.068611+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议删除', 'type': 'F', 'sort': 4, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:remove'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
192	2022-08-03 14:29:41.227785+08	2022-08-03 14:29:41.29582+08	\N	\N	True	1	\N	\N	\N	用例信息表	/ptms/testcase/2/	{'id': 2, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 14:29:34', 'updateTime': '2022-08-03 14:29:34', 'field_id': 2, 'field': {'id': 2, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:39:17', 'updateTime': '2022-08-03 09:39:17', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 0, 'searchValue': None, 'params': None, 'remark': None, 'name': '1', 'type': '1', 'tags': '1', 'tshark': '1', 'length': 1, 'desc': None, 'istl': 'N', 'issx': 'Y', 'creator': 1, 'protocol': 2}, 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': 'a', 'number': 'a', 'pcap': 'a', 'target': 'a', 'expect': 'a', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
230	2022-08-03 16:13:24.953758+08	2022-08-03 16:13:25.012957+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(35)" 已经存在\\n'}	1
290	2022-08-03 17:29:51.07076+08	2022-08-03 17:29:51.0937+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'a', 'type': 'a', 'status': '1'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '协议名称必须唯一'}	1
81	2022-08-02 20:26:57.196348+08	2022-08-02 20:26:57.67769+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'gnjc', 'id': 13}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
155	2022-08-03 10:24:17.903008+08	2022-08-03 10:24:18.648754+08	\N	2	True	1	\N	\N	\N		/system/login	{'username': 'test01', 'password': '***********', 'captcha': 'dnxr', 'id': 44}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	2
253	2022-08-03 16:17:27.881474+08	2022-08-03 16:17:27.915212+08	\N	\N	True	1	\N	\N	\N	系统配置表	/system/config/	{'name': '主框架页-默认皮肤样式名称', 'key': 'sys.index.skinName', 'value': 'skin-blue', 'type': 'Y', 'remark': '蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
193	2022-08-03 14:31:08.003562+08	2022-08-03 14:31:08.063403+08	\N	\N	True	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'field_id': 2, 'pcap': 'b', 'expect': 'b', 'status': '0', 'remark': 'b', 'number': 'b', 'target': 'b'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
231	2022-08-03 16:13:27.026718+08	2022-08-03 16:13:27.084385+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(36)" 已经存在\\n'}	1
291	2022-08-03 17:30:18.080367+08	2022-08-03 17:30:18.120294+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 12, 'name': '用例修改', 'type': 'F', 'sort': 3, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:testcase:edit'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
82	2022-08-02 20:27:17.212423+08	2022-08-02 20:27:17.234411+08	\N	\N	False	1	\N	\N	\N	定时任务表	/ptms/job/	{'name': 'a', 'invokeTarget': 'a', 'cronExpression': 'a', 'misfirePolicy': 1, 'concurrent': 1, 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'group': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
156	2022-08-03 10:35:09.498678+08	2022-08-03 10:35:09.54094+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/10/	{'id': 10, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-07-13 14:20:33', 'updateTime': '2022-07-13 14:20:33', 'modifier': None, 'dept_belong_id': '1', 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'component', 'name': '协议测试', 'type': 'M', 'link': None, 'path': '/ptms', 'component': 'Layout', 'component_name': None, 'cache': '0', 'visible': '0', 'query': None, 'perms': None, 'nesting': True, 'redirect': 'noRedirect', 'creator': 1, 'parent': 0}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'parent': [ErrorDetail(string='无效主键 “0” － 对象不存在。', code='does_not_exist')]}}	1
254	2022-08-03 16:17:55.426033+08	2022-08-03 16:17:55.466802+08	\N	\N	True	1	\N	\N	\N	系统配置表	/system/config/	{'name': '用户管理-账号初始密码', 'key': 'sys.user.initPassword', 'value': '123456', 'type': 'Y', 'remark': '初始化密码 123456'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
194	2022-08-03 14:48:29.640304+08	2022-08-03 14:48:29.692325+08	\N	\N	True	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'number': 'c', 'field_id': 2, 'pcap': 'c', 'expect': 'c', 'status': '0', 'remark': 'c', 'target': 'c'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
232	2022-08-03 16:13:28.903053+08	2022-08-03 16:13:28.960899+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(37)" 已经存在\\n'}	1
292	2022-08-03 17:31:14.183808+08	2022-08-03 17:31:14.224598+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 12, 'name': '用例删除', 'type': 'F', 'sort': 4, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:testcase:remove'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
83	2022-08-02 20:27:21.156095+08	2022-08-02 20:27:21.185159+08	\N	\N	True	1	\N	\N	\N	定时任务表	/ptms/job/	{'name': 'a', 'group': '0', 'invokeTarget': 'a', 'cronExpression': 'a', 'misfirePolicy': 1, 'concurrent': 1, 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
157	2022-08-03 10:37:49.552266+08	2022-08-03 10:37:49.696541+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 09:34:21', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': 3, 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [1, 10, 11, 15, 17, 16, 12, 13, 2, 14]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
255	2022-08-03 16:18:20.356904+08	2022-08-03 16:18:20.388215+08	\N	\N	True	1	\N	\N	\N	系统配置表	/system/config/	{'name': '主框架页-侧边栏主题', 'key': 'sys.index.sideTheme', 'value': 'theme-dark', 'type': 'Y', 'remark': '深色主题theme-dark，浅色主题theme-light'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
195	2022-08-03 14:52:57.852991+08	2022-08-03 14:52:58.294832+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'bhqa', 'id': 55}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
233	2022-08-03 16:13:30.013572+08	2022-08-03 16:13:30.075406+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(38)" 已经存在\\n'}	1
293	2022-08-03 17:31:54.741855+08	2022-08-03 17:31:54.779306+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 12, 'name': '用例导出', 'type': 'F', 'sort': 5, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:testcase:export'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
84	2022-08-02 20:33:26.055692+08	2022-08-02 20:33:26.110754+08	\N	\N	True	1	\N	\N	\N	定时任务表	/ptms/job/1/	{'id': 1, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-02 20:27:21', 'updateTime': '2022-08-02 20:27:21', 'modifier': '1', 'dept_belong_id': None, 'status': '2', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'name': 'a', 'group': '0', 'concurrent': '1', 'cronExpression': 'a', 'invokeTarget': 'a', 'misfirePolicy': '1', 'nextValidTime': '2022-08-02 20:27:21', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
158	2022-08-03 10:38:02.926722+08	2022-08-03 10:38:02.954648+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'http', 'type': 'http', 'status': '0', 'remark': 'accByCli'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
256	2022-08-03 16:18:45.188746+08	2022-08-03 16:18:45.219137+08	\N	\N	True	1	\N	\N	\N	系统配置表	/system/config/	{'name': '账号自助-验证码开关', 'key': 'sys.account.captchaEnabled', 'value': 'true', 'type': 'Y', 'remark': '是否开启验证码功能（true开启，false关闭）'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
196	2022-08-03 14:57:06.630233+08	2022-08-03 14:57:06.726972+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/8/	{'id': 8, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 11:36:13', 'updateTime': '2022-08-03 11:36:13', 'modifier': '1', 'dept_belong_id': None, 'status': '1', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'name': 'dnp3', 'type': 'dnp31', 'desc': None, 'creator': 1}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
234	2022-08-03 16:13:31.841911+08	2022-08-03 16:13:31.894618+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(39)" 已经存在\\n'}	1
294	2022-08-03 17:32:33.037465+08	2022-08-03 17:32:33.088401+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/62/	{'id': 62, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 17:31:54', 'updateTime': '2022-08-03 17:31:54', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 5, 'searchValue': None, 'params': None, 'remark': None, 'icon': None, 'name': '用例导入', 'type': 'F', 'link': '1', 'path': None, 'component': None, 'cache': '0', 'visible': '0', 'query': None, 'perms': 'ptms:testcase:import', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 12}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
85	2022-08-02 20:33:32.027467+08	2022-08-02 20:33:32.083042+08	\N	\N	True	1	\N	\N	\N	定时任务表	/ptms/job/1/	{'id': 1, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-02 20:27:21', 'updateTime': '2022-08-02 20:33:26', 'modifier': '1', 'dept_belong_id': None, 'status': '1', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'name': 'a', 'group': '0', 'concurrent': '1', 'cronExpression': 'a', 'invokeTarget': 'a', 'misfirePolicy': '1', 'nextValidTime': '2022-08-02 20:27:21', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
159	2022-08-03 10:39:04.691755+08	2022-08-03 10:39:04.810471+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 10:37:49', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': 3, 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [10, 11, 15]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
197	2022-08-03 15:01:58.962286+08	2022-08-03 15:01:59.025118+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/6/	{}	DELETE	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
257	2022-08-03 16:19:09.30798+08	2022-08-03 16:20:00.20576+08	\N	\N	False	1	\N	\N	\N	系统配置表	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
235	2022-08-03 16:13:33.937681+08	2022-08-03 16:13:34.005498+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(40)" 已经存在\\n'}	1
295	2022-08-03 17:33:05.177639+08	2022-08-03 17:33:05.219783+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 12, 'name': '用例导出', 'type': 'F', 'sort': 6, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:testcase:export'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
86	2022-08-02 20:33:39.292754+08	2022-08-02 20:33:39.344501+08	\N	\N	True	1	\N	\N	\N	定时任务表	/ptms/job/1/	{'id': 1, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-02 20:27:21', 'updateTime': '2022-08-02 20:33:32', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'name': 'a', 'group': '0', 'concurrent': '1', 'cronExpression': 'a', 'invokeTarget': 'a', 'misfirePolicy': '1', 'nextValidTime': '2022-08-02 20:27:21', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
160	2022-08-03 10:39:22.657658+08	2022-08-03 10:39:22.772793+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 10:39:04', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': 3, 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [10, 11, 17]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
258	2022-08-03 16:20:41.148304+08	2022-08-03 16:20:41.627199+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 15:25:42', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': 3, 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [10, 11, 54, 55, 56, 57, 12, 13, 1, 2, 14, 15, 18, 19, 20, 17, 16, 3, 21, 22, 23, 24, 25, 4, 26, 27, 28, 29, 5, 30, 31, 32, 33, 6, 34, 35, 36, 37, 38, 7, 43, 39, 40, 41, 42, 8, 48, 44, 45, 46, 47, 9, 49, 50, 51, 52, 53]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
198	2022-08-03 15:02:04.482794+08	2022-08-03 15:02:04.537496+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/3/	{}	DELETE	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
236	2022-08-03 16:13:35.841937+08	2022-08-03 16:13:35.896898+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(41)" 已经存在\\n'}	1
296	2022-08-03 17:34:32.314216+08	2022-08-03 17:34:32.353131+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 13, 'name': '任务查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:job:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
87	2022-08-02 20:35:33.52563+08	2022-08-02 20:35:33.553253+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'a', 'type': 'a', 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
161	2022-08-03 10:40:26.787281+08	2022-08-03 10:40:26.815741+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'HTTP', 'type': 'HTTp', 'status': '0', 'remark': 'accChaDown'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
259	2022-08-03 16:20:51.150375+08	2022-08-03 16:20:51.857946+08	\N	2	True	1	\N	\N	\N		/system/login	{'username': 'test01', 'password': '***********', 'captcha': 'artn', 'id': 58}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	2
199	2022-08-03 15:02:06.934259+08	2022-08-03 15:02:06.982097+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/4/	{}	DELETE	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
237	2022-08-03 16:13:37.837976+08	2022-08-03 16:13:37.900809+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(42)" 已经存在\\n'}	1
297	2022-08-03 17:35:01.909162+08	2022-08-03 17:35:01.946462+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 13, 'name': '任务新增', 'type': 'F', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:job:add'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
88	2022-08-02 20:36:02.490243+08	2022-08-02 20:36:02.527029+08	\N	\N	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 1, 'name': '1', 'type': '1', 'length': '1', 'tshark': '1', 'tags': '1', 'istl': 'Y', 'issx': 'N', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
162	2022-08-03 10:40:45.44908+08	2022-08-03 10:40:45.476614+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'http', 'type': 'http', 'status': '0', 'remark': 'accEncByCli'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
260	2022-08-03 16:27:35.380233+08	2022-08-03 16:27:35.855079+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 16:20:41', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': '3', 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [43, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 48, 49, 50, 51, 52, 53, 54, 14, 15, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 1, 44, 45, 46, 47, 12, 55, 17, 56, 13, 16, 57]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
200	2022-08-03 15:02:41.821091+08	2022-08-03 15:02:41.867932+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/5/	{}	DELETE	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
238	2022-08-03 16:13:39.731737+08	2022-08-03 16:13:39.785893+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(43)" 已经存在\\n'}	1
298	2022-08-03 17:35:49.212603+08	2022-08-03 17:35:49.251813+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 13, 'name': '任务修改', 'type': 'F', 'sort': 3, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:job:edit'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
89	2022-08-02 20:36:50.694357+08	2022-08-02 20:36:50.715301+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'pcap': '01.pcap', 'value': 'ssss', 'status': '0', 'field': 1}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'field_id': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
163	2022-08-03 10:41:20.100428+08	2022-08-03 10:41:20.131346+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'http', 'type': 'http', 'status': '0', 'remark': 'accLanByCli'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
261	2022-08-03 16:28:39.011722+08	2022-08-03 16:28:39.122955+08	\N	\N	True	1	\N	\N	\N	用户表	/system/user/2/	{'id': 2, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:25:22', 'updateTime': '2022-08-03 16:20:51', 'dept_id': 2, 'dept': 1, 'roles': [{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 16:27:35', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': 3, 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [43, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 48, 49, 50, 51, 52, 53, 54, 14, 15, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 1, 44, 45, 46, 47, 12, 55, 17, 56, 13, 16, 57]}], 'last_login': '2022-08-03 16:20:51', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': False, 'is_active': True, 'date_joined': '2022-08-03 09:25:22', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'username': 'test01', 'email': None, 'mobile': None, 'avatar': None, 'name': 'test01', 'gender': '2', 'creator': 1, 'groups': [], 'user_permissions': [], 'post': [1], 'role': [3]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
201	2022-08-03 15:02:59.641318+08	2022-08-03 15:02:59.668512+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'http', 'type': 'ssss', 'status': '0', 'remark': 'ss'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '协议名称必须唯一'}	1
239	2022-08-03 16:13:40.754223+08	2022-08-03 16:13:40.807823+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(44)" 已经存在\\n'}	1
299	2022-08-03 17:36:31.899488+08	2022-08-03 17:36:31.939206+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 13, 'name': '任务删除', 'type': 'F', 'sort': 4, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:job:remove'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
90	2022-08-02 20:37:04.373171+08	2022-08-02 20:37:04.386136+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'pcap': '01.pcap', 'value': 'ssss', 'status': '0', 'field': 1}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	\N
164	2022-08-03 10:50:40.069327+08	2022-08-03 10:51:07.211649+08	\N	\N	True	1	\N	\N	\N	角色表	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	1
202	2022-08-03 15:03:22.572547+08	2022-08-03 15:03:22.593654+08	\N	\N	False	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '1', 'type': '1', 'length': '1', 'tshark': '1', 'tags': '1', 'istl': 'N', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '字段名称必须唯一'}	1
262	2022-08-03 16:29:21.886854+08	2022-08-03 16:29:38.841394+08	\N	1	True	1	\N	\N	\N	用户表	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '注销成功'}	2
240	2022-08-03 16:13:42.637293+08	2022-08-03 16:13:42.690308+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(45)" 已经存在\\n'}	1
300	2022-08-03 17:37:41.442774+08	2022-08-03 17:37:41.678148+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 17:24:20', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': 3, 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [10, 11, 54, 55, 56, 57, 12, 58, 59, 60, 61, 62, 63, 13, 64, 65, 66, 67]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
91	2022-08-02 20:37:11.059619+08	2022-08-02 20:37:11.505593+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'pjrs', 'id': 14}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
165	2022-08-03 10:51:32.92579+08	2022-08-03 11:23:42.289531+08	\N	2	True	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	2
263	2022-08-03 16:29:45.224284+08	2022-08-03 16:29:45.972038+08	\N	2	True	1	\N	\N	\N		/system/login	{'username': 'test02', 'password': '***********', 'captcha': 'gcfn', 'id': 59}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	3
203	2022-08-03 15:04:30.703271+08	2022-08-03 15:04:30.763169+08	\N	\N	True	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'number': '1_001', 'field_id': 2, 'pcap': 'sfsfss', 'expect': 'qq', 'status': '0', 'remark': 'qq', 'target': 'qq'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
241	2022-08-03 16:13:43.672827+08	2022-08-03 16:13:43.726183+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(46)" 已经存在\\n'}	1
301	2022-08-03 17:44:36.434214+08	2022-08-03 17:44:36.491063+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/7/	{}	DELETE	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
92	2022-08-02 20:37:30.902686+08	2022-08-02 20:37:30.925862+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'pcap': '2.pcap', 'value': 'ssss', 'status': '0', 'field': 1}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'field_id': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
166	2022-08-03 11:23:50.481803+08	2022-08-03 11:23:51.027022+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'igrq', 'id': 46}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
264	2022-08-03 16:30:23.954617+08	2022-08-03 16:30:24.416003+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/2/	{'id': 2, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:17', 'updateTime': '2022-08-03 09:20:17', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 2, 'searchValue': None, 'params': None, 'remark': None, 'name': '管理员', 'key': 'admin', 'admin': False, 'data_scope': 0, 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [10, 11, 54, 55, 56, 57, 12, 13, 1, 2, 14, 15, 18, 19, 20, 17, 16, 3, 21, 22, 23, 24, 25, 4, 26, 27, 28, 29, 5, 30, 31, 32, 33, 6, 34, 35, 36, 37, 38, 7, 43, 39, 40, 41, 42, 8, 48, 44, 45, 46, 47, 9, 49, 50, 51, 52, 53]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
204	2022-08-03 15:09:00.81926+08	2022-08-03 15:09:00.878104+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/1_001/	{}	DELETE	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'No TestCase matches the given query.'}	1
242	2022-08-03 16:13:45.747724+08	2022-08-03 16:13:45.805738+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(47)" 已经存在\\n'}	1
302	2022-08-03 17:48:53.037067+08	2022-08-03 17:48:53.091957+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/2/	{'id': 2, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:38:44', 'updateTime': '2022-08-03 09:38:44', 'name': 'http', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'type': 'http12', 'desc': None, 'creator': 1}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
93	2022-08-02 20:39:30.030449+08	2022-08-02 20:39:30.052387+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'pcap': '01.pcap', 'value': 'ssss', 'status': '0', 'field': 1}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'field_id': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
167	2022-08-03 11:24:29.843586+08	2022-08-03 11:25:46.948783+08	\N	\N	False	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
265	2022-08-03 16:30:42.039548+08	2022-08-03 16:37:09.392547+08	\N	2	True	1	\N	\N	\N	角色表	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '注销成功'}	3
205	2022-08-03 15:11:52.403978+08	2022-08-03 15:11:52.496728+08	\N	\N	True	1	\N	\N	\N	用例信息表	/ptms/testcase/5/	{}	DELETE	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
243	2022-08-03 16:13:47.644553+08	2022-08-03 16:13:47.696447+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(48)" 已经存在\\n'}	1
303	2022-08-03 17:49:00.819351+08	2022-08-03 17:49:00.875166+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/2/	{'id': 2, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:38:44', 'updateTime': '2022-08-03 17:48:53', 'name': 'http1', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'type': 'http12', 'desc': None, 'creator': 1}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
94	2022-08-02 20:40:46.374107+08	2022-08-02 20:40:46.39638+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'pcap': 'ss', 'value': 'ss', 'status': '0', 'remark': 's', 'field': 1}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'field_id': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
168	2022-08-03 11:25:56.655727+08	2022-08-03 11:25:57.121617+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'wwld', 'id': 48}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
206	2022-08-03 15:16:32.672382+08	2022-08-03 15:17:43.291247+08	\N	\N	False	1	\N	\N	\N	用户表	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
266	2022-08-03 16:39:16.235443+08	2022-08-03 16:39:16.97264+08	\N	2	True	1	\N	\N	\N		/system/login	{'username': 'test02', 'password': '***********', 'captcha': 'oapr', 'id': 61}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	3
244	2022-08-03 16:13:49.542962+08	2022-08-03 16:13:49.600806+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(49)" 已经存在\\n'}	1
304	2022-08-03 17:49:08.413305+08	2022-08-03 17:49:08.443224+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'http1', 'type': 'http1', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '协议名称必须唯一'}	1
95	2022-08-02 20:44:53.149866+08	2022-08-02 20:44:53.170813+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'pcap': '11', 'value': '111', 'status': '0', 'remark': '1', 'field': 1}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'field_id': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
267	2022-08-03 16:48:43.479235+08	2022-08-03 16:48:43.480233+08	\N	2	True	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '注销成功'}	3
169	2022-08-03 11:30:33.377095+08	2022-08-03 11:30:33.439835+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/1/	{'id': 1, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-02 20:35:33', 'updateTime': '2022-08-02 20:35:33', 'modifier': '1', 'dept_belong_id': None, 'status': '1', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'name': 'a', 'type': 'a', 'desc': None, 'creator': 1}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
207	2022-08-03 15:17:51.219933+08	2022-08-03 15:17:51.932664+08	\N	2	True	1	\N	\N	\N		/system/login	{'username': 'test01', 'password': '***********', 'captcha': 'jihd', 'id': 56}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	2
305	2022-08-03 17:49:14.140917+08	2022-08-03 17:49:14.188395+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'http12', 'type': 'http1', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
245	2022-08-03 16:13:51.379096+08	2022-08-03 16:13:51.431045+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(50)" 已经存在\\n'}	1
96	2022-08-02 20:45:09.1791+08	2022-08-02 20:45:09.201039+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'pcap': '11', 'value': '1', 'status': '0', 'remark': '1', 'field': 1}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'field_id': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
170	2022-08-03 11:30:39.365643+08	2022-08-03 11:30:39.424485+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/1/	{}	DELETE	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '删除失败:该条数据与其他数据有相关绑定'}	1
268	2022-08-03 16:49:00.721636+08	2022-08-03 16:49:00.751557+08	\N	\N	False	1	\N	\N	\N		/system/login	{'username': 'test02', 'password': '***********', 'captcha': 'ebzu', 'id': 63}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '图片验证码错误'}	\N
208	2022-08-03 15:19:36.251333+08	2022-08-03 15:19:36.285448+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 12, 'name': '新增', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:testcase:add'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
246	2022-08-03 16:13:53.173042+08	2022-08-03 16:13:53.230889+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(51)" 已经存在\\n'}	1
306	2022-08-03 17:49:49.814321+08	2022-08-03 17:49:49.844764+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'l2tp', 'type': 'l2tp', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
97	2022-08-02 20:45:28.701043+08	2022-08-02 20:45:28.73894+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'pcap': '11', 'value': '1', 'status': '0', 'remark': '1', 'field': 1}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'field_id': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
171	2022-08-03 11:30:49.723821+08	2022-08-03 11:30:49.79962+08	\N	\N	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/1/	{}	DELETE	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
269	2022-08-03 16:49:04.932333+08	2022-08-03 16:49:04.95228+08	\N	\N	False	1	\N	\N	\N		/system/login	{'username': 'test02', 'password': '***********', 'captcha': 'joya\\\\', 'id': 64}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '图片验证码错误'}	\N
209	2022-08-03 15:19:50.453794+08	2022-08-03 15:19:50.609648+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 14:00:48', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': 3, 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [1, 10, 11, 15, 17, 16, 12, 18, 13, 7, 8]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
247	2022-08-03 16:13:55.187905+08	2022-08-03 16:13:55.241206+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(52)" 已经存在\\n'}	1
98	2022-08-02 20:46:13.949156+08	2022-08-02 20:46:14.043478+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/1/	{'pcap': 'aa', 'value': 'aa', 'status': '0', 'remark': 'a', 'field': 1}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'No TestCase matches the given query.'}	1
172	2022-08-03 11:30:57.043586+08	2022-08-03 11:30:57.081988+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/1/	{}	DELETE	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
270	2022-08-03 16:49:06.428555+08	2022-08-03 16:49:06.449499+08	\N	\N	False	1	\N	\N	\N		/system/login	{'username': 'test02', 'password': '***********', 'captcha': 'joya', 'id': 65}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '图片验证码错误'}	\N
210	2022-08-03 15:20:15.544113+08	2022-08-03 15:20:15.591985+08	\N	2	True	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'number': 'aa', 'field_id': 2, 'pcap': 'a', 'expect': 'a', 'status': '0', 'remark': 'a', 'target': 'a'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
248	2022-08-03 16:13:57.252125+08	2022-08-03 16:13:57.307948+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(53)" 已经存在\\n'}	1
99	2022-08-02 20:48:24.330677+08	2022-08-02 20:48:24.853707+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'mxsn', 'id': 15}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
173	2022-08-03 11:35:59.363643+08	2022-08-03 11:35:59.43637+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'email', 'type': 'email', 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
271	2022-08-03 16:49:11.00335+08	2022-08-03 16:49:11.87289+08	\N	2	True	1	\N	\N	\N		/system/login	{'username': 'test02', 'password': '***********', 'captcha': 'gkgb', 'id': 66}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	3
211	2022-08-03 15:23:51.4183+08	2022-08-03 15:23:51.591846+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 15:19:50', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': 3, 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [1, 10, 11, 15, 17, 16, 12, 18, 13, 3, 7, 8]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
249	2022-08-03 16:13:59.292062+08	2022-08-03 16:13:59.331999+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
100	2022-08-02 20:48:44.83743+08	2022-08-02 20:48:44.885281+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/1/	{'field': 1, 'pcap': 'a', 'value': 'a', 'status': '0', 'remark': 'a'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'No TestCase matches the given query.'}	1
272	2022-08-03 16:51:27.469592+08	2022-08-03 16:51:27.469592+08	\N	2	True	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '注销成功'}	3
174	2022-08-03 11:36:13.439152+08	2022-08-03 11:36:13.48204+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'dnp3', 'type': 'dnp3', 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
212	2022-08-03 15:25:19.993151+08	2022-08-03 15:25:20.031698+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:prototcol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
101	2022-08-02 20:48:56.186978+08	2022-08-02 20:48:56.231257+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/1/	{'field': 1, 'pcap': 'a', 'value': 'a', 'status': '0', 'remark': 'a'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'No TestCase matches the given query.'}	1
175	2022-08-03 11:36:30.138908+08	2022-08-03 11:36:30.138908+08	\N	\N	True	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	1
273	2022-08-03 16:51:35.958752+08	2022-08-03 16:51:37.828786+08	\N	1	True	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '注销成功'}	2
213	2022-08-03 15:25:42.674654+08	2022-08-03 16:10:54.926123+08	\N	\N	False	1	\N	\N	\N	角色表	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
102	2022-08-02 20:49:02.853422+08	2022-08-02 20:49:02.900296+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/1/	{'field': 1, 'pcap': 'a', 'value': 'a', 'status': '0', 'remark': 'a'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'No TestCase matches the given query.'}	1
176	2022-08-03 11:36:41.719489+08	2022-08-03 11:36:41.739727+08	\N	\N	False	1	\N	\N	\N		/system/login	{'username': 'test01', 'password': '***********', 'captcha': 'yoja', 'id': 49}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '图片验证码错误'}	\N
214	2022-08-03 16:11:04.948693+08	2022-08-03 16:11:05.444404+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'lqdv', 'id': 57}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
274	2022-08-03 16:53:14.735325+08	2022-08-03 16:55:14.137301+08	\N	1	True	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '注销成功'}	2
103	2022-08-02 20:50:36.894698+08	2022-08-02 20:50:36.917274+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'field': 1, 'pcap': 'a', 'value': 'a', 'status': '0', 'remark': 'a'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'field_id': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
177	2022-08-03 11:36:49.776033+08	2022-08-03 11:36:50.590392+08	\N	2	True	1	\N	\N	\N		/system/login	{'username': 'test01', 'password': '***********', 'captcha': 'xiyl', 'id': 50}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	2
215	2022-08-03 16:13:00.336392+08	2022-08-03 16:13:00.522597+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(20)" 已经存在\\n'}	1
275	2022-08-03 16:55:21.9082+08	2022-08-03 16:57:17.571041+08	\N	1	True	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '注销成功'}	2
104	2022-08-02 20:51:23.936551+08	2022-08-02 20:51:23.957554+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'field': 1, 'pcap': 'a', 'value': 'a', 'status': '0', 'remark': 'a'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'field_id': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
276	2022-08-03 17:02:46.233751+08	2022-08-03 17:02:46.233751+08	\N	1	True	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '注销成功'}	2
178	2022-08-03 11:37:06.004208+08	2022-08-03 11:37:06.045098+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'Eamil', 'type': 'Eamil', 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
216	2022-08-03 16:13:02.043366+08	2022-08-03 16:13:02.101369+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(21)" 已经存在\\n'}	1
105	2022-08-02 20:52:04.968358+08	2022-08-02 20:52:04.990302+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'field': 1, 'pcap': 'a', 'value': 'a', 'status': '0', 'remark': 'a'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'field_id': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
179	2022-08-03 11:38:59.598311+08	2022-08-03 11:38:59.629914+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'a', 'type': 'a', 'status': '0', 'remark': 'a'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
277	2022-08-03 17:02:52.461426+08	2022-08-03 17:02:53.23137+08	\N	1	True	1	\N	\N	\N		/system/login	{'username': 'test01', 'password': '***********', 'captcha': 'fdea', 'id': 70}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	2
217	2022-08-03 16:13:03.245459+08	2022-08-03 16:13:03.299717+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(22)" 已经存在\\n'}	1
106	2022-08-02 20:53:16.684587+08	2022-08-02 20:53:35.637001+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'field': 1, 'pcap': 'a', 'value': 'a', 'status': '0', 'remark': 'a'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'field_id': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
180	2022-08-03 11:41:51.670337+08	2022-08-03 11:41:51.828115+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 10:50:40', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': 3, 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [1, 10, 11, 15, 17, 16, 12, 13, 7, 8]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
278	2022-08-03 17:03:31.066163+08	2022-08-03 17:03:31.210948+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 16:27:35', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': 3, 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [10, 11, 54, 55, 56, 57, 12, 13]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
218	2022-08-03 16:13:05.007607+08	2022-08-03 16:13:05.068448+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(23)" 已经存在\\n'}	1
107	2022-08-02 21:01:29.841845+08	2022-08-02 21:01:30.323824+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'tlpa', 'id': 16}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
109	2022-08-03 09:14:38.340848+08	2022-08-03 09:14:38.340848+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
279	2022-08-03 17:03:54.957367+08	2022-08-03 17:03:55.0548+08	\N	\N	True	1	\N	\N	\N	用户表	/system/user/2/	{'id': 2, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:25:22', 'updateTime': '2022-08-03 17:02:53', 'dept_id': 1, 'dept': 2, 'roles': [{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 17:03:31', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': 3, 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [10, 11, 54, 55, 12, 13, 56, 57]}], 'last_login': '2022-08-03 17:02:53', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': False, 'is_active': True, 'date_joined': '2022-08-03 09:25:22', 'modifier': '1', 'dept_belong_id': '1', 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'username': 'test01', 'email': None, 'mobile': None, 'avatar': None, 'name': 'test01', 'gender': '2', 'creator': 1, 'groups': [], 'user_permissions': [], 'post': [1], 'role': [3]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
181	2022-08-03 13:51:56.853441+08	2022-08-03 13:54:29.725252+08	\N	\N	False	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
219	2022-08-03 16:13:07.321563+08	2022-08-03 16:13:07.376674+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(24)" 已经存在\\n'}	1
110	2022-08-03 09:15:33.341052+08	2022-08-03 09:15:33.897938+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'rjdt', 'id': 19}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
182	2022-08-03 13:57:21.027385+08	2022-08-03 13:57:40.329578+08	\N	2	True	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	2
220	2022-08-03 16:13:09.387199+08	2022-08-03 16:13:09.447894+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(25)" 已经存在\\n'}	1
280	2022-08-03 17:04:22.873649+08	2022-08-03 17:04:37.459163+08	\N	2	True	1	\N	\N	\N	角色表	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '注销成功'}	2
111	2022-08-03 09:17:19.044902+08	2022-08-03 09:17:25.02257+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 2, 'name': '用户查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:user:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
183	2022-08-03 13:58:15.510559+08	2022-08-03 13:58:16.011555+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'hhft', 'id': 53}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
221	2022-08-03 16:13:10.405668+08	2022-08-03 16:13:10.461143+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(26)" 已经存在\\n'}	1
281	2022-08-03 17:04:45.021474+08	2022-08-03 17:16:21.289693+08	\N	\N	False	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	\N
112	2022-08-03 09:18:41.859503+08	2022-08-03 09:18:41.967216+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/	{'name': '产品测试', 'key': 'tester', 'sort': 0, 'status': '0', 'menu': [10, 11, 12, 13], 'dept': [], 'menu_check_strictly': True, 'dept_check_strictly': True, 'remark': '产品测试'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
184	2022-08-03 13:59:11.455066+08	2022-08-03 13:59:11.55169+08	\N	\N	True	1	\N	\N	\N	用户表	/system/user/2/	{'id': 2, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:25:22', 'updateTime': '2022-08-03 13:57:21', 'dept_id': 2, 'dept': 2, 'roles': [{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 11:41:51', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': 3, 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [1, 15, 8, 10, 11, 7, 17, 12, 16, 13]}], 'last_login': '2022-08-03 13:57:21', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': False, 'is_active': True, 'date_joined': '2022-08-03 09:25:22', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'username': 'test01', 'email': None, 'mobile': None, 'avatar': None, 'name': 'test01', 'gender': '2', 'creator': 1, 'groups': [], 'user_permissions': [], 'post': [1], 'role': [3]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
282	2022-08-03 17:23:16.845253+08	2022-08-03 17:23:17.385654+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'hiqs', 'id': 74}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
222	2022-08-03 16:13:11.444312+08	2022-08-03 16:13:11.505148+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(27)" 已经存在\\n'}	1
113	2022-08-03 09:20:17.556399+08	2022-08-03 09:20:17.706397+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/	{'name': '管理员', 'key': 'admin', 'sort': 2, 'status': '0', 'menu': [10, 11, 12, 13, 1, 2, 14, 3, 4, 5, 6, 7, 8, 9], 'dept': [], 'menu_check_strictly': True, 'dept_check_strictly': True}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
185	2022-08-03 14:00:48.297608+08	2022-08-03 14:00:48.456405+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 11:41:51', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': 3, 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [1, 15, 8, 10, 11, 7, 17, 12, 16, 13]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
283	2022-08-03 17:24:07.904925+08	2022-08-03 17:24:08.043871+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 17:04:22', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': '3', 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [10, 11, 54, 55, 12, 13, 56, 57]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
223	2022-08-03 16:13:12.439772+08	2022-08-03 16:13:12.512581+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(28)" 已经存在\\n'}	1
114	2022-08-03 09:20:44.711546+08	2022-08-03 09:20:44.800364+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/	{'name': '产品测试', 'key': 'tester', 'sort': 3, 'status': '0', 'menu': [10, 11, 12, 13], 'dept': [], 'menu_check_strictly': True, 'dept_check_strictly': True, 'remark': '产品测试'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
186	2022-08-03 14:19:36.254647+08	2022-08-03 14:19:36.307025+08	\N	\N	True	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'field_id': 2, 'pcap': 'a', 'expect': 'a', 'status': '0', 'remark': 'a', 'target': 'a'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
284	2022-08-03 17:24:20.656448+08	2022-08-03 17:24:20.79802+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 17:24:07', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': '3', 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [10, 11, 54, 55, 12, 13, 56, 57]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
224	2022-08-03 16:13:14.977788+08	2022-08-03 16:13:15.049162+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(29)" 已经存在\\n'}	1
115	2022-08-03 09:23:42.609549+08	2022-08-03 09:23:42.782708+08	\N	\N	False	1	\N	\N	\N	部门表	/system/dept/	{'parent': 1, 'name': '产品测试', 'sort': 1, 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dept_pkey"\\nDETAIL:  键值"(id)=(1)" 已经存在\\n'}	1
187	2022-08-03 14:19:36.926094+08	2022-08-03 14:19:37.701814+08	\N	2	True	1	\N	\N	\N		/system/login	{'username': 'test01', 'password': '***********', 'captcha': 'olev', 'id': 54}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	2
225	2022-08-03 16:13:16.921919+08	2022-08-03 16:13:16.974355+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(30)" 已经存在\\n'}	1
285	2022-08-03 17:25:28.534996+08	2022-08-03 17:25:52.913556+08	\N	2	True	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '注销成功'}	2
116	2022-08-03 09:23:44.60751+08	2022-08-03 09:23:44.643815+08	\N	\N	True	1	\N	\N	\N	部门表	/system/dept/	{'parent': 1, 'name': '产品测试', 'sort': 1, 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
188	2022-08-03 14:19:58.65397+08	2022-08-03 14:19:58.704834+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'ftp', 'type': 'ftp', 'status': '0', 'remark': '123'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
286	2022-08-03 17:26:08.744271+08	2022-08-03 17:26:09.225578+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'esnk', 'id': 76}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
226	2022-08-03 16:13:18.994+08	2022-08-03 16:13:19.046859+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(31)" 已经存在\\n'}	1
117	2022-08-03 09:24:22.591007+08	2022-08-03 09:24:22.623919+08	\N	\N	False	1	\N	\N	\N	用户表	/system/user/	{'dept': 2, 'username': 'test01', 'name': 'test01', 'password': '***********', 'status': '0', 'post': [], 'role': [3]}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'post': [ErrorDetail(string='列表不能为空。', code='empty')]}}	1
118	2022-08-03 09:24:52.005529+08	2022-08-03 09:24:52.033883+08	\N	\N	True	1	\N	\N	\N	岗位表	/system/post/	{'code': 'tester', 'name': '测试工程师', 'sort': 1, 'status': '0', 'remark': '测试工程师'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
119	2022-08-03 09:25:20.970077+08	2022-08-03 09:25:21.059112+08	\N	\N	False	1	\N	\N	\N	用户表	/system/user/	{'dept': 2, 'username': 'test01', 'name': 'test01', 'password': '***********', 'status': '0', 'post': [1], 'role': [3]}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_users_pkey"\\nDETAIL:  键值"(id)=(1)" 已经存在\\n'}	1
120	2022-08-03 09:25:22.550873+08	2022-08-03 09:25:22.971181+08	\N	\N	True	1	\N	\N	\N	用户表	/system/user/	{'dept': 2, 'username': 'test01', 'name': 'test01', 'password': '***********', 'status': '0', 'post': [1], 'role': [3]}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
121	2022-08-03 09:25:39.294629+08	2022-08-03 09:25:39.321556+08	\N	\N	False	1	\N	\N	\N		/system/login	{'username': 'test01', 'password': '***********', 'captcha': 'mhrf', 'id': 18}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '验证码过期'}	\N
122	2022-08-03 09:25:43.589266+08	2022-08-03 09:25:44.578011+08	\N	2	True	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '注销成功'}	2
123	2022-08-03 09:26:59.353473+08	2022-08-03 09:27:30.873663+08	\N	\N	False	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
124	2022-08-03 09:27:37.1492+08	2022-08-03 09:27:37.590625+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'oybh', 'id': 23}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
125	2022-08-03 09:29:24.521785+08	2022-08-03 09:29:24.582544+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '新增', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:add'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
126	2022-08-03 09:30:11.45853+08	2022-08-03 09:30:11.506125+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '删除', 'type': 'F', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:remove'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
127	2022-08-03 09:30:46.935464+08	2022-08-03 09:30:46.984478+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/16/	{'id': 16, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:30:11', 'updateTime': '2022-08-03 09:30:11', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': None, 'icon': None, 'name': '删除', 'type': 'F', 'link': '1', 'path': None, 'component': None, 'component_name': None, 'cache': '0', 'visible': '0', 'query': None, 'perms': 'ptms:protocol:remove', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 11}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
128	2022-08-03 09:31:16.054819+08	2022-08-03 09:31:16.092917+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '修改', 'type': 'F', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:edit'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
129	2022-08-03 09:31:51.595367+08	2022-08-03 09:32:23.406797+08	\N	2	True	1	\N	\N	\N	角色表	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '注销成功'}	2
130	2022-08-03 09:32:37.745423+08	2022-08-03 09:32:38.486908+08	\N	2	True	1	\N	\N	\N		/system/login	{'username': 'test01', 'password': '***********', 'captcha': 'zbsc', 'id': 24}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	2
131	2022-08-03 09:33:33.633637+08	2022-08-03 09:33:33.7841+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 09:31:51', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': 0, 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [1, 2, 14, 10, 11, 15, 17, 16, 12, 13]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
132	2022-08-03 09:34:21.526451+08	2022-08-03 09:34:21.672926+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 09:33:33', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': '3', 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [14, 15, 10, 11, 2, 1, 17, 12, 16, 13]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
133	2022-08-03 09:37:54.456753+08	2022-08-03 09:37:55.000109+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ocjw', 'id': 26}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
134	2022-08-03 09:38:44.568726+08	2022-08-03 09:38:44.612315+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'http', 'type': 'http', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
135	2022-08-03 09:39:16.979007+08	2022-08-03 09:39:17.023887+08	\N	\N	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '1', 'type': '1', 'length': '1', 'tshark': '1', 'tags': '1', 'istl': 'N', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
136	2022-08-03 09:39:38.006933+08	2022-08-03 09:39:38.03087+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'field': 2, 'pcap': 'sss', 'value': 'sssss', 'status': '0', 'remark': 'ss'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': {'field_id': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
137	2022-08-03 09:42:08.225684+08	2022-08-03 09:42:08.277544+08	\N	\N	True	1	\N	\N	\N	定时任务表	/ptms/job/1/	{'id': 1, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-02 20:27:21', 'updateTime': '2022-08-02 20:33:39', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'name': 'a', 'group': '0', 'concurrent': '1', 'cronExpression': 'a', 'invokeTarget': 'a', 'misfirePolicy': '3', 'nextValidTime': '2022-08-02 20:27:21', 'creator': 1}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
138	2022-08-03 09:48:28.870762+08	2022-08-03 09:48:29.360237+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ufhe', 'id': 27}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
139	2022-08-03 09:50:13.911114+08	2022-08-03 09:50:13.941035+08	\N	\N	False	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'qkhk', 'id': 25}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '验证码过期'}	\N
140	2022-08-03 09:50:18.243428+08	2022-08-03 09:50:18.729822+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'woep', 'id': 29}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
189	2022-08-03 14:23:15.315336+08	2022-08-03 14:23:15.364451+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/1/	{'id': 1, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 14:19:36', 'updateTime': '2022-08-03 14:19:36', 'field_id': 2, 'field': {'id': 2, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:39:17', 'updateTime': '2022-08-03 09:39:17', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 0, 'searchValue': None, 'params': None, 'remark': None, 'name': '1', 'type': '1', 'tags': '1', 'tshark': '1', 'length': 1, 'desc': None, 'istl': 'N', 'issx': 'Y', 'creator': 1, 'protocol': 2}, 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': 'a', 'number': '', 'pcap': 'a', 'target': 'a', 'expect': 'a', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'number': [ErrorDetail(string='该字段不能为空。', code='blank')]}}	1
141	2022-08-03 09:51:32.27976+08	2022-08-03 09:51:32.724157+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'suhv', 'id': 30}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
287	2022-08-03 17:28:42.409974+08	2022-08-03 17:28:42.447077+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 12, 'name': '用例查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:testcase:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
142	2022-08-03 09:55:38.678039+08	2022-08-03 09:55:39.148037+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'pgzy', 'id': 31}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
143	2022-08-03 09:58:22.341195+08	2022-08-03 09:58:22.35781+08	\N	\N	False	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'zzri', 'id': 32}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '图片验证码错误'}	\N
227	2022-08-03 16:13:20.962294+08	2022-08-03 16:13:21.026123+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(32)" 已经存在\\n'}	1
144	2022-08-03 09:58:27.736816+08	2022-08-03 09:58:28.24414+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ukkg', 'id': 33}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
145	2022-08-03 10:02:16.419685+08	2022-08-03 10:02:16.435371+08	\N	\N	False	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'zcxz', 'id': 17}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '验证码过期'}	\N
146	2022-08-03 10:02:20.877006+08	2022-08-03 10:02:21.521609+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'taft', 'id': 34}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
147	2022-08-03 10:05:43.535302+08	2022-08-03 10:05:44.022289+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'hulq', 'id': 35}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
148	2022-08-03 10:07:48.994909+08	2022-08-03 10:07:49.513881+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ezsr', 'id': 36}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
149	2022-08-03 10:09:10.53143+08	2022-08-03 10:09:39.4665+08	\N	\N	False	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	\N
150	2022-08-03 10:17:33.463054+08	2022-08-03 10:17:34.679511+08	\N	\N	False	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'texo', 'id': 39}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': ErrorDetail(string='账号/密码不正确', code='no_active_account')}	\N
151	2022-08-03 10:18:08.954442+08	2022-08-03 10:18:09.758685+08	\N	2	True	1	\N	\N	\N		/system/login	{'username': 'test01', 'password': '***********', 'captcha': 'hrsx', 'id': 41}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	2
\.


--
-- Data for Name: api_system_post; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_post (id, "createTime", "updateTime", modifier, dept_belong_id, status, sort, "searchValue", params, remark, name, code, creator_id) FROM stdin;
1	2022-08-03 09:24:52.022969+08	2022-08-03 09:24:52.022969+08	1	\N	0	1	\N	\N	测试工程师	测试工程师	tester	1
\.


--
-- Data for Name: api_system_role; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_role (id, "createTime", "updateTime", modifier, dept_belong_id, status, sort, "searchValue", params, remark, name, key, admin, data_scope, dept_check_strictly, menu_check_strictly, del_flag, creator_id) FROM stdin;
1	2022-08-03 09:18:41.884436+08	2022-08-03 09:18:41.884436+08	1	\N	0	0	\N	\N	超级管理员	超级管理员	superadmin	f	0	t	t	\N	1
2	2022-08-03 09:20:17.579371+08	2022-08-03 16:30:42.102212+08	1	\N	0	2	\N	\N	\N	管理员	admin	f	4	t	t	\N	1
3	2022-08-03 09:20:44.73706+08	2022-08-03 17:37:41.522563+08	1	\N	0	3	\N	\N	产品测试	产品测试	tester	f	3	t	t	\N	1
\.


--
-- Data for Name: api_system_role_dept; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_role_dept (id, role_id, dept_id) FROM stdin;
1	2	1
2	2	2
\.


--
-- Data for Name: api_system_role_menu; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_role_menu (id, role_id, menu_id) FROM stdin;
1	1	10
2	1	11
3	1	12
4	1	13
5	2	1
6	2	2
7	2	3
8	2	4
9	2	5
10	2	6
11	2	7
12	2	8
13	2	9
14	2	10
15	2	11
16	2	12
17	2	13
18	2	14
19	3	10
20	3	11
31	3	12
32	3	13
80	3	54
81	3	55
82	3	56
83	3	57
84	2	15
85	2	16
86	2	17
87	2	18
88	2	19
89	2	20
90	2	21
91	2	22
92	2	23
93	2	24
94	2	25
95	2	26
96	2	27
97	2	28
98	2	29
99	2	30
100	2	31
101	2	32
102	2	33
103	2	34
104	2	35
105	2	36
106	2	37
107	2	38
108	2	39
109	2	40
110	2	41
111	2	42
112	2	43
113	2	44
114	2	45
115	2	46
116	2	47
117	2	48
118	2	49
119	2	50
120	2	51
121	2	52
122	2	53
123	2	54
124	2	55
125	2	56
126	2	57
127	3	64
128	3	65
129	3	66
130	3	67
131	3	58
132	3	59
133	3	60
134	3	61
135	3	62
136	3	63
\.


--
-- Data for Name: api_system_users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_users (password, last_login, is_superuser, first_name, last_name, is_staff, is_active, date_joined, id, "createTime", "updateTime", modifier, dept_belong_id, status, sort, "searchValue", params, remark, username, email, mobile, avatar, name, gender, creator_id, dept_id) FROM stdin;
pbkdf2_sha256$320000$sKLeJXxMmd4nmVr4L45E7c$gOdBxz6kqW2f0uekzjM7YGnaC8tuV6vWDpaxKq8z6Uw=	2022-08-03 17:25:29.17995+08	f			f	t	2022-08-03 09:25:22+08	2	2022-08-03 09:25:22.594755+08	2022-08-03 17:25:29.17995+08	1	1	0	1	\N	\N	\N	test01	\N	\N	\N	test01	2	1	2
pbkdf2_sha256$320000$t095UUZG5VFQLdMs1EXnzJ$q/wKCkgODSEJykqOLjVJjui1z3vhqqhAo4Cea/Bpy4E=	2022-08-03 17:26:09.068635+08	t	Z	Y	t	t	2022-07-07 17:38:19+08	1	\N	2022-08-03 17:26:09.07063+08	\N	1	0	0	\N	\N	超级管理员	superadmin	superadmin@vip.com	\N	\N	超级管理员	1	\N	\N
pbkdf2_sha256$320000$prd6uV9QBjz3nW78vR0UMy$+1J4anHuQ77xianX5gh1vrV2tJSeOzTkFe4lXSW589Q=	2022-08-03 16:49:11.67438+08	f			f	t	2022-08-03 16:29:21.927701+08	3	2022-08-03 16:29:21.929696+08	2022-08-03 16:49:11.675381+08	1	1	0	1	\N	\N	\N	test02	\N	\N	\N	test02	0	1	2
\.


--
-- Data for Name: api_system_users_groups; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_users_groups (id, users_id, group_id) FROM stdin;
\.


--
-- Data for Name: api_system_users_post; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_users_post (id, users_id, post_id) FROM stdin;
1	2	1
2	3	1
\.


--
-- Data for Name: api_system_users_role; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_users_role (id, users_id, role_id) FROM stdin;
1	2	3
2	3	2
\.


--
-- Data for Name: api_system_users_user_permissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_users_user_permissions (id, users_id, permission_id) FROM stdin;
\.


--
-- Data for Name: api_system_white_list; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_white_list (id, "createTime", "updateTime", modifier, dept_belong_id, status, sort, "searchValue", params, remark, url, method, enable_datasource, creator_id) FROM stdin;
\.


--
-- Data for Name: auth_group; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.auth_group (id, name) FROM stdin;
\.


--
-- Data for Name: auth_group_permissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.auth_group_permissions (id, group_id, permission_id) FROM stdin;
\.


--
-- Data for Name: auth_permission; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.auth_permission (id, name, content_type_id, codename) FROM stdin;
1	Can add permission	1	add_permission
2	Can change permission	1	change_permission
3	Can delete permission	1	delete_permission
4	Can view permission	1	view_permission
5	Can add group	2	add_group
6	Can change group	2	change_group
7	Can delete group	2	delete_group
8	Can view group	2	view_group
9	Can add content type	3	add_contenttype
10	Can change content type	3	change_contenttype
11	Can delete content type	3	delete_contenttype
12	Can view content type	3	view_contenttype
13	Can add session	4	add_session
14	Can change session	4	change_session
15	Can delete session	4	delete_session
16	Can view session	4	view_session
17	Can add captcha store	5	add_captchastore
18	Can change captcha store	5	change_captchastore
19	Can delete captcha store	5	delete_captchastore
20	Can view captcha store	5	view_captchastore
21	Can add 用户表	6	add_users
22	Can change 用户表	6	change_users
23	Can delete 用户表	6	delete_users
24	Can view 用户表	6	view_users
25	Can add 部门表	7	add_dept
26	Can change 部门表	7	change_dept
27	Can delete 部门表	7	delete_dept
28	Can view 部门表	7	view_dept
29	Can add 菜单表	8	add_menu
30	Can change 菜单表	8	change_menu
31	Can delete 菜单表	8	delete_menu
32	Can view 菜单表	8	view_menu
33	Can add 接口白名单	9	add_whitelist
34	Can change 接口白名单	9	change_whitelist
35	Can delete 接口白名单	9	delete_whitelist
36	Can view 接口白名单	9	view_whitelist
37	Can add 角色表	10	add_role
38	Can change 角色表	10	change_role
39	Can delete 角色表	10	delete_role
40	Can view 角色表	10	view_role
41	Can add 岗位表	11	add_post
42	Can change 岗位表	11	change_post
43	Can delete 岗位表	11	delete_post
44	Can view 岗位表	11	view_post
45	Can add 操作日志	12	add_operationlog
46	Can change 操作日志	12	change_operationlog
47	Can delete 操作日志	12	delete_operationlog
48	Can view 操作日志	12	view_operationlog
49	Can add 系统公告表	13	add_notice
50	Can change 系统公告表	13	change_notice
51	Can delete 系统公告表	13	delete_notice
52	Can view 系统公告表	13	view_notice
53	Can add 登录日志	14	add_loginlog
54	Can change 登录日志	14	change_loginlog
55	Can delete 登录日志	14	delete_loginlog
56	Can view 登录日志	14	view_loginlog
57	Can add 文件管理	15	add_filelist
58	Can change 文件管理	15	change_filelist
59	Can delete 文件管理	15	delete_filelist
60	Can view 文件管理	15	view_filelist
61	Can add 字典类型表	16	add_dicttype
62	Can change 字典类型表	16	change_dicttype
63	Can delete 字典类型表	16	delete_dicttype
64	Can view 字典类型表	16	view_dicttype
65	Can add 字典表	17	add_dictdata
66	Can change 字典表	17	change_dictdata
67	Can delete 字典表	17	delete_dictdata
68	Can view 字典表	17	view_dictdata
69	Can add 系统配置表	18	add_config
70	Can change 系统配置表	18	change_config
71	Can delete 系统配置表	18	delete_config
72	Can view 系统配置表	18	view_config
73	Can add 监控在线用户表	19	add_online
74	Can change 监控在线用户表	19	change_online
75	Can delete 监控在线用户表	19	delete_online
76	Can view 监控在线用户表	19	view_online
77	Can add 定时任务表	20	add_job
78	Can change 定时任务表	20	change_job
79	Can delete 定时任务表	20	delete_job
80	Can view 定时任务表	20	view_job
81	Can add 执行日志表	21	add_joblog
82	Can change 执行日志表	21	change_joblog
83	Can delete 执行日志表	21	delete_joblog
84	Can view 执行日志表	21	view_joblog
85	Can add 字段信息表	22	add_protocolfield
86	Can change 字段信息表	22	change_protocolfield
87	Can delete 字段信息表	22	delete_protocolfield
88	Can view 字段信息表	22	view_protocolfield
89	Can add 协议信息表	23	add_protocoltype
90	Can change 协议信息表	23	change_protocoltype
91	Can delete 协议信息表	23	delete_protocoltype
92	Can view 协议信息表	23	view_protocoltype
93	Can add 用例信息表	24	add_testcase
94	Can change 用例信息表	24	change_testcase
95	Can delete 用例信息表	24	delete_testcase
96	Can view 用例信息表	24	view_testcase
\.


--
-- Data for Name: captcha_captchastore; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.captcha_captchastore (id, challenge, response, hashkey, expiration) FROM stdin;
60	NELA	nela	67ffcb2e5a9bd29f4b263c1530cb673b5be5b5b2	2022-08-03 16:38:26.320307+08
62	EBZU	ebzu	51f9bf7e1e1b0f68bf1703c0c8ffcecab50702c9	2022-08-03 16:49:44.387786+08
6	IYFU	iyfu	ee90b834301a6464873d46c435ec1a939804b7bb	2022-08-02 19:33:38.535257+08
7	LRYV	lryv	68778f0da4e6f4ff798a24148927dde6d152a383	2022-08-02 19:33:38.726747+08
12	WSMO	wsmo	1a0203caff3172640bde9193398f646fcc145afa	2022-08-02 20:27:50.469804+08
72	HCJE	hcje	6c7ebd7baceda1adc2966e455be18af0f4b4932d	2022-08-03 17:17:20.789913+08
73	KTZT	ktzt	7a5b8fbc9aa60c83e031a725fa9a27e9d6e9fd11	2022-08-03 17:17:20.846761+08
21	VUFT	vuft	538e4b4cc7dd6948445183656c6c29be68cc0065	2022-08-03 09:27:47.614012+08
28	JQEZ	jqez	f3698e278144c2ca402818d52f7a5d832f97b6f1	2022-08-03 09:51:13.970954+08
38	VRQT	vrqt	9d248cd968f16661d0022eef066a45b9e537baf1	2022-08-03 10:10:41.764481+08
40	XPBW	xpbw	4e03da611e98c03ba6f0f6c8f4f10151a847b4cd	2022-08-03 10:18:34.860367+08
\.


--
-- Data for Name: django_content_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.django_content_type (id, app_label, model) FROM stdin;
1	auth	permission
2	auth	group
3	contenttypes	contenttype
4	sessions	session
5	captcha	captchastore
6	system	users
7	system	dept
8	system	menu
9	system	whitelist
10	system	role
11	system	post
12	system	operationlog
13	system	notice
14	system	loginlog
15	system	filelist
16	system	dicttype
17	system	dictdata
18	system	config
19	monitor	online
20	ptms	job
21	ptms	joblog
22	ptms	protocolfield
23	ptms	protocoltype
24	ptms	testcase
\.


--
-- Data for Name: django_migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.django_migrations (id, app, name, applied) FROM stdin;
1	contenttypes	0001_initial	2022-08-02 18:52:40.100235+08
2	contenttypes	0002_remove_content_type_name	2022-08-02 18:52:40.115196+08
3	auth	0001_initial	2022-08-02 18:52:40.168336+08
4	auth	0002_alter_permission_name_max_length	2022-08-02 18:52:40.17644+08
5	auth	0003_alter_user_email_max_length	2022-08-02 18:52:40.183472+08
6	auth	0004_alter_user_username_opts	2022-08-02 18:52:40.192451+08
7	auth	0005_alter_user_last_login_null	2022-08-02 18:52:40.200427+08
8	auth	0006_require_contenttypes_0002	2022-08-02 18:52:40.205383+08
9	auth	0007_alter_validators_add_error_messages	2022-08-02 18:52:40.212909+08
10	auth	0008_alter_user_username_max_length	2022-08-02 18:52:40.220932+08
11	auth	0009_alter_user_last_name_max_length	2022-08-02 18:52:40.227913+08
12	auth	0010_alter_group_name_max_length	2022-08-02 18:52:40.240523+08
13	auth	0011_update_proxy_permissions	2022-08-02 18:52:40.246928+08
14	auth	0012_alter_user_first_name_max_length	2022-08-02 18:52:40.255905+08
15	captcha	0001_initial	2022-08-02 18:52:40.269608+08
16	captcha	0002_alter_captchastore_id	2022-08-02 18:52:40.274061+08
17	system	0001_initial	2022-08-02 18:52:40.770956+08
18	monitor	0001_initial	2022-08-02 18:52:40.785409+08
19	monitor	0002_initial	2022-08-02 18:52:40.818234+08
20	ptms	0001_initial	2022-08-02 18:52:40.879171+08
21	ptms	0002_initial	2022-08-02 18:52:41.168057+08
22	sessions	0001_initial	2022-08-02 18:52:41.184185+08
23	ptms	0003_joblog_testcase_testcase_number	2022-08-03 11:35:16.958488+08
24	system	0002_remove_menu_component_name	2022-08-03 11:36:30.494957+08
25	ptms	0004_rename_value_testcase_expect_testcase_target	2022-08-03 14:19:23.333238+08
\.


--
-- Data for Name: django_session; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.django_session (session_key, session_data, expire_date) FROM stdin;
huysdnre1gu0r65fuvoq0g1trotidrpm	.eJxVjDsOwyAQRO9CHSFYL7-UyUHQgtcC5SsDVZS7J5ZcJJruzZt5iUijlzgar7HO4ii0OPyyRPnC962gZ5Wj12uTO2vyPFp_3E678rcr1Mr2Zj1BoADOJA0cVMpM0zwxcUb0enEJvlGODVIwFhDYT2oJ1qGxjOL9AbnSNCU:1oJ8pf:xCpJSNevf_4ZqamNAsSMK-9WAE0YggA9HstDHyGJ914	2022-08-17 15:30:19.213099+08
\.


--
-- Name: api_monitor_online_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_monitor_online_id_seq', 1, false);


--
-- Name: api_ptms_job_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_ptms_job_id_seq', 1, true);


--
-- Name: api_ptms_joblog_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_ptms_joblog_id_seq', 1, false);


--
-- Name: api_ptms_protocol_field_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_ptms_protocol_field_id_seq', 2, true);


--
-- Name: api_ptms_protocol_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_ptms_protocol_type_id_seq', 13, true);


--
-- Name: api_ptms_testcase_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_ptms_testcase_id_seq', 6, true);


--
-- Name: api_system_config_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_config_id_seq', 5, true);


--
-- Name: api_system_dept_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_dept_id_seq', 2, true);


--
-- Name: api_system_dict_data_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_dict_data_id_seq', 29, true);


--
-- Name: api_system_dict_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_dict_type_id_seq', 10, true);


--
-- Name: api_system_file_list_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_file_list_id_seq', 1, false);


--
-- Name: api_system_login_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_login_log_id_seq', 56, true);


--
-- Name: api_system_menu_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_menu_id_seq', 67, true);


--
-- Name: api_system_notice_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_notice_id_seq', 1, false);


--
-- Name: api_system_operation_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_operation_log_id_seq', 306, true);


--
-- Name: api_system_post_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_post_id_seq', 1, true);


--
-- Name: api_system_role_dept_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_role_dept_id_seq', 4, true);


--
-- Name: api_system_role_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_role_id_seq', 3, true);


--
-- Name: api_system_role_menu_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_role_menu_id_seq', 136, true);


--
-- Name: api_system_users_groups_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_users_groups_id_seq', 1, false);


--
-- Name: api_system_users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_users_id_seq', 3, true);


--
-- Name: api_system_users_post_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_users_post_id_seq', 2, true);


--
-- Name: api_system_users_role_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_users_role_id_seq', 2, true);


--
-- Name: api_system_users_user_permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_users_user_permissions_id_seq', 1, false);


--
-- Name: api_system_white_list_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_white_list_id_seq', 1, false);


--
-- Name: auth_group_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.auth_group_id_seq', 1, false);


--
-- Name: auth_group_permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.auth_group_permissions_id_seq', 1, false);


--
-- Name: auth_permission_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.auth_permission_id_seq', 96, true);


--
-- Name: captcha_captchastore_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.captcha_captchastore_id_seq', 76, true);


--
-- Name: django_content_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.django_content_type_id_seq', 24, true);


--
-- Name: django_migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.django_migrations_id_seq', 25, true);


--
-- Name: api_monitor_online api_monitor_online_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_monitor_online
    ADD CONSTRAINT api_monitor_online_pkey PRIMARY KEY (id);


--
-- Name: api_ptms_job api_ptms_job_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_job
    ADD CONSTRAINT api_ptms_job_pkey PRIMARY KEY (id);


--
-- Name: api_ptms_joblog api_ptms_joblog_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_joblog
    ADD CONSTRAINT api_ptms_joblog_pkey PRIMARY KEY (id);


--
-- Name: api_ptms_protocol_field api_ptms_protocol_field_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_protocol_field
    ADD CONSTRAINT api_ptms_protocol_field_pkey PRIMARY KEY (id);


--
-- Name: api_ptms_protocol_type api_ptms_protocol_type_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_protocol_type
    ADD CONSTRAINT api_ptms_protocol_type_pkey PRIMARY KEY (id);


--
-- Name: api_ptms_testcase api_ptms_testcase_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_testcase
    ADD CONSTRAINT api_ptms_testcase_pkey PRIMARY KEY (id);


--
-- Name: api_system_config api_system_config_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_config
    ADD CONSTRAINT api_system_config_pkey PRIMARY KEY (id);


--
-- Name: api_system_dept api_system_dept_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_dept
    ADD CONSTRAINT api_system_dept_pkey PRIMARY KEY (id);


--
-- Name: api_system_dict_data api_system_dict_data_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_dict_data
    ADD CONSTRAINT api_system_dict_data_pkey PRIMARY KEY (id);


--
-- Name: api_system_dict_type api_system_dict_type_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_dict_type
    ADD CONSTRAINT api_system_dict_type_pkey PRIMARY KEY (id);


--
-- Name: api_system_file_list api_system_file_list_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_file_list
    ADD CONSTRAINT api_system_file_list_pkey PRIMARY KEY (id);


--
-- Name: api_system_login_log api_system_login_log_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_login_log
    ADD CONSTRAINT api_system_login_log_pkey PRIMARY KEY (id);


--
-- Name: api_system_menu api_system_menu_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_menu
    ADD CONSTRAINT api_system_menu_pkey PRIMARY KEY (id);


--
-- Name: api_system_notice api_system_notice_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_notice
    ADD CONSTRAINT api_system_notice_pkey PRIMARY KEY (id);


--
-- Name: api_system_operation_log api_system_operation_log_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_operation_log
    ADD CONSTRAINT api_system_operation_log_pkey PRIMARY KEY (id);


--
-- Name: api_system_post api_system_post_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_post
    ADD CONSTRAINT api_system_post_pkey PRIMARY KEY (id);


--
-- Name: api_system_role_dept api_system_role_dept_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_role_dept
    ADD CONSTRAINT api_system_role_dept_pkey PRIMARY KEY (id);


--
-- Name: api_system_role_dept api_system_role_dept_role_id_dept_id_aaf48cb4_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_role_dept
    ADD CONSTRAINT api_system_role_dept_role_id_dept_id_aaf48cb4_uniq UNIQUE (role_id, dept_id);


--
-- Name: api_system_role api_system_role_key_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_role
    ADD CONSTRAINT api_system_role_key_key UNIQUE (key);


--
-- Name: api_system_role_menu api_system_role_menu_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_role_menu
    ADD CONSTRAINT api_system_role_menu_pkey PRIMARY KEY (id);


--
-- Name: api_system_role_menu api_system_role_menu_role_id_menu_id_b0fd4734_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_role_menu
    ADD CONSTRAINT api_system_role_menu_role_id_menu_id_b0fd4734_uniq UNIQUE (role_id, menu_id);


--
-- Name: api_system_role api_system_role_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_role
    ADD CONSTRAINT api_system_role_pkey PRIMARY KEY (id);


--
-- Name: api_system_users_groups api_system_users_groups_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_users_groups
    ADD CONSTRAINT api_system_users_groups_pkey PRIMARY KEY (id);


--
-- Name: api_system_users_groups api_system_users_groups_users_id_group_id_562b0222_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_users_groups
    ADD CONSTRAINT api_system_users_groups_users_id_group_id_562b0222_uniq UNIQUE (users_id, group_id);


--
-- Name: api_system_users api_system_users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_users
    ADD CONSTRAINT api_system_users_pkey PRIMARY KEY (id);


--
-- Name: api_system_users_post api_system_users_post_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_users_post
    ADD CONSTRAINT api_system_users_post_pkey PRIMARY KEY (id);


--
-- Name: api_system_users_post api_system_users_post_users_id_post_id_27f06b12_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_users_post
    ADD CONSTRAINT api_system_users_post_users_id_post_id_27f06b12_uniq UNIQUE (users_id, post_id);


--
-- Name: api_system_users_role api_system_users_role_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_users_role
    ADD CONSTRAINT api_system_users_role_pkey PRIMARY KEY (id);


--
-- Name: api_system_users_role api_system_users_role_users_id_role_id_4d1c8a65_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_users_role
    ADD CONSTRAINT api_system_users_role_users_id_role_id_4d1c8a65_uniq UNIQUE (users_id, role_id);


--
-- Name: api_system_users_user_permissions api_system_users_user_pe_users_id_permission_id_4001c62f_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_users_user_permissions
    ADD CONSTRAINT api_system_users_user_pe_users_id_permission_id_4001c62f_uniq UNIQUE (users_id, permission_id);


--
-- Name: api_system_users_user_permissions api_system_users_user_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_users_user_permissions
    ADD CONSTRAINT api_system_users_user_permissions_pkey PRIMARY KEY (id);


--
-- Name: api_system_users api_system_users_username_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_users
    ADD CONSTRAINT api_system_users_username_key UNIQUE (username);


--
-- Name: api_system_white_list api_system_white_list_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_white_list
    ADD CONSTRAINT api_system_white_list_pkey PRIMARY KEY (id);


--
-- Name: auth_group auth_group_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_group
    ADD CONSTRAINT auth_group_name_key UNIQUE (name);


--
-- Name: auth_group_permissions auth_group_permissions_group_id_permission_id_0cd325b0_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_group_permissions
    ADD CONSTRAINT auth_group_permissions_group_id_permission_id_0cd325b0_uniq UNIQUE (group_id, permission_id);


--
-- Name: auth_group_permissions auth_group_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_group_permissions
    ADD CONSTRAINT auth_group_permissions_pkey PRIMARY KEY (id);


--
-- Name: auth_group auth_group_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_group
    ADD CONSTRAINT auth_group_pkey PRIMARY KEY (id);


--
-- Name: auth_permission auth_permission_content_type_id_codename_01ab375a_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_permission
    ADD CONSTRAINT auth_permission_content_type_id_codename_01ab375a_uniq UNIQUE (content_type_id, codename);


--
-- Name: auth_permission auth_permission_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_permission
    ADD CONSTRAINT auth_permission_pkey PRIMARY KEY (id);


--
-- Name: captcha_captchastore captcha_captchastore_hashkey_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.captcha_captchastore
    ADD CONSTRAINT captcha_captchastore_hashkey_key UNIQUE (hashkey);


--
-- Name: captcha_captchastore captcha_captchastore_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.captcha_captchastore
    ADD CONSTRAINT captcha_captchastore_pkey PRIMARY KEY (id);


--
-- Name: django_content_type django_content_type_app_label_model_76bd3d3b_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.django_content_type
    ADD CONSTRAINT django_content_type_app_label_model_76bd3d3b_uniq UNIQUE (app_label, model);


--
-- Name: django_content_type django_content_type_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.django_content_type
    ADD CONSTRAINT django_content_type_pkey PRIMARY KEY (id);


--
-- Name: django_migrations django_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.django_migrations
    ADD CONSTRAINT django_migrations_pkey PRIMARY KEY (id);


--
-- Name: django_session django_session_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.django_session
    ADD CONSTRAINT django_session_pkey PRIMARY KEY (session_key);


--
-- Name: api_monitor_online_creator_id_9354951f; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_monitor_online_creator_id_9354951f ON public.api_monitor_online USING btree (creator_id);


--
-- Name: api_ptms_job_creator_id_16eeb5f3; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_job_creator_id_16eeb5f3 ON public.api_ptms_job USING btree (creator_id);


--
-- Name: api_ptms_joblog_creator_id_95d3a9cc; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_joblog_creator_id_95d3a9cc ON public.api_ptms_joblog USING btree (creator_id);


--
-- Name: api_ptms_joblog_job_id_dc945614; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_joblog_job_id_dc945614 ON public.api_ptms_joblog USING btree (job_id);


--
-- Name: api_ptms_joblog_testcase_id_5cf70c13; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_joblog_testcase_id_5cf70c13 ON public.api_ptms_joblog USING btree (testcase_id);


--
-- Name: api_ptms_protocol_field_creator_id_b568863f; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_protocol_field_creator_id_b568863f ON public.api_ptms_protocol_field USING btree (creator_id);


--
-- Name: api_ptms_protocol_field_protocol_id_98333dde; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_protocol_field_protocol_id_98333dde ON public.api_ptms_protocol_field USING btree (protocol_id);


--
-- Name: api_ptms_protocol_type_creator_id_7a3f5288; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_protocol_type_creator_id_7a3f5288 ON public.api_ptms_protocol_type USING btree (creator_id);


--
-- Name: api_ptms_testcase_creator_id_dfdc2bcf; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_testcase_creator_id_dfdc2bcf ON public.api_ptms_testcase USING btree (creator_id);


--
-- Name: api_ptms_testcase_field_id_e94ba002; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_testcase_field_id_e94ba002 ON public.api_ptms_testcase USING btree (field_id);


--
-- Name: api_system_config_creator_id_3c7e0b14; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_config_creator_id_3c7e0b14 ON public.api_system_config USING btree (creator_id);


--
-- Name: api_system_dept_creator_id_3c364b2b; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_dept_creator_id_3c364b2b ON public.api_system_dept USING btree (creator_id);


--
-- Name: api_system_dept_parent_id_481d8b21; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_dept_parent_id_481d8b21 ON public.api_system_dept USING btree (parent_id);


--
-- Name: api_system_dict_data_creator_id_972a87fc; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_dict_data_creator_id_972a87fc ON public.api_system_dict_data USING btree (creator_id);


--
-- Name: api_system_dict_type_creator_id_b5c3cded; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_dict_type_creator_id_b5c3cded ON public.api_system_dict_type USING btree (creator_id);


--
-- Name: api_system_file_list_creator_id_50196154; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_file_list_creator_id_50196154 ON public.api_system_file_list USING btree (creator_id);


--
-- Name: api_system_login_log_creator_id_1bebc108; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_login_log_creator_id_1bebc108 ON public.api_system_login_log USING btree (creator_id);


--
-- Name: api_system_menu_creator_id_99ad1ed1; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_menu_creator_id_99ad1ed1 ON public.api_system_menu USING btree (creator_id);


--
-- Name: api_system_menu_parent_id_5ac2b1cb; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_menu_parent_id_5ac2b1cb ON public.api_system_menu USING btree (parent_id);


--
-- Name: api_system_notice_creator_id_f2ee1acd; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_notice_creator_id_f2ee1acd ON public.api_system_notice USING btree (creator_id);


--
-- Name: api_system_operation_log_creator_id_6f90e27f; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_operation_log_creator_id_6f90e27f ON public.api_system_operation_log USING btree (creator_id);


--
-- Name: api_system_post_creator_id_8ec48242; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_post_creator_id_8ec48242 ON public.api_system_post USING btree (creator_id);


--
-- Name: api_system_role_creator_id_f437a604; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_role_creator_id_f437a604 ON public.api_system_role USING btree (creator_id);


--
-- Name: api_system_role_dept_dept_id_66e4ddfb; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_role_dept_dept_id_66e4ddfb ON public.api_system_role_dept USING btree (dept_id);


--
-- Name: api_system_role_dept_role_id_e1ce8716; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_role_dept_role_id_e1ce8716 ON public.api_system_role_dept USING btree (role_id);


--
-- Name: api_system_role_key_3afdc135_like; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_role_key_3afdc135_like ON public.api_system_role USING btree (key varchar_pattern_ops);


--
-- Name: api_system_role_menu_menu_id_7c83ee1e; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_role_menu_menu_id_7c83ee1e ON public.api_system_role_menu USING btree (menu_id);


--
-- Name: api_system_role_menu_role_id_d47f6292; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_role_menu_role_id_d47f6292 ON public.api_system_role_menu USING btree (role_id);


--
-- Name: api_system_users_creator_id_0ac0e370; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_users_creator_id_0ac0e370 ON public.api_system_users USING btree (creator_id);


--
-- Name: api_system_users_dept_id_af81df7c; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_users_dept_id_af81df7c ON public.api_system_users USING btree (dept_id);


--
-- Name: api_system_users_groups_group_id_b580d1f1; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_users_groups_group_id_b580d1f1 ON public.api_system_users_groups USING btree (group_id);


--
-- Name: api_system_users_groups_users_id_0dc1291b; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_users_groups_users_id_0dc1291b ON public.api_system_users_groups USING btree (users_id);


--
-- Name: api_system_users_post_post_id_92c2c59d; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_users_post_post_id_92c2c59d ON public.api_system_users_post USING btree (post_id);


--
-- Name: api_system_users_post_users_id_eaa008fa; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_users_post_users_id_eaa008fa ON public.api_system_users_post USING btree (users_id);


--
-- Name: api_system_users_role_role_id_2b530776; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_users_role_role_id_2b530776 ON public.api_system_users_role USING btree (role_id);


--
-- Name: api_system_users_role_users_id_df8ec383; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_users_role_users_id_df8ec383 ON public.api_system_users_role USING btree (users_id);


--
-- Name: api_system_users_user_permissions_permission_id_6395fe2a; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_users_user_permissions_permission_id_6395fe2a ON public.api_system_users_user_permissions USING btree (permission_id);


--
-- Name: api_system_users_user_permissions_users_id_013544d5; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_users_user_permissions_users_id_013544d5 ON public.api_system_users_user_permissions USING btree (users_id);


--
-- Name: api_system_users_username_9a8afec6_like; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_users_username_9a8afec6_like ON public.api_system_users USING btree (username varchar_pattern_ops);


--
-- Name: api_system_white_list_creator_id_a6f22bd8; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_white_list_creator_id_a6f22bd8 ON public.api_system_white_list USING btree (creator_id);


--
-- Name: auth_group_name_a6ea08ec_like; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX auth_group_name_a6ea08ec_like ON public.auth_group USING btree (name varchar_pattern_ops);


--
-- Name: auth_group_permissions_group_id_b120cbf9; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX auth_group_permissions_group_id_b120cbf9 ON public.auth_group_permissions USING btree (group_id);


--
-- Name: auth_group_permissions_permission_id_84c5c92e; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX auth_group_permissions_permission_id_84c5c92e ON public.auth_group_permissions USING btree (permission_id);


--
-- Name: auth_permission_content_type_id_2f476e4b; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX auth_permission_content_type_id_2f476e4b ON public.auth_permission USING btree (content_type_id);


--
-- Name: captcha_captchastore_hashkey_cbe8d15a_like; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX captcha_captchastore_hashkey_cbe8d15a_like ON public.captcha_captchastore USING btree (hashkey varchar_pattern_ops);


--
-- Name: django_session_expire_date_a5c62663; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX django_session_expire_date_a5c62663 ON public.django_session USING btree (expire_date);


--
-- Name: django_session_session_key_c0390e0f_like; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX django_session_session_key_c0390e0f_like ON public.django_session USING btree (session_key varchar_pattern_ops);


--
-- Name: api_system_users_groups api_system_users_gro_users_id_0dc1291b_fk_api_syste; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_users_groups
    ADD CONSTRAINT api_system_users_gro_users_id_0dc1291b_fk_api_syste FOREIGN KEY (users_id) REFERENCES public.api_system_users(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: api_system_users_groups api_system_users_groups_group_id_b580d1f1_fk_auth_group_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_users_groups
    ADD CONSTRAINT api_system_users_groups_group_id_b580d1f1_fk_auth_group_id FOREIGN KEY (group_id) REFERENCES public.auth_group(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: api_system_users_user_permissions api_system_users_use_permission_id_6395fe2a_fk_auth_perm; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_users_user_permissions
    ADD CONSTRAINT api_system_users_use_permission_id_6395fe2a_fk_auth_perm FOREIGN KEY (permission_id) REFERENCES public.auth_permission(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: api_system_users_user_permissions api_system_users_use_users_id_013544d5_fk_api_syste; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_users_user_permissions
    ADD CONSTRAINT api_system_users_use_users_id_013544d5_fk_api_syste FOREIGN KEY (users_id) REFERENCES public.api_system_users(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_group_permissions auth_group_permissio_permission_id_84c5c92e_fk_auth_perm; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_group_permissions
    ADD CONSTRAINT auth_group_permissio_permission_id_84c5c92e_fk_auth_perm FOREIGN KEY (permission_id) REFERENCES public.auth_permission(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_group_permissions auth_group_permissions_group_id_b120cbf9_fk_auth_group_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_group_permissions
    ADD CONSTRAINT auth_group_permissions_group_id_b120cbf9_fk_auth_group_id FOREIGN KEY (group_id) REFERENCES public.auth_group(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_permission auth_permission_content_type_id_2f476e4b_fk_django_co; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.auth_permission
    ADD CONSTRAINT auth_permission_content_type_id_2f476e4b_fk_django_co FOREIGN KEY (content_type_id) REFERENCES public.django_content_type(id) DEFERRABLE INITIALLY DEFERRED;


--
-- PostgreSQL database dump complete
--

