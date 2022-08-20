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
-- Name: api_ptms_testlog; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_ptms_testlog (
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
    actual text,
    detail text NOT NULL,
    creator_id bigint,
    testcase_id bigint NOT NULL,
    joblog_id bigint NOT NULL,
    "endTime" timestamp with time zone,
    "startTime" timestamp with time zone
);


ALTER TABLE public.api_ptms_testlog OWNER TO postgres;

--
-- Name: TABLE api_ptms_testlog; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_ptms_testlog IS '用例执行日志表';


--
-- Name: COLUMN api_ptms_testlog.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testlog.id IS 'Id';


--
-- Name: COLUMN api_ptms_testlog."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testlog."createTime" IS '创建时间';


--
-- Name: COLUMN api_ptms_testlog."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testlog."updateTime" IS '修改时间';


--
-- Name: COLUMN api_ptms_testlog.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testlog.modifier IS '修改人';


--
-- Name: COLUMN api_ptms_testlog.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testlog.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_ptms_testlog.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testlog.status IS '状态';


--
-- Name: COLUMN api_ptms_testlog.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testlog.sort IS '显示排序';


--
-- Name: COLUMN api_ptms_testlog."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testlog."searchValue" IS '查询';


--
-- Name: COLUMN api_ptms_testlog.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testlog.params IS '参数';


--
-- Name: COLUMN api_ptms_testlog.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testlog.remark IS '备注信息';


--
-- Name: COLUMN api_ptms_testlog.actual; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testlog.actual IS '实际值';


--
-- Name: COLUMN api_ptms_testlog.detail; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testlog.detail IS '详细日志';


--
-- Name: COLUMN api_ptms_testlog.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testlog.creator_id IS '创建人';


--
-- Name: COLUMN api_ptms_testlog.testcase_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testlog.testcase_id IS '测试用例';


--
-- Name: COLUMN api_ptms_testlog.joblog_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testlog.joblog_id IS '任务日志';


--
-- Name: COLUMN api_ptms_testlog."endTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testlog."endTime" IS '结束时间';


--
-- Name: COLUMN api_ptms_testlog."startTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testlog."startTime" IS '开始时间';


--
-- Name: api_ptms_caselog_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_ptms_caselog_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_ptms_caselog_id_seq OWNER TO postgres;

--
-- Name: api_ptms_caselog_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_ptms_caselog_id_seq OWNED BY public.api_ptms_testlog.id;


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
    creator_id bigint,
    cases text NOT NULL,
    env character varying(256) NOT NULL,
    policy character varying(256),
    "validTime" timestamp with time zone,
    "desc" character varying(256),
    percentage integer NOT NULL,
    target character varying(256),
    isdt character varying(256) NOT NULL,
    isline character varying(256) NOT NULL,
    product character varying(256)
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

COMMENT ON COLUMN public.api_ptms_job.params IS '比对参数';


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

COMMENT ON COLUMN public.api_ptms_job."group" IS '任务分组';


--
-- Name: COLUMN api_ptms_job.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job.creator_id IS '创建人';


--
-- Name: COLUMN api_ptms_job.cases; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job.cases IS '执行用例';


--
-- Name: COLUMN api_ptms_job.env; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job.env IS '执行环境';


--
-- Name: COLUMN api_ptms_job.policy; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job.policy IS '执行策略';


--
-- Name: COLUMN api_ptms_job."validTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job."validTime" IS '生效时间';


--
-- Name: COLUMN api_ptms_job."desc"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job."desc" IS '任务描述';


--
-- Name: COLUMN api_ptms_job.percentage; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job.percentage IS '执行进度';


--
-- Name: COLUMN api_ptms_job.target; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job.target IS '目标路径';


--
-- Name: COLUMN api_ptms_job.isdt; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job.isdt IS '是否动态比对';


--
-- Name: COLUMN api_ptms_job.isline; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job.isline IS '是否按行匹配';


--
-- Name: COLUMN api_ptms_job.product; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job.product IS '产品参数';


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
    creator_id bigint,
    job_id bigint NOT NULL,
    "endTime" timestamp with time zone,
    detail text NOT NULL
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
-- Name: COLUMN api_ptms_joblog.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_joblog.creator_id IS '创建人';


--
-- Name: COLUMN api_ptms_joblog.job_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_joblog.job_id IS '定时任务';


--
-- Name: COLUMN api_ptms_joblog."endTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_joblog."endTime" IS '结束时间';


--
-- Name: COLUMN api_ptms_joblog.detail; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_joblog.detail IS '详细日志';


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
    name character varying(256) NOT NULL,
    type character varying(256),
    tshark character varying(256),
    length integer,
    "desc" character varying(256),
    istl character varying(256) NOT NULL,
    issx character varying(256) NOT NULL,
    creator_id bigint,
    protocol_id bigint NOT NULL,
    demo text,
    sdx character varying(256),
    isjx character varying(256) NOT NULL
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
-- Name: COLUMN api_ptms_protocol_field.demo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_field.demo IS '字段示例';


--
-- Name: COLUMN api_ptms_protocol_field.sdx; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_field.sdx IS '字段别名';


--
-- Name: COLUMN api_ptms_protocol_field.isjx; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_protocol_field.isjx IS '是否解析';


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
    name character varying(256) NOT NULL,
    type character varying(256),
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
    rule character varying(256)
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

COMMENT ON COLUMN public.api_ptms_testcase.expect IS '期望值';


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
-- Name: COLUMN api_ptms_testcase.rule; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testcase.rule IS 'Rule路径';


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
    icon character varying(64) NOT NULL,
    name character varying(64) NOT NULL,
    type character varying(64) NOT NULL,
    link character varying(64),
    path character varying(128) NOT NULL,
    component character varying(128),
    cache character varying(32) NOT NULL,
    visible character varying(32) NOT NULL,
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
    title character varying(64) NOT NULL,
    type character varying(32) NOT NULL,
    content text,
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
-- Name: COLUMN api_system_notice.title; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_notice.title IS '公告标题';


--
-- Name: COLUMN api_system_notice.type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_notice.type IS '公告类型';


--
-- Name: COLUMN api_system_notice.content; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_notice.content IS '公告内容';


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
-- Name: api_ptms_testlog id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_testlog ALTER COLUMN id SET DEFAULT nextval('public.api_ptms_caselog_id_seq'::regclass);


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

COPY public.api_ptms_job (id, "createTime", "updateTime", modifier, dept_belong_id, status, sort, "searchValue", params, remark, name, "group", creator_id, cases, env, policy, "validTime", "desc", percentage, target, isdt, isline, product) FROM stdin;
4	2022-08-08 08:35:33.167605+08	2022-08-08 08:35:33.167605+08	1	\N	0	1	\N	ss	s	b	1	1	s	s	\N	2022-08-08 08:35:33.167605+08	\N	0		0	0	\N
8	2022-08-09 15:55:50.806534+08	2022-08-09 15:55:50.806534+08	1	\N	0	1	\N	11111	4444	aaaaa	0	1	22222	33333	\N	2022-08-09 15:55:50.806534+08	\N	0		0	0	\N
3	2022-08-05 20:14:21.287338+08	2022-08-13 14:57:48.331654+08	1	\N	0	1	\N	a	a	a	0	1	a	a	\N	2022-08-05 20:14:21.287338+08	\N	0		Y	N	\N
\.


--
-- Data for Name: api_ptms_joblog; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_ptms_joblog (id, "createTime", "updateTime", modifier, dept_belong_id, status, sort, "searchValue", params, remark, creator_id, job_id, "endTime", detail) FROM stdin;
1	\N	\N	\N	\N	0	\N	\N	\N	fsdfsdfdds	\N	3	\N	
\.


--
-- Data for Name: api_ptms_protocol_field; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_ptms_protocol_field (id, "createTime", "updateTime", modifier, dept_belong_id, status, sort, "searchValue", params, remark, name, type, tshark, length, "desc", istl, issx, creator_id, protocol_id, demo, sdx, isjx) FROM stdin;
139	2022-08-15 10:05:22.106705+08	2022-08-15 10:05:22.106705+08	\N	\N	0	1	\N	\N	hgjg	rdpcdsdf	INT	ssfsfdsfs	10	s	N	N	\N	341	sfsf	rdpssss	Y
140	2022-08-15 10:05:22.125449+08	2022-08-15 10:05:22.126444+08	\N	\N	0	1	\N	\N	kjhkhhhh	rdpcsscs	BIGINT	stest	11	是	Y	Y	\N	341	sfdsh	rdpssss	Y
\.


--
-- Data for Name: api_ptms_protocol_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_ptms_protocol_type (id, "createTime", "updateTime", modifier, dept_belong_id, status, sort, "searchValue", params, remark, name, type, "desc", creator_id) FROM stdin;
341	2022-08-05 14:16:01.907858+08	2022-08-05 14:16:01.910815+08	\N	\N	0	1	\N	\N	A	rdp	rdpssss	12	\N
342	2022-08-05 14:16:01.925601+08	2022-08-05 14:16:01.927598+08	\N	\N	0	1	\N	\N	B	rdp2	rdpssss2	34	\N
343	2022-08-05 21:05:37.971443+08	2022-08-05 21:05:37.973404+08	\N	\N	0	1	\N	\N	10	meta_rdp_001	rdp	rdpssss	\N
344	2022-08-05 21:05:37.987369+08	2022-08-05 21:05:37.988365+08	\N	\N	0	1	\N	\N	11	meta_rdp_002	rdp	rdpssss	\N
345	2022-08-15 07:53:48.929865+08	2022-08-15 07:53:48.935732+08	\N	\N	0	1	\N	\N	s	rdp3	rdpssss	是否是否是	\N
346	2022-08-15 07:53:48.948734+08	2022-08-15 07:53:48.950696+08	\N	\N	1	1	\N	\N	是	rdp4	rdpssss	收费收费的	\N
\.


--
-- Data for Name: api_ptms_testcase; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_ptms_testcase (id, "createTime", "updateTime", modifier, dept_belong_id, status, sort, "searchValue", params, remark, pcap, expect, creator_id, field_id, number, rule) FROM stdin;
1	2022-08-05 15:38:53.112122+08	2022-08-05 15:51:20.118759+08	1	\N	0	1	\N	\N	a	a	a	1	118	a	a
\.


--
-- Data for Name: api_ptms_testlog; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_ptms_testlog (id, "createTime", "updateTime", modifier, dept_belong_id, status, sort, "searchValue", params, remark, actual, detail, creator_id, testcase_id, joblog_id, "endTime", "startTime") FROM stdin;
1	\N	\N	\N	\N	0	\N	\N	\N	\N	afsfsdsf	sfsdadas	1	1	1	\N	\N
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

COPY public.api_system_dept (id, "createTime", "updateTime", modifier, dept_belong_id, status, sort, "searchValue", params, remark, name, owner, phone, email, creator_id, parent_id) FROM stdin;
1	\N	\N	\N	\N	0	\N	\N	\N	\N	天元特通	\N	\N	\N	\N	\N
2	2022-08-03 09:23:44.63045+08	2022-08-03 09:23:44.631415+08	1	2	0	1	\N	\N	\N	产品测试	\N	\N	\N	1	1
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
8	2022-08-02 19:44:31.076597+08	2022-08-09 18:05:08.769059+08	1	\N	0	1	\N	\N	未执行状态	sys_job_status	\N	t	未执行	0	\N	default	1
9	2022-08-02 19:47:42.40827+08	2022-08-09 18:05:34.25321+08	1	\N	0	2	\N	\N	执行中状态	sys_job_status	\N	t	执行中	1	\N	primary	1
30	2022-08-09 18:17:46.284743+08	2022-08-09 18:17:57.02881+08	1	\N	0	4	\N	\N	阻塞状态	sys_job_status	\N	t	阻塞	3	\N	warning	1
31	2022-08-09 18:18:21.49761+08	2022-08-09 18:18:21.49761+08	1	\N	0	5	\N	\N	失败状态	sys_job_status	\N	t	失败	4	\N	danger	1
12	2022-08-02 19:50:49.555272+08	2022-08-09 18:23:03.310591+08	1	\N	0	2	\N	\N	规则测试	sys_job_group	\N	t	规则测试	1	\N	success	1
10	2022-08-02 19:48:24.872991+08	2022-08-13 17:36:25.931679+08	1	\N	0	3	\N	\N	完成状态	sys_job_status	\N	t	成功	2	\N	success	1
11	2022-08-02 19:50:15.482021+08	2022-08-09 18:22:12.642476+08	1	\N	0	1	\N	\N	解析测试	sys_job_group	plain	t	解析测试	0	\N	primary	1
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
57	2022-08-03 20:25:23.396892+08	2022-08-03 20:25:23.396892+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
58	2022-08-03 20:49:42.632352+08	2022-08-03 20:49:42.632352+08	\N	2	0	1	\N	\N	\N	test01	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	2
59	2022-08-04 13:55:34.9412+08	2022-08-04 13:55:34.9412+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
60	2022-08-04 14:58:02.427739+08	2022-08-04 14:58:02.427739+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
61	2022-08-04 15:58:51.561692+08	2022-08-04 15:58:51.561692+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
62	2022-08-04 16:39:43.504145+08	2022-08-04 16:39:43.504145+08	\N	2	0	1	\N	\N	\N	test01	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	2
63	2022-08-04 16:57:18.780071+08	2022-08-04 16:57:18.780071+08	\N	2	0	1	\N	\N	\N	test01	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	2
64	2022-08-04 16:59:31.628174+08	2022-08-04 16:59:31.628174+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
65	2022-08-04 17:44:25.565218+08	2022-08-04 17:44:25.565218+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
66	2022-08-04 17:44:47.710335+08	2022-08-04 17:44:47.710335+08	\N	2	0	1	\N	\N	\N	test01	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	2
67	2022-08-04 18:00:51.460226+08	2022-08-04 18:00:51.460226+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
68	2022-08-04 18:02:58.915549+08	2022-08-04 18:02:58.915549+08	\N	2	0	1	\N	\N	\N	test01	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	2
69	2022-08-04 19:13:14.654886+08	2022-08-04 19:13:14.654886+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
70	2022-08-04 20:15:55.852163+08	2022-08-04 20:15:55.852163+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
71	2022-08-05 09:29:19.999914+08	2022-08-05 09:29:19.999914+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
72	2022-08-05 10:31:57.438072+08	2022-08-05 10:31:57.438072+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
73	2022-08-05 11:33:48.19941+08	2022-08-05 11:33:48.19941+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
74	2022-08-05 12:46:05.514218+08	2022-08-05 12:46:05.514218+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
75	2022-08-05 13:49:29.920708+08	2022-08-05 13:49:29.920708+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
76	2022-08-05 14:50:18.320281+08	2022-08-05 14:50:18.320281+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
77	2022-08-05 15:51:11.588043+08	2022-08-05 15:51:11.588043+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
78	2022-08-05 16:12:21.456795+08	2022-08-05 16:12:21.456795+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
79	2022-08-05 17:10:45.481672+08	2022-08-05 17:10:45.482669+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
80	2022-08-05 18:15:30.775276+08	2022-08-05 18:15:30.775276+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
81	2022-08-05 19:29:13.262605+08	2022-08-05 19:29:13.262605+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
82	2022-08-05 20:59:37.196549+08	2022-08-05 20:59:37.196549+08	\N	2	0	1	\N	\N	\N	test01	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	2
83	2022-08-05 21:04:12.554595+08	2022-08-05 21:04:12.554595+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
84	2022-08-06 10:59:04.386412+08	2022-08-06 10:59:04.386412+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1
85	2022-08-06 12:35:16.28528+08	2022-08-06 12:35:16.28528+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10												1	1
86	2022-08-06 13:36:19.450557+08	2022-08-06 13:36:19.450557+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10												1	1
87	2022-08-06 14:39:34.687021+08	2022-08-06 14:39:34.687021+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10												1	1
88	2022-08-06 15:39:49.185306+08	2022-08-06 15:39:49.185306+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10												1	1
89	2022-08-06 16:47:38.97159+08	2022-08-06 16:47:38.97159+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10												1	1
90	2022-08-08 08:04:02.434691+08	2022-08-08 08:04:02.434691+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
91	2022-08-08 09:04:14.213329+08	2022-08-08 09:04:14.213329+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
92	2022-08-08 10:47:37.120907+08	2022-08-08 10:47:37.120907+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
93	2022-08-08 13:39:39.961857+08	2022-08-08 13:39:39.961857+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
94	2022-08-08 14:39:59.469699+08	2022-08-08 14:39:59.469699+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
95	2022-08-08 15:57:47.519027+08	2022-08-08 15:57:47.519027+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
96	2022-08-08 16:57:57.435155+08	2022-08-08 16:57:57.435155+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
97	2022-08-09 09:50:37.719373+08	2022-08-09 09:50:37.719373+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
98	2022-08-09 10:55:53.70203+08	2022-08-09 10:55:53.70203+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
99	2022-08-09 13:52:28.363802+08	2022-08-09 13:52:28.363802+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
100	2022-08-09 14:53:05.540566+08	2022-08-09 14:53:05.540566+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
101	2022-08-09 15:53:13.218691+08	2022-08-09 15:53:13.218691+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
102	2022-08-09 17:15:26.650788+08	2022-08-09 17:15:26.650788+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
103	2022-08-09 18:16:23.902635+08	2022-08-09 18:16:23.902635+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
104	2022-08-10 20:43:08.186914+08	2022-08-10 20:43:08.186914+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
105	2022-08-11 09:24:37.745616+08	2022-08-11 09:24:37.745616+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
106	2022-08-12 14:06:50.253175+08	2022-08-12 14:06:50.253175+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
107	2022-08-13 13:57:08.827585+08	2022-08-13 13:57:08.827585+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
108	2022-08-13 14:57:28.165917+08	2022-08-13 14:57:28.165917+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
109	2022-08-13 17:17:24.742957+08	2022-08-13 17:17:24.742957+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
110	2022-08-15 07:49:32.906481+08	2022-08-15 07:49:32.906481+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
111	2022-08-15 08:52:24.298298+08	2022-08-15 08:52:24.298298+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
112	2022-08-15 09:11:34.835045+08	2022-08-15 09:11:34.835045+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
113	2022-08-15 11:01:52.46656+08	2022-08-15 11:01:52.46656+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
114	2022-08-15 13:41:33.030043+08	2022-08-15 13:41:33.030043+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
115	2022-08-15 13:50:59.92584+08	2022-08-15 13:50:59.92584+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
116	2022-08-15 15:29:27.625482+08	2022-08-15 15:29:27.625482+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
117	2022-08-15 16:54:07.77721+08	2022-08-15 16:54:07.77721+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
118	2022-08-15 17:55:47.934204+08	2022-08-15 17:55:47.934204+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
119	2022-08-15 18:57:24.942851+08	2022-08-15 18:57:24.943356+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
120	2022-08-16 10:34:57.845834+08	2022-08-16 10:34:57.845834+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
121	2022-08-16 17:06:03.070965+08	2022-08-16 17:06:03.070965+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
122	2022-08-16 20:55:57.722283+08	2022-08-16 20:55:57.722283+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
123	2022-08-17 09:16:23.781059+08	2022-08-17 09:16:23.781563+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
124	2022-08-17 10:47:44.445404+08	2022-08-17 10:47:44.445404+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
125	2022-08-17 11:48:20.062435+08	2022-08-17 11:48:20.062435+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
126	2022-08-17 13:44:21.304323+08	2022-08-17 13:44:21.304323+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
127	2022-08-17 14:50:17.943499+08	2022-08-17 14:50:17.943499+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
128	2022-08-17 18:01:28.020906+08	2022-08-17 18:01:28.020906+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
129	2022-08-17 20:42:27.951109+08	2022-08-17 20:42:27.951109+08	\N	2	0	1	\N	\N	\N	test01	127.0.0.1	PC / Windows 10 / Edge 104.0.1293	Edge 104.0.1293	Windows 10												1	2
130	2022-08-17 20:43:02.683899+08	2022-08-17 20:43:02.683899+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
131	2022-08-18 11:38:50.145234+08	2022-08-18 11:38:50.145234+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
132	2022-08-18 13:45:02.743008+08	2022-08-18 13:45:02.743008+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
133	2022-08-18 14:47:16.56139+08	2022-08-18 14:47:16.56139+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
134	2022-08-18 15:50:08.02647+08	2022-08-18 15:50:08.02647+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
135	2022-08-18 17:21:17.195818+08	2022-08-18 17:21:17.195818+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
136	2022-08-18 19:18:46.289788+08	2022-08-18 19:18:46.289788+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
137	2022-08-19 09:29:33.045427+08	2022-08-19 09:29:33.045427+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
138	2022-08-19 11:03:32.987483+08	2022-08-19 11:03:32.987483+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
139	2022-08-19 11:03:45.058031+08	2022-08-19 11:03:45.058031+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
140	2022-08-19 11:30:57.812274+08	2022-08-19 11:30:57.812274+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Edge 104.0.1293	Edge 104.0.1293	Windows 10												1	1
141	2022-08-19 11:55:46.104692+08	2022-08-19 11:55:46.104692+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Edge 104.0.1293	Edge 104.0.1293	Windows 10												1	1
142	2022-08-19 13:48:15.361416+08	2022-08-19 13:48:15.361416+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Edge 104.0.1293	Edge 104.0.1293	Windows 10												1	1
143	2022-08-19 13:48:29.496316+08	2022-08-19 13:48:29.496316+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
144	2022-08-19 13:58:51.609817+08	2022-08-19 13:58:51.609817+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
145	2022-08-19 14:02:20.572194+08	2022-08-19 14:02:20.572194+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
146	2022-08-19 14:02:34.003729+08	2022-08-19 14:02:34.003729+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Edge 104.0.1293	Edge 104.0.1293	Windows 10												1	1
147	2022-08-19 14:16:09.487808+08	2022-08-19 14:16:09.487808+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Edge 104.0.1293	Edge 104.0.1293	Windows 10												1	1
148	2022-08-19 14:16:16.218639+08	2022-08-19 14:16:16.218639+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
149	2022-08-19 14:25:57.328829+08	2022-08-19 14:25:57.328829+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
150	2022-08-19 14:26:15.321578+08	2022-08-19 14:26:15.321578+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Edge 104.0.1293	Edge 104.0.1293	Windows 10												1	1
151	2022-08-19 14:27:04.388116+08	2022-08-19 14:27:04.388116+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
152	2022-08-19 14:27:15.686413+08	2022-08-19 14:27:15.686413+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
153	2022-08-19 14:40:24.472716+08	2022-08-19 14:40:24.472716+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
154	2022-08-19 14:40:34.234946+08	2022-08-19 14:40:34.234946+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Edge 104.0.1293	Edge 104.0.1293	Windows 10												1	1
155	2022-08-19 14:44:17.634443+08	2022-08-19 14:44:17.634443+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
156	2022-08-19 14:44:23.828496+08	2022-08-19 14:44:23.828496+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Edge 104.0.1293	Edge 104.0.1293	Windows 10												1	1
157	2022-08-19 14:47:12.524831+08	2022-08-19 14:47:12.524831+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
158	2022-08-19 14:56:12.464673+08	2022-08-19 14:56:12.464673+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
159	2022-08-19 14:56:20.095925+08	2022-08-19 14:56:20.095925+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Edge 104.0.1293	Edge 104.0.1293	Windows 10												1	1
160	2022-08-19 16:00:16.382507+08	2022-08-19 16:00:16.382507+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Edge 104.0.1293	Edge 104.0.1293	Windows 10												1	1
161	2022-08-19 16:00:21.642002+08	2022-08-19 16:00:21.642002+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
162	2022-08-19 16:02:53.809985+08	2022-08-19 16:02:53.809985+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
163	2022-08-19 16:13:02.225683+08	2022-08-19 16:13:02.226681+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
164	2022-08-19 16:16:35.380989+08	2022-08-19 16:16:35.38198+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
165	2022-08-19 16:20:02.827208+08	2022-08-19 16:20:02.827208+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
166	2022-08-20 09:57:13.471249+08	2022-08-20 09:57:13.471249+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
167	2022-08-20 11:53:12.202784+08	2022-08-20 11:53:12.202784+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
168	2022-08-20 14:24:16.916157+08	2022-08-20 14:24:16.916157+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
169	2022-08-20 17:13:12.327327+08	2022-08-20 17:13:12.327327+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
170	2022-08-20 17:13:49.221727+08	2022-08-20 17:13:49.221727+08	\N	\N	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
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
58	2022-08-03 17:28:42.433305+08	2022-08-03 17:28:42.433305+08	1	\N	0	1	\N	\N	\N	#	用例查询	F	1		\N	0	0	\N	ptms:testcase:query	\N	\N	1	12
61	2022-08-03 17:31:14.213793+08	2022-08-03 17:31:14.213793+08	1	\N	0	4	\N	\N	\N	#	用例删除	F	1		\N	0	0	\N	ptms:testcase:remove	\N	\N	1	12
64	2022-08-03 17:34:32.341144+08	2022-08-03 17:34:32.341144+08	1	\N	0	1	\N	\N	\N	#	任务查询	F	1		\N	0	0	\N	ptms:job:query	\N	\N	1	13
67	2022-08-03 17:36:31.927643+08	2022-08-03 17:36:31.927643+08	1	\N	0	4	\N	\N	\N	#	任务删除	F	1		\N	0	0	\N	ptms:job:remove	\N	\N	1	13
38	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	岗位导出	F	1		\N	0	0	\N	system:post:export	\N	\N	1	6
39	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	字典查询	F	1		\N	0	0	\N	system:dict:query	\N	\N	1	7
40	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	字典新增	F	1		\N	0	0	\N	system:dict:add	\N	\N	1	7
41	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	字典修改	F	1		\N	0	0	\N	system:dict:edit	\N	\N	1	7
59	2022-08-03 17:29:26.400538+08	2022-08-03 17:29:26.400538+08	1	\N	0	2	\N	\N	\N	#	用例新增	F	1		\N	0	0	\N	ptms:testcase:add	\N	\N	1	12
62	2022-08-03 17:31:54.768302+08	2022-08-03 17:32:33.076997+08	1	\N	0	5	\N	\N	\N	#	用例导入	F	1		\N	0	0	\N	ptms:testcase:import	\N	\N	1	12
65	2022-08-03 17:35:01.934444+08	2022-08-03 17:35:01.934444+08	1	\N	0	2	\N	\N	\N	#	任务新增	F	1		\N	0	0	\N	ptms:job:add	\N	\N	1	13
14	2022-08-03 09:17:24.9747+08	2022-08-03 10:23:58.478729+08	1	1	0	1	\N	\N	\N	#	用户查询	F	1		\N	0	0	\N	system:user:query	\N	\N	1	2
15	2022-08-03 09:29:24.548782+08	2022-08-03 09:29:24.548782+08	1	1	0	1	\N	\N	\N	#	用户新增	F	1		\N	0	0	\N	system:user:add	\N	\N	1	2
12	2022-08-02 20:07:46.945116+08	2022-08-09 09:51:57.946304+08	1	1	0	2	\N	\N	\N	tree-table	用例管理	C	1	testcase	ptms/testcase/index	0	0	\N	ptms:testcase:list	\N	\N	1	10
13	2022-08-02 20:08:57.117645+08	2022-08-09 09:52:05.431686+08	1	1	0	3	\N	\N	\N	redis-list	任务管理	C	1	job	ptms/job/index	0	0	\N	ptms:job:list	\N	\N	1	10
16	2022-08-03 09:30:11.49202+08	2022-08-03 09:30:46.973129+08	1	1	0	3	\N	\N	\N	#	用户修改	F	1		\N	0	0	\N	system:user:edit	\N	\N	1	2
11	2022-08-02 20:03:21.660225+08	2022-08-09 10:04:03.067265+08	1	1	0	1	\N	\N	\N	edit	协议管理	C	1	protocol	ptms/protocol/index	0	0		ptms:protocol:list	\N	\N	1	10
17	2022-08-03 09:31:16.08244+08	2022-08-03 09:31:16.08244+08	1	1	0	2	\N	\N	\N	#	用户删除	F	1		\N	0	0	\N	system:user:remove	\N	\N	1	2
18	2022-08-03 15:19:36.2738+08	2022-08-03 15:19:36.2738+08	1	1	0	1	\N	\N	\N	#	用户导出	F	1		\N	0	0	\N	system:user:export	\N	\N	1	2
19	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	用户导入	F	1		\N	0	0	\N	system:user:import	\N	\N	1	2
20	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	重置密码	F	1		\N	0	0	\N	system:user:resetPwd	\N	\N	1	2
21	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	角色查询	F	1		\N	0	0	\N	system:role:query	\N	\N	1	3
22	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	角色新增	F	1		\N	0	0	\N	system:role:add	\N	\N	1	3
23	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	角色修改	F	1		\N	0	0	\N	system:role:edit	\N	\N	1	3
24	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	角色删除	F	1		\N	0	0	\N	system:role:remove	\N	\N	1	3
25	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	角色导出	F	1		\N	0	0	\N	system:role:export	\N	\N	1	3
26	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	菜单查询	F	1		\N	0	0	\N	system:menu:query	\N	\N	1	4
27	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	菜单新增	F	1		\N	0	0	\N	system:menu:add	\N	\N	1	4
28	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	菜单修改	F	1		\N	0	0	\N	system:menu:edit	\N	\N	1	4
29	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	菜单删除	F	1		\N	0	0	\N	system:menu:remove	\N	\N	1	4
30	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	部门查询	F	1		\N	0	0	\N	system:dept:query	\N	\N	1	5
31	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	部门新增	F	1		\N	0	0	\N	system:dept:add	\N	\N	1	5
32	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	部门修改	F	1		\N	0	0	\N	system:dept:edit	\N	\N	1	5
33	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	部门删除	F	1		\N	0	0	\N	system:dept:remove	\N	\N	1	5
34	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	岗位查询	F	1		\N	0	0	\N	system:post:query	\N	\N	1	6
35	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	岗位新增	F	1		\N	0	0	\N	system:post:add	\N	\N	1	6
36	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	岗位修改	F	1		\N	0	0	\N	system:post:edit	\N	\N	1	6
37	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	岗位删除	F	1		\N	0	0	\N	system:post:remove	\N	\N	1	6
42	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	字典删除	F	1		\N	0	0	\N	system:dict:remove	\N	\N	1	7
43	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	字典导出	F	1		\N	0	0	\N	system:dict:export	\N	\N	1	7
44	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	参数查询	F	1		\N	0	0	\N	system:config:query	\N	\N	1	8
45	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	参数新增	F	1		\N	0	0	\N	system:config:add	\N	\N	1	8
46	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	参数修改	F	1		\N	0	0	\N	system:config:edit	\N	\N	1	8
47	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	参数删除	F	1		\N	0	0	\N	system:config:remove	\N	\N	1	8
72	2022-08-09 14:21:17.211007+08	2022-08-09 14:51:35.483649+08	1	\N	0	4	\N	\N	\N	link	日志管理	C	1	log	ptms/log/index	0	0	\N	ptms:log:list	\N	\N	1	10
48	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	参数导出	F	1		\N	0	0	\N	system:config:export	\N	\N	1	8
49	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	公告查询	F	1		\N	0	0	\N	system:notice:query	\N	\N	1	9
50	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	公告新增	F	1		\N	0	0	\N	system:notice:add	\N	\N	1	9
51	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	公告新增	F	1		\N	0	0	\N	system:notice:add	\N	\N	1	9
52	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	公告修改	F	1		\N	0	0	\N	system:notice:edit	\N	\N	1	9
53	2022-08-03 15:25:20.020143+08	2022-08-03 15:25:20.020143+08	1	1	0	1	\N	\N	\N	#	公告删除	F	1		\N	0	0	\N	system:notice:remove	\N	\N	1	9
54	2022-08-03 16:13:59.319+08	2022-08-03 16:13:59.319+08	1	1	0	1	\N	\N	\N	#	协议查询	F	1		\N	0	0	\N	ptms:protocol:query	\N	\N	1	11
55	2022-08-03 16:14:52.624392+08	2022-08-03 16:14:52.624392+08	1	1	0	2	\N	\N	\N	#	协议新增	F	1		\N	0	0	\N	ptms:protocol:add	\N	\N	1	11
56	2022-08-03 16:15:27.133495+08	2022-08-03 16:15:27.133495+08	1	1	0	3	\N	\N	\N	#	协议修改	F	1		\N	0	0	\N	ptms:protocol:edit	\N	\N	1	11
57	2022-08-03 16:16:10.056048+08	2022-08-03 16:16:10.057046+08	1	1	0	4	\N	\N	\N	#	协议删除	F	1		\N	0	0	\N	ptms:protocol:remove	\N	\N	1	11
60	2022-08-03 17:30:18.10733+08	2022-08-03 17:30:18.10733+08	1	\N	0	3	\N	\N	\N	#	用例修改	F	1		\N	0	0	\N	ptms:testcase:edit	\N	\N	1	12
63	2022-08-03 17:33:05.206817+08	2022-08-03 17:33:05.206817+08	1	\N	0	6	\N	\N	\N	#	用例导出	F	1		\N	0	0	\N	ptms:testcase:export	\N	\N	1	12
66	2022-08-03 17:35:49.240363+08	2022-08-03 17:35:49.240363+08	1	\N	0	3	\N	\N	\N	#	任务修改	F	1		\N	0	0	\N	ptms:job:edit	\N	\N	1	13
76	2022-08-20 14:48:35.242109+08	2022-08-20 14:48:35.242109+08	1	\N	0	1	\N	\N	\N	online	在线用户	C	1	online	monitor/online/index	0	0		monitor:online:list	\N	\N	1	73
77	2022-08-20 14:49:50.531413+08	2022-08-20 14:49:50.531413+08	1	\N	0	2	\N	\N	\N	druid	数据监控	C	1	druid	monitor/druid/index	0	0		monitor:druid:list	\N	\N	1	73
78	2022-08-20 14:50:42.890699+08	2022-08-20 14:50:42.890699+08	1	\N	0	2	\N	\N	\N	server	服务监控	C	1	server	monitor/server/index	0	0		monitor:server:list	\N	\N	1	73
79	2022-08-20 14:51:32.409832+08	2022-08-20 15:08:00.861897+08	1	\N	0	3	\N	\N	\N	redis	缓存监控	C	1	cache	monitor/cache/index	0	0		monitor:cache:list	\N	\N	1	73
80	2022-08-20 14:52:32.339391+08	2022-08-20 15:08:10.842963+08	1	\N	0	4	\N	\N	\N	redis-list	缓存列表	C	1	cacheList	monitor/cache/list	0	0		monitor:cache:list	\N	\N	1	73
73	2022-08-20 12:05:57.522662+08	2022-08-20 12:05:57.522662+08	1	\N	0	2	\N	\N	\N	monitor	系统监控	M	1	/monitor	Layout	0	0		\N	\N	\N	1	\N
81	2022-08-20 17:15:30.779342+08	2022-08-20 17:15:30.779342+08	1	\N	0	1	\N	\N	\N	edit	日志管理	M	1	log	Layout	0	0	\N	\N	\N	\N	1	73
82	2022-08-20 17:17:02.4132+08	2022-08-20 17:17:02.4132+08	1	\N	0	1	\N	\N	\N	form	操作日志	C	1	operlog	monitor/operlog/index	0	0	\N	monitor:operlog:list	\N	\N	1	81
83	2022-08-20 17:17:51.846962+08	2022-08-20 17:17:51.846962+08	1	\N	0	2	\N	\N	\N	logininfor	登录日志	C	1	logininfor	monitor/logininfor/index	0	0	\N	monitor:logininfor:list	\N	\N	1	81
\.


--
-- Data for Name: api_system_notice; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_notice (id, "createTime", "updateTime", modifier, dept_belong_id, status, sort, "searchValue", params, remark, title, type, content, creator_id) FROM stdin;
1	2022-08-19 10:25:26.413789+08	2022-08-19 10:25:26.413789+08	1	\N	0	1	\N	\N	\N	sfsfds	1	sfsfdsdfs	1
2	2022-08-19 10:25:38.904428+08	2022-08-19 10:25:43.209764+08	1	\N	1	1	\N	\N	\N	ccd	2	xcvxvxvxcv	1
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
1038	2022-08-09 15:55:57.065041+08	2022-08-09 15:55:57.065041+08	\N	\N	0	1	\N	\N	\N	定时任务表	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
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
326	2022-08-03 20:57:43.951034+08	2022-08-03 20:57:43.988309+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': 'date', 'istl': '1', 'issx': '1', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
361	2022-08-04 16:57:17.925969+08	2022-08-04 16:57:18.788049+08	\N	2	True	1	\N	\N	\N		/system/login	{'username': 'test01', 'password': '***********', 'captcha': 'deqj', 'id': 88}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	2
399	2022-08-04 17:02:24.913692+08	2022-08-04 17:02:24.944432+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '36', 'type': '36', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
437	2022-08-04 17:07:18.555841+08	2022-08-04 17:07:18.598725+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '74', 'type': '74', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
475	2022-08-04 17:11:15.511174+08	2022-08-04 17:11:15.542417+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '111', 'type': '111', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
513	2022-08-04 17:14:58.032832+08	2022-08-04 17:14:58.063784+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '149', 'type': '149', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
551	2022-08-04 17:19:22.88585+08	2022-08-04 17:19:22.917057+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '187', 'type': '187', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
589	2022-08-04 17:22:54.00676+08	2022-08-04 17:22:54.043661+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'adsfdsf', 'type': 'a', 'status': '0', 'remark': 'a'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
627	2022-08-04 17:27:05.743809+08	2022-08-04 17:27:05.778297+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '330', 'type': '330', 'status': '0', 'remark': '330'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
664	2022-08-04 17:46:19.950393+08	2022-08-04 17:46:19.981942+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '41234123412342342345353453252352353252353245325232', 'type': '234523523523455555555555555555555555555555555555555555523452345', 'status': '0', 'remark': '2345235234444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
695	2022-08-04 17:54:59.4415+08	2022-08-04 17:54:59.491403+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '20', 'sdx': '20', 'type': '20', 'length': '20', 'tshark': '20', 'desc': '20', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
732	2022-08-04 18:09:52.844105+08	2022-08-04 18:09:52.880971+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '37', 'sdx': '37', 'type': '37', 'length': '37', 'tshark': '37', 'desc': '37', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
769	2022-08-04 18:16:18.880887+08	2022-08-04 18:16:18.956683+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '71', 'sdx': '71', 'type': '71', 'length': '71', 'tshark': '71', 'desc': '71', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
805	2022-08-04 19:13:26.889691+08	2022-08-04 19:13:26.904654+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/importData	{'updateSupport': ''}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “POST” 不被允许。', code='method_not_allowed')}	1
840	2022-08-04 20:53:01.423377+08	2022-08-04 20:55:37.576594+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "'gbk' codec can't decode byte 0xa2 in position 50: illegal multibyte sequence"}	1
869	2022-08-05 11:47:17.972957+08	2022-08-05 11:47:18.037781+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/183/	{}	DELETE	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
905	2022-08-05 14:50:35.199029+08	2022-08-05 14:50:44.629949+08	\N	\N	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
931	2022-08-05 16:39:42.020412+08	2022-08-05 16:39:43.3611+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  null value in column "field_id" of relation "api_ptms_testcase" violates not-null constraint\\nDETAIL:  失败, 行包含(16, 2022-08-05 16:39:43.299264+08, 2022-08-05 16:39:43.299264+08, null, null, 0, 1, null, null, null, null, null, null, null, , null).\\n'}	1
955	2022-08-05 17:16:31.617426+08	2022-08-05 17:16:32.492337+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'Cannot assign "118": "TestCase.field" must be a "ProtocolField" instance.'}	1
974	2022-08-08 08:04:01.954262+08	2022-08-08 08:04:02.444664+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'jsyo', 'id': 133}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
79	2022-08-02 20:08:57.087935+08	2022-08-02 20:14:47.696496+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
153	2022-08-03 10:22:05.192242+08	2022-08-03 10:22:05.665694+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'prup', 'id': 43}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
251	2022-08-03 16:15:27.104575+08	2022-08-03 16:15:27.14556+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议修改', 'type': 'F', 'sort': 3, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:edit'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
191	2022-08-03 14:29:34.447222+08	2022-08-03 14:29:34.499085+08	\N	\N	True	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'field_id': 2, 'pcap': 'a', 'expect': 'a', 'status': '0', 'remark': 'a', 'number': 'a', 'target': 'a'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
362	2022-08-04 16:58:18.372201+08	2022-08-04 16:58:18.42206+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '2', 'type': '2', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
229	2022-08-03 16:13:23.884097+08	2022-08-03 16:13:23.952724+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(34)" 已经存在\\n'}	1
289	2022-08-03 17:29:48.488295+08	2022-08-03 17:29:48.510252+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'a', 'type': 'a', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '协议名称必须唯一'}	1
514	2022-08-04 17:15:03.298623+08	2022-08-04 17:15:03.329539+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '150', 'type': '150', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
327	2022-08-03 20:58:45.341962+08	2022-08-03 20:58:45.376524+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': 'host', 'istl': 'N', 'issx': 'N', 'sort': 3, 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
400	2022-08-04 17:02:29.925351+08	2022-08-04 17:02:29.955423+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '37', 'type': '37', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
696	2022-08-04 17:55:09.226744+08	2022-08-04 17:55:09.268633+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '21', 'sdx': '21', 'type': '21', 'length': '21', 'tshark': '21', 'desc': '21', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
438	2022-08-04 17:07:24.24055+08	2022-08-04 17:07:24.284189+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '75', 'type': '75', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
552	2022-08-04 17:19:29.768461+08	2022-08-04 17:19:29.799377+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '188', 'type': '188', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
476	2022-08-04 17:11:20.155014+08	2022-08-04 17:11:20.185772+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '112', 'type': '112', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
932	2022-08-05 16:40:19.981276+08	2022-08-05 16:41:52.976835+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  null value in column "field_id" of relation "api_ptms_testcase" violates not-null constraint\\nDETAIL:  失败, 行包含(17, 2022-08-05 16:41:52.932436+08, 2022-08-05 16:41:52.932436+08, null, null, 0, 1, null, null, null, null, null, null, null, , null).\\n'}	1
590	2022-08-04 17:22:55.310484+08	2022-08-04 17:22:55.351524+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '219', 'type': '219', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
733	2022-08-04 18:10:03.972911+08	2022-08-04 18:10:04.011807+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '38', 'sdx': '38', 'type': '38', 'length': '38', 'tshark': '38', 'desc': '38', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
628	2022-08-04 17:27:13.036311+08	2022-08-04 17:27:13.066264+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '331', 'type': '331', 'status': '0', 'remark': '331'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
665	2022-08-04 17:46:36.810334+08	2022-08-04 17:46:36.836352+08	\N	2	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '4123412341234234234535345325235235325235324532523212', 'type': 'dasdadaxdasxdasxdasdasfcafcasdfcasdfascdfasfcwefqwefqwefcqwecfqwecfwqecwecfwecfwef', 'status': '0', 'remark': 'dasdadaxdasxdasxdasdasfcafcasdfcasdfascdfasfcwefqwefqwefcqwecfqwecfwqecwecfwecfwef'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'name': [ErrorDetail(string='请确保这个字段不能超过 50 个字符。', code='max_length')]}}	2
770	2022-08-04 18:16:27.59418+08	2022-08-04 18:16:27.636068+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '72', 'sdx': '72', 'type': '72', 'length': '72', 'tshark': '72', 'desc': '72', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
956	2022-08-05 17:18:55.909326+08	2022-08-05 17:18:57.184649+08	\N	\N	True	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
806	2022-08-04 19:16:58.201532+08	2022-08-04 19:16:58.219545+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/importData	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “POST” 不被允许。', code='method_not_allowed')}	1
841	2022-08-04 20:55:46.898309+08	2022-08-04 20:58:06.126063+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "'gbk' codec can't decode byte 0xa2 in position 50: illegal multibyte sequence"}	1
975	2022-08-08 08:35:33.136033+08	2022-08-08 08:35:33.18263+08	\N	\N	True	1	\N	\N	\N	定时任务表	/ptms/job/	{'name': 'b', 'group': '1', 'params': 'ss', 'cases': 's', 'env': 's', 'status': '0', 'remark': 's'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
870	2022-08-05 11:47:19.590487+08	2022-08-05 11:47:19.676258+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/184/	{}	DELETE	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
906	2022-08-05 14:53:08.084888+08	2022-08-05 14:53:09.238648+08	\N	\N	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
1009	2022-08-09 09:51:49.286737+08	2022-08-09 09:51:49.355553+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/69/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
80	2022-08-02 20:14:55.187781+08	2022-08-02 20:26:49.321543+08	\N	\N	False	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
154	2022-08-03 10:23:58.441827+08	2022-08-03 10:23:58.491693+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/14/	{'id': 14, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:17:24', 'updateTime': '2022-08-03 09:17:24', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'icon': '#', 'name': '用户查询', 'type': 'F', 'link': '1', 'path': None, 'component': None, 'component_name': None, 'cache': '0', 'visible': '0', 'query': None, 'perms': 'system:user:query', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 2}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
252	2022-08-03 16:16:10.031248+08	2022-08-03 16:16:10.068611+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议删除', 'type': 'F', 'sort': 4, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:remove'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
192	2022-08-03 14:29:41.227785+08	2022-08-03 14:29:41.29582+08	\N	\N	True	1	\N	\N	\N	用例信息表	/ptms/testcase/2/	{'id': 2, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 14:29:34', 'updateTime': '2022-08-03 14:29:34', 'field_id': 2, 'field': {'id': 2, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:39:17', 'updateTime': '2022-08-03 09:39:17', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 0, 'searchValue': None, 'params': None, 'remark': None, 'name': '1', 'type': '1', 'tags': '1', 'tshark': '1', 'length': 1, 'desc': None, 'istl': 'N', 'issx': 'Y', 'creator': 1, 'protocol': 2}, 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': 'a', 'number': 'a', 'pcap': 'a', 'target': 'a', 'expect': 'a', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
363	2022-08-04 16:58:51.256147+08	2022-08-04 16:58:51.288259+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '3', 'type': '3', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
230	2022-08-03 16:13:24.953758+08	2022-08-03 16:13:25.012957+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(35)" 已经存在\\n'}	1
290	2022-08-03 17:29:51.07076+08	2022-08-03 17:29:51.0937+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'a', 'type': 'a', 'status': '1'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '协议名称必须唯一'}	1
515	2022-08-04 17:15:08.529422+08	2022-08-04 17:15:08.562335+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '151', 'type': '151', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
328	2022-08-03 20:58:52.576048+08	2022-08-03 20:58:52.645273+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/5/	{'id': 5, 'modifier_name': None, 'creator_name': 'test01', 'createTime': '2022-08-03 20:58:45', 'updateTime': '2022-08-03 20:58:45', 'name': 'host', 'modifier': '2', 'dept_belong_id': '2', 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'type': None, 'tags': None, 'tshark': None, 'length': 0, 'desc': None, 'istl': 'N', 'issx': 'N', 'creator': 2, 'protocol': 2}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	2
401	2022-08-04 17:02:36.27106+08	2022-08-04 17:02:36.299469+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '38', 'type': '38', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
697	2022-08-04 17:55:18.862114+08	2022-08-04 17:55:19.032657+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '22', 'sdx': '22', 'type': '22', 'length': '22', 'tshark': '22', 'desc': '22', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
439	2022-08-04 17:07:29.369979+08	2022-08-04 17:07:29.400006+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '76', 'type': '76', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
553	2022-08-04 17:19:35.699713+08	2022-08-04 17:19:35.729907+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '189', 'type': '189', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
477	2022-08-04 17:11:24.826099+08	2022-08-04 17:11:24.853992+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '113', 'type': '113', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
957	2022-08-05 17:31:52.483+08	2022-08-05 17:31:52.483+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
591	2022-08-04 17:22:58.702837+08	2022-08-04 17:22:58.764673+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '304', 'type': '304', 'status': '0', 'remark': '304'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
734	2022-08-04 18:10:12.194237+08	2022-08-04 18:10:12.23404+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '39', 'sdx': '39', 'type': '39', 'length': '39', 'tshark': '39', 'desc': '39', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
629	2022-08-04 17:27:25.827425+08	2022-08-04 17:27:25.859879+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '332', 'type': '332', 'status': '0', 'remark': '332'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
666	2022-08-04 17:47:40.265823+08	2022-08-04 17:47:40.319679+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '450', 'type': '450', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
771	2022-08-04 18:16:36.744489+08	2022-08-04 18:16:36.800842+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '73', 'sdx': '73', 'type': '73', 'length': '73', 'tshark': '73', 'desc': '73', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
807	2022-08-04 19:17:41.954775+08	2022-08-04 19:17:41.978201+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'name': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
1039	2022-08-09 15:57:24.521134+08	2022-08-09 15:57:24.521134+08	\N	\N	0	1	\N	\N	\N	定时任务表	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
871	2022-08-05 11:47:22.031899+08	2022-08-05 11:47:22.084763+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/185/	{}	DELETE	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
907	2022-08-05 14:55:34.675575+08	2022-08-05 14:55:34.791266+08	\N	\N	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
81	2022-08-02 20:26:57.196348+08	2022-08-02 20:26:57.67769+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'gnjc', 'id': 13}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
933	2022-08-05 16:43:09.320287+08	2022-08-05 16:43:09.427062+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  null value in column "field_id" of relation "api_ptms_testcase" violates not-null constraint\\nDETAIL:  失败, 行包含(18, 2022-08-05 16:43:09.398751+08, 2022-08-05 16:43:09.398751+08, null, null, 0, 1, null, null, null, null, null, null, null, , null).\\n'}	1
155	2022-08-03 10:24:17.903008+08	2022-08-03 10:24:18.648754+08	\N	2	True	1	\N	\N	\N		/system/login	{'username': 'test01', 'password': '***********', 'captcha': 'dnxr', 'id': 44}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	2
253	2022-08-03 16:17:27.881474+08	2022-08-03 16:17:27.915212+08	\N	\N	True	1	\N	\N	\N	系统配置表	/system/config/	{'name': '主框架页-默认皮肤样式名称', 'key': 'sys.index.skinName', 'value': 'skin-blue', 'type': 'Y', 'remark': '蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
193	2022-08-03 14:31:08.003562+08	2022-08-03 14:31:08.063403+08	\N	\N	True	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'field_id': 2, 'pcap': 'b', 'expect': 'b', 'status': '0', 'remark': 'b', 'number': 'b', 'target': 'b'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
364	2022-08-04 16:58:55.95256+08	2022-08-04 16:58:55.976745+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '4', 'type': '4', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
231	2022-08-03 16:13:27.026718+08	2022-08-03 16:13:27.084385+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(36)" 已经存在\\n'}	1
291	2022-08-03 17:30:18.080367+08	2022-08-03 17:30:18.120294+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 12, 'name': '用例修改', 'type': 'F', 'sort': 3, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:testcase:edit'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
516	2022-08-04 17:15:14.763514+08	2022-08-04 17:15:14.797423+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '152', 'type': '152', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
329	2022-08-03 20:59:06.244999+08	2022-08-03 20:59:06.314145+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/5/	{'id': 5, 'modifier_name': None, 'creator_name': 'test01', 'createTime': '2022-08-03 20:58:45', 'updateTime': '2022-08-03 20:58:52', 'name': 'host', 'modifier': '2', 'dept_belong_id': '2', 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'type': None, 'tags': None, 'tshark': None, 'length': 0, 'desc': None, 'istl': 'N', 'issx': 'N', 'creator': 2, 'protocol': 2}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	2
402	2022-08-04 17:02:42.738775+08	2022-08-04 17:02:42.770691+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '39', 'type': '39', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
698	2022-08-04 17:55:28.456062+08	2022-08-04 17:55:28.506352+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '23', 'sdx': '23', 'type': '23', 'length': '23', 'tshark': '23', 'desc': '23', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
440	2022-08-04 17:07:33.69927+08	2022-08-04 17:07:33.730465+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '77', 'type': '77', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
554	2022-08-04 17:19:41.464701+08	2022-08-04 17:19:41.494569+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '190', 'type': '190', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
478	2022-08-04 17:11:29.521918+08	2022-08-04 17:11:29.552734+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '114', 'type': '114', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
592	2022-08-04 17:23:01.044989+08	2022-08-04 17:23:01.077489+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '220', 'type': '220', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
735	2022-08-04 18:10:21.018191+08	2022-08-04 18:10:21.053195+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '40', 'sdx': '40', 'type': '40', 'length': '40', 'tshark': '40', 'desc': '40', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
630	2022-08-04 17:27:31.144299+08	2022-08-04 17:27:31.176229+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '333', 'type': '333', 'status': '0', 'remark': '333'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
667	2022-08-04 17:47:57.725527+08	2022-08-04 17:47:57.75159+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'sdfssfsfsfsdfdsfsdfdsfdsfdsfdsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfssf', 'type': 'sfsfsfssfsfsfssffsfssfsffsfs', 'status': '0', 'remark': 'sfsfsfss'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'name': [ErrorDetail(string='请确保这个字段不能超过 50 个字符。', code='max_length')]}}	1
772	2022-08-04 18:16:45.837779+08	2022-08-04 18:16:45.875154+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '74', 'sdx': '74', 'type': '74', 'length': '74', 'tshark': '74', 'desc': '74', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
808	2022-08-04 19:18:32.598593+08	2022-08-04 19:24:14.178323+08	\N	\N	True	1	\N	\N	\N	协议信息表	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	1
872	2022-08-05 11:47:23.638284+08	2022-08-05 11:47:23.699122+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/186/	{}	DELETE	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
842	2022-08-04 20:58:22.993435+08	2022-08-05 09:29:12.969069+08	\N	\N	False	1	\N	\N	\N	协议信息表	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
908	2022-08-05 14:55:44.653455+08	2022-08-05 14:55:44.753401+08	\N	\N	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/118/	{'id': 118, 'modifier_name': None, 'creator_name': None, 'createTime': '2022-08-05 14:55:34', 'updateTime': '2022-08-05 14:55:34', 'modifier': None, 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': 's', 'name': 'rdpssss', 'sdx': '12', 'type': '0', 'length': 10, 'desc': 's', 'tshark': 's', 'demo': None, 'isjx': 'N', 'istl': 'N', 'issx': 'N', 'creator': None, 'protocol': 341}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
82	2022-08-02 20:27:17.212423+08	2022-08-02 20:27:17.234411+08	\N	\N	False	1	\N	\N	\N	定时任务表	/ptms/job/	{'name': 'a', 'invokeTarget': 'a', 'cronExpression': 'a', 'misfirePolicy': 1, 'concurrent': 1, 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'group': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
156	2022-08-03 10:35:09.498678+08	2022-08-03 10:35:09.54094+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/10/	{'id': 10, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-07-13 14:20:33', 'updateTime': '2022-07-13 14:20:33', 'modifier': None, 'dept_belong_id': '1', 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'component', 'name': '协议测试', 'type': 'M', 'link': None, 'path': '/ptms', 'component': 'Layout', 'component_name': None, 'cache': '0', 'visible': '0', 'query': None, 'perms': None, 'nesting': True, 'redirect': 'noRedirect', 'creator': 1, 'parent': 0}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'parent': [ErrorDetail(string='无效主键 “0” － 对象不存在。', code='does_not_exist')]}}	1
254	2022-08-03 16:17:55.426033+08	2022-08-03 16:17:55.466802+08	\N	\N	True	1	\N	\N	\N	系统配置表	/system/config/	{'name': '用户管理-账号初始密码', 'key': 'sys.user.initPassword', 'value': '123456', 'type': 'Y', 'remark': '初始化密码 123456'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
194	2022-08-03 14:48:29.640304+08	2022-08-03 14:48:29.692325+08	\N	\N	True	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'number': 'c', 'field_id': 2, 'pcap': 'c', 'expect': 'c', 'status': '0', 'remark': 'c', 'target': 'c'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
365	2022-08-04 16:59:05.393946+08	2022-08-04 16:59:05.524596+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '5', 'type': '5', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
232	2022-08-03 16:13:28.903053+08	2022-08-03 16:13:28.960899+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(37)" 已经存在\\n'}	1
292	2022-08-03 17:31:14.183808+08	2022-08-03 17:31:14.224598+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 12, 'name': '用例删除', 'type': 'F', 'sort': 4, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:testcase:remove'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
517	2022-08-04 17:15:22.923186+08	2022-08-04 17:15:22.952604+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '153', 'type': '153', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
330	2022-08-03 21:00:24.973138+08	2022-08-03 21:00:25.051133+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/5/	{'id': 5, 'modifier_name': None, 'creator_name': 'test01', 'createTime': '2022-08-03 20:58:45', 'updateTime': '2022-08-03 20:59:06', 'name': 'host', 'modifier': '2', 'dept_belong_id': '2', 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'type': None, 'tags': None, 'tshark': None, 'length': 0, 'desc': None, 'istl': 'N', 'issx': 'N', 'creator': 2, 'protocol': 2}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	2
403	2022-08-04 17:02:49.994453+08	2022-08-04 17:02:50.027225+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '40', 'type': '40', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
699	2022-08-04 17:55:38.060869+08	2022-08-04 17:55:38.105749+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '24', 'sdx': '24', 'type': '24', 'length': '24', 'tshark': '24', 'desc': '24', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
441	2022-08-04 17:07:38.855885+08	2022-08-04 17:07:38.886933+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '78', 'type': '78', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
555	2022-08-04 17:19:47.335644+08	2022-08-04 17:19:47.368556+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '191', 'type': '191', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
479	2022-08-04 17:11:34.855075+08	2022-08-04 17:11:34.883998+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '115', 'type': '115', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
593	2022-08-04 17:23:05.765717+08	2022-08-04 17:23:05.803617+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '221', 'type': '221', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
736	2022-08-04 18:10:36.0265+08	2022-08-04 18:10:36.068637+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '41', 'sdx': '41', 'type': '41', 'length': '41', 'tshark': '41', 'desc': '41', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
631	2022-08-04 17:27:37.546462+08	2022-08-04 17:27:37.581574+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '334', 'type': '334', 'status': '0', 'remark': '334'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
668	2022-08-04 17:48:01.817113+08	2022-08-04 17:48:01.845048+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'sdfssfsfsfsdfdsfsdfdsfdsfdsfdsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfssf', 'type': 'sfsfsfssfsfsfssffsfssfsffsfs', 'status': '0', 'remark': 'sfsfsfss'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'name': [ErrorDetail(string='请确保这个字段不能超过 50 个字符。', code='max_length')]}}	1
773	2022-08-04 18:16:55.529949+08	2022-08-04 18:16:55.565066+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '75', 'sdx': '75', 'type': '75', 'length': '75', 'tshark': '75', 'desc': '75', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
809	2022-08-04 19:26:02.126865+08	2022-08-04 19:26:02.142974+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/importData	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “POST” 不被允许。', code='method_not_allowed')}	1
843	2022-08-05 09:29:19.383669+08	2022-08-05 09:29:20.008376+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ugsf', 'id': 99}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
873	2022-08-05 11:48:35.013645+08	2022-08-05 11:48:55.023405+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_ptms_protocol_type_name_5fcb28bc_uniq"\\nDETAIL:  键值"(name)=()" 已经存在\\n'}	1
909	2022-08-05 15:35:59.792532+08	2022-08-05 15:35:59.828047+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'number': 'a', 'field': 118, 'pcap': 'a', 'expect': 'a', 'status': '0', 'remark': 'a', 'rule': 'a'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'fieldName': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
83	2022-08-02 20:27:21.156095+08	2022-08-02 20:27:21.185159+08	\N	\N	True	1	\N	\N	\N	定时任务表	/ptms/job/	{'name': 'a', 'group': '0', 'invokeTarget': 'a', 'cronExpression': 'a', 'misfirePolicy': 1, 'concurrent': 1, 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
366	2022-08-04 16:59:19.74623+08	2022-08-04 16:59:19.74623+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
157	2022-08-03 10:37:49.552266+08	2022-08-03 10:37:49.696541+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 09:34:21', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': 3, 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [1, 10, 11, 15, 17, 16, 12, 13, 2, 14]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
255	2022-08-03 16:18:20.356904+08	2022-08-03 16:18:20.388215+08	\N	\N	True	1	\N	\N	\N	系统配置表	/system/config/	{'name': '主框架页-侧边栏主题', 'key': 'sys.index.sideTheme', 'value': 'theme-dark', 'type': 'Y', 'remark': '深色主题theme-dark，浅色主题theme-light'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
195	2022-08-03 14:52:57.852991+08	2022-08-03 14:52:58.294832+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'bhqa', 'id': 55}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
700	2022-08-04 18:00:44.984543+08	2022-08-04 18:00:44.984543+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
233	2022-08-03 16:13:30.013572+08	2022-08-03 16:13:30.075406+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(38)" 已经存在\\n'}	1
293	2022-08-03 17:31:54.741855+08	2022-08-03 17:31:54.779306+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 12, 'name': '用例导出', 'type': 'F', 'sort': 5, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:testcase:export'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
404	2022-08-04 17:02:55.86374+08	2022-08-04 17:02:55.893659+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '41', 'type': '41', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
518	2022-08-04 17:15:27.908788+08	2022-08-04 17:15:27.939753+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '154', 'type': '154', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
331	2022-08-03 21:02:20.832275+08	2022-08-04 13:51:57.959175+08	\N	\N	False	1	\N	\N	\N	字段信息表	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
442	2022-08-04 17:07:43.551285+08	2022-08-04 17:07:43.638054+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '79', 'type': '79', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
934	2022-08-05 16:43:46.551612+08	2022-08-05 16:43:46.663312+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  null value in column "field_id" of relation "api_ptms_testcase" violates not-null constraint\\nDETAIL:  失败, 行包含(19, 2022-08-05 16:43:46.633392+08, 2022-08-05 16:43:46.633392+08, null, null, 0, 1, null, null, null, null, null, null, null, , null).\\n'}	1
480	2022-08-04 17:11:39.638815+08	2022-08-04 17:11:39.66808+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '116', 'type': '116', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
556	2022-08-04 17:19:54.487735+08	2022-08-04 17:19:54.51886+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '192', 'type': '192', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
737	2022-08-04 18:10:55.804255+08	2022-08-04 18:10:55.858835+08	\N	2	True	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'number': 'giubuihuiuihihuiu', 'field_id': 8, 'pcap': 'D:\\\\baiduwangpan\\\\BaiduNetdisk\\\\AutoUpdate\\\\Download\\\\MainApp', 'expect': 'D:\\\\baiduwangpan\\\\BaiduNetdisk\\\\AutoUpdate\\\\Download\\\\MainApp', 'status': '0', 'remark': 'D:\\\\baiduwangpan\\\\BaiduNetdisk\\\\AutoUpdate\\\\Download\\\\MainApp', 'target': 'D:\\\\baiduwangpan\\\\BaiduNetdisk\\\\AutoUpdate\\\\Download\\\\MainApp'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
594	2022-08-04 17:23:08.048643+08	2022-08-04 17:23:08.078046+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '305', 'type': '305', 'status': '0', 'remark': '305'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
958	2022-08-05 18:15:18.633252+08	2022-08-05 18:15:18.633252+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
632	2022-08-04 17:27:43.414395+08	2022-08-04 17:27:43.448586+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '335', 'type': '335', 'status': '0', 'remark': '335'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
774	2022-08-04 18:17:03.779828+08	2022-08-04 18:17:03.819719+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '76', 'sdx': '76', 'type': '76', 'length': '76', 'tshark': '76', 'desc': '76', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
669	2022-08-04 17:48:05.730241+08	2022-08-04 17:48:05.756014+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'sdfssfsfsfsdfdsfsdfdsfdsfdsfdsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfssf', 'type': 'sfsfsfssfsfsfssffsfssfsffsfs', 'status': '0', 'remark': 'sfsfsfss'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'name': [ErrorDetail(string='请确保这个字段不能超过 50 个字符。', code='max_length')]}}	1
810	2022-08-04 19:31:34.789367+08	2022-08-04 19:31:34.841216+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/importData	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “POST” 不被允许。', code='method_not_allowed')}	1
844	2022-08-05 09:58:12.589677+08	2022-08-05 10:01:01.889127+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'decoding to str: need a bytes-like object, _io.BytesIO found'}	1
874	2022-08-05 11:50:47.651894+08	2022-08-05 11:50:55.801411+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
910	2022-08-05 15:38:53.088188+08	2022-08-05 15:38:53.128044+08	\N	\N	True	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'number': 'a', 'field': 118, 'pcap': 'a', 'expect': 'a', 'status': '0', 'remark': 'a', 'rule': 'a'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
84	2022-08-02 20:33:26.055692+08	2022-08-02 20:33:26.110754+08	\N	\N	True	1	\N	\N	\N	定时任务表	/ptms/job/1/	{'id': 1, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-02 20:27:21', 'updateTime': '2022-08-02 20:27:21', 'modifier': '1', 'dept_belong_id': None, 'status': '2', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'name': 'a', 'group': '0', 'concurrent': '1', 'cronExpression': 'a', 'invokeTarget': 'a', 'misfirePolicy': '1', 'nextValidTime': '2022-08-02 20:27:21', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
158	2022-08-03 10:38:02.926722+08	2022-08-03 10:38:02.954648+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'http', 'type': 'http', 'status': '0', 'remark': 'accByCli'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
256	2022-08-03 16:18:45.188746+08	2022-08-03 16:18:45.219137+08	\N	\N	True	1	\N	\N	\N	系统配置表	/system/config/	{'name': '账号自助-验证码开关', 'key': 'sys.account.captchaEnabled', 'value': 'true', 'type': 'Y', 'remark': '是否开启验证码功能（true开启，false关闭）'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
196	2022-08-03 14:57:06.630233+08	2022-08-03 14:57:06.726972+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/8/	{'id': 8, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 11:36:13', 'updateTime': '2022-08-03 11:36:13', 'modifier': '1', 'dept_belong_id': None, 'status': '1', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'name': 'dnp3', 'type': 'dnp31', 'desc': None, 'creator': 1}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
367	2022-08-04 16:59:28.296958+08	2022-08-04 16:59:28.331394+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '6', 'type': '6', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
234	2022-08-03 16:13:31.841911+08	2022-08-03 16:13:31.894618+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(39)" 已经存在\\n'}	1
294	2022-08-03 17:32:33.037465+08	2022-08-03 17:32:33.088401+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/62/	{'id': 62, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 17:31:54', 'updateTime': '2022-08-03 17:31:54', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 5, 'searchValue': None, 'params': None, 'remark': None, 'icon': None, 'name': '用例导入', 'type': 'F', 'link': '1', 'path': None, 'component': None, 'cache': '0', 'visible': '0', 'query': None, 'perms': 'ptms:testcase:import', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 12}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
519	2022-08-04 17:15:32.635702+08	2022-08-04 17:15:32.670961+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '155', 'type': '155', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
405	2022-08-04 17:03:00.871075+08	2022-08-04 17:03:00.899983+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '42', 'type': '42', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
332	2022-08-04 13:55:34.521556+08	2022-08-04 14:57:50.286336+08	\N	\N	False	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
935	2022-08-05 16:44:30.723624+08	2022-08-05 16:44:30.848294+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  null value in column "field_id" of relation "api_ptms_testcase" violates not-null constraint\\nDETAIL:  失败, 行包含(20, 2022-08-05 16:44:30.799281+08, 2022-08-05 16:44:30.799281+08, null, null, 0, 1, null, null, null, null, null, null, null, , null).\\n'}	1
443	2022-08-04 17:07:57.609802+08	2022-08-04 17:07:57.642664+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '80', 'type': '80', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
557	2022-08-04 17:20:02.013403+08	2022-08-04 17:20:02.042086+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '193', 'type': '193', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
481	2022-08-04 17:11:45.541268+08	2022-08-04 17:11:45.572245+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '117', 'type': '117', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
701	2022-08-04 18:00:51.016938+08	2022-08-04 18:02:47.031026+08	\N	\N	False	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
595	2022-08-04 17:23:10.607584+08	2022-08-04 17:23:10.637934+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '222', 'type': '222', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
633	2022-08-04 17:27:51.631744+08	2022-08-04 17:27:51.663555+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '336', 'type': '336', 'status': '0', 'remark': '336'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
738	2022-08-04 18:11:07.853347+08	2022-08-04 18:11:07.88925+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '42', 'sdx': '424', 'type': '42', 'length': '42', 'tshark': '42', 'desc': '42', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
670	2022-08-04 17:48:18.690174+08	2022-08-04 17:48:18.718197+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'sdfssfsfsfsdfdsfsdfdsfdsfdsfdsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfssf', 'type': 'sfsfsfssfsfsfssffsfssfsffsfs', 'status': '0', 'remark': 'sfsfsfss'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'name': [ErrorDetail(string='请确保这个字段不能超过 50 个字符。', code='max_length')]}}	1
775	2022-08-04 18:17:12.208918+08	2022-08-04 18:17:12.245805+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '77', 'sdx': '77', 'type': '77', 'length': '77', 'tshark': '77', 'desc': '77', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
811	2022-08-04 19:31:57.236375+08	2022-08-04 19:31:57.256299+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/importData	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “POST” 不被允许。', code='method_not_allowed')}	1
1040	2022-08-09 16:17:36.422923+08	2022-08-09 16:17:36.422923+08	\N	\N	0	1	\N	\N	\N	定时任务表	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
845	2022-08-05 10:23:58.95992+08	2022-08-05 10:26:53.235101+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "join() argument must be str, bytes, or os.PathLike object, not 'NoneType'"}	1
875	2022-08-05 11:51:47.783034+08	2022-08-05 11:51:47.843328+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'a', 'type': 'a', 'status': '0', 'remark': 'a'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
85	2022-08-02 20:33:32.027467+08	2022-08-02 20:33:32.083042+08	\N	\N	True	1	\N	\N	\N	定时任务表	/ptms/job/1/	{'id': 1, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-02 20:27:21', 'updateTime': '2022-08-02 20:33:26', 'modifier': '1', 'dept_belong_id': None, 'status': '1', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'name': 'a', 'group': '0', 'concurrent': '1', 'cronExpression': 'a', 'invokeTarget': 'a', 'misfirePolicy': '1', 'nextValidTime': '2022-08-02 20:27:21', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
936	2022-08-05 16:48:02.60526+08	2022-08-05 16:48:02.60526+08	\N	\N	0	1	\N	\N	\N	用例信息表	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
159	2022-08-03 10:39:04.691755+08	2022-08-03 10:39:04.810471+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 10:37:49', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': 3, 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [10, 11, 15]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
368	2022-08-04 16:59:31.135866+08	2022-08-04 16:59:31.648214+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'qjap', 'id': 89}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
197	2022-08-03 15:01:58.962286+08	2022-08-03 15:01:59.025118+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/6/	{}	DELETE	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
257	2022-08-03 16:19:09.30798+08	2022-08-03 16:20:00.20576+08	\N	\N	False	1	\N	\N	\N	系统配置表	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
235	2022-08-03 16:13:33.937681+08	2022-08-03 16:13:34.005498+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(40)" 已经存在\\n'}	1
520	2022-08-04 17:15:41.998796+08	2022-08-04 17:15:42.035772+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '156', 'type': '156', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
295	2022-08-03 17:33:05.177639+08	2022-08-03 17:33:05.219783+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 12, 'name': '用例导出', 'type': 'F', 'sort': 6, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:testcase:export'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
333	2022-08-04 14:57:57.379246+08	2022-08-04 14:57:57.39972+08	\N	\N	False	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'nklmv', 'id': 83}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '图片验证码错误'}	\N
406	2022-08-04 17:03:06.811549+08	2022-08-04 17:03:06.840593+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '43', 'type': '43', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
702	2022-08-04 18:02:58.102178+08	2022-08-04 18:02:58.92253+08	\N	2	True	1	\N	\N	\N		/system/login	{'username': 'test01', 'password': '***********', 'captcha': 'yibs', 'id': 93}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	2
444	2022-08-04 17:08:04.500823+08	2022-08-04 17:08:04.541489+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '81', 'type': '81', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
558	2022-08-04 17:20:08.043135+08	2022-08-04 17:20:08.077042+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '194', 'type': '194', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
482	2022-08-04 17:11:51.407613+08	2022-08-04 17:11:51.439564+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '118', 'type': '118', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
596	2022-08-04 17:23:17.247079+08	2022-08-04 17:23:17.293954+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '223', 'type': '223', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
739	2022-08-04 18:11:15.783949+08	2022-08-04 18:11:15.856754+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '43', 'sdx': '43', 'type': '43', 'length': '43', 'tshark': '43', 'desc': '43', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
634	2022-08-04 17:27:59.770482+08	2022-08-04 17:27:59.805794+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '337', 'type': '337', 'status': '0', 'remark': '337'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
976	2022-08-08 09:04:13.927348+08	2022-08-08 09:04:14.221947+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ahvx', 'id': 134}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
671	2022-08-04 17:50:02.198098+08	2022-08-04 17:50:02.223063+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'sdfssfsfsfsdfdsfsdfdsfdsfdsfdsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfsfssf', 'type': 'sfsfsfssfsfsfssffsfssfsffsfs', 'status': '0', 'remark': 'sfsfsfss'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'name': [ErrorDetail(string='请确保这个字段不能超过 50 个字符。', code='max_length')]}}	1
776	2022-08-04 18:17:21.910555+08	2022-08-04 18:17:21.9503+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '78', 'sdx': '78', 'type': '78', 'length': '78', 'tshark': '78', 'desc': '78', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
812	2022-08-04 19:36:42.990172+08	2022-08-04 19:36:43.039813+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/importData	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “POST” 不被允许。', code='method_not_allowed')}	1
846	2022-08-05 10:27:10.311117+08	2022-08-05 10:31:19.454746+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "join() argument must be str, bytes, or os.PathLike object, not 'NoneType'"}	1
876	2022-08-05 11:51:53.170731+08	2022-08-05 11:51:53.260873+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
911	2022-08-05 15:45:23.565117+08	2022-08-05 15:45:23.6529+08	\N	\N	True	1	\N	\N	\N	用例信息表	/ptms/testcase/15/	{'id': 15, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-05 15:38:53', 'updateTime': '2022-08-05 15:38:53', 'fieldName': 'rdpssss', 'protocolName': 'rdp', 'modifier': '1', 'dept_belong_id': None, 'status': '1', 'sort': 1, 'searchValue': None, 'params': None, 'remark': 'a', 'number': 'a', 'pcap': 'a', 'rule': 'a', 'expect': 'a', 'creator': 1, 'field': 118}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
86	2022-08-02 20:33:39.292754+08	2022-08-02 20:33:39.344501+08	\N	\N	True	1	\N	\N	\N	定时任务表	/ptms/job/1/	{'id': 1, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-02 20:27:21', 'updateTime': '2022-08-02 20:33:32', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'name': 'a', 'group': '0', 'concurrent': '1', 'cronExpression': 'a', 'invokeTarget': 'a', 'misfirePolicy': '1', 'nextValidTime': '2022-08-02 20:27:21', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
160	2022-08-03 10:39:22.657658+08	2022-08-03 10:39:22.772793+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 10:39:04', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': 3, 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [10, 11, 17]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
258	2022-08-03 16:20:41.148304+08	2022-08-03 16:20:41.627199+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 15:25:42', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': 3, 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [10, 11, 54, 55, 56, 57, 12, 13, 1, 2, 14, 15, 18, 19, 20, 17, 16, 3, 21, 22, 23, 24, 25, 4, 26, 27, 28, 29, 5, 30, 31, 32, 33, 6, 34, 35, 36, 37, 38, 7, 43, 39, 40, 41, 42, 8, 48, 44, 45, 46, 47, 9, 49, 50, 51, 52, 53]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
198	2022-08-03 15:02:04.482794+08	2022-08-03 15:02:04.537496+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/3/	{}	DELETE	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
369	2022-08-04 16:59:33.179976+08	2022-08-04 16:59:33.210639+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '7', 'type': '7', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
236	2022-08-03 16:13:35.841937+08	2022-08-03 16:13:35.896898+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(41)" 已经存在\\n'}	1
296	2022-08-03 17:34:32.314216+08	2022-08-03 17:34:32.353131+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 13, 'name': '任务查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:job:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
521	2022-08-04 17:15:52.760928+08	2022-08-04 17:15:52.795838+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '157', 'type': '157', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
334	2022-08-04 14:58:01.974503+08	2022-08-04 14:58:02.436192+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'yxna', 'id': 84}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
407	2022-08-04 17:03:11.310769+08	2022-08-04 17:03:11.341783+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '44', 'type': '44', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
703	2022-08-04 18:03:03.624896+08	2022-08-04 18:03:03.671772+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '41234123412342342345353453252352353252353245325232111111111111111111111111111111111111111111111111   dasdadaxdasxdasxdasdasfcafcasdfcasdfascdfasfcwefqwefqwefcqwecfqwecfwqecwecfwecfwef', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0', 'demo': '41234123412342342345353453252352353252353245325232111111111111111111111111111111111111111111111111\\n\\n\\ndasdadaxdasxdasxdasdasfcafcasdfcasdfascdfasfcwefqwefqwefcqwecfqwecfwqecwecfwecfwef'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
445	2022-08-04 17:08:09.189377+08	2022-08-04 17:08:09.220029+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '82', 'type': '82', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
559	2022-08-04 17:20:14.249648+08	2022-08-04 17:20:14.278387+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '195', 'type': '195', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
483	2022-08-04 17:11:57.409043+08	2022-08-04 17:11:57.440956+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '119', 'type': '119', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
597	2022-08-04 17:23:21.744553+08	2022-08-04 17:23:21.784726+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '224', 'type': '224', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
740	2022-08-04 18:11:23.989452+08	2022-08-04 18:11:24.037642+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '44', 'sdx': '44', 'type': '44', 'length': '44', 'tshark': '44', 'desc': '44', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
635	2022-08-04 17:28:14.478346+08	2022-08-04 17:28:14.511841+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '338', 'type': '338', 'status': '0', 'remark': '338'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
672	2022-08-04 17:50:06.413624+08	2022-08-04 17:50:06.47147+08	\N	2	False	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '412341234123423423453534532523523532523532453252321', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'name': [ErrorDetail(string='请确保这个字段不能超过 50 个字符。', code='max_length')]}}	2
777	2022-08-04 18:17:31.199851+08	2022-08-04 18:17:31.237235+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '79', 'sdx': '79', 'type': '79', 'length': '79', 'tshark': '79', 'desc': '79', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
813	2022-08-04 19:37:57.416989+08	2022-08-04 19:37:57.48082+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/importData	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “POST” 不被允许。', code='method_not_allowed')}	1
847	2022-08-05 10:31:56.848327+08	2022-08-05 10:31:57.448046+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'rlmh', 'id': 101}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
877	2022-08-05 11:55:00.491569+08	2022-08-05 11:56:01.887715+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
87	2022-08-02 20:35:33.52563+08	2022-08-02 20:35:33.553253+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'a', 'type': 'a', 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
937	2022-08-05 16:48:25.722165+08	2022-08-05 16:48:25.842272+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  null value in column "field_id" of relation "api_ptms_testcase" violates not-null constraint\\nDETAIL:  失败, 行包含(21, 2022-08-05 16:48:25.801057+08, 2022-08-05 16:48:25.801057+08, null, null, 0, 1, null, null, null, null, null, null, null, , null).\\n'}	1
161	2022-08-03 10:40:26.787281+08	2022-08-03 10:40:26.815741+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'HTTP', 'type': 'HTTp', 'status': '0', 'remark': 'accChaDown'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
259	2022-08-03 16:20:51.150375+08	2022-08-03 16:20:51.857946+08	\N	2	True	1	\N	\N	\N		/system/login	{'username': 'test01', 'password': '***********', 'captcha': 'artn', 'id': 58}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	2
199	2022-08-03 15:02:06.934259+08	2022-08-03 15:02:06.982097+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/4/	{}	DELETE	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
370	2022-08-04 16:59:38.477422+08	2022-08-04 16:59:38.522301+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '8', 'type': '8', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
237	2022-08-03 16:13:37.837976+08	2022-08-03 16:13:37.900809+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(42)" 已经存在\\n'}	1
297	2022-08-03 17:35:01.909162+08	2022-08-03 17:35:01.946462+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 13, 'name': '任务新增', 'type': 'F', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:job:add'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
522	2022-08-04 17:15:58.865537+08	2022-08-04 17:15:58.896136+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '158', 'type': '158', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
408	2022-08-04 17:03:18.449686+08	2022-08-04 17:03:18.481338+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '45', 'type': '45', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
335	2022-08-04 15:58:51.067947+08	2022-08-04 16:38:56.626632+08	\N	\N	False	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
704	2022-08-04 18:03:47.717175+08	2022-08-04 18:03:47.75421+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '41234123412342342345353453252352353252353245325232111111111111111111111111111111111111111111111111   dasdadaxdasxdasxdasdasfcafcasdfcasdfascdfasfcwefqwefqwefcqwecfqwecfwqecwecfwecfwef', 'sdx': '!@#$%^&*()(*&^%$#$%^&*', 'type': 'int', 'length': '64', 'tshark': '12312312312~!@#$%^(*&^%$', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
446	2022-08-04 17:08:14.216648+08	2022-08-04 17:08:14.246873+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '83', 'type': '83', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
560	2022-08-04 17:20:21.267466+08	2022-08-04 17:20:21.296511+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '196', 'type': '196', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
484	2022-08-04 17:12:03.925148+08	2022-08-04 17:12:03.955593+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '120', 'type': '120', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
959	2022-08-05 18:15:30.161541+08	2022-08-05 19:29:06.772305+08	\N	\N	False	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
598	2022-08-04 17:23:27.104181+08	2022-08-04 17:23:27.13446+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '225', 'type': '225', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
741	2022-08-04 18:11:33.151873+08	2022-08-04 18:11:33.188894+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '45', 'sdx': '45', 'type': '45', 'length': '45', 'tshark': '45', 'desc': '45', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
636	2022-08-04 17:28:20.223142+08	2022-08-04 17:28:20.254636+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '339', 'type': '339', 'status': '0', 'remark': '339'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
673	2022-08-04 17:50:10.431028+08	2022-08-04 17:50:10.472112+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '41234123412342342345353453252352353252353245325232', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
778	2022-08-04 18:17:40.09801+08	2022-08-04 18:17:40.136749+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '80', 'sdx': '80', 'type': '80', 'length': '80', 'tshark': '80', 'desc': '80', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
977	2022-08-08 10:47:36.829039+08	2022-08-08 10:47:37.130929+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ocos', 'id': 135}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
814	2022-08-04 19:38:37.960506+08	2022-08-04 19:38:37.987435+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/importData/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “POST” 不被允许。', code='method_not_allowed')}	1
989	2022-08-08 14:30:56.129727+08	2022-08-08 14:30:56.174608+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 10, 'name': '协议管理', 'icon': 'nested', 'type': 'M', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'path': 'protocol'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
848	2022-08-05 10:32:07.755585+08	2022-08-05 10:33:41.289954+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "join() argument must be str, bytes, or os.PathLike object, not 'InMemoryUploadedFile'"}	1
878	2022-08-05 11:56:42.85269+08	2022-08-05 11:56:42.986355+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
912	2022-08-05 15:51:11.065687+08	2022-08-05 15:51:11.59702+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'enps', 'id': 107}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
88	2022-08-02 20:36:02.490243+08	2022-08-02 20:36:02.527029+08	\N	\N	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 1, 'name': '1', 'type': '1', 'length': '1', 'tshark': '1', 'tags': '1', 'istl': 'Y', 'issx': 'N', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
162	2022-08-03 10:40:45.44908+08	2022-08-03 10:40:45.476614+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'http', 'type': 'http', 'status': '0', 'remark': 'accEncByCli'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
260	2022-08-03 16:27:35.380233+08	2022-08-03 16:27:35.855079+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 16:20:41', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': '3', 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [43, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 48, 49, 50, 51, 52, 53, 54, 14, 15, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 1, 44, 45, 46, 47, 12, 55, 17, 56, 13, 16, 57]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
200	2022-08-03 15:02:41.821091+08	2022-08-03 15:02:41.867932+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/5/	{}	DELETE	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
371	2022-08-04 16:59:43.376254+08	2022-08-04 16:59:43.410164+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '9', 'type': '9', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
238	2022-08-03 16:13:39.731737+08	2022-08-03 16:13:39.785893+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(43)" 已经存在\\n'}	1
298	2022-08-03 17:35:49.212603+08	2022-08-03 17:35:49.251813+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 13, 'name': '任务修改', 'type': 'F', 'sort': 3, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:job:edit'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
523	2022-08-04 17:16:06.262268+08	2022-08-04 17:16:06.294574+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '159', 'type': '159', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
336	2022-08-04 16:39:42.740741+08	2022-08-04 16:39:43.520118+08	\N	2	True	1	\N	\N	\N		/system/login	{'username': 'test01', 'password': '***********', 'captcha': 'ilmw', 'id': 86}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	2
409	2022-08-04 17:04:33.712721+08	2022-08-04 17:04:33.741572+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '46', 'type': '46', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
705	2022-08-04 18:05:14.088608+08	2022-08-04 18:05:14.123565+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '11', 'sdx': '11', 'type': '11', 'length': '11', 'tshark': '11', 'desc': '11', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
447	2022-08-04 17:08:19.535175+08	2022-08-04 17:08:19.565317+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '84', 'type': '84', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
561	2022-08-04 17:20:28.358847+08	2022-08-04 17:20:28.389765+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '197', 'type': '197', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
485	2022-08-04 17:12:08.73036+08	2022-08-04 17:12:08.763274+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '121', 'type': '121', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
938	2022-08-05 16:50:26.989408+08	2022-08-05 16:51:17.514664+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  null value in column "field_id" of relation "api_ptms_testcase" violates not-null constraint\\nDETAIL:  失败, 行包含(22, 2022-08-05 16:51:17.45283+08, 2022-08-05 16:51:17.45283+08, null, null, 0, 1, null, null, null, null, null, null, null, , null).\\n'}	1
599	2022-08-04 17:23:32.377298+08	2022-08-04 17:23:32.413202+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '226', 'type': '226', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
742	2022-08-04 18:11:42.190977+08	2022-08-04 18:11:42.226377+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '46', 'sdx': '46', 'type': '46', 'length': '46', 'tshark': '46', 'desc': '46', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
637	2022-08-04 17:34:20.781948+08	2022-08-04 17:34:20.825401+08	\N	2	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '334', 'type': '334', 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '协议名称必须唯一'}	2
674	2022-08-04 17:50:11.031851+08	2022-08-04 17:50:11.06875+08	\N	2	False	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '1', 'sdx': '1', 'type': '1', 'length': '1', 'tshark': '1', 'desc': '1', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '字段名称必须唯一'}	2
779	2022-08-04 18:17:54.11257+08	2022-08-04 18:17:54.170421+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '81', 'sdx': '81', 'type': '81', 'length': '81', 'tshark': '81', 'desc': '81', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
815	2022-08-04 19:39:01.981391+08	2022-08-04 19:39:02.006324+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/importData/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “POST” 不被允许。', code='method_not_allowed')}	1
849	2022-08-05 10:33:53.968521+08	2022-08-05 10:40:43.091179+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "'role'"}	1
879	2022-08-05 11:57:39.523246+08	2022-08-05 11:57:39.615997+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
913	2022-08-05 15:51:20.069917+08	2022-08-05 15:51:20.129283+08	\N	\N	True	1	\N	\N	\N	用例信息表	/ptms/testcase/15/	{'id': 15, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-05 15:38:53', 'updateTime': '2022-08-05 15:45:23', 'fieldName': 'rdpssss', 'protocolName': 'rdp', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': 'a', 'number': 'a', 'pcap': 'a', 'rule': 'a', 'expect': 'a', 'creator': 1, 'field': 118}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
89	2022-08-02 20:36:50.694357+08	2022-08-02 20:36:50.715301+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'pcap': '01.pcap', 'value': 'ssss', 'status': '0', 'field': 1}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'field_id': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
163	2022-08-03 10:41:20.100428+08	2022-08-03 10:41:20.131346+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'http', 'type': 'http', 'status': '0', 'remark': 'accLanByCli'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
261	2022-08-03 16:28:39.011722+08	2022-08-03 16:28:39.122955+08	\N	\N	True	1	\N	\N	\N	用户表	/system/user/2/	{'id': 2, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:25:22', 'updateTime': '2022-08-03 16:20:51', 'dept_id': 2, 'dept': 1, 'roles': [{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 16:27:35', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': 3, 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [43, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 48, 49, 50, 51, 52, 53, 54, 14, 15, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 1, 44, 45, 46, 47, 12, 55, 17, 56, 13, 16, 57]}], 'last_login': '2022-08-03 16:20:51', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': False, 'is_active': True, 'date_joined': '2022-08-03 09:25:22', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'username': 'test01', 'email': None, 'mobile': None, 'avatar': None, 'name': 'test01', 'gender': '2', 'creator': 1, 'groups': [], 'user_permissions': [], 'post': [1], 'role': [3]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
201	2022-08-03 15:02:59.641318+08	2022-08-03 15:02:59.668512+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'http', 'type': 'ssss', 'status': '0', 'remark': 'ss'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '协议名称必须唯一'}	1
372	2022-08-04 16:59:48.099636+08	2022-08-04 16:59:48.127563+08	\N	2	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '9', 'type': '9', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '协议名称必须唯一'}	2
239	2022-08-03 16:13:40.754223+08	2022-08-03 16:13:40.807823+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(44)" 已经存在\\n'}	1
299	2022-08-03 17:36:31.899488+08	2022-08-03 17:36:31.939206+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 13, 'name': '任务删除', 'type': 'F', 'sort': 4, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:job:remove'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
524	2022-08-04 17:16:12.306763+08	2022-08-04 17:16:12.337847+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '160', 'type': '160', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
337	2022-08-04 16:41:07.95154+08	2022-08-04 16:41:08.017785+08	\N	2	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/2/	{'id': 2, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:38:44', 'updateTime': '2022-08-03 17:49:00', 'name': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/', 'type': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/', 'desc': None, 'creator': 1}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'name': [ErrorDetail(string='请确保这个字段不能超过 50 个字符。', code='max_length')], 'type': [ErrorDetail(string='请确保这个字段不能超过 128 个字符。', code='max_length')]}}	2
410	2022-08-04 17:04:39.404578+08	2022-08-04 17:04:39.439045+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '47', 'type': '47', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
706	2022-08-04 18:05:25.333609+08	2022-08-04 18:05:25.37286+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '12', 'sdx': '12', 'type': '12', 'length': '12', 'tshark': '12', 'desc': '12', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
448	2022-08-04 17:08:24.732632+08	2022-08-04 17:08:24.76367+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '85', 'type': '85', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
562	2022-08-04 17:20:34.065239+08	2022-08-04 17:20:34.094+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '198', 'type': '198', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
486	2022-08-04 17:12:13.434488+08	2022-08-04 17:12:13.467458+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '122', 'type': '122', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
600	2022-08-04 17:23:36.748808+08	2022-08-04 17:23:36.804661+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '227', 'type': '227', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
743	2022-08-04 18:11:50.130505+08	2022-08-04 18:11:50.19533+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '47', 'sdx': '47', 'type': '47', 'length': '47', 'tshark': '47', 'desc': '47', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
638	2022-08-04 17:34:26.128108+08	2022-08-04 17:34:26.159976+08	\N	2	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '335', 'type': '335', 'status': '0', 'remark': '335'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '协议名称必须唯一'}	2
675	2022-08-04 17:50:22.170947+08	2022-08-04 17:50:22.210042+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '2', 'sdx': '2', 'type': '2', 'length': '2', 'tshark': '2', 'desc': '2', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
914	2022-08-05 15:52:15.362162+08	2022-08-05 15:52:15.362162+08	\N	\N	0	1	\N	\N	\N	用户表	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
90	2022-08-02 20:37:04.373171+08	2022-08-02 20:37:04.386136+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'pcap': '01.pcap', 'value': 'ssss', 'status': '0', 'field': 1}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	\N
164	2022-08-03 10:50:40.069327+08	2022-08-03 10:51:07.211649+08	\N	\N	True	1	\N	\N	\N	角色表	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	1
373	2022-08-04 16:59:56.263952+08	2022-08-04 16:59:56.295188+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '10', 'type': '10', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
202	2022-08-03 15:03:22.572547+08	2022-08-03 15:03:22.593654+08	\N	\N	False	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '1', 'type': '1', 'length': '1', 'tshark': '1', 'tags': '1', 'istl': 'N', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '字段名称必须唯一'}	1
262	2022-08-03 16:29:21.886854+08	2022-08-03 16:29:38.841394+08	\N	1	True	1	\N	\N	\N	用户表	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '注销成功'}	2
240	2022-08-03 16:13:42.637293+08	2022-08-03 16:13:42.690308+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(45)" 已经存在\\n'}	1
525	2022-08-04 17:16:18.22493+08	2022-08-04 17:16:18.267819+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '161', 'type': '161', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
300	2022-08-03 17:37:41.442774+08	2022-08-03 17:37:41.678148+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 17:24:20', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': 3, 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [10, 11, 54, 55, 56, 57, 12, 58, 59, 60, 61, 62, 63, 13, 64, 65, 66, 67]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
411	2022-08-04 17:04:44.690697+08	2022-08-04 17:04:44.720203+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '48', 'type': '48', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
338	2022-08-04 16:41:31.662957+08	2022-08-04 16:41:31.692877+08	\N	2	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/v', 'type': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/', 'status': '0', 'remark': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'name': [ErrorDetail(string='请确保这个字段不能超过 50 个字符。', code='max_length')]}}	2
707	2022-08-04 18:05:35.887418+08	2022-08-04 18:05:35.929312+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '13', 'sdx': '13', 'type': '13', 'length': '13', 'tshark': '13', 'desc': '13', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
449	2022-08-04 17:08:33.463193+08	2022-08-04 17:08:33.495916+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '86', 'type': '86', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
563	2022-08-04 17:20:39.164066+08	2022-08-04 17:20:39.193295+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '199', 'type': '199', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
487	2022-08-04 17:12:20.088375+08	2022-08-04 17:12:20.128432+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '123', 'type': '123', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
601	2022-08-04 17:23:42.173361+08	2022-08-04 17:23:42.203308+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '228', 'type': '228', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
744	2022-08-04 18:12:00.616679+08	2022-08-04 18:12:00.652038+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '48', 'sdx': '48', 'type': '48', 'length': '48', 'tshark': '48', 'desc': '48', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
639	2022-08-04 17:34:32.016066+08	2022-08-04 17:34:32.063938+08	\N	2	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '336', 'type': '336', 'status': '0', 'remark': '336'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '协议名称必须唯一'}	2
780	2022-08-04 18:18:07.06518+08	2022-08-04 18:18:07.103044+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '82', 'sdx': '82', 'type': '82', 'length': '82', 'tshark': '82', 'desc': '82', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
676	2022-08-04 17:50:36.573925+08	2022-08-04 17:50:36.613611+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '3', 'sdx': '3', 'type': '3', 'length': '3', 'tshark': '3', 'desc': '3', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
816	2022-08-04 19:48:37.076983+08	2022-08-04 19:50:29.292968+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/importData/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'name': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
850	2022-08-05 10:41:37.808801+08	2022-08-05 10:42:41.498272+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_ptms_protocol_type_name_5fcb28bc_uniq"\\nDETAIL:  键值"(name)=()" 已经存在\\n'}	1
880	2022-08-05 11:58:14.074903+08	2022-08-05 11:59:51.117239+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
915	2022-08-05 16:12:11.330794+08	2022-08-05 16:12:11.330794+08	\N	\N	True	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	1
1041	2022-08-09 16:17:44.389972+08	2022-08-09 16:17:44.389972+08	\N	\N	0	1	\N	\N	\N	定时任务表	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
91	2022-08-02 20:37:11.059619+08	2022-08-02 20:37:11.505593+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'pjrs', 'id': 14}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
939	2022-08-05 16:51:31.680989+08	2022-08-05 16:51:35.748023+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  null value in column "field_id" of relation "api_ptms_testcase" violates not-null constraint\\nDETAIL:  失败, 行包含(23, 2022-08-05 16:51:35.686218+08, 2022-08-05 16:51:35.686218+08, null, null, 0, 1, null, null, null, null, null, null, null, , null).\\n'}	1
165	2022-08-03 10:51:32.92579+08	2022-08-03 11:23:42.289531+08	\N	2	True	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	2
263	2022-08-03 16:29:45.224284+08	2022-08-03 16:29:45.972038+08	\N	2	True	1	\N	\N	\N		/system/login	{'username': 'test02', 'password': '***********', 'captcha': 'gcfn', 'id': 59}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	3
203	2022-08-03 15:04:30.703271+08	2022-08-03 15:04:30.763169+08	\N	\N	True	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'number': '1_001', 'field_id': 2, 'pcap': 'sfsfss', 'expect': 'qq', 'status': '0', 'remark': 'qq', 'target': 'qq'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
374	2022-08-04 17:00:00.692147+08	2022-08-04 17:00:00.727768+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '11', 'type': '11', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
241	2022-08-03 16:13:43.672827+08	2022-08-03 16:13:43.726183+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(46)" 已经存在\\n'}	1
301	2022-08-03 17:44:36.434214+08	2022-08-03 17:44:36.491063+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/7/	{}	DELETE	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
526	2022-08-04 17:16:28.034952+08	2022-08-04 17:16:28.064092+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '162', 'type': '162', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
339	2022-08-04 16:41:59.379823+08	2022-08-04 16:41:59.457902+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'http://mirror.centos.or', 'type': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/', 'status': '0', 'remark': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
412	2022-08-04 17:04:50.031063+08	2022-08-04 17:04:50.066966+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '49', 'type': '49', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
708	2022-08-04 18:05:44.868799+08	2022-08-04 18:05:44.930633+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '14', 'sdx': '14', 'type': '14', 'length': '14', 'tshark': '14', 'desc': '14', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
450	2022-08-04 17:08:38.990842+08	2022-08-04 17:08:39.021759+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '87', 'type': '87', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
564	2022-08-04 17:20:44.099123+08	2022-08-04 17:20:44.128342+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '200', 'type': '200', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
488	2022-08-04 17:12:25.296966+08	2022-08-04 17:12:25.326661+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '124', 'type': '124', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
960	2022-08-05 19:29:12.839813+08	2022-08-05 19:29:13.280176+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'sgdi', 'id': 115}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
602	2022-08-04 17:23:47.214285+08	2022-08-04 17:23:47.248193+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '229', 'type': '229', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
745	2022-08-04 18:12:12.897175+08	2022-08-04 18:12:12.93+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '49', 'sdx': '49', 'type': '49', 'length': '49', 'tshark': '49', 'desc': '49', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
640	2022-08-04 17:34:39.558296+08	2022-08-04 17:34:39.582222+08	\N	2	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '337', 'type': '337', 'status': '0', 'remark': '337'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '协议名称必须唯一'}	2
995	2022-08-08 14:39:59.135127+08	2022-08-08 14:39:59.477678+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'gunx', 'id': 137}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
677	2022-08-04 17:50:41.028038+08	2022-08-04 17:50:41.089872+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '12000', 'desc': '41234123412342342345353453252352353252353245325232111111111111111111111111111111111111111111111111   dasdadaxdasxdasxdasdasfcafcasdfcasdfascdfasfcwefqwefqwefcqwecfqwecfwqecwecfwecfwef', 'istl': '1', 'issx': '1', 'sort': 0, 'status': '0', 'demo': '41234123412342342345353453252352353252353245325232111111111111111111111111111111111111111111111111\\n\\n\\ndasdadaxdasxdasxdasdasfcafcasdfcasdfascdfasfcwefqwefqwefcqwecfqwecfwqecwecfwecfwef'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
781	2022-08-04 18:18:18.724737+08	2022-08-04 18:18:18.768913+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '83', 'sdx': '83', 'type': '83', 'length': '83', 'tshark': '83', 'desc': '83', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
817	2022-08-04 19:53:22.695283+08	2022-08-04 19:53:28.797121+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/importData/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'name': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
851	2022-08-05 10:43:15.146625+08	2022-08-05 10:45:08.192517+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_ptms_protocol_type_name_5fcb28bc_uniq"\\nDETAIL:  键值"(name)=()" 已经存在\\n'}	1
881	2022-08-05 12:00:00.405365+08	2022-08-05 12:00:24.293841+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
916	2022-08-05 16:12:21.040996+08	2022-08-05 16:12:21.464769+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ioub', 'id': 109}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
92	2022-08-02 20:37:30.902686+08	2022-08-02 20:37:30.925862+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'pcap': '2.pcap', 'value': 'ssss', 'status': '0', 'field': 1}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'field_id': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
166	2022-08-03 11:23:50.481803+08	2022-08-03 11:23:51.027022+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'igrq', 'id': 46}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
264	2022-08-03 16:30:23.954617+08	2022-08-03 16:30:24.416003+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/2/	{'id': 2, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:17', 'updateTime': '2022-08-03 09:20:17', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 2, 'searchValue': None, 'params': None, 'remark': None, 'name': '管理员', 'key': 'admin', 'admin': False, 'data_scope': 0, 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [10, 11, 54, 55, 56, 57, 12, 13, 1, 2, 14, 15, 18, 19, 20, 17, 16, 3, 21, 22, 23, 24, 25, 4, 26, 27, 28, 29, 5, 30, 31, 32, 33, 6, 34, 35, 36, 37, 38, 7, 43, 39, 40, 41, 42, 8, 48, 44, 45, 46, 47, 9, 49, 50, 51, 52, 53]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
204	2022-08-03 15:09:00.81926+08	2022-08-03 15:09:00.878104+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/1_001/	{}	DELETE	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'No TestCase matches the given query.'}	1
375	2022-08-04 17:00:04.596507+08	2022-08-04 17:00:04.628428+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '12', 'type': '12', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
242	2022-08-03 16:13:45.747724+08	2022-08-03 16:13:45.805738+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(47)" 已经存在\\n'}	1
302	2022-08-03 17:48:53.037067+08	2022-08-03 17:48:53.091957+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/2/	{'id': 2, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:38:44', 'updateTime': '2022-08-03 09:38:44', 'name': 'http', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'type': 'http12', 'desc': None, 'creator': 1}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
527	2022-08-04 17:16:36.954572+08	2022-08-04 17:16:36.986364+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '163', 'type': '163', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
340	2022-08-04 16:43:44.902686+08	2022-08-04 16:43:45.361757+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'mate_http_host_0010010010001', 'type': '1', 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
413	2022-08-04 17:04:55.255227+08	2022-08-04 17:04:55.284283+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '50', 'type': '50', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
709	2022-08-04 18:05:56.713537+08	2022-08-04 18:05:56.753432+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '15', 'sdx': '15', 'type': '15', 'length': '15', 'tshark': '15', 'desc': '15', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
451	2022-08-04 17:08:43.179487+08	2022-08-04 17:08:43.209327+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '88', 'type': '88', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
565	2022-08-04 17:20:51.515706+08	2022-08-04 17:20:51.5456+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '201', 'type': '201', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
489	2022-08-04 17:12:30.032167+08	2022-08-04 17:12:30.062075+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '125', 'type': '125', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
603	2022-08-04 17:24:06.282782+08	2022-08-04 17:24:06.315552+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '306', 'type': '306', 'status': '0', 'remark': '306'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
746	2022-08-04 18:12:23.718345+08	2022-08-04 18:12:23.750332+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '50', 'sdx': '50', 'type': '50', 'length': '50', 'tshark': '50', 'desc': '50', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
641	2022-08-04 17:34:45.581917+08	2022-08-04 17:34:45.60576+08	\N	2	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '338', 'type': '338', 'status': '0', 'remark': '338'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '协议名称必须唯一'}	2
678	2022-08-04 17:50:59.302347+08	2022-08-04 17:50:59.379142+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/9/	{'id': 9, 'modifier_name': None, 'creator_name': 'test01', 'createTime': '2022-08-04 17:50:41', 'updateTime': '2022-08-04 17:50:41', 'name': '12000', 'modifier': '2', 'dept_belong_id': '2', 'status': '0', 'sort': 0, 'searchValue': None, 'params': None, 'remark': None, 'sdx': '41234123412342342345353453252352353252353245325232111111111111111111111111111111111111111111111111   dasdadaxdasxdasxdasdasfcafcasdfcasdfascdfasfcwefqwefqwefcqwecfqwecfwqecwecfwecfwef', 'type': None, 'length': None, 'desc': '41234123412342342345353453252352353252353245325232111111111111111111111111111111111111111111111111   dasdadaxdasxdasxdasdasfcafcasdfcasdfascdfasfcwefqwefqwefcqwecfqwecfwqecwecfwecfwef', 'tshark': None, 'demo': '41234123412342342345353453252352353252353245325232111111111111111111111111111111111111111111111111\\n\\n\\ndasdadaxdasxdasxdasdasfcafcasdfcasdfascdfasfcwefqwefqwefcqwecfqwecfwqecwecfwecfwef', 'istl': '1', 'issx': '1', 'creator': 2, 'protocol': 2}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	2
782	2022-08-04 18:18:31.212563+08	2022-08-04 18:18:31.27739+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '84', 'sdx': '84', 'type': '84', 'length': '84', 'tshark': '84', 'desc': '84', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
818	2022-08-04 19:53:39.32102+08	2022-08-04 19:53:39.34181+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/importData/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'name': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
852	2022-08-05 10:45:47.806121+08	2022-08-05 10:47:57.095306+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_ptms_protocol_type_name_5fcb28bc_uniq"\\nDETAIL:  键值"(name)=()" 已经存在\\n'}	1
882	2022-08-05 12:45:57.397313+08	2022-08-05 12:45:57.397313+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
93	2022-08-02 20:39:30.030449+08	2022-08-02 20:39:30.052387+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'pcap': '01.pcap', 'value': 'ssss', 'status': '0', 'field': 1}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'field_id': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
376	2022-08-04 17:00:08.968641+08	2022-08-04 17:00:09.001853+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '13', 'type': '13', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
167	2022-08-03 11:24:29.843586+08	2022-08-03 11:25:46.948783+08	\N	\N	False	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
265	2022-08-03 16:30:42.039548+08	2022-08-03 16:37:09.392547+08	\N	2	True	1	\N	\N	\N	角色表	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '注销成功'}	3
205	2022-08-03 15:11:52.403978+08	2022-08-03 15:11:52.496728+08	\N	\N	True	1	\N	\N	\N	用例信息表	/ptms/testcase/5/	{}	DELETE	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
528	2022-08-04 17:17:01.873761+08	2022-08-04 17:17:01.903907+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '164', 'type': '164', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
243	2022-08-03 16:13:47.644553+08	2022-08-03 16:13:47.696447+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(48)" 已经存在\\n'}	1
303	2022-08-03 17:49:00.819351+08	2022-08-03 17:49:00.875166+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/2/	{'id': 2, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:38:44', 'updateTime': '2022-08-03 17:48:53', 'name': 'http1', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'type': 'http12', 'desc': None, 'creator': 1}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
414	2022-08-04 17:05:00.428627+08	2022-08-04 17:05:00.45705+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '51', 'type': '51', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
341	2022-08-04 16:46:43.58828+08	2022-08-04 16:46:43.618481+08	\N	2	False	1	\N	\N	\N		/ptms/protocol/field/	{'protocol': 17, 'name': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/', 'type': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/', 'length': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/', 'tshark': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/', 'desc': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/', 'istl': '1', 'issx': '1', 'sort': 0, 'status': '0', 'remark': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'name': [ErrorDetail(string='请确保这个字段不能超过 50 个字符。', code='max_length')], 'type': [ErrorDetail(string='请确保这个字段不能超过 128 个字符。', code='max_length')], 'length': [ErrorDetail(string='请填写合法的整数值。', code='invalid')]}}	2
710	2022-08-04 18:06:17.381298+08	2022-08-04 18:06:17.418197+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '16', 'sdx': '16', 'type': '16', 'length': '16', 'tshark': '16', 'desc': '16', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
452	2022-08-04 17:08:49.340657+08	2022-08-04 17:08:49.372574+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '89', 'type': '89', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
566	2022-08-04 17:20:57.136655+08	2022-08-04 17:20:57.171565+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '202', 'type': '202', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
490	2022-08-04 17:12:35.918931+08	2022-08-04 17:12:35.950581+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '126', 'type': '126', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
604	2022-08-04 17:24:14.890272+08	2022-08-04 17:24:14.925181+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '307', 'type': '307', 'status': '0', 'remark': '307'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
747	2022-08-04 18:12:35.661273+08	2022-08-04 18:12:35.69786+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '51', 'sdx': '51', 'type': '51', 'length': '51', 'tshark': '51', 'desc': '51', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
642	2022-08-04 17:34:51.372496+08	2022-08-04 17:34:51.396201+08	\N	2	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '339', 'type': '339', 'status': '0', 'remark': '339'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '协议名称必须唯一'}	2
679	2022-08-04 17:51:59.564178+08	2022-08-04 17:51:59.601381+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '4', 'sdx': '4', 'type': '4', 'length': '4', 'tshark': '4', 'desc': '4', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
783	2022-08-04 18:18:40.825461+08	2022-08-04 18:18:40.886261+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '85', 'sdx': '85', 'type': '85', 'length': '85', 'tshark': '85', 'desc': '85', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
819	2022-08-04 19:59:56.597286+08	2022-08-04 19:59:56.597286+08	\N	\N	0	1	\N	\N	\N	协议信息表	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
853	2022-08-05 11:10:40.816718+08	2022-08-05 11:14:12.089466+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "You cannot call `.save()` after accessing `serializer.data`.If you need to access data before committing to the database then inspect 'serializer.validated_data' instead. "}	1
883	2022-08-05 12:46:05.040217+08	2022-08-05 12:46:05.534024+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'sjwu', 'id': 103}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
917	2022-08-05 16:12:38.406577+08	2022-08-05 16:12:38.424117+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “POST” 不被允许。', code='method_not_allowed')}	1
94	2022-08-02 20:40:46.374107+08	2022-08-02 20:40:46.39638+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'pcap': 'ss', 'value': 'ss', 'status': '0', 'remark': 's', 'field': 1}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'field_id': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
168	2022-08-03 11:25:56.655727+08	2022-08-03 11:25:57.121617+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'wwld', 'id': 48}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
206	2022-08-03 15:16:32.672382+08	2022-08-03 15:17:43.291247+08	\N	\N	False	1	\N	\N	\N	用户表	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
266	2022-08-03 16:39:16.235443+08	2022-08-03 16:39:16.97264+08	\N	2	True	1	\N	\N	\N		/system/login	{'username': 'test02', 'password': '***********', 'captcha': 'oapr', 'id': 61}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	3
244	2022-08-03 16:13:49.542962+08	2022-08-03 16:13:49.600806+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(49)" 已经存在\\n'}	1
377	2022-08-04 17:00:13.312422+08	2022-08-04 17:00:13.345596+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '14', 'type': '14', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
304	2022-08-03 17:49:08.413305+08	2022-08-03 17:49:08.443224+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'http1', 'type': 'http1', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '协议名称必须唯一'}	1
529	2022-08-04 17:17:11.051742+08	2022-08-04 17:17:11.089827+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '165', 'type': '165', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
342	2022-08-04 16:46:47.697197+08	2022-08-04 16:46:47.728045+08	\N	2	False	1	\N	\N	\N		/ptms/protocol/field/	{'protocol': 17, 'name': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/', 'type': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/', 'length': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/', 'tshark': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/', 'desc': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/', 'istl': '1', 'issx': '1', 'sort': 0, 'status': '0', 'remark': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'name': [ErrorDetail(string='请确保这个字段不能超过 50 个字符。', code='max_length')], 'type': [ErrorDetail(string='请确保这个字段不能超过 128 个字符。', code='max_length')], 'length': [ErrorDetail(string='请填写合法的整数值。', code='invalid')]}}	2
415	2022-08-04 17:05:05.804212+08	2022-08-04 17:05:05.837124+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '52', 'type': '52', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
711	2022-08-04 18:06:29.563928+08	2022-08-04 18:06:29.601269+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '17', 'sdx': '17', 'type': '17', 'length': '17', 'tshark': '17', 'desc': '17', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
453	2022-08-04 17:08:54.327867+08	2022-08-04 17:08:54.357628+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '90', 'type': '90', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
567	2022-08-04 17:21:03.515074+08	2022-08-04 17:21:03.545802+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '203', 'type': '203', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
491	2022-08-04 17:12:41.234588+08	2022-08-04 17:12:41.26603+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '127', 'type': '127', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
605	2022-08-04 17:24:21.735641+08	2022-08-04 17:24:21.76732+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '308', 'type': '308', 'status': '0', 'remark': '308'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
748	2022-08-04 18:12:44.915207+08	2022-08-04 18:12:44.953885+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '52', 'sdx': '52', 'type': '52', 'length': '52', 'tshark': '52', 'desc': '52', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
643	2022-08-04 17:35:03.455406+08	2022-08-04 17:35:03.488919+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '340', 'type': '340', 'status': '0', 'remark': '340'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
680	2022-08-04 17:52:09.074937+08	2022-08-04 17:52:09.119816+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '5', 'sdx': '5', 'type': '5', 'length': '5', 'tshark': '5', 'desc': '5', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
784	2022-08-04 18:18:51.242633+08	2022-08-04 18:18:51.280075+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '86', 'sdx': '86', 'type': '86', 'length': '86', 'tshark': '86', 'desc': '86', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
820	2022-08-04 20:01:25.565368+08	2022-08-04 20:01:25.588939+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/importData/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “POST” 不被允许。', code='method_not_allowed')}	1
854	2022-08-05 11:15:52.250885+08	2022-08-05 11:16:15.199723+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_ptms_protocol_type_name_5fcb28bc_uniq"\\nDETAIL:  键值"(name)=()" 已经存在\\n'}	1
884	2022-08-05 12:46:14.23844+08	2022-08-05 12:46:19.059902+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "'ProtocolType' object is not subscriptable"}	1
918	2022-08-05 16:13:21.538891+08	2022-08-05 16:13:22.572422+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'Field name `protocolName` is not valid for model `TestCase`.'}	1
95	2022-08-02 20:44:53.149866+08	2022-08-02 20:44:53.170813+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'pcap': '11', 'value': '111', 'status': '0', 'remark': '1', 'field': 1}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'field_id': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
267	2022-08-03 16:48:43.479235+08	2022-08-03 16:48:43.480233+08	\N	2	True	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '注销成功'}	3
169	2022-08-03 11:30:33.377095+08	2022-08-03 11:30:33.439835+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/1/	{'id': 1, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-02 20:35:33', 'updateTime': '2022-08-02 20:35:33', 'modifier': '1', 'dept_belong_id': None, 'status': '1', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'name': 'a', 'type': 'a', 'desc': None, 'creator': 1}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
940	2022-08-05 16:53:02.352903+08	2022-08-05 16:53:06.192687+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  null value in column "field_id" of relation "api_ptms_testcase" violates not-null constraint\\nDETAIL:  失败, 行包含(24, 2022-08-05 16:53:06.135835+08, 2022-08-05 16:53:06.135835+08, null, null, 0, 1, null, null, null, null, null, null, null, , null).\\n'}	1
207	2022-08-03 15:17:51.219933+08	2022-08-03 15:17:51.932664+08	\N	2	True	1	\N	\N	\N		/system/login	{'username': 'test01', 'password': '***********', 'captcha': 'jihd', 'id': 56}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	2
305	2022-08-03 17:49:14.140917+08	2022-08-03 17:49:14.188395+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'http12', 'type': 'http1', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
245	2022-08-03 16:13:51.379096+08	2022-08-03 16:13:51.431045+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(50)" 已经存在\\n'}	1
378	2022-08-04 17:00:17.941383+08	2022-08-04 17:00:17.974429+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '15', 'type': '15', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
343	2022-08-04 16:47:06.646257+08	2022-08-04 16:47:06.679053+08	\N	2	False	1	\N	\N	\N		/ptms/protocol/field/	{'protocol': 17, 'name': 'http://mirror.centos.org/centos/7/os/x86_6', 'type': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/', 'length': '123', 'tshark': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/', 'desc': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/', 'istl': '1', 'issx': '1', 'sort': 0, 'status': '0', 'remark': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'type': [ErrorDetail(string='请确保这个字段不能超过 128 个字符。', code='max_length')]}}	2
530	2022-08-04 17:17:15.458683+08	2022-08-04 17:17:15.488605+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '166', 'type': '166', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
416	2022-08-04 17:05:10.895669+08	2022-08-04 17:05:10.943539+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '53', 'type': '53', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
712	2022-08-04 18:06:39.45759+08	2022-08-04 18:06:39.493566+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '18', 'sdx': '18', 'type': '18', 'length': '18', 'tshark': '18', 'desc': '18', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
454	2022-08-04 17:09:00.697157+08	2022-08-04 17:09:00.72593+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '91', 'type': '91', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
568	2022-08-04 17:21:10.0171+08	2022-08-04 17:21:10.046468+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '204', 'type': '204', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
492	2022-08-04 17:12:46.762073+08	2022-08-04 17:12:46.794985+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '128', 'type': '128', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
961	2022-08-05 20:11:42.25183+08	2022-08-05 20:11:42.354555+08	\N	\N	False	1	\N	\N	\N		/ptms/job/	{'name': 'a', 'group': '0', 'params': 'a', 'cases': 'a', 'env': 'a', 'status': '0', 'remark': 'a'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  字段 api_ptms_job.cases 不存在\\nLINE 1: SELECT (1) AS "a" FROM "api_ptms_job" WHERE "api_ptms_job"."...\\n                                                    ^\\n'}	1
606	2022-08-04 17:24:28.721374+08	2022-08-04 17:24:28.785207+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '309', 'type': '309', 'status': '0', 'remark': '309'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
749	2022-08-04 18:12:58.769895+08	2022-08-04 18:12:58.805776+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '53', 'sdx': '53', 'type': '53', 'length': '53', 'tshark': '53', 'desc': '53', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
644	2022-08-04 17:35:06.281063+08	2022-08-04 17:35:06.306485+08	\N	2	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '340', 'type': '340', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '协议名称必须唯一'}	2
681	2022-08-04 17:52:18.107333+08	2022-08-04 17:52:18.146964+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '6', 'sdx': '6', 'type': '6', 'length': '6', 'tshark': '6', 'desc': '6', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
785	2022-08-04 18:19:05.003093+08	2022-08-04 18:19:05.041729+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '87', 'sdx': '87', 'type': '87', 'length': '87', 'tshark': '87', 'desc': '87', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
821	2022-08-04 20:08:43.406178+08	2022-08-04 20:08:43.463873+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/importData/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “POST” 不被允许。', code='method_not_allowed')}	1
885	2022-08-05 12:47:15.547745+08	2022-08-05 12:50:55.462056+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "'ProtocolType' object is not subscriptable"}	1
919	2022-08-05 16:14:56.250707+08	2022-08-05 16:14:56.250707+08	\N	\N	0	1	\N	\N	\N	用例信息表	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
96	2022-08-02 20:45:09.1791+08	2022-08-02 20:45:09.201039+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'pcap': '11', 'value': '1', 'status': '0', 'remark': '1', 'field': 1}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'field_id': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
170	2022-08-03 11:30:39.365643+08	2022-08-03 11:30:39.424485+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/1/	{}	DELETE	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '删除失败:该条数据与其他数据有相关绑定'}	1
268	2022-08-03 16:49:00.721636+08	2022-08-03 16:49:00.751557+08	\N	\N	False	1	\N	\N	\N		/system/login	{'username': 'test02', 'password': '***********', 'captcha': 'ebzu', 'id': 63}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '图片验证码错误'}	\N
208	2022-08-03 15:19:36.251333+08	2022-08-03 15:19:36.285448+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 12, 'name': '新增', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:testcase:add'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
246	2022-08-03 16:13:53.173042+08	2022-08-03 16:13:53.230889+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(51)" 已经存在\\n'}	1
306	2022-08-03 17:49:49.814321+08	2022-08-03 17:49:49.844764+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'l2tp', 'type': 'l2tp', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
379	2022-08-04 17:00:25.864353+08	2022-08-04 17:00:25.895841+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '16', 'type': '16', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
344	2022-08-04 16:47:15.836346+08	2022-08-04 16:47:15.933772+08	\N	2	False	1	\N	\N	\N		/ptms/protocol/field/	{'protocol': 17, 'name': 'http://mirror.centos.org/centos/7/os/x86_6', 'type': 'http://mirror.centos.org/centos/7/os/x86_6', 'length': '123', 'tshark': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/', 'desc': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/', 'istl': '1', 'issx': '1', 'sort': 0, 'status': '0', 'remark': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  关系 "api_ptms_protocol_field" 的 "sdx" 字段不存在\\nLINE 1: ...alue", "params", "remark", "protocol_id", "name", "sdx", "ty...\\n                                                             ^\\n'}	2
531	2022-08-04 17:17:20.301551+08	2022-08-04 17:17:20.329762+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '167', 'type': '167', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
417	2022-08-04 17:05:26.183808+08	2022-08-04 17:05:26.216722+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '54', 'type': '54', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
713	2022-08-04 18:06:51.083448+08	2022-08-04 18:06:51.131107+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '19', 'sdx': '19', 'type': '19', 'length': '19', 'tshark': '19', 'desc': '19', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
455	2022-08-04 17:09:05.561029+08	2022-08-04 17:09:05.591744+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '92', 'type': '92', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
569	2022-08-04 17:21:23.046939+08	2022-08-04 17:21:23.07789+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '205', 'type': '205', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
493	2022-08-04 17:12:53.106456+08	2022-08-04 17:12:53.137576+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '129', 'type': '129', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
941	2022-08-05 16:55:51.498649+08	2022-08-05 16:55:51.639149+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  null value in column "field_id" of relation "api_ptms_testcase" violates not-null constraint\\nDETAIL:  失败, 行包含(25, 2022-08-05 16:55:51.589317+08, 2022-08-05 16:55:51.589317+08, null, null, 0, 1, null, null, s, null, null, null, null, , null).\\n'}	1
607	2022-08-04 17:24:35.340406+08	2022-08-04 17:24:35.419197+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '310', 'type': '310', 'status': '0', 'remark': '310'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
750	2022-08-04 18:13:10.847327+08	2022-08-04 18:13:10.886914+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '54', 'sdx': '54', 'type': '54', 'length': '54', 'tshark': '54', 'desc': '54', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
645	2022-08-04 17:35:10.5572+08	2022-08-04 17:35:10.587155+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '341', 'type': '341', 'status': '0', 'remark': '341'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
682	2022-08-04 17:52:27.820898+08	2022-08-04 17:52:27.856522+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '7', 'sdx': '7', 'type': '7', 'length': '7', 'tshark': '7', 'desc': '7', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
786	2022-08-04 18:19:18.53165+08	2022-08-04 18:19:18.596892+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '88', 'sdx': '88', 'type': '88', 'length': '88', 'tshark': '88', 'desc': '88', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
962	2022-08-05 20:14:21.231751+08	2022-08-05 20:14:21.305459+08	\N	\N	True	1	\N	\N	\N	定时任务表	/ptms/job/	{'name': 'a', 'group': '0', 'params': 'a', 'cases': 'a', 'env': 'a', 'status': '0', 'remark': 'a'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
822	2022-08-04 20:10:49.464736+08	2022-08-04 20:10:49.496543+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "'ProtocolTypeViewSet' 请配置对应的导出模板字段。"}	1
886	2022-08-05 12:51:19.549297+08	2022-08-05 12:51:19.633574+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "'str' object has no attribute 'set'"}	1
920	2022-08-05 16:18:17.715148+08	2022-08-05 16:18:18.824258+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/export/	{'page': '1', 'limit': '10'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'Field name `protocolName` is not valid for model `TestCase`.'}	1
97	2022-08-02 20:45:28.701043+08	2022-08-02 20:45:28.73894+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'pcap': '11', 'value': '1', 'status': '0', 'remark': '1', 'field': 1}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'field_id': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
171	2022-08-03 11:30:49.723821+08	2022-08-03 11:30:49.79962+08	\N	\N	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/1/	{}	DELETE	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
269	2022-08-03 16:49:04.932333+08	2022-08-03 16:49:04.95228+08	\N	\N	False	1	\N	\N	\N		/system/login	{'username': 'test02', 'password': '***********', 'captcha': 'joya\\\\', 'id': 64}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '图片验证码错误'}	\N
209	2022-08-03 15:19:50.453794+08	2022-08-03 15:19:50.609648+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 14:00:48', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': 3, 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [1, 10, 11, 15, 17, 16, 12, 18, 13, 7, 8]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
307	2022-08-03 20:24:37.486768+08	2022-08-03 20:24:37.486768+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	\N
247	2022-08-03 16:13:55.187905+08	2022-08-03 16:13:55.241206+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(52)" 已经存在\\n'}	1
345	2022-08-04 16:47:21.414005+08	2022-08-04 16:47:21.476837+08	\N	2	False	1	\N	\N	\N		/ptms/protocol/field/	{'protocol': 17, 'name': 'http://mirror.centos.org/centos/7/os/x86_6', 'type': 'http://mirror.centos.org/centos/7/os/x86_6', 'length': '123', 'tshark': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/', 'desc': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/', 'istl': '1', 'issx': '1', 'sort': 0, 'status': '0', 'remark': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  关系 "api_ptms_protocol_field" 的 "sdx" 字段不存在\\nLINE 1: ...alue", "params", "remark", "protocol_id", "name", "sdx", "ty...\\n                                                             ^\\n'}	2
380	2022-08-04 17:00:31.254303+08	2022-08-04 17:00:31.285852+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '17', 'type': '17', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
532	2022-08-04 17:17:26.706863+08	2022-08-04 17:17:26.736666+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '168', 'type': '168', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
418	2022-08-04 17:05:30.615792+08	2022-08-04 17:05:30.646133+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '55', 'type': '55', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
714	2022-08-04 18:07:04.492444+08	2022-08-04 18:07:04.53832+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '20', 'sdx': '20', 'type': '20', 'length': '20', 'tshark': '20', 'desc': '20', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
456	2022-08-04 17:09:10.333892+08	2022-08-04 17:09:10.367112+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '93', 'type': '93', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
570	2022-08-04 17:21:29.75815+08	2022-08-04 17:21:29.790198+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '206', 'type': '206', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
494	2022-08-04 17:12:59.465698+08	2022-08-04 17:12:59.495641+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '130', 'type': '130', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
608	2022-08-04 17:24:42.300849+08	2022-08-04 17:24:42.332653+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '311', 'type': '311', 'status': '0', 'remark': '311'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
751	2022-08-04 18:13:18.700381+08	2022-08-04 18:13:18.734517+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '55', 'sdx': '55', 'type': '55', 'length': '55', 'tshark': '55', 'desc': '55', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
646	2022-08-04 17:35:23.309808+08	2022-08-04 17:35:23.362667+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '342', 'type': '342', 'status': '0', 'remark': '342'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
683	2022-08-04 17:52:36.119033+08	2022-08-04 17:52:36.155288+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '8', 'sdx': '8', 'type': '8', 'length': '8', 'tshark': '8', 'desc': '8', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
787	2022-08-04 18:19:30.465961+08	2022-08-04 18:19:30.504893+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '89', 'sdx': '89', 'type': '89', 'length': '89', 'tshark': '89', 'desc': '89', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
1014	2022-08-09 10:03:52.258279+08	2022-08-09 10:03:52.310141+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/71/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
887	2022-08-05 12:52:18.461767+08	2022-08-05 12:52:18.568955+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
921	2022-08-05 16:18:23.122841+08	2022-08-05 16:18:23.189354+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/export/	{'page': '1', 'limit': '10'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'Field name `protocolName` is not valid for model `TestCase`.'}	1
98	2022-08-02 20:46:13.949156+08	2022-08-02 20:46:14.043478+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/1/	{'pcap': 'aa', 'value': 'aa', 'status': '0', 'remark': 'a', 'field': 1}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'No TestCase matches the given query.'}	1
172	2022-08-03 11:30:57.043586+08	2022-08-03 11:30:57.081988+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/1/	{}	DELETE	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
270	2022-08-03 16:49:06.428555+08	2022-08-03 16:49:06.449499+08	\N	\N	False	1	\N	\N	\N		/system/login	{'username': 'test02', 'password': '***********', 'captcha': 'joya', 'id': 65}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '图片验证码错误'}	\N
210	2022-08-03 15:20:15.544113+08	2022-08-03 15:20:15.591985+08	\N	2	True	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'number': 'aa', 'field_id': 2, 'pcap': 'a', 'expect': 'a', 'status': '0', 'remark': 'a', 'target': 'a'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
308	2022-08-03 20:24:37.57154+08	2022-08-03 20:24:37.57154+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	\N
248	2022-08-03 16:13:57.252125+08	2022-08-03 16:13:57.307948+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(53)" 已经存在\\n'}	1
346	2022-08-04 16:47:31.869926+08	2022-08-04 16:47:31.922978+08	\N	2	False	1	\N	\N	\N		/ptms/protocol/field/	{'protocol': 17, 'name': 'http://mirror.centos.org/centos/7/os/x86_6', 'type': 'http://mirror.centos.org/centos/7/os/x86_6', 'length': '123', 'tshark': '', 'desc': '', 'istl': '1', 'issx': '1', 'sort': 0, 'status': '0', 'remark': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  关系 "api_ptms_protocol_field" 的 "sdx" 字段不存在\\nLINE 1: ...alue", "params", "remark", "protocol_id", "name", "sdx", "ty...\\n                                                             ^\\n'}	2
381	2022-08-04 17:00:38.250621+08	2022-08-04 17:00:38.283564+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '18', 'type': '18', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
533	2022-08-04 17:17:32.326169+08	2022-08-04 17:17:32.359082+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '169', 'type': '169', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
419	2022-08-04 17:05:34.339616+08	2022-08-04 17:05:34.367994+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '56', 'type': '56', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
715	2022-08-04 18:07:12.893216+08	2022-08-04 18:07:12.925951+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': ",./l'~!@#$%^&*()", 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0', 'demo': '41234123412342342345353453252352353252353245325232111111111111111111111111111111111111111111111111\\n\\n\\ndasdadaxdasxdasxdasdasfcafcasdfcasdfascdfasfcwefqwefqwefcqwecfqwecfwqecwecfwecfwef'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
457	2022-08-04 17:09:14.877541+08	2022-08-04 17:09:14.909457+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '94', 'type': '94', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
571	2022-08-04 17:21:35.316654+08	2022-08-04 17:21:35.346763+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '207', 'type': '207', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
495	2022-08-04 17:13:04.27507+08	2022-08-04 17:13:04.306041+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '131', 'type': '131', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
978	2022-08-08 11:01:54.107187+08	2022-08-08 11:01:54.136076+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'number': 'a', 'field': 118, 'pcap': 'a', 'expect': 'a', 'status': '0', 'remark': 'a', 'rule': 'a'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': {'number': [ErrorDetail(string='具有 用例编号 的 用例信息表 已存在。', code='unique')]}}	1
609	2022-08-04 17:24:51.592153+08	2022-08-04 17:24:51.622609+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '312', 'type': '312', 'status': '0', 'remark': '312'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
752	2022-08-04 18:13:29.128442+08	2022-08-04 18:13:29.169511+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '56', 'sdx': '56', 'type': '56', 'length': '56', 'tshark': '56', 'desc': '56', 'istl': '1', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
647	2022-08-04 17:35:39.156364+08	2022-08-04 17:35:39.181903+08	\N	2	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '340', 'type': '340', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '协议名称必须唯一'}	2
684	2022-08-04 17:52:45.272796+08	2022-08-04 17:52:45.309802+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '9', 'sdx': '9', 'type': '9', 'length': '9', 'tshark': '9', 'desc': '9', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
788	2022-08-04 18:22:20.877208+08	2022-08-04 18:22:20.954006+08	\N	2	True	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'number': '123456', 'field_id': 11, 'pcap': '654321', 'expect': '3322', 'status': '0', 'target': '1122'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
823	2022-08-04 20:15:45.374055+08	2022-08-04 20:15:45.422992+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	\N
888	2022-08-05 12:52:51.663929+08	2022-08-05 12:52:52.575269+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
99	2022-08-02 20:48:24.330677+08	2022-08-02 20:48:24.853707+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'mxsn', 'id': 15}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
963	2022-08-05 20:59:36.321456+08	2022-08-05 21:04:03.424863+08	\N	\N	False	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
173	2022-08-03 11:35:59.363643+08	2022-08-03 11:35:59.43637+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'email', 'type': 'email', 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
271	2022-08-03 16:49:11.00335+08	2022-08-03 16:49:11.87289+08	\N	2	True	1	\N	\N	\N		/system/login	{'username': 'test02', 'password': '***********', 'captcha': 'gkgb', 'id': 66}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	3
211	2022-08-03 15:23:51.4183+08	2022-08-03 15:23:51.591846+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 15:19:50', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': 3, 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [1, 10, 11, 15, 17, 16, 12, 18, 13, 3, 7, 8]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
309	2022-08-03 20:24:37.608441+08	2022-08-03 20:24:37.608441+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	\N
249	2022-08-03 16:13:59.292062+08	2022-08-03 16:13:59.331999+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
382	2022-08-04 17:00:44.037325+08	2022-08-04 17:00:44.070233+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '19', 'type': '19', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
347	2022-08-04 16:47:36.337056+08	2022-08-04 16:47:36.389522+08	\N	2	False	1	\N	\N	\N		/ptms/protocol/field/	{'protocol': 17, 'name': 'http://mirror.centos.org/centos/7/os/x86_6', 'type': 'http://mirror.centos.org/centos/7/os/x86_6', 'length': '123', 'tshark': '', 'desc': '', 'istl': '1', 'issx': '1', 'sort': 0, 'status': '0', 'remark': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  关系 "api_ptms_protocol_field" 的 "sdx" 字段不存在\\nLINE 1: ...alue", "params", "remark", "protocol_id", "name", "sdx", "ty...\\n                                                             ^\\n'}	2
534	2022-08-04 17:17:37.696771+08	2022-08-04 17:17:37.730711+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '170', 'type': '170', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
420	2022-08-04 17:05:38.996133+08	2022-08-04 17:05:39.025464+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '57', 'type': '57', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
716	2022-08-04 18:07:14.438178+08	2022-08-04 18:07:14.474357+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '21', 'sdx': '21', 'type': '21', 'length': '21', 'tshark': '21', 'desc': '21', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
458	2022-08-04 17:09:19.593922+08	2022-08-04 17:09:19.627825+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '95', 'type': '95', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
572	2022-08-04 17:21:40.723843+08	2022-08-04 17:21:40.76573+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '208', 'type': '208', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
496	2022-08-04 17:13:09.130058+08	2022-08-04 17:13:09.162665+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '132', 'type': '132', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
610	2022-08-04 17:25:03.698298+08	2022-08-04 17:25:03.783554+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '313', 'type': '313', 'status': '0', 'remark': '313'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
753	2022-08-04 18:13:38.754859+08	2022-08-04 18:13:38.789842+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '57', 'sdx': '57', 'type': '57', 'length': '57', 'tshark': '57', 'desc': '57', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
648	2022-08-04 17:35:44.603699+08	2022-08-04 17:35:44.639683+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '444', 'type': '444', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
685	2022-08-04 17:53:02.769931+08	2022-08-04 17:53:02.806987+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '10', 'sdx': '10', 'type': '10', 'length': '10', 'tshark': '10', 'desc': '10', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
789	2022-08-04 18:23:10.204037+08	2022-08-04 18:23:10.25789+08	\N	2	True	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'number': '654321', 'field_id': 8, 'pcap': '3322', 'expect': '3322', 'status': '0', 'target': '3322'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
824	2022-08-04 20:15:55.384811+08	2022-08-04 20:15:55.861107+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'rmgk', 'id': 96}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
889	2022-08-05 12:53:02.929648+08	2022-08-05 12:53:03.160034+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/337/	{}	DELETE	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
922	2022-08-05 16:21:00.134739+08	2022-08-05 16:21:50.598098+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'The `.create()` method does not support writable dotted-source fields by default.\\nWrite an explicit `.create()` method for serializer `api.ptms.testcase.serializers.TestCaseImportSerializer`, or set `read_only=True` on dotted-source serializer fields.'}	1
100	2022-08-02 20:48:44.83743+08	2022-08-02 20:48:44.885281+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/1/	{'field': 1, 'pcap': 'a', 'value': 'a', 'status': '0', 'remark': 'a'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'No TestCase matches the given query.'}	1
272	2022-08-03 16:51:27.469592+08	2022-08-03 16:51:27.469592+08	\N	2	True	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '注销成功'}	3
174	2022-08-03 11:36:13.439152+08	2022-08-03 11:36:13.48204+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'dnp3', 'type': 'dnp3', 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
310	2022-08-03 20:24:38.406359+08	2022-08-03 20:24:38.406359+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
212	2022-08-03 15:25:19.993151+08	2022-08-03 15:25:20.031698+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:prototcol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
942	2022-08-05 16:56:28.093136+08	2022-08-05 16:59:30.323767+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  null value in column "field_id" of relation "api_ptms_testcase" violates not-null constraint\\nDETAIL:  失败, 行包含(26, 2022-08-05 16:59:30.274897+08, 2022-08-05 16:59:30.274897+08, null, null, 0, 1, null, null, s, null, null, null, null, , null).\\n'}	1
348	2022-08-04 16:47:41.009722+08	2022-08-04 16:47:41.090506+08	\N	2	False	1	\N	\N	\N		/ptms/protocol/field/	{'protocol': 17, 'name': 'http://mirror.centos.org/centos/7/os/x86_6', 'type': 'http://mirror.centos.org/centos/7/os/x86_6', 'length': '123', 'tshark': '', 'desc': '', 'istl': '1', 'issx': '1', 'sort': 0, 'status': '0', 'remark': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  关系 "api_ptms_protocol_field" 的 "sdx" 字段不存在\\nLINE 1: ...alue", "params", "remark", "protocol_id", "name", "sdx", "ty...\\n                                                             ^\\n'}	2
383	2022-08-04 17:00:52.717472+08	2022-08-04 17:00:52.748435+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '20', 'type': '20', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
535	2022-08-04 17:17:42.617252+08	2022-08-04 17:17:42.649166+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '171', 'type': '171', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
421	2022-08-04 17:05:45.558813+08	2022-08-04 17:05:45.588562+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '58', 'type': '58', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
717	2022-08-04 18:07:22.515732+08	2022-08-04 18:07:22.567593+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '22', 'sdx': '22', 'type': '22', 'length': '22', 'tshark': '22', 'desc': '22', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
459	2022-08-04 17:09:24.587373+08	2022-08-04 17:09:24.62016+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '96', 'type': '96', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
573	2022-08-04 17:21:46.070303+08	2022-08-04 17:21:46.113188+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '209', 'type': '209', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
497	2022-08-04 17:13:13.879879+08	2022-08-04 17:13:13.907898+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '133', 'type': '133', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
611	2022-08-04 17:25:10.535191+08	2022-08-04 17:25:10.56858+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '314', 'type': '314', 'status': '0', 'remark': '314'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
754	2022-08-04 18:13:46.747987+08	2022-08-04 18:13:46.785206+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '58', 'sdx': '58', 'type': '58', 'length': '58', 'tshark': '58', 'desc': '58', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
649	2022-08-04 17:36:18.479716+08	2022-08-04 17:36:18.51562+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '410', 'type': '410', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
964	2022-08-05 21:04:12.122728+08	2022-08-05 21:04:12.594366+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'qgoo', 'id': 119}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
686	2022-08-04 17:53:12.43845+08	2022-08-04 17:53:12.475203+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '11', 'sdx': '11', 'type': '11', 'length': '11', 'tshark': '11', 'desc': '11', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
790	2022-08-04 18:24:48.055453+08	2022-08-04 18:24:48.149187+08	\N	2	True	1	\N	\N	\N	用例信息表	/ptms/testcase/2/	{'id': 2, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 14:29:34', 'updateTime': '2022-08-03 14:29:41', 'field_id': 2, 'field': {'id': 2, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:39:17', 'updateTime': '2022-08-03 09:39:17', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 0, 'searchValue': None, 'params': None, 'remark': None, 'name': '1', 'sdx': None, 'type': '1', 'length': 1, 'desc': None, 'tshark': '1', 'demo': None, 'istl': 'N', 'issx': 'Y', 'creator': 1, 'protocol': 2}, 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': 'a', 'number': 'a22', 'pcap': 'a', 'rule': None, 'expect': 'a', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	2
979	2022-08-08 13:39:39.66483+08	2022-08-08 13:39:39.969735+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'fkuj', 'id': 136}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
825	2022-08-04 20:16:06.648303+08	2022-08-04 20:16:06.697172+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "join() argument must be str, bytes, or os.PathLike object, not 'NoneType'"}	1
890	2022-08-05 12:53:06.187607+08	2022-08-05 12:53:06.247449+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/338/	{}	DELETE	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
923	2022-08-05 16:22:03.729077+08	2022-08-05 16:22:10.886143+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'The `.create()` method does not support writable dotted-source fields by default.\\nWrite an explicit `.create()` method for serializer `api.ptms.testcase.serializers.TestCaseImportSerializer`, or set `read_only=True` on dotted-source serializer fields.'}	1
101	2022-08-02 20:48:56.186978+08	2022-08-02 20:48:56.231257+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/1/	{'field': 1, 'pcap': 'a', 'value': 'a', 'status': '0', 'remark': 'a'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'No TestCase matches the given query.'}	1
175	2022-08-03 11:36:30.138908+08	2022-08-03 11:36:30.138908+08	\N	\N	True	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	1
273	2022-08-03 16:51:35.958752+08	2022-08-03 16:51:37.828786+08	\N	1	True	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '注销成功'}	2
213	2022-08-03 15:25:42.674654+08	2022-08-03 16:10:54.926123+08	\N	\N	False	1	\N	\N	\N	角色表	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
311	2022-08-03 20:24:38.658271+08	2022-08-03 20:24:38.658271+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
384	2022-08-04 17:00:58.093779+08	2022-08-04 17:00:58.122528+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '21', 'type': '21', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
349	2022-08-04 16:47:48.397196+08	2022-08-04 16:47:48.462024+08	\N	2	False	1	\N	\N	\N		/ptms/protocol/field/	{'protocol': 17, 'name': 'adasdasdasdasda', 'type': 'http://mirror.centos.org/centos/7/os/x86_6', 'length': '123', 'tshark': '', 'desc': '', 'istl': '1', 'issx': '1', 'sort': 0, 'status': '0', 'remark': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  关系 "api_ptms_protocol_field" 的 "sdx" 字段不存在\\nLINE 1: ...alue", "params", "remark", "protocol_id", "name", "sdx", "ty...\\n                                                             ^\\n'}	2
536	2022-08-04 17:17:48.498536+08	2022-08-04 17:17:48.529454+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '172', 'type': '172', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
422	2022-08-04 17:05:51.181083+08	2022-08-04 17:05:51.212685+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '59', 'type': '59', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
718	2022-08-04 18:07:31.041853+08	2022-08-04 18:07:31.075865+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '23', 'sdx': '23', 'type': '23', 'length': '23', 'tshark': '23', 'desc': '23', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
460	2022-08-04 17:09:32.170458+08	2022-08-04 17:09:32.191844+08	\N	2	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '96', 'type': '96', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '协议名称必须唯一'}	2
574	2022-08-04 17:21:53.910318+08	2022-08-04 17:21:53.970159+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '210', 'type': '210', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
498	2022-08-04 17:13:18.53449+08	2022-08-04 17:13:18.565408+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '134', 'type': '134', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
612	2022-08-04 17:25:16.085031+08	2022-08-04 17:25:16.11964+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '315', 'type': '315', 'status': '0', 'remark': '315'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
755	2022-08-04 18:13:55.391396+08	2022-08-04 18:13:55.429703+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '59', 'sdx': '59', 'type': '59', 'length': '59', 'tshark': '59', 'desc': '59', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
650	2022-08-04 17:36:38.702314+08	2022-08-04 17:36:38.73526+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '346', 'type': '346', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
687	2022-08-04 17:53:25.447135+08	2022-08-04 17:53:25.483233+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '12', 'sdx': '12', 'type': '12', 'length': '12', 'tshark': '12', 'desc': '12', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
791	2022-08-04 18:24:55.005625+08	2022-08-04 18:24:55.064503+08	\N	2	True	1	\N	\N	\N	用例信息表	/ptms/testcase/11/	{}	DELETE	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	2
826	2022-08-04 20:17:02.705091+08	2022-08-04 20:17:02.735697+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "join() argument must be str, bytes, or os.PathLike object, not 'NoneType'"}	1
855	2022-08-05 11:21:28.393357+08	2022-08-05 11:21:28.444223+08	\N	\N	False	1	\N	\N	\N	用户表	/system/user/2/	{'id': 2, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:25:22', 'updateTime': '2022-08-04 18:02:58', 'dept_id': 2, 'dept': {'id': 2, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:23:44', 'updateTime': '2022-08-03 09:23:44', 'modifier': '1', 'dept_belong_id': '2', 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'name': '产品测试', 'owner': None, 'phone': None, 'email': None, 'ancestors': None, 'creator': 1, 'parent': 1}, 'roles': [{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 17:37:41', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': 3, 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [58, 11, 54, 64, 10, 12, 59, 65, 55, 56, 13, 60, 66, 67, 61, 57, 62, 63]}], 'last_login': '2022-08-04 18:02:58', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': False, 'is_active': True, 'date_joined': '2022-08-03 09:25:22', 'modifier': '1', 'dept_belong_id': '1', 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'username': 'test01', 'email': None, 'mobile': None, 'avatar': None, 'name': 'test01', 'gender': '3', 'creator': 1, 'groups': [], 'user_permissions': [], 'post': [1], 'role': [3]}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'dept': [ErrorDetail(string='类型错误。期望为主键，获得的类型为 dict。', code='incorrect_type')]}}	1
891	2022-08-05 12:58:18.974492+08	2022-08-05 12:58:20.028782+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
924	2022-08-05 16:22:19.953567+08	2022-08-05 16:22:23.51817+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'The `.create()` method does not support writable dotted-source fields by default.\\nWrite an explicit `.create()` method for serializer `api.ptms.testcase.serializers.TestCaseImportSerializer`, or set `read_only=True` on dotted-source serializer fields.'}	1
102	2022-08-02 20:49:02.853422+08	2022-08-02 20:49:02.900296+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/1/	{'field': 1, 'pcap': 'a', 'value': 'a', 'status': '0', 'remark': 'a'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'No TestCase matches the given query.'}	1
176	2022-08-03 11:36:41.719489+08	2022-08-03 11:36:41.739727+08	\N	\N	False	1	\N	\N	\N		/system/login	{'username': 'test01', 'password': '***********', 'captcha': 'yoja', 'id': 49}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '图片验证码错误'}	\N
943	2022-08-05 16:59:47.600932+08	2022-08-05 16:59:48.454941+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  null value in column "field_id" of relation "api_ptms_testcase" violates not-null constraint\\nDETAIL:  失败, 行包含(27, 2022-08-05 16:59:48.393106+08, 2022-08-05 16:59:48.393106+08, null, null, 0, 1, null, null, s, null, null, null, null, , null).\\n'}	1
214	2022-08-03 16:11:04.948693+08	2022-08-03 16:11:05.444404+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'lqdv', 'id': 57}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
385	2022-08-04 17:01:02.169408+08	2022-08-04 17:01:02.201678+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '22', 'type': '22', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
274	2022-08-03 16:53:14.735325+08	2022-08-03 16:55:14.137301+08	\N	1	True	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '注销成功'}	2
537	2022-08-04 17:17:53.966015+08	2022-08-04 17:17:54.000922+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '173', 'type': '173', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
312	2022-08-03 20:25:22.590049+08	2022-08-03 20:25:23.410863+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'zewk', 'id': 77}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
423	2022-08-04 17:05:57.099511+08	2022-08-04 17:05:57.15636+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '60', 'type': '60', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
350	2022-08-04 16:47:56.025603+08	2022-08-04 16:47:56.052531+08	\N	2	False	1	\N	\N	\N		/ptms/protocol/field/	{'protocol': 17, 'name': 'host', 'type': 'http://mirror.centos.org/centos/7/os/x86_6', 'length': '123', 'tshark': '', 'desc': '', 'istl': '1', 'issx': '1', 'sort': 0, 'status': '0', 'remark': 'http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/http://mirror.centos.org/centos/7/os/x86_64/Packages/'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '字段名称必须唯一'}	2
719	2022-08-04 18:07:42.130129+08	2022-08-04 18:07:42.167909+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '24', 'sdx': '24', 'type': '24', 'length': '24', 'tshark': '24', 'desc': '24', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
461	2022-08-04 17:09:38.183493+08	2022-08-04 17:09:38.213398+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '97', 'type': '97', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
575	2022-08-04 17:21:59.696523+08	2022-08-04 17:21:59.730431+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '211', 'type': '211', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
499	2022-08-04 17:13:34.388926+08	2022-08-04 17:13:34.420055+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '135', 'type': '135', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
613	2022-08-04 17:25:22.1136+08	2022-08-04 17:25:22.146396+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '316', 'type': '316', 'status': '0', 'remark': '316'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
756	2022-08-04 18:14:05.928168+08	2022-08-04 18:14:05.965328+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '60', 'sdx': '60', 'type': '60', 'length': '60', 'tshark': '60', 'desc': '60', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
651	2022-08-04 17:36:47.866652+08	2022-08-04 17:36:47.899426+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '343', 'type': '343', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
688	2022-08-04 17:53:37.021447+08	2022-08-04 17:53:37.081531+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '13', 'sdx': '13', 'type': '13', 'length': '13', 'tshark': '13', 'desc': '13', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
792	2022-08-04 18:29:05.924616+08	2022-08-04 18:29:05.990158+08	\N	2	True	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'number': '1231', 'field_id': 10, 'pcap': '1231', 'expect': '1231', 'status': '0', 'remark': '1231', 'target': '1231'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
827	2022-08-04 20:21:24.809511+08	2022-08-04 20:21:24.874087+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "join() argument must be str, bytes, or os.PathLike object, not 'NoneType'"}	1
856	2022-08-05 11:21:34.868924+08	2022-08-05 11:22:59.334526+08	\N	\N	False	1	\N	\N	\N	用户表	/system/user/2/	{'id': 2, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:25:22', 'updateTime': '2022-08-04 18:02:58', 'dept_id': 2, 'dept': 2, 'roles': [{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 17:37:41', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': 3, 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [58, 11, 54, 64, 10, 12, 59, 65, 55, 56, 13, 60, 66, 67, 61, 57, 62, 63]}], 'last_login': '2022-08-04 18:02:58', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': False, 'is_active': True, 'date_joined': '2022-08-03 09:25:22', 'modifier': '1', 'dept_belong_id': '1', 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'username': 'test01', 'email': None, 'mobile': None, 'avatar': None, 'name': 'test01', 'gender': '3', 'creator': 1, 'groups': [], 'user_permissions': [], 'post': [1], 'role': [3]}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "You cannot call `.save()` after accessing `serializer.data`.If you need to access data before committing to the database then inspect 'serializer.validated_data' instead. "}	1
892	2022-08-05 12:59:42.236976+08	2022-08-05 12:59:42.236976+08	\N	\N	0	1	\N	\N	\N	协议信息表	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
925	2022-08-05 16:29:42.538785+08	2022-08-05 16:30:30.743224+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'The `.create()` method does not support writable dotted-source fields by default.\\nWrite an explicit `.create()` method for serializer `api.ptms.testcase.serializers.TestCaseImportSerializer`, or set `read_only=True` on dotted-source serializer fields.'}	1
103	2022-08-02 20:50:36.894698+08	2022-08-02 20:50:36.917274+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'field': 1, 'pcap': 'a', 'value': 'a', 'status': '0', 'remark': 'a'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'field_id': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
177	2022-08-03 11:36:49.776033+08	2022-08-03 11:36:50.590392+08	\N	2	True	1	\N	\N	\N		/system/login	{'username': 'test01', 'password': '***********', 'captcha': 'xiyl', 'id': 50}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	2
215	2022-08-03 16:13:00.336392+08	2022-08-03 16:13:00.522597+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(20)" 已经存在\\n'}	1
275	2022-08-03 16:55:21.9082+08	2022-08-03 16:57:17.571041+08	\N	1	True	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '注销成功'}	2
386	2022-08-04 17:01:06.681911+08	2022-08-04 17:01:06.713826+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '23', 'type': '23', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
313	2022-08-03 20:26:33.977367+08	2022-08-03 20:26:34.01726+08	\N	\N	True	1	\N	\N	\N	定时任务表	/ptms/job/	{'name': 'a', 'group': '0', 'invokeTarget': 'a', 'cronExpression': 'a', 'misfirePolicy': 1, 'concurrent': 1, 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
538	2022-08-04 17:17:59.372613+08	2022-08-04 17:17:59.403076+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '174', 'type': '174', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
351	2022-08-04 16:49:03.863102+08	2022-08-04 16:49:03.957305+08	\N	2	False	1	\N	\N	\N		/ptms/protocol/field/	{'protocol': 17, 'name': 'client', 'istl': '1', 'issx': '1', 'sort': 0, 'status': '0', 'remark': 'q'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'demo': [ErrorDetail(string='该字段是必填项。', code='required')]}}	2
424	2022-08-04 17:06:02.913224+08	2022-08-04 17:06:02.962092+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '61', 'type': '61', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
720	2022-08-04 18:07:54.017697+08	2022-08-04 18:07:54.074544+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '25', 'sdx': '25', 'type': '25', 'length': '25', 'tshark': '25', 'desc': '25', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
462	2022-08-04 17:09:43.630893+08	2022-08-04 17:09:43.662809+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '98', 'type': '98', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
576	2022-08-04 17:22:04.475028+08	2022-08-04 17:22:04.50595+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '212', 'type': '212', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
500	2022-08-04 17:13:39.425196+08	2022-08-04 17:13:39.456049+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '136', 'type': '136', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
944	2022-08-05 17:00:47.635843+08	2022-08-05 17:00:47.741561+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  null value in column "field_id" of relation "api_ptms_testcase" violates not-null constraint\\nDETAIL:  失败, 行包含(28, 2022-08-05 17:00:47.712638+08, 2022-08-05 17:00:47.712638+08, null, null, 0, 1, null, null, s, null, null, null, null, , null).\\n'}	1
614	2022-08-04 17:25:28.11399+08	2022-08-04 17:25:28.144872+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '317', 'type': '317', 'status': '0', 'remark': '317'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
757	2022-08-04 18:14:17.442137+08	2022-08-04 18:14:17.514943+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '61', 'sdx': '61', 'type': '61', 'length': '61', 'tshark': '61', 'desc': '61', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
652	2022-08-04 17:36:53.895366+08	2022-08-04 17:36:53.927446+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '345', 'type': '345', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
689	2022-08-04 17:53:47.624349+08	2022-08-04 17:53:47.659391+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '14', 'sdx': '14', 'type': '14', 'length': '14', 'tshark': '14', 'desc': '14', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
793	2022-08-04 18:29:36.983063+08	2022-08-04 18:29:37.050104+08	\N	2	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'number': '1231', 'field_id': 10, 'pcap': '23', 'expect': '123', 'status': '0', 'remark': '123', 'target': '123'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'number': [ErrorDetail(string='具有 用例编号 的 用例信息表 已存在。', code='unique')]}}	2
828	2022-08-04 20:21:38.360352+08	2022-08-04 20:21:38.383945+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "join() argument must be str, bytes, or os.PathLike object, not 'NoneType'"}	1
965	2022-08-05 21:05:37.883914+08	2022-08-06 10:58:56.10129+08	\N	\N	False	1	\N	\N	\N	协议信息表	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
857	2022-08-05 11:23:47.261607+08	2022-08-05 11:23:47.297819+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 's', 'type': 's', 'status': '0', 'remark': 's'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
893	2022-08-05 13:49:29.278296+08	2022-08-05 13:49:29.942539+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ubgz', 'id': 105}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
980	2022-08-08 13:49:02.329677+08	2022-08-08 13:49:02.364921+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 10, 'name': '协议解析', 'icon': 'eye-open', 'type': 'C', 'sort': 4, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'path': 'analysis', 'component': 'ptms/analysis/index', 'perms': 'pmts:analysis:list'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
926	2022-08-05 16:36:30.868861+08	2022-08-05 16:36:49.115303+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'The `.create()` method does not support writable dotted-source fields by default.\\nWrite an explicit `.create()` method for serializer `api.ptms.testcase.serializers.TestCaseImportSerializer`, or set `read_only=True` on dotted-source serializer fields.'}	1
1042	2022-08-09 16:41:11.31517+08	2022-08-09 16:41:11.426992+08	\N	\N	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/119/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
104	2022-08-02 20:51:23.936551+08	2022-08-02 20:51:23.957554+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'field': 1, 'pcap': 'a', 'value': 'a', 'status': '0', 'remark': 'a'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'field_id': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
276	2022-08-03 17:02:46.233751+08	2022-08-03 17:02:46.233751+08	\N	1	True	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '注销成功'}	2
178	2022-08-03 11:37:06.004208+08	2022-08-03 11:37:06.045098+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'Eamil', 'type': 'Eamil', 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
216	2022-08-03 16:13:02.043366+08	2022-08-03 16:13:02.101369+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(21)" 已经存在\\n'}	1
314	2022-08-03 20:44:41.430332+08	2022-08-03 20:44:41.453961+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'number': 'a', 'pcap': 'a', 'expect': 'a', 'status': '0', 'remark': 'a', 'field': 2, 'target': 'a'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '用例编号必须唯一'}	1
387	2022-08-04 17:01:12.390098+08	2022-08-04 17:01:12.421235+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '24', 'type': '24', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
352	2022-08-04 16:49:11.702207+08	2022-08-04 16:49:11.731595+08	\N	2	False	1	\N	\N	\N		/ptms/protocol/field/	{'protocol': 17, 'name': 'client', 'type': 'q', 'length': 'q', 'tshark': 'q', 'desc': 'q', 'istl': '1', 'issx': '1', 'sort': 0, 'status': '0', 'remark': 'q'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'length': [ErrorDetail(string='请填写合法的整数值。', code='invalid')], 'demo': [ErrorDetail(string='该字段是必填项。', code='required')]}}	2
539	2022-08-04 17:18:05.007179+08	2022-08-04 17:18:05.039127+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '175', 'type': '175', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
425	2022-08-04 17:06:07.869278+08	2022-08-04 17:06:07.908171+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '62', 'type': '62', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
721	2022-08-04 18:08:08.409992+08	2022-08-04 18:08:08.455473+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '26', 'sdx': '26', 'type': '26', 'length': '26', 'tshark': '26', 'desc': '26', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
463	2022-08-04 17:09:47.19752+08	2022-08-04 17:09:47.228123+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '99', 'type': '99', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
577	2022-08-04 17:22:10.56784+08	2022-08-04 17:22:10.588771+08	\N	2	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '200', 'type': '200', 'status': '0', 'remark': '200'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '协议名称必须唯一'}	2
501	2022-08-04 17:13:45.119369+08	2022-08-04 17:13:45.154073+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '137', 'type': '137', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
945	2022-08-05 17:03:26.039211+08	2022-08-05 17:03:50.703208+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'Cannot assign "<QuerySet [<ProtocolField: ProtocolField object (118)>]>": "TestCase.field" must be a "ProtocolField" instance.'}	1
615	2022-08-04 17:25:34.426549+08	2022-08-04 17:25:34.461488+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '318', 'type': '318', 'status': '0', 'remark': '318'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
758	2022-08-04 18:14:38.039014+08	2022-08-04 18:14:38.094804+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '62', 'sdx': '62', 'type': '62', 'length': '62', 'tshark': '62', 'desc': '62', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
653	2022-08-04 17:37:04.078314+08	2022-08-04 17:37:04.108295+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '347', 'type': '347', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
690	2022-08-04 17:53:57.063968+08	2022-08-04 17:53:57.110504+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '15', 'sdx': '15', 'type': '15', 'length': '15', 'tshark': '15', 'desc': '15', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
794	2022-08-04 18:29:41.704928+08	2022-08-04 18:29:41.761776+08	\N	2	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'number': '1231', 'field_id': 10, 'pcap': '23', 'expect': '123', 'status': '0', 'remark': '123', 'target': '123'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'number': [ErrorDetail(string='具有 用例编号 的 用例信息表 已存在。', code='unique')]}}	2
966	2022-08-06 10:59:03.945587+08	2022-08-06 10:59:04.406361+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'jcps', 'id': 122}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
829	2022-08-04 20:22:18.571842+08	2022-08-04 20:22:58.285801+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "join() argument must be str, bytes, or os.PathLike object, not 'NoneType'"}	1
858	2022-08-05 11:25:01.374303+08	2022-08-05 11:25:01.859214+08	\N	\N	True	1	\N	\N	\N	用户表	/system/user/	{'dept': 2, 'username': 'test03', 'name': 'test03', 'password': '***********', 'mobile': '', 'gender': '1', 'status': '0', 'post': [1], 'role': [3]}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
894	2022-08-05 14:15:51.33626+08	2022-08-05 14:15:51.467901+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/339/	{}	DELETE	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
1005	2022-08-08 16:57:56.834078+08	2022-08-08 16:57:57.44807+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'fyhj', 'id': 139}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
927	2022-08-05 16:36:58.616121+08	2022-08-05 16:37:04.464358+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'The `.create()` method does not support writable dotted-source fields by default.\\nWrite an explicit `.create()` method for serializer `api.ptms.testcase.serializers.TestCaseImportSerializer`, or set `read_only=True` on dotted-source serializer fields.'}	1
1016	2022-08-09 10:55:46.916229+08	2022-08-09 10:55:46.916229+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
105	2022-08-02 20:52:04.968358+08	2022-08-02 20:52:04.990302+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'field': 1, 'pcap': 'a', 'value': 'a', 'status': '0', 'remark': 'a'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'field_id': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
179	2022-08-03 11:38:59.598311+08	2022-08-03 11:38:59.629914+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'a', 'type': 'a', 'status': '0', 'remark': 'a'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
277	2022-08-03 17:02:52.461426+08	2022-08-03 17:02:53.23137+08	\N	1	True	1	\N	\N	\N		/system/login	{'username': 'test01', 'password': '***********', 'captcha': 'fdea', 'id': 70}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	2
217	2022-08-03 16:13:03.245459+08	2022-08-03 16:13:03.299717+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(22)" 已经存在\\n'}	1
388	2022-08-04 17:01:17.760126+08	2022-08-04 17:01:17.792695+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '25', 'type': '25', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
315	2022-08-03 20:44:48.67127+08	2022-08-03 20:44:48.702469+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'number': 'abc', 'pcap': 'a', 'expect': 'a', 'status': '0', 'remark': 'a', 'field': 2, 'target': 'a'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'field_id': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
540	2022-08-04 17:18:09.265627+08	2022-08-04 17:18:09.296702+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '176', 'type': '176', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
353	2022-08-04 16:49:16.401684+08	2022-08-04 16:49:16.431661+08	\N	2	False	1	\N	\N	\N		/ptms/protocol/field/	{'protocol': 17, 'name': 'client', 'type': 'q', 'length': '12', 'tshark': 'q', 'desc': 'q', 'istl': '1', 'issx': '1', 'sort': 0, 'status': '0', 'remark': 'q'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'demo': [ErrorDetail(string='该字段是必填项。', code='required')]}}	2
426	2022-08-04 17:06:14.334093+08	2022-08-04 17:06:14.416347+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '63', 'type': '63', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
722	2022-08-04 18:08:18.205797+08	2022-08-04 18:08:18.254287+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '27', 'sdx': '27', 'type': '27', 'length': '27', 'tshark': '27', 'desc': '27', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
464	2022-08-04 17:09:53.838732+08	2022-08-04 17:09:53.884673+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '100', 'type': '100', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
578	2022-08-04 17:22:17.422661+08	2022-08-04 17:22:17.453096+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '300', 'type': '300', 'status': '0', 'remark': '200'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
502	2022-08-04 17:13:51.529404+08	2022-08-04 17:13:51.558395+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '138', 'type': '138', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
946	2022-08-05 17:04:01.782459+08	2022-08-05 17:04:07.503397+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'Cannot assign "<QuerySet [<ProtocolField: ProtocolField object (118)>]>": "TestCase.field" must be a "ProtocolField" instance.'}	1
616	2022-08-04 17:25:40.081656+08	2022-08-04 17:25:40.123545+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '319', 'type': '319', 'status': '0', 'remark': '319'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
759	2022-08-04 18:14:50.84639+08	2022-08-04 18:14:50.916204+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '63', 'sdx': '63', 'type': '63', 'length': '63', 'tshark': '63', 'desc': '63', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
654	2022-08-04 17:38:57.906482+08	2022-08-04 17:38:57.932442+08	\N	2	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '347', 'type': '347', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '协议名称必须唯一'}	2
967	2022-08-06 12:35:08.111531+08	2022-08-06 12:35:08.112529+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
691	2022-08-04 17:54:06.846758+08	2022-08-04 17:54:06.906366+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '16', 'sdx': '16', 'type': '16', 'length': '16', 'tshark': '16', 'desc': '16', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
795	2022-08-04 18:29:45.741427+08	2022-08-04 18:29:45.773343+08	\N	2	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'number': '1231', 'field_id': 10, 'pcap': '23', 'expect': '123', 'status': '0', 'remark': '123', 'target': '123'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'number': [ErrorDetail(string='具有 用例编号 的 用例信息表 已存在。', code='unique')]}}	2
830	2022-08-04 20:23:53.473193+08	2022-08-04 20:25:06.656772+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "join() argument must be str, bytes, or os.PathLike object, not 'NoneType'"}	1
1001	2022-08-08 14:46:17.189642+08	2022-08-08 14:46:17.240507+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/70/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
859	2022-08-05 11:25:45.382924+08	2022-08-05 11:25:45.41384+08	\N	\N	False	1	\N	\N	\N	用户表	/system/user/	{'dept': 2, 'username': 'test04', 'name': 'test04', 'password': '***********', 'gender': '0', 'status': '0', 'post': [], 'role': []}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'post': [ErrorDetail(string='列表不能为空。', code='empty')], 'role': [ErrorDetail(string='列表不能为空。', code='empty')]}}	1
1006	2022-08-08 17:01:19.632314+08	2022-08-08 17:01:19.632314+08	\N	\N	True	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	1
895	2022-08-05 14:15:53.325097+08	2022-08-05 14:15:53.378984+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/340/	{}	DELETE	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
928	2022-08-05 16:37:11.552443+08	2022-08-05 16:37:11.67711+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'The `.create()` method does not support writable dotted-source fields by default.\\nWrite an explicit `.create()` method for serializer `api.ptms.testcase.serializers.TestCaseImportSerializer`, or set `read_only=True` on dotted-source serializer fields.'}	1
106	2022-08-02 20:53:16.684587+08	2022-08-02 20:53:35.637001+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'field': 1, 'pcap': 'a', 'value': 'a', 'status': '0', 'remark': 'a'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'field_id': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
180	2022-08-03 11:41:51.670337+08	2022-08-03 11:41:51.828115+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 10:50:40', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': 3, 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [1, 10, 11, 15, 17, 16, 12, 13, 7, 8]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
278	2022-08-03 17:03:31.066163+08	2022-08-03 17:03:31.210948+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 16:27:35', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': 3, 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [10, 11, 54, 55, 56, 57, 12, 13]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
218	2022-08-03 16:13:05.007607+08	2022-08-03 16:13:05.068448+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(23)" 已经存在\\n'}	1
389	2022-08-04 17:01:23.379033+08	2022-08-04 17:01:23.409505+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '26', 'type': '26', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
316	2022-08-03 20:44:55.892593+08	2022-08-03 20:44:55.91653+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'number': 'abc', 'pcap': 'a', 'expect': 'a', 'status': '0', 'remark': 'a', 'field': 10, 'target': 'a'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'field_id': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
541	2022-08-04 17:18:13.912472+08	2022-08-04 17:18:13.959347+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '177', 'type': '177', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
354	2022-08-04 16:49:22.077751+08	2022-08-04 16:49:22.111658+08	\N	2	False	1	\N	\N	\N		/ptms/protocol/field/	{'protocol': 17, 'name': 'client', 'type': 'q', 'length': '12', 'tshark': 'q', 'desc': 'q', 'istl': '1', 'issx': '1', 'sort': 0, 'status': '0', 'remark': 'q'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'demo': [ErrorDetail(string='该字段是必填项。', code='required')]}}	2
427	2022-08-04 17:06:19.273538+08	2022-08-04 17:06:19.302633+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '64', 'type': '64', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
723	2022-08-04 18:08:28.094419+08	2022-08-04 18:08:28.138257+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '28', 'sdx': '28', 'type': '28', 'length': '28', 'tshark': '28', 'desc': '28', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
465	2022-08-04 17:10:04.603912+08	2022-08-04 17:10:04.63488+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '101', 'type': '101', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
579	2022-08-04 17:22:20.046422+08	2022-08-04 17:22:20.079366+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '213', 'type': '213', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
503	2022-08-04 17:13:57.593166+08	2022-08-04 17:13:57.627076+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '139', 'type': '139', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
947	2022-08-05 17:04:39.893022+08	2022-08-05 17:04:40.786647+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'Cannot assign "118": "TestCase.field" must be a "ProtocolField" instance.'}	1
617	2022-08-04 17:26:01.694248+08	2022-08-04 17:26:01.736138+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '320', 'type': '320', 'status': '0', 'remark': '320'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
760	2022-08-04 18:15:01.495474+08	2022-08-04 18:15:01.560302+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '64', 'sdx': '64', 'type': '64', 'length': '64', 'tshark': '64', 'desc': '64', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
655	2022-08-04 17:39:01.879559+08	2022-08-04 17:39:01.904943+08	\N	2	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '347', 'type': '347', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '协议名称必须唯一'}	2
692	2022-08-04 17:54:15.886962+08	2022-08-04 17:54:15.926738+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '17', 'sdx': '17', 'type': '17', 'length': '17', 'tshark': '17', 'desc': '17', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
796	2022-08-04 18:37:46.926105+08	2022-08-04 18:37:46.989935+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/importData	{'updateSupport': ''}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “POST” 不被允许。', code='method_not_allowed')}	1
831	2022-08-04 20:25:51.280611+08	2022-08-04 20:42:05.007872+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "join() argument must be str, bytes, or os.PathLike object, not 'InMemoryUploadedFile'"}	1
860	2022-08-05 11:25:50.547736+08	2022-08-05 11:27:56.565852+08	\N	\N	True	1	\N	\N	\N	用户表	/system/user/	{'dept': 2, 'username': 'test04', 'name': 'test04', 'password': '***********', 'gender': '0', 'status': '0', 'post': [1], 'role': [3]}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
896	2022-08-05 14:16:01.823878+08	2022-08-05 14:16:01.93757+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
929	2022-08-05 16:38:42.88203+08	2022-08-05 16:38:43.761827+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'The `.create()` method does not support writable dotted-source fields by default.\\nWrite an explicit `.create()` method for serializer `api.ptms.testcase.serializers.TestCaseImportSerializer`, or set `read_only=True` on dotted-source serializer fields.'}	1
107	2022-08-02 21:01:29.841845+08	2022-08-02 21:01:30.323824+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'tlpa', 'id': 16}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
109	2022-08-03 09:14:38.340848+08	2022-08-03 09:14:38.340848+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
279	2022-08-03 17:03:54.957367+08	2022-08-03 17:03:55.0548+08	\N	\N	True	1	\N	\N	\N	用户表	/system/user/2/	{'id': 2, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:25:22', 'updateTime': '2022-08-03 17:02:53', 'dept_id': 1, 'dept': 2, 'roles': [{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 17:03:31', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': 3, 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [10, 11, 54, 55, 12, 13, 56, 57]}], 'last_login': '2022-08-03 17:02:53', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': False, 'is_active': True, 'date_joined': '2022-08-03 09:25:22', 'modifier': '1', 'dept_belong_id': '1', 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'username': 'test01', 'email': None, 'mobile': None, 'avatar': None, 'name': 'test01', 'gender': '2', 'creator': 1, 'groups': [], 'user_permissions': [], 'post': [1], 'role': [3]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
181	2022-08-03 13:51:56.853441+08	2022-08-03 13:54:29.725252+08	\N	\N	False	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
390	2022-08-04 17:01:28.619179+08	2022-08-04 17:01:28.651792+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '27', 'type': '27', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
219	2022-08-03 16:13:07.321563+08	2022-08-03 16:13:07.376674+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(24)" 已经存在\\n'}	1
317	2022-08-03 20:45:44.198018+08	2022-08-03 20:45:44.249884+08	\N	\N	True	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'number': 'acs', 'field_id': 2, 'pcap': 'a', 'expect': 's', 'status': '0', 'remark': 's', 'target': 's'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
542	2022-08-04 17:18:22.950308+08	2022-08-04 17:18:22.982223+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '178', 'type': '178', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
355	2022-08-04 16:49:30.879283+08	2022-08-04 16:49:30.910202+08	\N	2	False	1	\N	\N	\N		/ptms/protocol/field/	{'protocol': 17, 'name': 'client', 'type': 'q', 'length': '12', 'tshark': 'q', 'desc': 'q', 'istl': 'Y', 'issx': 'Y', 'sort': 1, 'status': '0', 'remark': 'q'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'demo': [ErrorDetail(string='该字段是必填项。', code='required')]}}	2
428	2022-08-04 17:06:24.028741+08	2022-08-04 17:06:24.061687+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '65', 'type': '65', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
724	2022-08-04 18:08:39.267097+08	2022-08-04 18:08:39.304247+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '29', 'sdx': '29', 'type': '29', 'length': '29', 'tshark': '29', 'desc': '29', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
466	2022-08-04 17:10:14.71355+08	2022-08-04 17:10:14.745719+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '102', 'type': '102', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
580	2022-08-04 17:22:26.940455+08	2022-08-04 17:22:26.999298+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '214', 'type': '214', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
504	2022-08-04 17:14:08.277482+08	2022-08-04 17:14:08.306404+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '140', 'type': '140', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
618	2022-08-04 17:26:08.506095+08	2022-08-04 17:26:08.546985+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '321', 'type': '321', 'status': '0', 'remark': '321'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
761	2022-08-04 18:15:14.805253+08	2022-08-04 18:15:14.842052+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '65', 'sdx': '65', 'type': '65', 'length': '65', 'tshark': '65', 'desc': '65', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
656	2022-08-04 17:39:10.742366+08	2022-08-04 17:39:10.771696+08	\N	2	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '347', 'type': '347', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '协议名称必须唯一'}	2
693	2022-08-04 17:54:31.067274+08	2022-08-04 17:54:31.157426+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '18', 'sdx': '18', 'type': '18', 'length': '18', 'tshark': '18', 'desc': '18', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
797	2022-08-04 18:39:57.235116+08	2022-08-04 18:39:57.284963+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/importData	{'updateSupport': ''}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “POST” 不被允许。', code='method_not_allowed')}	1
832	2022-08-04 20:43:52.596432+08	2022-08-04 20:45:52.222818+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "join() argument must be str, bytes, or os.PathLike object, not 'InMemoryUploadedFile'"}	1
861	2022-08-05 11:28:21.896947+08	2022-08-05 11:33:17.07681+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_ptms_protocol_type_name_5fcb28bc_uniq"\\nDETAIL:  键值"(name)=()" 已经存在\\n'}	1
897	2022-08-05 14:32:45.662176+08	2022-08-05 14:32:45.687714+08	\N	\N	False	1	\N	\N	\N	字段信息表	/ptms/protocol/field/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “POST” 不被允许。', code='method_not_allowed')}	1
930	2022-08-05 16:38:59.524233+08	2022-08-05 16:38:59.605017+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'The `.create()` method does not support writable dotted-source fields by default.\\nWrite an explicit `.create()` method for serializer `api.ptms.testcase.serializers.TestCaseImportSerializer`, or set `read_only=True` on dotted-source serializer fields.'}	1
110	2022-08-03 09:15:33.341052+08	2022-08-03 09:15:33.897938+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'rjdt', 'id': 19}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
948	2022-08-05 17:06:40.991802+08	2022-08-05 17:06:41.100478+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'Cannot assign "118": "TestCase.field" must be a "ProtocolField" instance.'}	1
182	2022-08-03 13:57:21.027385+08	2022-08-03 13:57:40.329578+08	\N	2	True	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	2
391	2022-08-04 17:01:35.251121+08	2022-08-04 17:01:35.285744+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '28', 'type': '28', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
220	2022-08-03 16:13:09.387199+08	2022-08-03 16:13:09.447894+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(25)" 已经存在\\n'}	1
280	2022-08-03 17:04:22.873649+08	2022-08-03 17:04:37.459163+08	\N	2	True	1	\N	\N	\N	角色表	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '注销成功'}	2
318	2022-08-03 20:49:37.874239+08	2022-08-03 20:49:37.891989+08	\N	\N	False	1	\N	\N	\N		/system/login	{'username': 'test01', 'password': '***********', 'captcha': 'lxcw', 'id': 78}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '验证码过期'}	\N
543	2022-08-04 17:18:29.198649+08	2022-08-04 17:18:29.228137+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '179', 'type': '179', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
356	2022-08-04 16:49:35.614539+08	2022-08-04 16:49:35.644235+08	\N	2	False	1	\N	\N	\N		/ptms/protocol/field/	{'protocol': 17, 'name': 'client', 'type': 'q', 'length': '12', 'tshark': 'q', 'desc': 'q', 'istl': 'Y', 'issx': 'Y', 'sort': 1, 'status': '0', 'remark': 'q'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'demo': [ErrorDetail(string='该字段是必填项。', code='required')]}}	2
429	2022-08-04 17:06:27.44137+08	2022-08-04 17:06:27.469296+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '66', 'type': '66', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
725	2022-08-04 18:08:49.403376+08	2022-08-04 18:08:49.44061+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '30', 'sdx': '30', 'type': '30', 'length': '30', 'tshark': '30', 'desc': '30', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
467	2022-08-04 17:10:21.94259+08	2022-08-04 17:10:21.972425+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '103', 'type': '103', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
581	2022-08-04 17:22:32.383106+08	2022-08-04 17:22:32.413254+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '215', 'type': '215', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
505	2022-08-04 17:14:13.580515+08	2022-08-04 17:14:13.610393+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '141', 'type': '141', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
968	2022-08-06 12:35:15.987385+08	2022-08-06 12:35:16.294256+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ltpp', 'id': 125}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
619	2022-08-04 17:26:13.474383+08	2022-08-04 17:26:13.517287+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '322', 'type': '322', 'status': '0', 'remark': '322'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
762	2022-08-04 18:15:22.855208+08	2022-08-04 18:15:22.890967+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '66', 'sdx': '66', 'type': '66', 'length': '66', 'tshark': '66', 'desc': '66', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
657	2022-08-04 17:39:16.406436+08	2022-08-04 17:39:16.450317+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '348', 'type': '348', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
981	2022-08-08 13:49:59.24194+08	2022-08-08 13:49:59.288544+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/13/	{'id': 13, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-02 20:08:57', 'updateTime': '2022-08-02 20:08:57', 'modifier': '1', 'dept_belong_id': '1', 'status': '0', 'sort': 4, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'redis-list', 'name': '任务管理', 'type': 'C', 'link': '1', 'path': 'job', 'component': 'ptms/job/index', 'cache': '0', 'visible': '0', 'query': None, 'perms': 'ptms:job:list', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 10}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
694	2022-08-04 17:54:44.579788+08	2022-08-04 17:54:44.658612+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '19', 'sdx': '19', 'type': '19', 'length': '19', 'tshark': '19', 'desc': '19', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
798	2022-08-04 18:40:13.343279+08	2022-08-04 18:40:13.364224+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/importData	{'updateSupport': ''}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “POST” 不被允许。', code='method_not_allowed')}	1
986	2022-08-08 13:55:34.970738+08	2022-08-08 13:55:35.018435+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/68/	{'id': 68, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-08 13:49:02', 'updateTime': '2022-08-08 13:50:08', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 2, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'eye-open', 'name': '协议解析', 'type': 'C', 'link': '1', 'path': 'analysis', 'component': 'ptms/analysis/index', 'cache': '0', 'visible': '0', 'query': None, 'perms': 'pmts:analysis:list', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 10}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
833	2022-08-04 20:46:00.601993+08	2022-08-04 20:46:09.341912+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "join() argument must be str, bytes, or os.PathLike object, not 'InMemoryUploadedFile'"}	1
862	2022-08-05 11:33:47.678481+08	2022-08-05 11:33:48.212696+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'urzp', 'id': 102}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
898	2022-08-05 14:33:29.142203+08	2022-08-05 14:33:29.194093+08	\N	\N	False	1	\N	\N	\N	字段信息表	/ptms/protocol/field/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “POST” 不被允许。', code='method_not_allowed')}	1
111	2022-08-03 09:17:19.044902+08	2022-08-03 09:17:25.02257+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 2, 'name': '用户查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:user:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
183	2022-08-03 13:58:15.510559+08	2022-08-03 13:58:16.011555+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'hhft', 'id': 53}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
392	2022-08-04 17:01:41.726493+08	2022-08-04 17:01:41.758408+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '29', 'type': '29', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
221	2022-08-03 16:13:10.405668+08	2022-08-03 16:13:10.461143+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(26)" 已经存在\\n'}	1
281	2022-08-03 17:04:45.021474+08	2022-08-03 17:16:21.289693+08	\N	\N	False	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	\N
544	2022-08-04 17:18:36.65826+08	2022-08-04 17:18:36.687652+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '180', 'type': '180', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
319	2022-08-03 20:49:41.956046+08	2022-08-03 20:49:42.640331+08	\N	2	True	1	\N	\N	\N		/system/login	{'username': 'test01', 'password': '***********', 'captcha': 'awaa', 'id': 80}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	2
430	2022-08-04 17:06:32.015945+08	2022-08-04 17:06:32.046447+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '67', 'type': '67', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
357	2022-08-04 16:49:40.049805+08	2022-08-04 16:49:40.076733+08	\N	2	False	1	\N	\N	\N		/ptms/protocol/field/	{'protocol': 17, 'name': 'client', 'type': 'q', 'length': '12', 'tshark': 'q', 'desc': 'q', 'istl': 'Y', 'issx': 'Y', 'sort': 1, 'status': '0', 'remark': 'q'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'demo': [ErrorDetail(string='该字段是必填项。', code='required')]}}	2
726	2022-08-04 18:09:00.059044+08	2022-08-04 18:09:00.095226+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '31', 'sdx': '31', 'type': '31', 'length': '31', 'tshark': '31', 'desc': '31', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
468	2022-08-04 17:10:29.466834+08	2022-08-04 17:10:29.496797+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '104', 'type': '104', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
582	2022-08-04 17:22:37.837912+08	2022-08-04 17:22:37.871821+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '216', 'type': '216', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
506	2022-08-04 17:14:19.746613+08	2022-08-04 17:14:19.777532+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '142', 'type': '142', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
949	2022-08-05 17:07:18.29987+08	2022-08-05 17:07:19.206301+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'Cannot assign "<QuerySet [<ProtocolField: ProtocolField object (118)>]>": "TestCase.field" must be a "ProtocolField" instance.'}	1
620	2022-08-04 17:26:18.862223+08	2022-08-04 17:26:18.894924+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '323', 'type': '323', 'status': '0', 'remark': '323'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
763	2022-08-04 18:15:33.007366+08	2022-08-04 18:15:33.047264+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '67', 'sdx': '67', 'type': '67', 'length': '67', 'tshark': '67', 'desc': '67', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
658	2022-08-04 17:42:23.955862+08	2022-08-04 17:42:23.997658+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '449', 'type': '449', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
799	2022-08-04 18:41:23.752983+08	2022-08-04 18:41:24.030244+08	\N	2	True	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'number': 'Email_http_host_002', 'field_id': 9, 'pcap': 'C:\\\\Users\\\\admin\\\\Desktop\\\\素材_new(1)', 'expect': 'C:\\\\Users\\\\admin\\\\Desktop\\\\素材_new(1)', 'status': '0', 'remark': 'C:\\\\Users\\\\admin\\\\Desktop\\\\素材_new(1)', 'target': 'C:\\\\Users\\\\admin\\\\Desktop\\\\素材_new(1)'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
834	2022-08-04 20:46:21.290517+08	2022-08-04 20:46:35.301855+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "join() argument must be str, bytes, or os.PathLike object, not 'InMemoryUploadedFile'"}	1
969	2022-08-06 13:36:19.156974+08	2022-08-06 14:39:27.788169+08	\N	\N	False	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
863	2022-08-05 11:33:58.069453+08	2022-08-05 11:35:11.086967+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "You cannot call `.save()` after accessing `serializer.data`.If you need to access data before committing to the database then inspect 'serializer.validated_data' instead. "}	1
899	2022-08-05 14:34:41.346015+08	2022-08-05 14:34:42.539803+08	\N	\N	False	1	\N	\N	\N	字段信息表	/ptms/protocol/field/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'length': [ErrorDetail(string='请填写合法的整数值。', code='invalid')], 'protocol': [ErrorDetail(string='类型错误。期望为主键，获得的类型为 str。', code='incorrect_type')]}}	1
1002	2022-08-08 15:57:39.071797+08	2022-08-08 15:57:39.071797+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
1007	2022-08-09 09:50:37.342383+08	2022-08-09 09:50:37.732338+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'apwj', 'id': 144}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1057	2022-08-09 18:23:31.177744+08	2022-08-09 18:23:31.177744+08	\N	\N	0	1	\N	\N	\N	定时任务表	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
112	2022-08-03 09:18:41.859503+08	2022-08-03 09:18:41.967216+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/	{'name': '产品测试', 'key': 'tester', 'sort': 0, 'status': '0', 'menu': [10, 11, 12, 13], 'dept': [], 'menu_check_strictly': True, 'dept_check_strictly': True, 'remark': '产品测试'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
950	2022-08-05 17:10:35.863696+08	2022-08-05 17:10:35.863696+08	\N	\N	True	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	1
184	2022-08-03 13:59:11.455066+08	2022-08-03 13:59:11.55169+08	\N	\N	True	1	\N	\N	\N	用户表	/system/user/2/	{'id': 2, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:25:22', 'updateTime': '2022-08-03 13:57:21', 'dept_id': 2, 'dept': 2, 'roles': [{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 11:41:51', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': 3, 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [1, 15, 8, 10, 11, 7, 17, 12, 16, 13]}], 'last_login': '2022-08-03 13:57:21', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': False, 'is_active': True, 'date_joined': '2022-08-03 09:25:22', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'username': 'test01', 'email': None, 'mobile': None, 'avatar': None, 'name': 'test01', 'gender': '2', 'creator': 1, 'groups': [], 'user_permissions': [], 'post': [1], 'role': [3]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
282	2022-08-03 17:23:16.845253+08	2022-08-03 17:23:17.385654+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'hiqs', 'id': 74}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
222	2022-08-03 16:13:11.444312+08	2022-08-03 16:13:11.505148+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(27)" 已经存在\\n'}	1
393	2022-08-04 17:01:47.806696+08	2022-08-04 17:01:47.836616+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '30', 'type': '30', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
320	2022-08-03 20:51:06.246013+08	2022-08-03 20:51:06.271635+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'tds', 'type': 'tds', 'status': '0', 'remark': 'dsds'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
545	2022-08-04 17:18:46.483121+08	2022-08-04 17:18:46.514935+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '181', 'type': '181', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
358	2022-08-04 16:49:44.564621+08	2022-08-04 16:49:44.596538+08	\N	2	False	1	\N	\N	\N		/ptms/protocol/field/	{'protocol': 17, 'name': 'client', 'type': 'q', 'length': '12', 'tshark': 'q', 'desc': 'q', 'istl': 'Y', 'issx': 'Y', 'sort': 1, 'status': '0', 'remark': 'q'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'demo': [ErrorDetail(string='该字段是必填项。', code='required')]}}	2
431	2022-08-04 17:06:45.132389+08	2022-08-04 17:06:45.175276+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '68', 'type': '68', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
727	2022-08-04 18:09:11.010645+08	2022-08-04 18:09:11.050482+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '32', 'sdx': '32', 'type': '32', 'length': '32', 'tshark': '32', 'desc': '32', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
469	2022-08-04 17:10:36.534624+08	2022-08-04 17:10:36.567726+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '105', 'type': '105', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
583	2022-08-04 17:22:38.942933+08	2022-08-04 17:22:38.975357+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '301', 'type': '301', 'status': '0', 'remark': '301'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
507	2022-08-04 17:14:24.392408+08	2022-08-04 17:14:24.424356+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '143', 'type': '143', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
621	2022-08-04 17:26:25.255252+08	2022-08-04 17:26:25.313097+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '324', 'type': '324', 'status': '0', 'remark': '324'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
659	2022-08-04 17:44:13.673248+08	2022-08-04 17:44:13.689203+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '1312312312312312312', 'type': '3132123123121312312312312312312312312312312312312', 'status': '0', 'remark': '3132123123121312312312312312312312312312312312312'}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	\N
764	2022-08-04 18:15:44.904033+08	2022-08-04 18:15:44.941768+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '68', 'sdx': '68', 'type': '68', 'length': '68', 'tshark': '68', 'desc': '68', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
800	2022-08-04 18:41:37.843951+08	2022-08-04 18:41:37.873627+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/importData	{'updateSupport': ''}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “POST” 不被允许。', code='method_not_allowed')}	1
835	2022-08-04 20:46:42.660025+08	2022-08-04 20:47:48.003401+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "join() argument must be str, bytes, or os.PathLike object, not 'InMemoryUploadedFile'"}	1
864	2022-08-05 11:35:27.856454+08	2022-08-05 11:35:49.602422+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_ptms_protocol_type_name_5fcb28bc_uniq"\\nDETAIL:  键值"(name)=()" 已经存在\\n'}	1
900	2022-08-05 14:35:55.6445+08	2022-08-05 14:35:55.716758+08	\N	\N	False	1	\N	\N	\N	字段信息表	/ptms/protocol/field/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'length': [ErrorDetail(string='请填写合法的整数值。', code='invalid')], 'protocol': [ErrorDetail(string='类型错误。期望为主键，获得的类型为 str。', code='incorrect_type')]}}	1
113	2022-08-03 09:20:17.556399+08	2022-08-03 09:20:17.706397+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/	{'name': '管理员', 'key': 'admin', 'sort': 2, 'status': '0', 'menu': [10, 11, 12, 13, 1, 2, 14, 3, 4, 5, 6, 7, 8, 9], 'dept': [], 'menu_check_strictly': True, 'dept_check_strictly': True}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
185	2022-08-03 14:00:48.297608+08	2022-08-03 14:00:48.456405+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 11:41:51', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': 3, 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [1, 15, 8, 10, 11, 7, 17, 12, 16, 13]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
283	2022-08-03 17:24:07.904925+08	2022-08-03 17:24:08.043871+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 17:04:22', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': '3', 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [10, 11, 54, 55, 12, 13, 56, 57]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
223	2022-08-03 16:13:12.439772+08	2022-08-03 16:13:12.512581+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(28)" 已经存在\\n'}	1
394	2022-08-04 17:01:52.936559+08	2022-08-04 17:01:52.971466+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '31', 'type': '31', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
321	2022-08-03 20:51:16.335681+08	2022-08-03 20:51:16.362573+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'gre', 'type': 'gre', 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
546	2022-08-04 17:18:52.904662+08	2022-08-04 17:18:52.937227+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '182', 'type': '182', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
359	2022-08-04 16:52:08.226678+08	2022-08-04 16:52:08.296802+08	\N	2	False	1	\N	\N	\N		/ptms/protocol/field/	{'protocol': 8, 'name': '12', 'type': '12', 'length': '12', 'tshark': '12', 'desc': '12', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0', 'remark': '12'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'demo': [ErrorDetail(string='该字段是必填项。', code='required')]}}	2
432	2022-08-04 17:06:50.390377+08	2022-08-04 17:06:50.435257+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '69', 'type': '69', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
728	2022-08-04 18:09:18.735597+08	2022-08-04 18:09:18.796846+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '33', 'sdx': '33', 'type': '33', 'length': '33', 'tshark': '33', 'desc': '33', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
470	2022-08-04 17:10:44.240965+08	2022-08-04 17:10:44.269403+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '106', 'type': '106', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
584	2022-08-04 17:22:43.706573+08	2022-08-04 17:22:43.78636+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '217', 'type': '217', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
508	2022-08-04 17:14:28.936326+08	2022-08-04 17:14:28.965249+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '144', 'type': '144', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
951	2022-08-05 17:10:44.953915+08	2022-08-05 17:10:45.49927+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'kycu', 'id': 110}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
622	2022-08-04 17:26:32.00656+08	2022-08-04 17:26:32.057425+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '325', 'type': '325', 'status': '0', 'remark': '325'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
765	2022-08-04 18:15:55.258583+08	2022-08-04 18:15:55.293473+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '69', 'sdx': '69', 'type': '69', 'length': '69', 'tshark': '69', 'desc': '69', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
660	2022-08-04 17:44:25.065986+08	2022-08-04 17:44:34.888684+08	\N	\N	True	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	1
801	2022-08-04 18:43:35.588623+08	2022-08-04 18:43:35.60561+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/importData	{'updateSupport': ''}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “POST” 不被允许。', code='method_not_allowed')}	1
970	2022-08-06 14:39:34.377369+08	2022-08-06 14:39:34.695001+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'rojd', 'id': 128}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
836	2022-08-04 20:47:56.175409+08	2022-08-04 20:49:02.930941+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "join() argument must be str, bytes, or os.PathLike object, not 'InMemoryUploadedFile'"}	1
982	2022-08-08 13:50:08.454039+08	2022-08-08 13:50:08.499666+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/68/	{'id': 68, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-08 13:49:02', 'updateTime': '2022-08-08 13:49:02', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'eye-open', 'name': '协议解析', 'type': 'C', 'link': '1', 'path': 'analysis', 'component': 'ptms/analysis/index', 'cache': '0', 'visible': '0', 'query': None, 'perms': 'pmts:analysis:list', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 10}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
865	2022-08-05 11:47:10.96326+08	2022-08-05 11:47:11.041051+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/180/	{}	DELETE	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
901	2022-08-05 14:36:34.23754+08	2022-08-05 14:36:34.311707+08	\N	\N	False	1	\N	\N	\N	字段信息表	/ptms/protocol/field/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'protocol': [ErrorDetail(string='类型错误。期望为主键，获得的类型为 str。', code='incorrect_type')]}}	1
114	2022-08-03 09:20:44.711546+08	2022-08-03 09:20:44.800364+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/	{'name': '产品测试', 'key': 'tester', 'sort': 3, 'status': '0', 'menu': [10, 11, 12, 13], 'dept': [], 'menu_check_strictly': True, 'dept_check_strictly': True, 'remark': '产品测试'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
186	2022-08-03 14:19:36.254647+08	2022-08-03 14:19:36.307025+08	\N	\N	True	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'field_id': 2, 'pcap': 'a', 'expect': 'a', 'status': '0', 'remark': 'a', 'target': 'a'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
284	2022-08-03 17:24:20.656448+08	2022-08-03 17:24:20.79802+08	\N	\N	True	1	\N	\N	\N	角色表	/system/role/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-03 09:20:44', 'updateTime': '2022-08-03 17:24:07', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '产品测试', 'name': '产品测试', 'key': 'tester', 'admin': False, 'data_scope': '3', 'dept_check_strictly': True, 'menu_check_strictly': True, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [10, 11, 54, 55, 12, 13, 56, 57]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
224	2022-08-03 16:13:14.977788+08	2022-08-03 16:13:15.049162+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(29)" 已经存在\\n'}	1
395	2022-08-04 17:01:58.211326+08	2022-08-04 17:01:58.246236+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '32', 'type': '32', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
322	2022-08-03 20:51:29.801119+08	2022-08-03 20:51:29.82878+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'mysql', 'type': 'mysql', 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
547	2022-08-04 17:18:58.699299+08	2022-08-04 17:18:58.730829+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '183', 'type': '183', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
360	2022-08-04 16:52:13.259563+08	2022-08-04 16:52:13.288792+08	\N	2	False	1	\N	\N	\N		/ptms/protocol/field/	{'protocol': 8, 'name': '12', 'type': '12', 'length': '12', 'tshark': '12', 'desc': '12', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0', 'remark': '12'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'demo': [ErrorDetail(string='该字段是必填项。', code='required')]}}	2
433	2022-08-04 17:06:55.841814+08	2022-08-04 17:06:55.871302+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '70', 'type': '70', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
729	2022-08-04 18:09:26.531559+08	2022-08-04 18:09:26.569606+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '34', 'sdx': '34', 'type': '34', 'length': '34', 'tshark': '34', 'desc': '34', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
471	2022-08-04 17:10:52.349051+08	2022-08-04 17:10:52.380244+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '107', 'type': '107', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
585	2022-08-04 17:22:45.946769+08	2022-08-04 17:22:45.98368+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '302', 'type': '302', 'status': '0', 'remark': '302'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
509	2022-08-04 17:14:35.481183+08	2022-08-04 17:14:35.513126+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '145', 'type': '145', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
952	2022-08-05 17:11:00.23796+08	2022-08-05 17:11:00.33327+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'Cannot assign "<QuerySet [<ProtocolField: ProtocolField object (118)>]>": "TestCase.field" must be a "ProtocolField" instance.'}	1
623	2022-08-04 17:26:38.949138+08	2022-08-04 17:26:38.980874+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '326', 'type': '326', 'status': '0', 'remark': '326'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
766	2022-08-04 18:15:59.716203+08	2022-08-04 18:15:59.741638+08	\N	2	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'number': 'D:\\\\baiduwangpan\\\\BaiduNetdisk\\\\AutoUpdate\\\\Download\\\\MainAppD:\\\\baiduwangpan\\\\BaiduNetdisk\\\\AutoUpdate\\\\Download\\\\MainAppD:\\\\baiduwangpan\\\\BaiduNetdisk\\\\AutoUpdate\\\\Download\\\\MainApp', 'pcap': 'D:\\\\baiduwangpan\\\\BaiduNetdisk\\\\AutoUpdate\\\\Download\\\\MainApp', 'expect': '123123123~!@#$%^&*()_+<>?:"', 'status': '0', 'target': 'D:\\\\baiduwangpan\\\\BaiduNetdisk\\\\AutoUpdate\\\\Download\\\\MainApp\\\\aa.json'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'field_id': [ErrorDetail(string='该字段是必填项。', code='required')]}}	2
661	2022-08-04 17:44:45.855825+08	2022-08-04 17:44:47.7233+08	\N	2	True	1	\N	\N	\N		/system/login	{'username': 'test01', 'password': '***********', 'captcha': 'vkwe', 'id': 91}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	2
802	2022-08-04 18:48:07.307412+08	2022-08-04 18:48:07.358339+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/importData	{'updateSupport': ''}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “POST” 不被允许。', code='method_not_allowed')}	1
971	2022-08-06 15:39:48.902001+08	2022-08-06 15:39:49.194454+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ctsh', 'id': 130}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
837	2022-08-04 20:49:13.166452+08	2022-08-04 20:50:04.920373+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "join() argument must be str, bytes, or os.PathLike object, not 'InMemoryUploadedFile'"}	1
866	2022-08-05 11:47:13.036754+08	2022-08-05 11:47:13.110558+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/181/	{}	DELETE	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
983	2022-08-08 13:51:23.902286+08	2022-08-08 13:51:23.939187+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 10, 'name': '数据筛选', 'icon': 'shopping', 'type': 'C', 'sort': 5, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'path': 'filter', 'component': 'ptms/filter/index', 'perms': 'pmts:filter:list'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
902	2022-08-05 14:41:02.939781+08	2022-08-05 14:47:52.023384+08	\N	\N	False	1	\N	\N	\N	字段信息表	/ptms/protocol/field/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'protocol': [ErrorDetail(string='类型错误。期望为主键，获得的类型为 str。', code='incorrect_type')]}}	1
1003	2022-08-08 15:57:47.220753+08	2022-08-08 15:57:47.528003+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'tjns', 'id': 138}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
115	2022-08-03 09:23:42.609549+08	2022-08-03 09:23:42.782708+08	\N	\N	False	1	\N	\N	\N	部门表	/system/dept/	{'parent': 1, 'name': '产品测试', 'sort': 1, 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dept_pkey"\\nDETAIL:  键值"(id)=(1)" 已经存在\\n'}	1
187	2022-08-03 14:19:36.926094+08	2022-08-03 14:19:37.701814+08	\N	2	True	1	\N	\N	\N		/system/login	{'username': 'test01', 'password': '***********', 'captcha': 'olev', 'id': 54}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	2
225	2022-08-03 16:13:16.921919+08	2022-08-03 16:13:16.974355+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(30)" 已经存在\\n'}	1
285	2022-08-03 17:25:28.534996+08	2022-08-03 17:25:52.913556+08	\N	2	True	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '注销成功'}	2
396	2022-08-04 17:02:03.290233+08	2022-08-04 17:02:03.320154+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '33', 'type': '33', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
323	2022-08-03 20:51:40.171691+08	2022-08-03 20:51:40.207662+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'LINK', 'type': 'LINK', 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
548	2022-08-04 17:19:05.56893+08	2022-08-04 17:19:05.598975+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '184', 'type': '184', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
434	2022-08-04 17:07:01.316975+08	2022-08-04 17:07:01.34812+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '71', 'type': '71', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
730	2022-08-04 18:09:35.394216+08	2022-08-04 18:09:35.434863+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '35', 'sdx': '35', 'type': '35', 'length': '35', 'tshark': '35', 'desc': '35', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
472	2022-08-04 17:10:58.552822+08	2022-08-04 17:10:58.583402+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '108', 'type': '108', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
586	2022-08-04 17:22:48.953529+08	2022-08-04 17:22:48.992159+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '218', 'type': '218', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
510	2022-08-04 17:14:41.408644+08	2022-08-04 17:14:41.440558+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '146', 'type': '146', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
953	2022-08-05 17:14:12.213266+08	2022-08-05 17:14:12.31221+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'Cannot assign "<QuerySet [<ProtocolField: ProtocolField object (118)>]>": "TestCase.field" must be a "ProtocolField" instance.'}	1
624	2022-08-04 17:26:44.758977+08	2022-08-04 17:26:44.793884+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '327', 'type': '327', 'status': '0', 'remark': '327'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
767	2022-08-04 18:16:04.252026+08	2022-08-04 18:16:04.295911+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '70', 'sdx': '70', 'type': '70', 'length': '70', 'tshark': '70', 'desc': '70', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
662	2022-08-04 17:45:18.25038+08	2022-08-04 17:45:18.296249+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '131223412412341234123412341234', 'type': '12341241241241241241234124123412341234123412341234123', 'status': '0', 'remark': '4124124123412341234123412341241234123412342134123412341234123432'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
972	2022-08-06 15:42:40.132224+08	2022-08-06 15:42:40.132224+08	\N	\N	0	1	\N	\N	\N	用例信息表	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
803	2022-08-04 18:48:42.637718+08	2022-08-04 18:48:42.691541+08	\N	\N	True	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'number': 'sdfsfsddfd', 'field_id': 3, 'pcap': 'a', 'expect': 'sf', 'status': '0', 'remark': 's', 'target': 'a'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
838	2022-08-04 20:50:18.677959+08	2022-08-04 20:50:18.750947+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "'utf-8' codec can't decode byte 0x82 in position 16: invalid start byte"}	1
984	2022-08-08 13:52:01.759766+08	2022-08-08 13:52:01.81462+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/13/	{'id': 13, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-02 20:08:57', 'updateTime': '2022-08-08 13:49:59', 'modifier': '1', 'dept_belong_id': '1', 'status': '0', 'sort': 5, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'redis-list', 'name': '任务管理', 'type': 'C', 'link': '1', 'path': 'job', 'component': 'ptms/job/index', 'cache': '0', 'visible': '0', 'query': None, 'perms': 'ptms:job:list', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 10}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
867	2022-08-05 11:47:14.660313+08	2022-08-05 11:47:14.734114+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/179/	{}	DELETE	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
987	2022-08-08 13:55:40.560667+08	2022-08-08 13:55:40.610077+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/69/	{'id': 69, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-08 13:51:23', 'updateTime': '2022-08-08 13:52:08', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'shopping', 'name': '数据筛选', 'type': 'C', 'link': '1', 'path': 'filter', 'component': 'ptms/filter/index', 'cache': '0', 'visible': '0', 'query': None, 'perms': 'pmts:filter:list', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 10}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
903	2022-08-05 14:49:16.489224+08	2022-08-05 14:49:59.273105+08	\N	\N	False	1	\N	\N	\N	字段信息表	/ptms/protocol/field/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  null value in column "status" of relation "api_ptms_protocol_field" violates not-null constraint\\nDETAIL:  失败, 行包含(113, 2022-08-05 14:49:59.179412+08, 2022-08-05 14:49:59.183074+08, null, null, null, 1, null, null, s, rdpssss, 0, null, null, s, 1, 1, null, 341, null, null, 0).\\n'}	1
1004	2022-08-08 16:16:58.239508+08	2022-08-08 16:16:58.239508+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
1008	2022-08-09 09:51:43.196256+08	2022-08-09 09:51:43.23715+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/68/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
116	2022-08-03 09:23:44.60751+08	2022-08-03 09:23:44.643815+08	\N	\N	True	1	\N	\N	\N	部门表	/system/dept/	{'parent': 1, 'name': '产品测试', 'sort': 1, 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
188	2022-08-03 14:19:58.65397+08	2022-08-03 14:19:58.704834+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'ftp', 'type': 'ftp', 'status': '0', 'remark': '123'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
286	2022-08-03 17:26:08.744271+08	2022-08-03 17:26:09.225578+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'esnk', 'id': 76}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
226	2022-08-03 16:13:18.994+08	2022-08-03 16:13:19.046859+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 11, 'name': '协议查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'ptms:protocol:query'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(31)" 已经存在\\n'}	1
397	2022-08-04 17:02:13.982084+08	2022-08-04 17:02:14.012911+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '34', 'type': '34', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
324	2022-08-03 20:51:50.025705+08	2022-08-03 20:51:50.051749+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'CFLOW', 'type': 'CFLOW', 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
549	2022-08-04 17:19:11.563953+08	2022-08-04 17:19:11.594871+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '185', 'type': '185', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
435	2022-08-04 17:07:08.995117+08	2022-08-04 17:07:09.027249+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '72', 'type': '72', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
731	2022-08-04 18:09:44.39594+08	2022-08-04 18:09:44.435971+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': '36', 'sdx': '36', 'type': '36', 'length': '36', 'tshark': '36', 'desc': '36', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
473	2022-08-04 17:11:05.037867+08	2022-08-04 17:11:05.067777+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '109', 'type': '109', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
587	2022-08-04 17:22:50.845804+08	2022-08-04 17:22:50.86986+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': 'a', 'type': 'a', 'status': '0', 'remark': 'a'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '协议名称必须唯一'}	1
511	2022-08-04 17:14:46.809779+08	2022-08-04 17:14:46.863634+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '147', 'type': '147', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
954	2022-08-05 17:15:20.736586+08	2022-08-05 17:15:21.558676+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "The field 'protocolName' was included on serializer TestCaseImportSerializer in the 'exclude' option, but does not match any model field."}	1
625	2022-08-04 17:26:51.70188+08	2022-08-04 17:26:51.732626+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '328', 'type': '328', 'status': '0', 'remark': '328'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
768	2022-08-04 18:16:07.796417+08	2022-08-04 18:16:07.884183+08	\N	2	True	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'number': 'D:\\\\baiduwangpan\\\\BaiduNetdisk\\\\AutoUpdate\\\\Download\\\\MainAppD:\\\\baiduwangpan\\\\BaiduNetdisk\\\\AutoUpdate\\\\Download\\\\MainAppD:\\\\baiduwangpan\\\\BaiduNetdisk\\\\AutoUpdate\\\\Download\\\\MainApp', 'field_id': 8, 'pcap': 'D:\\\\baiduwangpan\\\\BaiduNetdisk\\\\AutoUpdate\\\\Download\\\\MainApp', 'expect': '123123123~!@#$%^&*()_+<>?:"', 'status': '0', 'target': 'D:\\\\baiduwangpan\\\\BaiduNetdisk\\\\AutoUpdate\\\\Download\\\\MainApp\\\\aa.json'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
663	2022-08-04 17:45:41.56922+08	2022-08-04 17:45:41.596933+08	\N	2	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '41234123412342342345353453252352353252353245325235234523523523523453', 'type': '234523523523455555555555555555555555555555555555555555523452345', 'status': '0', 'remark': '2345235234444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'name': [ErrorDetail(string='请确保这个字段不能超过 50 个字符。', code='max_length')]}}	2
804	2022-08-04 19:13:14.200338+08	2022-08-04 19:13:14.673796+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ydca', 'id': 95}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
973	2022-08-06 16:47:38.663248+08	2022-08-06 16:47:38.980531+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'tfpt', 'id': 131}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
839	2022-08-04 20:52:44.350052+08	2022-08-04 20:52:44.442088+08	\N	\N	False	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "'gbk' codec can't decode byte 0xa2 in position 50: illegal multibyte sequence"}	1
868	2022-08-05 11:47:16.310874+08	2022-08-05 11:47:16.375702+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/182/	{}	DELETE	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
985	2022-08-08 13:52:08.481423+08	2022-08-08 13:52:08.530289+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/69/	{'id': 69, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-08 13:51:23', 'updateTime': '2022-08-08 13:51:23', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 4, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'shopping', 'name': '数据筛选', 'type': 'C', 'link': '1', 'path': 'filter', 'component': 'ptms/filter/index', 'cache': '0', 'visible': '0', 'query': None, 'perms': 'pmts:filter:list', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 10}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
904	2022-08-05 14:50:17.839799+08	2022-08-05 14:50:18.328228+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ymda', 'id': 106}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
988	2022-08-08 13:55:50.81356+08	2022-08-08 13:55:50.86029+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/12/	{'id': 12, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-02 20:07:46', 'updateTime': '2022-08-02 20:07:46', 'modifier': '1', 'dept_belong_id': '1', 'status': '0', 'sort': 4, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'tree-table', 'name': '用例管理', 'type': 'C', 'link': '1', 'path': 'testcase', 'component': 'ptms/testcase/index', 'cache': '0', 'visible': '0', 'query': None, 'perms': 'ptms:testcase:list', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 10}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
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
398	2022-08-04 17:02:19.232096+08	2022-08-04 17:02:19.262857+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '35', 'type': '35', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
146	2022-08-03 10:02:20.877006+08	2022-08-03 10:02:21.521609+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'taft', 'id': 34}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
325	2022-08-03 20:55:12.836944+08	2022-08-03 20:55:12.872397+08	\N	2	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 2, 'name': 'cookie', 'type': '1', 'length': '1', 'tshark': '', 'istl': 'Y', 'issx': 'Y', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
147	2022-08-03 10:05:43.535302+08	2022-08-03 10:05:44.022289+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'hulq', 'id': 35}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
550	2022-08-04 17:19:16.739442+08	2022-08-04 17:19:16.770782+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '186', 'type': '186', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
148	2022-08-03 10:07:48.994909+08	2022-08-03 10:07:49.513881+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ezsr', 'id': 36}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
436	2022-08-04 17:07:13.70801+08	2022-08-04 17:07:13.739432+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '73', 'type': '73', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
149	2022-08-03 10:09:10.53143+08	2022-08-03 10:09:39.4665+08	\N	\N	False	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	\N
150	2022-08-03 10:17:33.463054+08	2022-08-03 10:17:34.679511+08	\N	\N	False	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'texo', 'id': 39}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': ErrorDetail(string='账号/密码不正确', code='no_active_account')}	\N
474	2022-08-04 17:11:11.55442+08	2022-08-04 17:11:11.598873+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '110', 'type': '110', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
151	2022-08-03 10:18:08.954442+08	2022-08-03 10:18:09.758685+08	\N	2	True	1	\N	\N	\N		/system/login	{'username': 'test01', 'password': '***********', 'captcha': 'hrsx', 'id': 41}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	2
588	2022-08-04 17:22:52.178905+08	2022-08-04 17:22:52.214134+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '303', 'type': '303', 'status': '0', 'remark': '303'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
512	2022-08-04 17:14:51.722649+08	2022-08-04 17:14:51.753566+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '148', 'type': '148', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
626	2022-08-04 17:26:58.992452+08	2022-08-04 17:26:59.026391+08	\N	2	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/	{'name': '329', 'type': '329', 'status': '0', 'remark': '329'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
1025	2022-08-09 15:49:52.148734+08	2022-08-09 15:49:52.148734+08	\N	\N	0	1	\N	\N	\N	定时任务表	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
990	2022-08-08 14:32:21.549193+08	2022-08-08 14:32:21.617012+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/70/	{'id': 70, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-08 14:30:56', 'updateTime': '2022-08-08 14:30:56', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'nested', 'name': '协议管理', 'type': 'M', 'link': '1', 'path': '/protocol', 'component': None, 'cache': '0', 'visible': '0', 'query': None, 'perms': None, 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 10}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
1267	2022-08-19 14:44:16.98325+08	2022-08-19 14:44:17.642234+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'vsze', 'id': 269}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
991	2022-08-08 14:34:07.387576+08	2022-08-08 14:34:07.433453+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/11/	{'id': 11, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-02 20:03:21', 'updateTime': '2022-08-02 20:06:19', 'modifier': '1', 'dept_belong_id': '1', 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'edit', 'name': '协议管理', 'type': 'C', 'link': '1', 'path': 'protocol', 'component': 'ptms/protocol/index', 'cache': '0', 'visible': '0', 'query': '', 'perms': 'ptms:protocol:list', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 70}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
1268	2022-08-19 14:44:23.140169+08	2022-08-19 14:44:23.836291+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'xnpn', 'id': 270}	POST	\N	127.0.0.1	Edge 104.0.1293	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
992	2022-08-08 14:34:20.977946+08	2022-08-08 14:34:21.027178+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/68/	{'id': 68, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-08 13:49:02', 'updateTime': '2022-08-08 13:55:35', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 2, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'eye-open', 'name': '协议解析', 'type': 'C', 'link': '1', 'path': 'analysis', 'component': 'ptms/analysis/index', 'cache': '0', 'visible': '0', 'query': None, 'perms': 'pmts:analysis:list', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 70}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
1269	2022-08-19 14:47:11.246565+08	2022-08-19 14:53:55.585921+08	\N	\N	True	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Edge 104.0.1293	200	Windows 10	{'code': 200, 'msg': '注销成功'}	\N
993	2022-08-08 14:34:34.674889+08	2022-08-08 14:34:34.724757+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/69/	{'id': 69, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-08 13:51:23', 'updateTime': '2022-08-08 13:55:40', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'shopping', 'name': '数据筛选', 'type': 'C', 'link': '1', 'path': 'filter', 'component': 'ptms/filter/index', 'cache': '0', 'visible': '0', 'query': None, 'perms': 'pmts:filter:list', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 70}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
1270	2022-08-19 14:56:11.638357+08	2022-08-19 14:56:12.48063+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'wgjs', 'id': 280}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
994	2022-08-08 14:35:53.831417+08	2022-08-08 14:35:53.880225+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/70/	{'id': 70, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-08 14:30:56', 'updateTime': '2022-08-08 14:32:21', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'nested', 'name': '协议管理', 'type': 'M', 'link': '1', 'path': '/', 'component': None, 'cache': '0', 'visible': '0', 'query': None, 'perms': None, 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 10}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
1271	2022-08-19 14:56:19.413208+08	2022-08-19 15:58:17.121623+08	\N	\N	True	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	\N
996	2022-08-08 14:40:36.043081+08	2022-08-08 14:40:36.090653+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/70/	{'id': 70, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-08 14:30:56', 'updateTime': '2022-08-08 14:35:53', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'nested', 'name': '协议管理', 'type': 'M', 'link': '1', 'path': 'protocol', 'component': None, 'cache': '0', 'visible': '0', 'query': None, 'perms': None, 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 10}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
1272	2022-08-19 16:00:15.671402+08	2022-08-19 16:00:16.391184+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'jieu', 'id': 290}	POST	\N	127.0.0.1	Edge 104.0.1293	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
997	2022-08-08 14:41:24.258177+08	2022-08-08 14:41:24.308162+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/11/	{'id': 11, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-02 20:03:21', 'updateTime': '2022-08-08 14:34:07', 'modifier': '1', 'dept_belong_id': '1', 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'edit', 'name': '协议信息', 'type': 'C', 'link': '1', 'path': 'protocol', 'component': 'ptms/protocol/index', 'cache': '0', 'visible': '0', 'query': '', 'perms': 'ptms:protocol:list', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 70}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
1273	2022-08-19 16:00:20.875066+08	2022-08-19 16:00:21.654967+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'lprv', 'id': 291}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
998	2022-08-08 14:45:39.531578+08	2022-08-08 14:45:39.580406+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/11/	{'id': 11, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-02 20:03:21', 'updateTime': '2022-08-08 14:41:24', 'modifier': '1', 'dept_belong_id': '1', 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'edit', 'name': '协议信息', 'type': 'C', 'link': '1', 'path': 'protocol', 'component': 'ptms/protocol/index', 'cache': '0', 'visible': '0', 'query': '', 'perms': 'ptms:protocol:list', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 10}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
1274	2022-08-19 16:02:53.148948+08	2022-08-19 16:11:24.251239+08	\N	\N	True	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Edge 104.0.1293	200	Windows 10	{'code': 200, 'msg': '注销成功'}	\N
999	2022-08-08 14:45:59.144627+08	2022-08-08 14:45:59.197682+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/68/	{'id': 68, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-08 13:49:02', 'updateTime': '2022-08-08 14:34:21', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 2, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'eye-open', 'name': '协议解析', 'type': 'C', 'link': '1', 'path': 'analysis', 'component': 'ptms/analysis/index', 'cache': '0', 'visible': '0', 'query': None, 'perms': 'pmts:analysis:list', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 10}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
1275	2022-08-19 16:13:01.539337+08	2022-08-19 16:16:23.99387+08	\N	\N	False	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	\N
1000	2022-08-08 14:46:07.008846+08	2022-08-08 14:46:07.058062+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/69/	{'id': 69, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-08 13:51:23', 'updateTime': '2022-08-08 14:34:34', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'shopping', 'name': '数据筛选', 'type': 'C', 'link': '1', 'path': 'filter', 'component': 'ptms/filter/index', 'cache': '0', 'visible': '0', 'query': None, 'perms': 'pmts:filter:list', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 10}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
1276	2022-08-19 16:16:34.664636+08	2022-08-19 16:16:35.389279+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'qknh', 'id': 299}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1010	2022-08-09 09:51:57.877785+08	2022-08-09 09:51:57.964257+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/12/	{'id': 12, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-02 20:07:46', 'updateTime': '2022-08-08 13:55:50', 'modifier': '1', 'dept_belong_id': '1', 'status': '0', 'sort': 2, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'tree-table', 'name': '用例管理', 'type': 'C', 'link': '1', 'path': 'testcase', 'component': 'ptms/testcase/index', 'cache': '0', 'visible': '0', 'query': None, 'perms': 'ptms:testcase:list', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 10}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
1277	2022-08-19 16:20:02.117993+08	2022-08-19 16:20:02.841172+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'dsop', 'id': 301}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1011	2022-08-09 09:52:05.389808+08	2022-08-09 09:52:05.44264+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/13/	{'id': 13, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-02 20:08:57', 'updateTime': '2022-08-08 13:52:01', 'modifier': '1', 'dept_belong_id': '1', 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'redis-list', 'name': '任务管理', 'type': 'C', 'link': '1', 'path': 'job', 'component': 'ptms/job/index', 'cache': '0', 'visible': '0', 'query': None, 'perms': 'ptms:job:list', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 10}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
1278	2022-08-20 09:37:21.487916+08	2022-08-20 09:37:21.487916+08	\N	\N	True	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	\N
1012	2022-08-09 09:54:27.1578+08	2022-08-09 09:54:27.19568+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 10, 'name': '字段信息', 'icon': 'button', 'type': 'C', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'ptms/protocol/field', 'path': 'protocol', 'perms': 'ptms/protocol:list'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
1279	2022-08-20 09:57:04.650873+08	2022-08-20 09:57:04.69276+08	\N	\N	False	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ujoj', 'id': 304}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '验证码过期'}	\N
1013	2022-08-09 09:57:04.087758+08	2022-08-09 09:57:04.139667+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/71/	{'id': 71, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-09 09:54:27', 'updateTime': '2022-08-09 09:54:27', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 2, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'button', 'name': '字段信息', 'type': 'C', 'link': '1', 'path': 'field', 'component': 'ptms/field/index', 'cache': '0', 'visible': '0', 'query': None, 'perms': 'ptms/field:list', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 10}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
1280	2022-08-20 09:57:12.607561+08	2022-08-20 09:57:13.482254+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'uhhx', 'id': 305}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1015	2022-08-09 10:04:03.033358+08	2022-08-09 10:04:03.078236+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/11/	{'id': 11, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-02 20:03:21', 'updateTime': '2022-08-08 14:45:39', 'modifier': '1', 'dept_belong_id': '1', 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'edit', 'name': '协议管理', 'type': 'C', 'link': '1', 'path': 'protocol', 'component': 'ptms/protocol/index', 'cache': '0', 'visible': '0', 'query': '', 'perms': 'ptms:protocol:list', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 10}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
1281	2022-08-20 11:53:11.490621+08	2022-08-20 11:53:12.223727+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ndrj', 'id': 306}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1017	2022-08-09 10:55:53.404517+08	2022-08-09 10:55:53.711719+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ueev', 'id': 149}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1018	2022-08-09 13:48:02.574595+08	2022-08-09 13:48:02.574595+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
1282	2022-08-20 12:00:05.032353+08	2022-08-20 12:00:05.059583+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 0, 'name': '系统监控', 'icon': 'monitor', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'path': 'monitor'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': {'parent': [ErrorDetail(string='无效主键 “0” － 对象不存在。', code='does_not_exist')]}}	1
1019	2022-08-09 13:52:27.944922+08	2022-08-09 13:52:28.373778+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'caba', 'id': 158}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1283	2022-08-20 12:00:16.796692+08	2022-08-20 12:00:16.824685+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 0, 'name': '系统监控', 'icon': 'monitor', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'path': 'monitor'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': {'parent': [ErrorDetail(string='无效主键 “0” － 对象不存在。', code='does_not_exist')]}}	1
1020	2022-08-09 14:21:17.187563+08	2022-08-09 14:21:17.222856+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 10, 'name': '日志管理', 'icon': 'link', 'type': 'C', 'sort': 4, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'path': 'log', 'component': 'ptms/log/index', 'perms': 'ptms:log:list'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
1284	2022-08-20 12:00:21.362646+08	2022-08-20 12:00:21.39061+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 0, 'name': '系统监控', 'icon': 'monitor', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'path': 'monitor'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': {'parent': [ErrorDetail(string='无效主键 “0” － 对象不存在。', code='does_not_exist')]}}	1
1021	2022-08-09 14:46:39.489597+08	2022-08-09 14:46:39.540176+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/72/	{'id': 72, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-09 14:21:17', 'updateTime': '2022-08-09 14:21:17', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 4, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'link', 'name': '日志管理', 'type': 'C', 'link': '1', 'path': 'log', 'component': 'ptms/log/job', 'cache': '0', 'visible': '0', 'query': None, 'perms': 'ptms:log:list', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 10}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
1285	2022-08-20 12:00:50.907821+08	2022-08-20 12:00:50.935709+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 0, 'name': '系统监控', 'icon': 'monitor', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'path': 'monitor'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': {'parent': [ErrorDetail(string='无效主键 “0” － 对象不存在。', code='does_not_exist')]}}	1
1022	2022-08-09 14:51:35.447918+08	2022-08-09 14:51:35.499653+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/72/	{'id': 72, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-09 14:21:17', 'updateTime': '2022-08-09 14:46:39', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 4, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'link', 'name': '日志管理', 'type': 'C', 'link': '1', 'path': 'log', 'component': 'ptms/log/index', 'cache': '0', 'visible': '0', 'query': None, 'perms': 'ptms:log:list', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 10}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
1286	2022-08-20 12:00:56.012755+08	2022-08-20 12:00:56.044389+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 0, 'name': '系统监控', 'icon': 'monitor', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'path': 'monitor'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': {'parent': [ErrorDetail(string='无效主键 “0” － 对象不存在。', code='does_not_exist')]}}	1
1023	2022-08-09 14:53:05.214806+08	2022-08-09 14:53:05.549129+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'oooh', 'id': 174}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1287	2022-08-20 12:05:57.487898+08	2022-08-20 14:24:09.502699+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	\N
1024	2022-08-09 15:47:35.561255+08	2022-08-09 15:47:35.606138+08	\N	\N	False	1	\N	\N	\N	定时任务表	/ptms/job/run	{'data': 3}	PUT	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “PUT” 不被允许。', code='method_not_allowed')}	1
1288	2022-08-20 14:24:16.221234+08	2022-08-20 14:24:16.923648+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'jnri', 'id': 307}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1026	2022-08-09 15:52:45.344459+08	2022-08-09 15:52:45.408755+08	\N	\N	False	1	\N	\N	\N	定时任务表	/ptms/job/	{'name': 'adsdss', 'group': '0', 'params': 'line_mode=Ture,', 'cases': 'AAA_BBB', 'env': "host='1.1.1.1'", 'status': '0', 'remark': '元数据测试'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': {'group': [ErrorDetail(string='具有 任务分组 的 定时任务表 已存在。', code='unique')]}}	1
1289	2022-08-20 14:24:58.974372+08	2022-08-20 14:24:59.007799+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': '', 'name': 'aa', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'path': 'ss'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
1027	2022-08-09 15:52:49.645263+08	2022-08-09 15:52:49.678548+08	\N	\N	False	1	\N	\N	\N	定时任务表	/ptms/job/	{'name': 'adsdss', 'group': '0', 'params': 'line_mode=Ture,', 'cases': 'AAA_BBB', 'env': "host='1.1.1.1'", 'status': '0', 'remark': '元数据测试'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': {'group': [ErrorDetail(string='具有 任务分组 的 定时任务表 已存在。', code='unique')]}}	1
1290	2022-08-20 14:25:04.011521+08	2022-08-20 14:25:04.055405+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/74/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
1028	2022-08-09 15:52:56.696389+08	2022-08-09 15:52:56.729301+08	\N	\N	False	1	\N	\N	\N	定时任务表	/ptms/job/	{'name': 'adsdss', 'group': '0', 'params': 'line_mode=Ture,', 'cases': 'AAA_BBB', 'env': "host='1.1.1.1'", 'status': '0', 'remark': '元数据测试'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': {'group': [ErrorDetail(string='具有 任务分组 的 定时任务表 已存在。', code='unique')]}}	1
1291	2022-08-20 14:41:09.033961+08	2022-08-20 14:41:09.061593+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 0, 'name': 'ss', 'icon': 'textarea', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'path': 'sss'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': {'parent': [ErrorDetail(string='无效主键 “0” － 对象不存在。', code='does_not_exist')]}}	1
1029	2022-08-09 15:53:00.842183+08	2022-08-09 15:53:00.888056+08	\N	\N	False	1	\N	\N	\N	定时任务表	/ptms/job/	{'name': 'adsdss', 'group': '0', 'params': 'line_mode=Ture,', 'cases': 'AAA_BBB', 'env': "host='1.1.1.1'", 'status': '0', 'remark': '元数据测试'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': {'group': [ErrorDetail(string='具有 任务分组 的 定时任务表 已存在。', code='unique')]}}	1
1292	2022-08-20 14:45:15.077338+08	2022-08-20 14:45:15.115241+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': 'a', 'icon': 'cascader', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'path': 'a'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
1030	2022-08-09 15:53:05.334338+08	2022-08-09 15:53:05.34631+08	\N	\N	False	1	\N	\N	\N	定时任务表	/ptms/job/	{'name': 'adsdss', 'group': '0', 'params': 'line_mode=Ture,', 'cases': 'AAA_BBB', 'env': "host='1.1.1.1'", 'status': '0', 'remark': '元数据测试'}	POST	\N	127.0.0.1	Chrome 104.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string="Token 'exp' claim has expired", code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string="Token 'exp' claim has expired", code='token_not_valid')}]}}	\N
1293	2022-08-20 14:45:22.777931+08	2022-08-20 14:45:22.817541+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/75/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
1031	2022-08-09 15:53:12.918495+08	2022-08-09 15:53:13.228582+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'iozx', 'id': 186}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1294	2022-08-20 14:48:35.21219+08	2022-08-20 14:48:35.266046+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 73, 'name': '在线用户', 'icon': 'online', 'type': 'C', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'monitor/online/index', 'path': 'online', 'perms': 'monitor:online:list'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
1032	2022-08-09 15:53:37.784128+08	2022-08-09 15:53:37.820956+08	\N	\N	False	1	\N	\N	\N	定时任务表	/ptms/job/	{'name': 'a', 'group': '0', 'params': '11111', 'cases': '22222', 'env': '33333', 'status': '0', 'remark': '4444'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': {'name': [ErrorDetail(string='具有 任务名称 的 定时任务表 已存在。', code='unique')], 'group': [ErrorDetail(string='具有 任务分组 的 定时任务表 已存在。', code='unique')]}}	1
1295	2022-08-20 14:49:50.465287+08	2022-08-20 14:49:50.543884+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 73, 'name': '数据监控', 'icon': 'druid', 'type': 'C', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'monitor/druid/index', 'path': 'druid', 'perms': 'monitor:druid:list'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
1033	2022-08-09 15:53:44.253395+08	2022-08-09 15:53:44.289958+08	\N	\N	False	1	\N	\N	\N	定时任务表	/ptms/job/	{'name': 'aaaaa', 'group': '0', 'params': '11111', 'cases': '22222', 'env': '33333', 'status': '0', 'remark': '4444'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': {'group': [ErrorDetail(string='具有 任务分组 的 定时任务表 已存在。', code='unique')]}}	1
1296	2022-08-20 14:50:42.85679+08	2022-08-20 14:50:42.905659+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 73, 'name': '服务监控', 'icon': 'server', 'type': 'C', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'monitor/server/index', 'perms': 'monitor:server:list', 'path': 'server'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
1034	2022-08-09 15:55:19.841144+08	2022-08-09 15:55:19.973076+08	\N	\N	False	1	\N	\N	\N	定时任务表	/ptms/job/	{'name': 'aaaaa', 'group': '0', 'params': '11111', 'cases': '22222', 'env': '33333', 'status': '0', 'remark': '4444'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_ptms_job_group_7bb2d448_uniq"\\nDETAIL:  键值"("group")=(0)" 已经存在\\n'}	1
1297	2022-08-20 14:51:32.383901+08	2022-08-20 14:51:32.420803+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '缓存监控', 'icon': 'redis', 'type': 'C', 'sort': 3, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'monitor/cache/index', 'path': 'cache', 'perms': 'monitor:cache:list'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
1035	2022-08-09 15:55:24.787957+08	2022-08-09 15:55:24.837242+08	\N	\N	False	1	\N	\N	\N	定时任务表	/ptms/job/	{'name': 'aaaaa', 'group': '0', 'params': '11111', 'cases': '22222', 'env': '33333', 'status': '0', 'remark': '4444'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_ptms_job_group_7bb2d448_uniq"\\nDETAIL:  键值"("group")=(0)" 已经存在\\n'}	1
1298	2022-08-20 14:52:32.312464+08	2022-08-20 14:52:32.374299+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '缓存列表', 'icon': 'redis-list', 'type': 'C', 'sort': 4, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'monitor/cache/list', 'path': 'cacheList', 'perms': 'monitor:cache:list'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
1036	2022-08-09 15:55:28.79826+08	2022-08-09 15:55:28.851122+08	\N	\N	False	1	\N	\N	\N	定时任务表	/ptms/job/	{'name': 'aaaaa', 'group': '0', 'params': '11111', 'cases': '22222', 'env': '33333', 'status': '0', 'remark': '4444'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_ptms_job_group_7bb2d448_uniq"\\nDETAIL:  键值"("group")=(0)" 已经存在\\n'}	1
1299	2022-08-20 14:55:16.486022+08	2022-08-20 14:55:16.602312+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/79/	{'id': 79, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-20 14:51:32', 'updateTime': '2022-08-20 14:51:32', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'redis', 'name': '缓存监控', 'type': 'C', 'link': '1', 'path': '/cache', 'component': 'monitor/cache/index', 'cache': '0', 'visible': '0', 'query': '', 'perms': 'monitor:cache:list', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 73}	PUT	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': {'query': [ErrorDetail(string='该字段不能为空。', code='blank')]}}	1
1037	2022-08-09 15:55:50.784009+08	2022-08-09 15:55:50.817274+08	\N	\N	True	1	\N	\N	\N	定时任务表	/ptms/job/	{'name': 'aaaaa', 'group': '0', 'params': '11111', 'cases': '22222', 'env': '33333', 'status': '0', 'remark': '4444'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
1300	2022-08-20 14:55:25.838594+08	2022-08-20 14:55:25.876535+08	\N	\N	False	1	\N	\N	\N	菜单表	/system/menu/79/	{'id': 79, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-20 14:51:32', 'updateTime': '2022-08-20 14:51:32', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'redis', 'name': '缓存监控', 'type': 'C', 'link': '1', 'path': '/cache', 'component': 'monitor/cache/index', 'cache': '0', 'visible': '0', 'query': '', 'perms': 'monitor:cache:list', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 73}	PUT	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': {'query': [ErrorDetail(string='该字段不能为空。', code='blank')]}}	1
1043	2022-08-09 16:41:39.007895+08	2022-08-09 16:41:39.048977+08	\N	\N	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/	{'protocol': 342, 'name': 'sfssfdsfd', 'sdx': 'sfsdfds', 'type': 'sfds', 'length': '334', 'tshark': 'ssfdds', 'desc': 'sfds', 'isjx': 'N', 'istl': 'N', 'issx': 'Y', 'sort': 0, 'status': '0', 'remark': 'sfsfds', 'demo': 'sfdsds'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
1301	2022-08-20 15:08:00.830423+08	2022-08-20 15:08:00.878725+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/79/	{'id': 79, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-20 14:51:32', 'updateTime': '2022-08-20 14:51:32', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'redis', 'name': '缓存监控', 'type': 'C', 'link': '1', 'path': '/cache', 'component': 'monitor/cache/index', 'cache': '0', 'visible': '0', 'query': '', 'perms': 'monitor:cache:list', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 73}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
1044	2022-08-09 16:51:52.398909+08	2022-08-09 16:51:52.434267+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/	{'number': 'a', 'field': 118, 'pcap': 'a', 'status': '0', 'remark': 'a', 'rule': 'a'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': {'number': [ErrorDetail(string='具有 用例编号 的 用例信息表 已存在。', code='unique')], 'expect': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
1302	2022-08-20 15:08:10.810018+08	2022-08-20 15:08:10.854896+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/80/	{'id': 80, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-20 14:52:32', 'updateTime': '2022-08-20 14:52:32', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 4, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'redis-list', 'name': '缓存列表', 'type': 'C', 'link': '1', 'path': '/cacheList', 'component': 'monitor/cache/list', 'cache': '0', 'visible': '0', 'query': '', 'perms': 'monitor:cache:list', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 73}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
1045	2022-08-09 17:15:26.363752+08	2022-08-09 17:15:26.659792+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'iovd', 'id': 187}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1303	2022-08-20 16:16:32.677961+08	2022-08-20 16:16:32.677961+08	\N	\N	True	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	\N
1046	2022-08-09 18:05:08.728414+08	2022-08-09 18:05:08.780561+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/8/	{'id': 8, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-02 19:44:31', 'updateTime': '2022-08-02 19:44:31', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': '未执行状态', 'type': 'sys_job_status', 'tagClass': None, 'default': True, 'label': '未执行', 'value': '0', 'isDefault': None, 'tagType': 'default', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
1304	2022-08-20 16:16:39.252961+08	2022-08-20 17:13:12.38115+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'luue', 'id': 308}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1047	2022-08-09 18:05:34.208749+08	2022-08-09 18:05:34.264172+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/9/	{'id': 9, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-02 19:47:42', 'updateTime': '2022-08-02 19:47:42', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 2, 'searchValue': None, 'params': None, 'remark': '执行中状态', 'type': 'sys_job_status', 'tagClass': None, 'default': True, 'label': '执行中', 'value': '1', 'isDefault': None, 'tagType': 'primary', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
1305	2022-08-20 17:13:42.627445+08	2022-08-20 17:13:49.233661+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'wifw', 'id': 311}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1048	2022-08-09 18:16:23.615403+08	2022-08-09 18:16:23.911578+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'eplr', 'id': 188}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1306	2022-08-20 17:15:30.756439+08	2022-08-20 17:15:30.790276+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 73, 'name': '日志管理', 'icon': 'edit', 'type': 'M', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'log'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
1049	2022-08-09 18:17:05.376544+08	2022-08-09 18:17:05.434713+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/10/	{'id': 10, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-02 19:48:24', 'updateTime': '2022-08-02 19:48:24', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '完成状态', 'type': 'sys_job_status', 'tagClass': None, 'default': True, 'label': '完成', 'value': '2', 'isDefault': None, 'tagType': 'success', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
1307	2022-08-20 17:17:02.385549+08	2022-08-20 17:17:02.425287+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 81, 'name': '操作日志', 'icon': 'form', 'type': 'C', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'path': 'operlog', 'perms': 'monitor:operlog:list', 'component': 'monitor/operlog/index'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
1050	2022-08-09 18:17:46.266792+08	2022-08-09 18:17:46.297709+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '阻塞', 'value': '3', 'tagType': 'default', 'sort': 4, 'status': '0', 'remark': '阻塞状态', 'type': 'sys_job_status'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
1308	2022-08-20 17:17:51.822691+08	2022-08-20 17:17:51.858155+08	\N	\N	True	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 81, 'name': '登录日志', 'icon': 'logininfor', 'type': 'C', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'monitor/logininfor/index', 'perms': 'monitor:logininfor:list', 'path': 'logininfor'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
1051	2022-08-09 18:17:56.982899+08	2022-08-09 18:17:57.040777+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/30/	{'id': 30, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-09 18:17:46', 'updateTime': '2022-08-09 18:17:46', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 4, 'searchValue': None, 'params': None, 'remark': '阻塞状态', 'type': 'sys_job_status', 'tagClass': None, 'default': True, 'label': '阻塞', 'value': '3', 'isDefault': None, 'tagType': 'warning', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
1052	2022-08-09 18:18:21.469687+08	2022-08-09 18:18:21.514565+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '失败', 'value': '4', 'tagType': 'danger', 'sort': 5, 'status': '0', 'remark': '失败状态', 'type': 'sys_job_status'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
1053	2022-08-09 18:22:12.599003+08	2022-08-09 18:22:12.653323+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/11/	{'id': 11, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-02 19:50:15', 'updateTime': '2022-08-02 19:50:15', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': '解析测试', 'type': 'sys_job_group', 'tagClass': None, 'default': True, 'label': '解析测试', 'value': '0', 'isDefault': None, 'tagType': 'primary', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
1054	2022-08-09 18:22:42.201858+08	2022-08-09 18:22:42.259484+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/12/	{'id': 12, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-02 19:50:49', 'updateTime': '2022-08-02 19:50:49', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 2, 'searchValue': None, 'params': None, 'remark': '规则筛选', 'type': 'sys_job_group', 'tagClass': None, 'default': True, 'label': '规则测试', 'value': '1', 'isDefault': None, 'tagType': 'primary', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
1055	2022-08-09 18:22:55.663044+08	2022-08-09 18:22:55.717145+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/12/	{'id': 12, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-02 19:50:49', 'updateTime': '2022-08-09 18:22:42', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 2, 'searchValue': None, 'params': None, 'remark': '规则筛选', 'type': 'sys_job_group', 'tagClass': None, 'default': True, 'label': '规则测试', 'value': '1', 'isDefault': None, 'tagType': 'success', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
1056	2022-08-09 18:23:03.267672+08	2022-08-09 18:23:03.321494+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/12/	{'id': 12, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-02 19:50:49', 'updateTime': '2022-08-09 18:22:55', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 2, 'searchValue': None, 'params': None, 'remark': '规则测试', 'type': 'sys_job_group', 'tagClass': None, 'default': True, 'label': '规则测试', 'value': '1', 'isDefault': None, 'tagType': 'success', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
1058	2022-08-10 20:42:57.214551+08	2022-08-10 20:42:57.214551+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
1059	2022-08-10 20:43:03.545566+08	2022-08-10 20:43:03.576484+08	\N	\N	False	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'xokq', 'id': 189}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '图片验证码错误'}	\N
1060	2022-08-10 20:43:07.395259+08	2022-08-10 20:43:08.200877+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'qswi', 'id': 190}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1061	2022-08-11 09:16:14.111615+08	2022-08-11 09:16:14.111615+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
1062	2022-08-11 09:24:37.011924+08	2022-08-11 09:24:37.75524+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'okjq', 'id': 191}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1063	2022-08-12 14:06:38.725074+08	2022-08-12 14:06:38.725074+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
1064	2022-08-12 14:06:49.540087+08	2022-08-13 09:11:08.604148+08	\N	\N	False	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
1065	2022-08-13 13:57:08.050349+08	2022-08-13 13:57:08.837556+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'qiqo', 'id': 194}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1066	2022-08-13 14:23:22.308024+08	2022-08-13 14:23:22.361879+08	\N	\N	True	1	\N	\N	\N	定时任务表	/ptms/job/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-05 20:14:21', 'updateTime': '2022-08-05 20:14:21', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'remark': 'a', 'name': 'a', 'group': '0', 'isline': '0', 'isdt': '0', 'params': 'a', 'product': None, 'cases': 'a', 'env': 'a', 'desc': None, 'policy': None, 'progress': 0, 'target': '', 'validTime': '2022-08-05 20:14:21', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
1067	2022-08-13 14:24:55.489736+08	2022-08-13 14:24:55.543518+08	\N	\N	True	1	\N	\N	\N	定时任务表	/ptms/job/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-05 20:14:21', 'updateTime': '2022-08-13 14:23:22', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'remark': 'a', 'name': 'a', 'group': '0', 'isline': '0', 'isdt': '0', 'params': 'a', 'product': None, 'cases': 'a', 'env': 'a', 'desc': None, 'policy': None, 'progress': 0, 'target': '', 'validTime': '2022-08-05 20:14:21', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
1068	2022-08-13 14:29:23.169474+08	2022-08-13 14:29:23.224326+08	\N	\N	True	1	\N	\N	\N	定时任务表	/ptms/job/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-05 20:14:21', 'updateTime': '2022-08-13 14:24:55', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'remark': 'a', 'name': 'a', 'group': '0', 'isline': '0', 'isdt': '0', 'params': 'a', 'product': None, 'cases': 'a', 'env': 'a', 'desc': None, 'policy': None, 'progress': 0, 'target': '', 'validTime': '2022-08-05 20:14:21', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
1069	2022-08-13 14:57:27.462834+08	2022-08-13 14:57:28.173229+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ysxe', 'id': 195}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1070	2022-08-13 14:57:48.292894+08	2022-08-13 14:57:48.342595+08	\N	\N	True	1	\N	\N	\N	定时任务表	/ptms/job/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-05 20:14:21', 'updateTime': '2022-08-13 14:29:23', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'remark': 'a', 'name': 'a', 'group': '0', 'isline': 'N', 'isdt': 'Y', 'params': 'a', 'product': None, 'cases': 'a', 'env': 'a', 'desc': None, 'policy': None, 'progress': 0, 'target': '', 'validTime': '2022-08-05 20:14:21', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
1071	2022-08-13 17:17:11.21082+08	2022-08-13 17:17:11.21082+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
1072	2022-08-13 17:17:24.045717+08	2022-08-13 17:17:24.750972+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'uzbp', 'id': 196}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1073	2022-08-13 17:17:59.665669+08	2022-08-13 17:17:59.735482+08	\N	\N	True	1	\N	\N	\N	用例信息表	/ptms/testcase/2/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
1074	2022-08-13 17:18:01.954563+08	2022-08-13 17:18:01.998444+08	\N	\N	True	1	\N	\N	\N	用例信息表	/ptms/testcase/3/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
1075	2022-08-13 17:18:13.040611+08	2022-08-13 17:18:13.283899+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  null value in column "field_id" of relation "api_ptms_testcase" violates not-null constraint\\nDETAIL:  失败, 行包含(39, 2022-08-13 17:18:13.134299+08, 2022-08-13 17:18:13.134299+08, null, null, 0, 1, null, null, null, null, null, null, null, , null).\\n'}	1
1076	2022-08-13 17:36:25.896772+08	2022-08-13 17:36:25.941652+08	\N	\N	True	1	\N	\N	\N	字典表	/system/dict/data/10/	{'id': 10, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-02 19:48:24', 'updateTime': '2022-08-09 18:17:05', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': '完成状态', 'type': 'sys_job_status', 'tagClass': None, 'default': True, 'label': '成功', 'value': '2', 'isDefault': None, 'tagType': 'success', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
1077	2022-08-15 07:49:21.026594+08	2022-08-15 07:49:21.026594+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
1078	2022-08-15 07:49:32.019462+08	2022-08-15 07:49:32.927427+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'nfac', 'id': 197}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1079	2022-08-15 07:52:57.864153+08	2022-08-15 07:52:57.945144+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
1080	2022-08-15 07:53:48.874268+08	2022-08-15 07:53:48.956679+08	\N	\N	True	1	\N	\N	\N	协议信息表	/ptms/protocol/type/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
1081	2022-08-15 08:04:17.424713+08	2022-08-15 08:04:17.554367+08	\N	\N	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
1082	2022-08-15 08:05:33.361135+08	2022-08-15 08:05:33.559817+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  null value in column "field_id" of relation "api_ptms_testcase" violates not-null constraint\\nDETAIL:  失败, 行包含(40, 2022-08-15 08:05:33.424711+08, 2022-08-15 08:05:33.424711+08, null, null, 0, 1, null, null, null, null, null, null, null, , null).\\n'}	1
1083	2022-08-15 08:08:52.561872+08	2022-08-15 08:10:04.671507+08	\N	\N	False	1	\N	\N	\N	字段信息表	/ptms/protocol/field/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': "You cannot call `.save()` after accessing `serializer.data`.If you need to access data before committing to the database then inspect 'serializer.validated_data' instead. "}	1
1084	2022-08-15 08:11:15.302477+08	2022-08-15 08:11:15.395037+08	\N	\N	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/import/	{'updateSupport': 'true'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
1085	2022-08-15 08:11:38.653397+08	2022-08-15 08:11:38.653397+08	\N	\N	0	1	\N	\N	\N	字段信息表	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1086	2022-08-15 08:12:58.809685+08	2022-08-15 08:12:58.809685+08	\N	\N	0	1	\N	\N	\N	字段信息表	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1087	2022-08-15 08:13:10.338135+08	2022-08-15 08:13:10.338135+08	\N	\N	0	1	\N	\N	\N	字段信息表	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1088	2022-08-15 08:19:53.501137+08	2022-08-15 08:19:53.501137+08	\N	\N	0	1	\N	\N	\N	字段信息表	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1089	2022-08-15 08:20:45.033712+08	2022-08-15 08:20:45.034712+08	\N	\N	0	1	\N	\N	\N	字段信息表	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1090	2022-08-15 08:22:27.819453+08	2022-08-15 08:22:27.819453+08	\N	\N	0	1	\N	\N	\N	字段信息表	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1091	2022-08-15 08:22:45.237304+08	2022-08-15 08:22:45.237304+08	\N	\N	0	1	\N	\N	\N	字段信息表	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1092	2022-08-15 08:24:58.051121+08	2022-08-15 08:24:58.051121+08	\N	\N	0	1	\N	\N	\N	字段信息表	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1093	2022-08-15 08:27:59.482215+08	2022-08-15 08:27:59.482215+08	\N	\N	0	1	\N	\N	\N	字段信息表	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1094	2022-08-15 08:28:27.764453+08	2022-08-15 08:28:27.892066+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  null value in column "field_id" of relation "api_ptms_testcase" violates not-null constraint\\nDETAIL:  失败, 行包含(41, 2022-08-15 08:28:27.843229+08, 2022-08-15 08:28:27.843229+08, null, null, 0, 1, null, null, null, null, null, null, null, , null).\\n'}	1
1095	2022-08-15 08:30:12.430249+08	2022-08-15 08:32:55.088683+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': "You cannot call `.save()` after accessing `serializer.data`.If you need to access data before committing to the database then inspect 'serializer.validated_data' instead. "}	1
1096	2022-08-15 08:33:07.41791+08	2022-08-15 08:33:12.48578+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  null value in column "field_id" of relation "api_ptms_testcase" violates not-null constraint\\nDETAIL:  失败, 行包含(42, 2022-08-15 08:33:12.440898+08, 2022-08-15 08:33:12.440898+08, null, null, 0, 1, null, null, null, null, null, null, null, , null).\\n'}	1
1097	2022-08-15 08:34:32.500926+08	2022-08-15 08:34:42.679686+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  null value in column "field_id" of relation "api_ptms_testcase" violates not-null constraint\\nDETAIL:  失败, 行包含(43, 2022-08-15 08:34:42.620843+08, 2022-08-15 08:34:42.620843+08, null, null, 0, 1, null, null, null, null, null, null, null, , null).\\n'}	1
1142	2022-08-15 09:48:31.428519+08	2022-08-15 09:48:31.505319+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': {'field': [ErrorDetail(string='类型错误。期望为主键，获得的类型为 ProtocolField。', code='incorrect_type')]}}	1
1098	2022-08-15 08:34:57.13566+08	2022-08-15 08:34:57.228209+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': 'true'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  null value in column "field_id" of relation "api_ptms_testcase" violates not-null constraint\\nDETAIL:  失败, 行包含(44, 2022-08-15 08:34:57.202313+08, 2022-08-15 08:34:57.202313+08, null, null, 0, 1, null, null, null, null, null, null, null, , null).\\n'}	1
1099	2022-08-15 08:37:45.209266+08	2022-08-15 08:37:46.357816+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': 'true'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  null value in column "field_id" of relation "api_ptms_testcase" violates not-null constraint\\nDETAIL:  失败, 行包含(45, 2022-08-15 08:37:46.311939+08, 2022-08-15 08:37:46.312936+08, null, null, 0, 1, null, null, null, null, null, null, null, , null).\\n'}	1
1100	2022-08-15 08:40:11.956126+08	2022-08-15 08:40:12.874003+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': 'true'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  null value in column "field_id" of relation "api_ptms_testcase" violates not-null constraint\\nDETAIL:  失败, 行包含(46, 2022-08-15 08:40:12.835142+08, 2022-08-15 08:40:12.835142+08, null, null, 0, 1, null, null, null, null, null, null, null, , null).\\n'}	1
1101	2022-08-15 08:40:43.939685+08	2022-08-15 08:45:07.370507+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': 'true'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  null value in column "field_id" of relation "api_ptms_testcase" violates not-null constraint\\nDETAIL:  失败, 行包含(47, 2022-08-15 08:45:07.326622+08, 2022-08-15 08:45:07.326622+08, null, null, 0, 1, null, null, null, null, null, null, null, , null).\\n'}	1
1102	2022-08-15 08:52:17.755699+08	2022-08-15 08:52:17.755699+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
1103	2022-08-15 08:52:23.592062+08	2022-08-15 08:52:24.305377+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'kpln', 'id': 198}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1104	2022-08-15 08:52:34.675473+08	2022-08-15 08:52:48.423271+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  null value in column "field_id" of relation "api_ptms_testcase" violates not-null constraint\\nDETAIL:  失败, 行包含(48, 2022-08-15 08:52:48.365142+08, 2022-08-15 08:52:48.365142+08, null, null, 0, 1, null, null, null, null, null, null, null, , null).\\n'}	1
1105	2022-08-15 08:53:50.833401+08	2022-08-15 08:53:51.763723+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  null value in column "field_id" of relation "api_ptms_testcase" violates not-null constraint\\nDETAIL:  失败, 行包含(49, 2022-08-15 08:53:51.722485+08, 2022-08-15 08:53:51.722485+08, null, null, 0, 1, null, null, null, null, null, null, null, , null).\\n'}	1
1106	2022-08-15 08:54:59.573628+08	2022-08-15 08:55:00.626048+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  null value in column "field_id" of relation "api_ptms_testcase" violates not-null constraint\\nDETAIL:  失败, 行包含(50, 2022-08-15 08:55:00.583197+08, 2022-08-15 08:55:00.583197+08, null, null, 0, 1, null, null, null, null, null, null, null, , null).\\n'}	1
1107	2022-08-15 08:59:28.147774+08	2022-08-15 09:00:04.208777+08	\N	\N	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
1108	2022-08-15 09:04:42.537565+08	2022-08-15 09:04:42.636268+08	\N	\N	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
1109	2022-08-15 09:06:00.588802+08	2022-08-15 09:06:01.763271+08	\N	\N	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/127/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
1110	2022-08-15 09:06:03.702679+08	2022-08-15 09:06:03.758532+08	\N	\N	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/128/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
1111	2022-08-15 09:06:09.113749+08	2022-08-15 09:06:09.215507+08	\N	\N	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
1112	2022-08-15 09:06:49.045429+08	2022-08-15 09:06:49.146174+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  null value in column "field_id" of relation "api_ptms_testcase" violates not-null constraint\\nDETAIL:  失败, 行包含(51, 2022-08-15 09:06:49.112264+08, 2022-08-15 09:06:49.112264+08, null, null, 0, 1, null, null, null, null, null, null, null, , null).\\n'}	1
1113	2022-08-15 09:07:27.423258+08	2022-08-15 09:07:28.464914+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  null value in column "field_id" of relation "api_ptms_testcase" violates not-null constraint\\nDETAIL:  失败, 行包含(52, 2022-08-15 09:07:28.420033+08, 2022-08-15 09:07:28.420033+08, null, null, 0, 1, null, null, null, null, null, null, null, , null).\\n'}	1
1114	2022-08-15 09:07:46.585363+08	2022-08-15 09:08:13.443499+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  null value in column "field_id" of relation "api_ptms_testcase" violates not-null constraint\\nDETAIL:  失败, 行包含(53, 2022-08-15 09:08:13.388769+08, 2022-08-15 09:08:13.388769+08, null, null, 0, 1, null, null, null, null, null, null, null, , null).\\n'}	1
1115	2022-08-15 09:08:29.293413+08	2022-08-15 09:08:54.847124+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  null value in column "field_id" of relation "api_ptms_testcase" violates not-null constraint\\nDETAIL:  失败, 行包含(54, 2022-08-15 09:08:54.792269+08, 2022-08-15 09:08:54.792269+08, null, null, 0, 1, null, null, null, null, null, null, null, , null).\\n'}	1
1116	2022-08-15 09:09:04.622228+08	2022-08-15 09:09:04.720965+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  null value in column "field_id" of relation "api_ptms_testcase" violates not-null constraint\\nDETAIL:  失败, 行包含(55, 2022-08-15 09:09:04.697027+08, 2022-08-15 09:09:04.697027+08, null, null, 0, 1, null, null, null, null, null, null, null, , null).\\n'}	1
1117	2022-08-15 09:11:34.10698+08	2022-08-15 09:11:34.842989+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'cvht', 'id': 199}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1174	2022-08-15 13:50:59.241297+08	2022-08-15 13:50:59.933807+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'cnbb', 'id': 203}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1118	2022-08-15 09:11:48.745782+08	2022-08-15 09:11:48.839166+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  null value in column "field_id" of relation "api_ptms_testcase" violates not-null constraint\\nDETAIL:  失败, 行包含(56, 2022-08-15 09:11:48.814247+08, 2022-08-15 09:11:48.814247+08, null, null, 0, 1, null, null, null, null, null, null, null, , null).\\n'}	1
1119	2022-08-15 09:17:14.677418+08	2022-08-15 09:17:14.789732+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  null value in column "field_id" of relation "api_ptms_testcase" violates not-null constraint\\nDETAIL:  失败, 行包含(57, 2022-08-15 09:17:14.746847+08, 2022-08-15 09:17:14.746847+08, null, null, 0, 1, null, null, null, null, null, null, null, , null).\\n'}	1
1120	2022-08-15 09:22:23.191942+08	2022-08-15 09:22:24.136892+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': 'The `.create()` method does not support writable dotted-source fields by default.\\nWrite an explicit `.create()` method for serializer `api.ptms.testcase.serializers.TestCaseImportSerializer`, or set `read_only=True` on dotted-source serializer fields.'}	1
1121	2022-08-15 09:23:33.970417+08	2022-08-15 09:26:01.707749+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': "You cannot call `.save()` after accessing `serializer.data`.If you need to access data before committing to the database then inspect 'serializer.validated_data' instead. "}	1
1122	2022-08-15 09:26:21.285518+08	2022-08-15 09:26:21.38226+08	\N	\N	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/129/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
1123	2022-08-15 09:26:23.055571+08	2022-08-15 09:26:23.122392+08	\N	\N	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/130/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
1124	2022-08-15 09:26:29.280217+08	2022-08-15 09:26:29.378017+08	\N	\N	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
1125	2022-08-15 09:27:06.510804+08	2022-08-15 09:27:43.534733+08	\N	\N	False	1	\N	\N	\N	字段信息表	/ptms/protocol/field/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': "You cannot call `.save()` after accessing `serializer.data`.If you need to access data before committing to the database then inspect 'serializer.validated_data' instead. "}	1
1126	2022-08-15 09:28:04.463193+08	2022-08-15 09:28:04.531012+08	\N	\N	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/131/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
1127	2022-08-15 09:28:06.193618+08	2022-08-15 09:28:06.295611+08	\N	\N	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/132/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
1128	2022-08-15 09:28:14.12903+08	2022-08-15 09:28:58.827849+08	\N	\N	False	1	\N	\N	\N	字段信息表	/ptms/protocol/field/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': "You cannot call `.save()` after accessing `serializer.data`.If you need to access data before committing to the database then inspect 'serializer.validated_data' instead. "}	1
1129	2022-08-15 09:29:13.757029+08	2022-08-15 09:29:13.844153+08	\N	\N	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
1130	2022-08-15 09:30:29.395362+08	2022-08-15 09:30:53.529063+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': "You cannot call `.save()` after accessing `serializer.data`.If you need to access data before committing to the database then inspect 'serializer.validated_data' instead. "}	1
1131	2022-08-15 09:31:25.201505+08	2022-08-15 09:32:47.683391+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': "You cannot call `.save()` after accessing `serializer.data`.If you need to access data before committing to the database then inspect 'serializer.validated_data' instead. "}	1
1132	2022-08-15 09:33:42.664474+08	2022-08-15 09:33:43.826881+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': 'When a serializer is passed a `data` keyword argument you must call `.is_valid()` before attempting to access the serialized `.data` representation.\\nYou should either call `.is_valid()` first, or access `.initial_data` instead.'}	1
1133	2022-08-15 09:34:32.48855+08	2022-08-15 09:38:38.001272+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': "You cannot call `.save()` after accessing `serializer.data`.If you need to access data before committing to the database then inspect 'serializer.validated_data' instead. "}	1
1134	2022-08-15 09:38:57.712775+08	2022-08-15 09:39:02.869442+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': "can't set attribute 'data'"}	1
1135	2022-08-15 09:40:51.135309+08	2022-08-15 09:40:51.194152+08	\N	\N	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/133/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
1136	2022-08-15 09:40:53.131169+08	2022-08-15 09:40:53.199985+08	\N	\N	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/134/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
1137	2022-08-15 09:40:57.947189+08	2022-08-15 09:44:26.348234+08	\N	\N	False	1	\N	\N	\N	字段信息表	/ptms/protocol/field/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': "You cannot call `.save()` after accessing `serializer.data`.If you need to access data before committing to the database then inspect 'serializer.validated_data' instead. "}	1
1138	2022-08-15 09:44:58.143297+08	2022-08-15 09:45:01.585393+08	\N	\N	False	1	\N	\N	\N	字段信息表	/ptms/protocol/field/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': "You cannot call `.save()` after accessing `serializer.data`.If you need to access data before committing to the database then inspect 'serializer.validated_data' instead. "}	1
1139	2022-08-15 09:45:09.559385+08	2022-08-15 09:45:09.650568+08	\N	\N	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
1140	2022-08-15 09:45:17.951656+08	2022-08-15 09:45:18.022793+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': {'field': [ErrorDetail(string='类型错误。期望为主键，获得的类型为 ProtocolField。', code='incorrect_type')]}}	1
1141	2022-08-15 09:46:47.46849+08	2022-08-15 09:46:47.545907+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': {'field': [ErrorDetail(string='类型错误。期望为主键，获得的类型为 ProtocolField。', code='incorrect_type')]}}	1
1143	2022-08-15 09:48:44.309753+08	2022-08-15 09:48:44.418463+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': {'field': [ErrorDetail(string='类型错误。期望为主键，获得的类型为 ProtocolField。', code='incorrect_type')]}}	1
1144	2022-08-15 09:48:57.921292+08	2022-08-15 09:52:00.06618+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': {'field': [ErrorDetail(string='类型错误。期望为主键，获得的类型为 ProtocolField。', code='incorrect_type')]}}	1
1145	2022-08-15 09:53:38.839698+08	2022-08-15 09:53:58.126986+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': "You cannot call `.save()` after accessing `serializer.data`.If you need to access data before committing to the database then inspect 'serializer.validated_data' instead. "}	1
1146	2022-08-15 09:54:33.798838+08	2022-08-15 09:54:38.420382+08	\N	\N	True	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
1147	2022-08-15 09:54:56.196151+08	2022-08-15 09:54:56.306689+08	\N	\N	True	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': 'true'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
1148	2022-08-15 09:55:54.614528+08	2022-08-15 09:55:54.688545+08	\N	\N	True	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
1149	2022-08-15 09:56:12.154758+08	2022-08-15 09:56:12.220353+08	\N	\N	True	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
1150	2022-08-15 09:56:55.573208+08	2022-08-15 09:56:56.651677+08	\N	\N	True	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
1151	2022-08-15 09:57:04.41164+08	2022-08-15 09:57:04.478464+08	\N	\N	True	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
1152	2022-08-15 09:58:03.635454+08	2022-08-15 09:58:04.713299+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': 'list index out of range'}	1
1153	2022-08-15 09:58:12.926027+08	2022-08-15 09:58:12.990053+08	\N	\N	True	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
1154	2022-08-15 09:58:19.01185+08	2022-08-15 09:58:19.077722+08	\N	\N	True	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
1155	2022-08-15 09:58:25.285665+08	2022-08-15 09:58:25.353686+08	\N	\N	True	1	\N	\N	\N	用例信息表	/ptms/testcase/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
1156	2022-08-15 09:59:37.350518+08	2022-08-15 09:59:37.438049+08	\N	\N	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/135/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
1157	2022-08-15 09:59:39.060154+08	2022-08-15 09:59:39.112977+08	\N	\N	False	1	\N	\N	\N	字段信息表	/ptms/protocol/field/136/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '删除失败:该条数据与其他数据有相关绑定'}	1
1158	2022-08-15 09:59:44.336189+08	2022-08-15 09:59:44.414537+08	\N	\N	False	1	\N	\N	\N	字段信息表	/ptms/protocol/field/136/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '删除失败:该条数据与其他数据有相关绑定'}	1
1159	2022-08-15 09:59:52.475109+08	2022-08-15 09:59:52.528965+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/1/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '删除失败:该条数据与其他数据有相关绑定'}	1
1160	2022-08-15 09:59:55.398812+08	2022-08-15 09:59:55.449671+08	\N	\N	True	1	\N	\N	\N	用例信息表	/ptms/testcase/58/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
1161	2022-08-15 09:59:58.026657+08	2022-08-15 09:59:58.097468+08	\N	\N	True	1	\N	\N	\N	用例信息表	/ptms/testcase/59/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
1162	2022-08-15 10:00:00.591459+08	2022-08-15 10:00:00.643322+08	\N	\N	False	1	\N	\N	\N	用例信息表	/ptms/testcase/1/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '删除失败:该条数据与其他数据有相关绑定'}	1
1163	2022-08-15 10:00:06.356662+08	2022-08-15 10:00:06.418494+08	\N	\N	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/136/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
1164	2022-08-15 10:00:11.240384+08	2022-08-15 10:00:11.336859+08	\N	\N	False	1	\N	\N	\N	字段信息表	/ptms/protocol/field/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '("Creating a ModelSerializer without either the \\'fields\\' attribute or the \\'exclude\\' attribute has been deprecated since 3.3.0, and is now disallowed. Add an explicit fields = \\'__all__\\' to the ProtocolFieldImportSerializer serializer.",)'}	1
1165	2022-08-15 10:00:48.392544+08	2022-08-15 10:00:48.461805+08	\N	\N	False	1	\N	\N	\N	字段信息表	/ptms/protocol/field/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '("Creating a ModelSerializer without either the \\'fields\\' attribute or the \\'exclude\\' attribute has been deprecated since 3.3.0, and is now disallowed. Add an explicit fields = \\'__all__\\' to the ProtocolFieldImportSerializer serializer.",)'}	1
1166	2022-08-15 10:03:26.974982+08	2022-08-15 10:03:28.2204+08	\N	\N	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
1167	2022-08-15 10:05:13.882562+08	2022-08-15 10:05:13.95836+08	\N	\N	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/137/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
1168	2022-08-15 10:05:15.827491+08	2022-08-15 10:05:15.908182+08	\N	\N	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/138/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
1169	2022-08-15 10:05:22.04121+08	2022-08-15 10:05:22.132336+08	\N	\N	True	1	\N	\N	\N	字段信息表	/ptms/protocol/field/import/	{'updateSupport': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '导入成功！'}	1
1170	2022-08-15 11:01:51.773872+08	2022-08-15 11:01:52.474864+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'fagb', 'id': 200}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1171	2022-08-15 13:41:18.16372+08	2022-08-15 13:41:18.16372+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
1172	2022-08-15 13:41:32.288637+08	2022-08-15 13:41:33.038024+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ccto', 'id': 201}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1173	2022-08-15 13:50:54.17157+08	2022-08-15 13:50:54.17157+08	\N	\N	True	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	1
1175	2022-08-15 15:29:26.883527+08	2022-08-15 15:29:27.638449+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'xyiv', 'id': 205}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1176	2022-08-15 16:21:24.340533+08	2022-08-15 16:21:24.422175+08	\N	\N	False	1	\N	\N	\N	定时任务表	/ptms/job/run	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-05 20:14:21', 'updateTime': '2022-08-13 14:57:48', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'remark': 'a', 'name': 'a', 'group': '0', 'isline': 'N', 'isdt': 'Y', 'params': 'a', 'product': None, 'cases': 'a', 'env': 'a', 'desc': None, 'policy': None, 'progress': 0, 'target': '', 'time_end': None, 'time_cost': None, 'time_valid': '2022-08-05 20:14:21', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': "'creator_id'"}	1
1177	2022-08-15 16:22:35.28987+08	2022-08-15 16:22:35.372648+08	\N	\N	False	1	\N	\N	\N	定时任务表	/ptms/job/run	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-05 20:14:21', 'updateTime': '2022-08-13 14:57:48', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'remark': 'a', 'name': 'a', 'group': '0', 'isline': 'N', 'isdt': 'Y', 'params': 'a', 'product': None, 'cases': 'a', 'env': 'a', 'desc': None, 'policy': None, 'progress': 0, 'target': '', 'time_end': None, 'time_cost': None, 'time_valid': '2022-08-05 20:14:21', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': "'creator_id'"}	1
1178	2022-08-15 16:54:07.080624+08	2022-08-15 16:54:07.787681+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'oqea', 'id': 206}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1179	2022-08-15 16:54:20.177656+08	2022-08-15 16:54:20.357175+08	\N	\N	False	1	\N	\N	\N	定时任务表	/ptms/job/run	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-05 20:14:21', 'updateTime': '2022-08-13 14:57:48', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'remark': 'a', 'name': 'a', 'group': '0', 'isline': 'N', 'isdt': 'Y', 'params': 'a', 'product': None, 'cases': 'a', 'env': 'a', 'desc': None, 'policy': None, 'progress': 0, 'target': '', 'time_end': None, 'time_cost': None, 'time_valid': '2022-08-05 20:14:21', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': 'cannot unpack non-iterable int object'}	1
1180	2022-08-15 17:14:28.161704+08	2022-08-15 17:14:28.224504+08	\N	\N	False	1	\N	\N	\N	定时任务表	/ptms/job/run	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-05 20:14:21', 'updateTime': '2022-08-13 14:57:48', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'remark': 'a', 'name': 'a', 'group': '0', 'isline': 'N', 'isdt': 'Y', 'params': 'a', 'product': None, 'cases': 'a', 'env': 'a', 'desc': None, 'policy': None, 'progress': 0, 'target': '', 'time_end': None, 'time_cost': None, 'time_valid': '2022-08-05 20:14:21', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': 'cannot unpack non-iterable int object'}	1
1181	2022-08-15 17:14:34.247204+08	2022-08-15 17:14:34.314025+08	\N	\N	False	1	\N	\N	\N	定时任务表	/ptms/job/run	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-05 20:14:21', 'updateTime': '2022-08-13 14:57:48', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'remark': 'a', 'name': 'a', 'group': '0', 'isline': 'N', 'isdt': 'Y', 'params': 'a', 'product': None, 'cases': 'a', 'env': 'a', 'desc': None, 'policy': None, 'progress': 0, 'target': '', 'time_end': None, 'time_cost': None, 'time_valid': '2022-08-05 20:14:21', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': 'cannot unpack non-iterable int object'}	1
1182	2022-08-15 17:21:50.493438+08	2022-08-15 17:21:50.553277+08	\N	\N	False	1	\N	\N	\N	定时任务表	/ptms/job/run	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-05 20:14:21', 'updateTime': '2022-08-13 14:57:48', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'remark': 'a', 'name': 'a', 'group': '0', 'isline': 'N', 'isdt': 'Y', 'params': 'a', 'product': None, 'cases': 'a', 'env': 'a', 'desc': None, 'policy': None, 'progress': 0, 'target': '', 'time_end': None, 'time_cost': None, 'time_valid': '2022-08-05 20:14:21', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': 'cannot unpack non-iterable int object'}	1
1183	2022-08-15 17:25:53.568563+08	2022-08-15 17:26:21.24031+08	\N	\N	False	1	\N	\N	\N	定时任务表	/ptms/job/run	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-05 20:14:21', 'updateTime': '2022-08-13 14:57:48', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'remark': 'a', 'name': 'a', 'group': '0', 'isline': 'N', 'isdt': 'Y', 'params': 'a', 'product': None, 'cases': 'a', 'env': 'a', 'desc': None, 'policy': None, 'progress': 0, 'target': '', 'time_end': None, 'time_cost': None, 'time_valid': '2022-08-05 20:14:21', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': 'cannot unpack non-iterable int object'}	1
1184	2022-08-15 17:27:12.176588+08	2022-08-15 17:27:26.456118+08	\N	\N	False	1	\N	\N	\N	定时任务表	/ptms/job/run	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-05 20:14:21', 'updateTime': '2022-08-13 14:57:48', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'remark': 'a', 'name': 'a', 'group': '0', 'isline': 'N', 'isdt': 'Y', 'params': 'a', 'product': None, 'cases': 'a', 'env': 'a', 'desc': None, 'policy': None, 'progress': 0, 'target': '', 'time_end': None, 'time_cost': None, 'time_valid': '2022-08-05 20:14:21', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': 'cannot unpack non-iterable int object'}	1
1185	2022-08-15 17:28:57.520044+08	2022-08-15 17:32:09.601268+08	\N	\N	False	1	\N	\N	\N	定时任务表	/ptms/job/run	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-05 20:14:21', 'updateTime': '2022-08-13 14:57:48', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'remark': 'a', 'name': 'a', 'group': '0', 'isline': 'N', 'isdt': 'Y', 'params': 'a', 'product': None, 'cases': 'a', 'env': 'a', 'desc': None, 'policy': None, 'progress': 0, 'target': '', 'time_end': None, 'time_cost': None, 'time_valid': '2022-08-05 20:14:21', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': 'cannot unpack non-iterable int object'}	1
1186	2022-08-15 17:33:56.574271+08	2022-08-15 17:33:56.707915+08	\N	\N	False	1	\N	\N	\N	定时任务表	/ptms/job/run	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-05 20:14:21', 'updateTime': '2022-08-13 14:57:48', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'remark': 'a', 'name': 'a', 'group': '0', 'isline': 'N', 'isdt': 'Y', 'params': 'a', 'product': None, 'cases': 'a', 'env': 'a', 'desc': None, 'policy': None, 'progress': 0, 'target': '', 'time_end': None, 'time_cost': None, 'time_valid': '2022-08-05 20:14:21', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': 'Operate.update_job() takes 1 positional argument but 2 were given'}	1
1187	2022-08-15 17:34:03.428303+08	2022-08-15 17:34:03.485132+08	\N	\N	False	1	\N	\N	\N	定时任务表	/ptms/job/run	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-05 20:14:21', 'updateTime': '2022-08-13 14:57:48', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'remark': 'a', 'name': 'a', 'group': '0', 'isline': 'N', 'isdt': 'Y', 'params': 'a', 'product': None, 'cases': 'a', 'env': 'a', 'desc': None, 'policy': None, 'progress': 0, 'target': '', 'time_end': None, 'time_cost': None, 'time_valid': '2022-08-05 20:14:21', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': 'Operate.update_job() takes 1 positional argument but 2 were given'}	1
1188	2022-08-15 17:35:13.981348+08	2022-08-15 17:35:14.076096+08	\N	\N	False	1	\N	\N	\N	定时任务表	/ptms/job/run	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-05 20:14:21', 'updateTime': '2022-08-13 14:57:48', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'remark': 'a', 'name': 'a', 'group': '0', 'isline': 'N', 'isdt': 'Y', 'params': 'a', 'product': None, 'cases': 'a', 'env': 'a', 'desc': None, 'policy': None, 'progress': 0, 'target': '', 'time_end': None, 'time_cost': None, 'time_valid': '2022-08-05 20:14:21', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': 'Operate.update_job() takes 1 positional argument but 2 were given'}	1
1189	2022-08-15 17:36:13.443694+08	2022-08-15 17:36:28.43255+08	\N	\N	False	1	\N	\N	\N	定时任务表	/ptms/job/run	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-05 20:14:21', 'updateTime': '2022-08-13 14:57:48', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'remark': 'a', 'name': 'a', 'group': '0', 'isline': 'N', 'isdt': 'Y', 'params': 'a', 'product': None, 'cases': 'a', 'env': 'a', 'desc': None, 'policy': None, 'progress': 0, 'target': '', 'time_end': None, 'time_cost': None, 'time_valid': '2022-08-05 20:14:21', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': 'cannot unpack non-iterable int object'}	1
1190	2022-08-15 17:55:47.26197+08	2022-08-15 17:55:47.943179+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'mkdd', 'id': 207}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1191	2022-08-15 17:55:55.762896+08	2022-08-15 17:57:45.989825+08	\N	\N	False	1	\N	\N	\N	定时任务表	/ptms/job/run	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-05 20:14:21', 'updateTime': '2022-08-13 14:57:48', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'remark': 'a', 'name': 'a', 'group': '0', 'isline': 'N', 'isdt': 'Y', 'params': 'a', 'product': None, 'cases': 'a', 'env': 'a', 'desc': None, 'policy': None, 'progress': 0, 'target': '', 'validTime': '2022-08-05 20:14:21', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': 'cannot unpack non-iterable int object'}	1
1192	2022-08-15 17:58:22.987021+08	2022-08-15 17:58:23.160557+08	\N	\N	False	1	\N	\N	\N	定时任务表	/ptms/job/run	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-05 20:14:21', 'updateTime': '2022-08-13 14:57:48', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'remark': 'a', 'name': 'a', 'group': '0', 'isline': 'N', 'isdt': 'Y', 'params': 'a', 'product': None, 'cases': 'a', 'env': 'a', 'desc': None, 'policy': None, 'progress': 0, 'target': '', 'validTime': '2022-08-05 20:14:21', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': "Operate.update_job() got an unexpected keyword argument 'progress'"}	1
1193	2022-08-15 17:58:29.240837+08	2022-08-15 17:58:29.302635+08	\N	\N	False	1	\N	\N	\N	定时任务表	/ptms/job/run	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-05 20:14:21', 'updateTime': '2022-08-13 14:57:48', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'remark': 'a', 'name': 'a', 'group': '0', 'isline': 'N', 'isdt': 'Y', 'params': 'a', 'product': None, 'cases': 'a', 'env': 'a', 'desc': None, 'policy': None, 'progress': 0, 'target': '', 'validTime': '2022-08-05 20:14:21', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': "Operate.update_job() got an unexpected keyword argument 'progress'"}	1
1194	2022-08-15 18:30:34.990772+08	2022-08-15 18:30:35.10347+08	\N	\N	False	1	\N	\N	\N	定时任务表	/ptms/job/run	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-05 20:14:21', 'updateTime': '2022-08-13 14:57:48', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'remark': 'a', 'name': 'a', 'group': '0', 'isline': 'N', 'isdt': 'Y', 'params': 'a', 'product': None, 'cases': 'a', 'env': 'a', 'desc': None, 'policy': None, 'progress': 0, 'target': '', 'validTime': '2022-08-05 20:14:21', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': "'Operate' object has no attribute 'update_job'"}	1
1195	2022-08-15 18:30:42.221891+08	2022-08-15 18:30:42.280737+08	\N	\N	False	1	\N	\N	\N	定时任务表	/ptms/job/run	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'createTime': '2022-08-05 20:14:21', 'updateTime': '2022-08-13 14:57:48', 'modifier': '1', 'dept_belong_id': None, 'status': '0', 'sort': 1, 'searchValue': None, 'remark': 'a', 'name': 'a', 'group': '0', 'isline': 'N', 'isdt': 'Y', 'params': 'a', 'product': None, 'cases': 'a', 'env': 'a', 'desc': None, 'policy': None, 'progress': 0, 'target': '', 'validTime': '2022-08-05 20:14:21', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': "'Operate' object has no attribute 'update_job'"}	1
1196	2022-08-15 18:57:18.40041+08	2022-08-15 18:57:18.40041+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
1197	2022-08-15 18:57:24.215437+08	2022-08-15 18:57:24.950901+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'nvlw', 'id': 208}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1198	2022-08-16 10:34:49.838655+08	2022-08-16 10:34:49.838655+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
1199	2022-08-16 10:34:57.104755+08	2022-08-16 10:34:57.855808+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'kily', 'id': 209}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1200	2022-08-16 17:05:56.009576+08	2022-08-16 17:05:56.009576+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
1201	2022-08-16 17:06:02.391964+08	2022-08-16 17:06:03.079166+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'cqfe', 'id': 210}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1202	2022-08-16 18:07:10.956483+08	2022-08-16 18:07:10.956483+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
1203	2022-08-16 20:55:56.893591+08	2022-08-17 09:14:26.555502+08	\N	\N	False	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
1204	2022-08-17 09:16:23.109319+08	2022-08-17 09:16:23.789506+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'duse', 'id': 213}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1205	2022-08-17 10:47:43.70912+08	2022-08-17 10:47:44.456376+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'kchm', 'id': 214}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1206	2022-08-17 11:48:19.341927+08	2022-08-17 11:48:20.076398+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'qfeq', 'id': 215}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1207	2022-08-17 13:44:20.644572+08	2022-08-17 13:44:21.31158+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'nwhr', 'id': 216}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1208	2022-08-17 14:50:17.242808+08	2022-08-17 14:50:17.952511+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'wunw', 'id': 217}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1209	2022-08-17 18:01:27.212465+08	2022-08-17 18:01:28.030137+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'sjpb', 'id': 218}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1210	2022-08-17 20:40:44.935938+08	2022-08-17 20:40:44.935938+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
1211	2022-08-17 20:42:26.858594+08	2022-08-17 20:42:27.968064+08	\N	2	True	1	\N	\N	\N		/system/login	{'username': 'test01', 'password': '***********', 'captcha': 'eiol', 'id': 219}	POST	\N	127.0.0.1	Edge 104.0.1293	200	Windows 10	{'code': 200, 'msg': '操作成功'}	2
1212	2022-08-17 20:43:01.990602+08	2022-08-18 09:13:59.711567+08	\N	\N	False	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
1213	2022-08-18 11:38:49.449345+08	2022-08-18 11:38:50.161578+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'zwrj', 'id': 221}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1214	2022-08-18 11:38:58.250964+08	2022-08-18 11:38:58.250964+08	\N	\N	0	1	\N	\N	\N	协议信息表	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1215	2022-08-18 11:39:42.300821+08	2022-08-18 11:39:42.300821+08	\N	\N	0	1	\N	\N	\N	协议信息表	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1216	2022-08-18 11:41:43.092813+08	2022-08-18 11:41:43.092813+08	\N	\N	0	1	\N	\N	\N	协议信息表	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1217	2022-08-18 13:45:02.041648+08	2022-08-18 13:45:02.750866+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'lvfs', 'id': 222}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1218	2022-08-18 13:47:00.69975+08	2022-08-18 13:47:00.69975+08	\N	\N	0	1	\N	\N	\N	协议信息表	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1219	2022-08-18 13:49:46.505681+08	2022-08-18 13:49:46.505681+08	\N	\N	0	1	\N	\N	\N	用例执行日志表	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1220	2022-08-18 13:51:25.80089+08	2022-08-18 13:51:25.80089+08	\N	\N	0	1	\N	\N	\N	用例执行日志表	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1221	2022-08-18 14:47:15.897283+08	2022-08-18 14:47:16.570375+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'idas', 'id': 223}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1222	2022-08-18 15:50:01.069545+08	2022-08-18 15:50:01.069545+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
1223	2022-08-18 15:50:07.315093+08	2022-08-18 15:50:08.033757+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'harn', 'id': 224}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1224	2022-08-18 16:28:35.363073+08	2022-08-18 16:28:35.422564+08	\N	\N	False	1	\N	\N	\N	执行日志表	/ptms/joblog/1/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '删除失败:该条数据与其他数据有相关绑定'}	1
1225	2022-08-18 16:28:42.425557+08	2022-08-18 16:28:42.468199+08	\N	\N	True	1	\N	\N	\N	执行日志表	/ptms/joblog/2/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
1226	2022-08-18 17:21:16.52062+08	2022-08-18 17:21:17.205959+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'cdtb', 'id': 225}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1227	2022-08-18 17:44:48.536008+08	2022-08-18 19:18:36.01539+08	\N	\N	False	1	\N	\N	\N	用例执行日志表	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
1228	2022-08-18 19:18:45.59608+08	2022-08-18 19:18:46.297512+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'uqai', 'id': 226}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1229	2022-08-19 09:29:20.634581+08	2022-08-19 09:29:20.634581+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
1230	2022-08-19 09:29:32.277576+08	2022-08-19 09:29:33.056396+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'yhcq', 'id': 227}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1231	2022-08-19 10:25:26.393954+08	2022-08-19 10:25:26.435123+08	\N	\N	True	1	\N	\N	\N	系统公告表	/system/notice/	{'title': 'sfsfds', 'type': '1', 'content': 'sfsfdsdfs', 'status': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
1232	2022-08-19 10:25:38.887767+08	2022-08-19 10:25:38.914636+08	\N	\N	True	1	\N	\N	\N	系统公告表	/system/notice/	{'title': 'ccd', 'type': '2', 'content': 'xcvxvxvxcv', 'status': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
1233	2022-08-19 10:25:43.180846+08	2022-08-19 10:47:19.700171+08	\N	\N	False	1	\N	\N	\N	系统公告表	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
1234	2022-08-19 11:03:32.310972+08	2022-08-19 11:03:39.872422+08	\N	\N	True	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	1
1235	2022-08-19 11:03:44.402693+08	2022-08-19 11:03:45.065986+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'mshf', 'id': 230}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1236	2022-08-19 11:30:33.438247+08	2022-08-19 11:30:34.129871+08	\N	\N	False	1	\N	\N	\N		/system/login	{'username': 'test01', 'password': '***********', 'captcha': 'hgxt', 'id': 231}	POST	\N	127.0.0.1	Edge 104.0.1293	401	Windows 10	{'code': 401, 'msg': ErrorDetail(string='账号/密码不正确', code='no_active_account')}	\N
1237	2022-08-19 11:30:57.151517+08	2022-08-19 11:54:57.14819+08	\N	\N	False	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Edge 104.0.1293	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
1238	2022-08-19 11:55:45.406261+08	2022-08-19 13:36:29.742552+08	\N	\N	False	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	\N
1239	2022-08-19 13:45:43.309699+08	2022-08-19 13:45:43.309699+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	\N
1240	2022-08-19 13:45:44.414535+08	2022-08-19 13:45:44.414535+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	\N
1241	2022-08-19 13:46:15.0541+08	2022-08-19 13:46:15.0541+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	\N
1242	2022-08-19 13:46:18.778465+08	2022-08-19 13:46:18.778465+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	\N
1243	2022-08-19 13:46:21.902518+08	2022-08-19 13:46:21.902518+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	\N
1244	2022-08-19 13:46:25.241833+08	2022-08-19 13:46:25.24283+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	\N
1245	2022-08-19 13:46:46.116077+08	2022-08-19 13:46:46.116077+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	\N
1246	2022-08-19 13:46:52.657504+08	2022-08-19 13:46:52.658502+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	\N
1247	2022-08-19 13:46:55.88392+08	2022-08-19 13:46:55.88492+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	\N
1248	2022-08-19 13:46:58.590582+08	2022-08-19 13:46:58.590582+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	\N
1249	2022-08-19 13:47:01.982712+08	2022-08-19 13:47:01.982712+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	\N
1250	2022-08-19 13:47:06.591875+08	2022-08-19 13:47:06.591875+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	\N
1251	2022-08-19 13:48:07.846223+08	2022-08-19 13:48:07.846223+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
1252	2022-08-19 13:48:14.605954+08	2022-08-19 13:48:15.369396+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'bfrj', 'id': 238}	POST	\N	127.0.0.1	Edge 104.0.1293	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1266	2022-08-19 14:40:33.529045+08	2022-08-19 14:42:57.348939+08	\N	\N	True	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Edge 104.0.1293	200	Windows 10	{'code': 200, 'msg': '注销成功'}	\N
1253	2022-08-19 13:48:28.775467+08	2022-08-19 13:58:10.297953+08	\N	\N	False	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
1254	2022-08-19 13:58:50.895539+08	2022-08-19 14:02:12.02569+08	\N	\N	False	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Edge 104.0.1293	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
1255	2022-08-19 14:02:19.866664+08	2022-08-19 14:02:20.580076+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'lbyt', 'id': 242}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1256	2022-08-19 14:02:33.233558+08	2022-08-19 14:04:04.282333+08	\N	\N	False	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
1257	2022-08-19 14:10:25.322407+08	2022-08-19 14:10:25.322407+08	\N	\N	False	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 104.0.1293	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
1258	2022-08-19 14:16:08.764875+08	2022-08-19 14:16:09.494791+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'wixk', 'id': 255}	POST	\N	127.0.0.1	Edge 104.0.1293	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1259	2022-08-19 14:16:15.551124+08	2022-08-19 14:25:51.212619+08	\N	\N	False	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Edge 104.0.1293	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	\N
1260	2022-08-19 14:25:56.66354+08	2022-08-19 14:25:57.338797+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'rrss', 'id': 258}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1261	2022-08-19 14:26:14.650488+08	2022-08-19 14:26:54.999901+08	\N	\N	True	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	1
1262	2022-08-19 14:27:03.612386+08	2022-08-19 14:27:09.55893+08	\N	\N	True	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	1
1263	2022-08-19 14:27:14.959736+08	2022-08-19 14:27:15.694392+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'dvyb', 'id': 261}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
1264	2022-08-19 14:40:20.768263+08	2022-08-19 14:40:20.768263+08	\N	\N	True	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 104.0.1293	200	Windows 10	{'code': 200, 'msg': '注销成功'}	\N
1265	2022-08-19 14:40:23.788427+08	2022-08-19 14:40:24.480306+08	\N	\N	True	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'umup', 'id': 262}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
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
pbkdf2_sha256$390000$V1eUY2rDOlb1yNMgqSgSxJ$RRvBLatWmQuFdEY9Z43xcqz6h/FbI8V7QWuOFUCrc4I=	2022-08-17 20:42:27.93615+08	f			f	t	2022-08-03 09:25:22+08	2	2022-08-03 09:25:22.594755+08	2022-08-17 20:42:27.937148+08	1	1	0	1	\N	\N	\N	test01	\N	\N	\N	test01	2	1	2
pbkdf2_sha256$390000$RFCn5C2xX2oneRbQbT7VhL$LI74cMRe25REcGfmx2g7/IzO9rn8n4oGrhEgnzDTm6I=	2022-08-20 17:13:43.432124+08	t	Z	Y	t	t	2022-07-07 17:38:19+08	1	\N	2022-08-20 17:13:43.433119+08	\N	1	0	0	\N	\N	超级管理员	superadmin	superadmin@vip.com	\N	\N	超级管理员	1	\N	\N
pbkdf2_sha256$320000$Gp0DifXbMygGqms3vZD0xD$aEK1dP1380YrJDM/Q8i3N0TEXw6y/n9U13MY46ASuNk=	\N	f			f	t	2022-08-05 11:25:01.416189+08	4	2022-08-05 11:25:01.417187+08	2022-08-05 11:25:01.726401+08	1	\N	0	1	\N	\N	\N	test03	\N		\N	test03	1	1	2
pbkdf2_sha256$320000$prd6uV9QBjz3nW78vR0UMy$+1J4anHuQ77xianX5gh1vrV2tJSeOzTkFe4lXSW589Q=	2022-08-03 16:49:11.67438+08	f			f	t	2022-08-03 16:29:21.927701+08	3	2022-08-03 16:29:21.929696+08	2022-08-03 16:49:11.675381+08	1	1	0	1	\N	\N	\N	test02	\N	\N	\N	test02	0	1	2
pbkdf2_sha256$320000$gUZO8WQm9LmSHmQrO49U2Q$3NdLHjSj4irRLpVC4tTg8MnFEeJ/TZJMPpjHqayVnBc=	\N	f			f	t	2022-08-05 11:27:55.642666+08	5	2022-08-05 11:27:55.644661+08	2022-08-05 11:27:56.531942+08	1	\N	0	1	\N	\N	\N	test04	\N	\N	\N	test04	0	1	2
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
3	4	1
4	5	1
\.


--
-- Data for Name: api_system_users_role; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_users_role (id, users_id, role_id) FROM stdin;
1	2	3
2	3	2
3	4	3
4	5	3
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
97	Can add 用例执行日志表	25	add_caselog
98	Can change 用例执行日志表	25	change_caselog
99	Can delete 用例执行日志表	25	delete_caselog
100	Can view 用例执行日志表	25	view_caselog
101	Can add 用例执行日志表	25	add_testlog
102	Can change 用例执行日志表	25	change_testlog
103	Can delete 用例执行日志表	25	delete_testlog
104	Can view 用例执行日志表	25	view_testlog
\.


--
-- Data for Name: captcha_captchastore; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.captcha_captchastore (id, challenge, response, hashkey, expiration) FROM stdin;
60	NELA	nela	67ffcb2e5a9bd29f4b263c1530cb673b5be5b5b2	2022-08-03 16:38:26.320307+08
140	BWVZ	bwvz	bd7c78f1b90f4fa9f1ce5360a38654890d13b3f5	2022-08-08 17:02:19.845743+08
62	EBZU	ebzu	51f9bf7e1e1b0f68bf1703c0c8ffcecab50702c9	2022-08-03 16:49:44.387786+08
141	RCBP	rcbp	d690b987dc45749a6e5c7c636a1321860e60bb7c	2022-08-09 09:50:03.172075+08
142	EOXD	eoxd	50cf811dcc23b1625cf12d6fe1bee221914a2d07	2022-08-09 09:50:04.008794+08
6	IYFU	iyfu	ee90b834301a6464873d46c435ec1a939804b7bb	2022-08-02 19:33:38.535257+08
7	LRYV	lryv	68778f0da4e6f4ff798a24148927dde6d152a383	2022-08-02 19:33:38.726747+08
143	WBKP	wbkp	e0250dd69a6aac3cf109f46ea06662408168b352	2022-08-09 09:51:08.134896+08
145	LIHW	lihw	4f3d8f6b6fe1520c44f9ed6a74aebbf6d20b5f03	2022-08-09 09:52:23.200003+08
146	KSNI	ksni	fd82033975a78c3a407d4b28722fd5e0ff6b94e1	2022-08-09 09:56:55.681569+08
12	WSMO	wsmo	1a0203caff3172640bde9193398f646fcc145afa	2022-08-02 20:27:50.469804+08
147	NRFC	nrfc	5bcf2ec550415057139a9b57c5b06a7dd1adbb54	2022-08-09 09:57:07.086489+08
148	ZIWD	ziwd	35775236be604d9e0d9bbf9325097aff81838d9b	2022-08-09 10:03:53.717495+08
72	HCJE	hcje	6c7ebd7baceda1adc2966e455be18af0f4b4932d	2022-08-03 17:17:20.789913+08
73	KTZT	ktzt	7a5b8fbc9aa60c83e031a725fa9a27e9d6e9fd11	2022-08-03 17:17:20.846761+08
150	EGGI	eggi	f08d5794d096783240433a9dcf50da76af41b5df	2022-08-09 11:14:31.814512+08
151	QTVN	qtvn	4556b9ff67d0c72eaabd369800540e1694737662	2022-08-09 11:14:53.193483+08
152	RWCQ	rwcq	216a1f1a897bf3171ca10bf59d0fd7eb2923489a	2022-08-09 11:17:57.50987+08
21	VUFT	vuft	538e4b4cc7dd6948445183656c6c29be68cc0065	2022-08-03 09:27:47.614012+08
153	PZHO	pzho	477a2fa99ff50c66a48e8f2c6d07215c46b5e551	2022-08-09 11:22:42.62019+08
154	EQDS	eqds	6091a16c54124fac5b7ad778a1bd531185f0587f	2022-08-09 11:36:56.052263+08
79	ZVMN	zvmn	6978c8f1570a4ea4f2334c9c4303384cfb316b62	2022-08-03 20:26:28.511283+08
155	BJTI	bjti	141022e217e7f08956b8c21f572267fc03f6c808	2022-08-09 11:37:14.733265+08
81	DYJZ	dyjz	01b71e686fd7ec5f2f39a2bff8071f544e5416e5	2022-08-04 13:52:57.725343+08
156	QMDT	qmdt	4e351fd01026cd64abfb157a4ed39ae01777ad1f	2022-08-09 11:47:00.336882+08
28	JQEZ	jqez	f3698e278144c2ca402818d52f7a5d832f97b6f1	2022-08-03 09:51:13.970954+08
157	NFRC	nfrc	b5fed453a0b58cea4b35450837cd27f650a28b71	2022-08-09 13:49:02.661363+08
159	JUYK	juyk	996def2ec04d6a113a44b483633ba35af6b52b92	2022-08-09 14:11:11.729542+08
160	ZOMY	zomy	e4e790b31d80c1b45d719835acf9f65c855b43af	2022-08-09 14:20:26.055448+08
87	IXSC	ixsc	807eb0f95e06d91233f33f7a18d3ae3ad1462f2c	2022-08-04 16:57:42.589093+08
161	HYJO	hyjo	76841c4b939441a8b604e94f1a2bca32d53b2053	2022-08-09 14:20:34.989854+08
162	YRRJ	yrrj	50ab4431778627508c86ee473151cf27b027005a	2022-08-09 14:20:40.135213+08
163	QUJP	qujp	2eb17e09f4e1e268ec71add7f25c5d74e45280a4	2022-08-09 14:20:47.91305+08
164	JKDW	jkdw	b1776da9c21b682995897131fa2f506f14d9ad97	2022-08-09 14:22:35.724836+08
38	VRQT	vrqt	9d248cd968f16661d0022eef066a45b9e537baf1	2022-08-03 10:10:41.764481+08
165	LGFM	lgfm	1a7563ff98915b1dc3622828780ec9cd28f0137a	2022-08-09 14:25:23.595301+08
40	XPBW	xpbw	4e03da611e98c03ba6f0f6c8f4f10151a847b4cd	2022-08-03 10:18:34.860367+08
166	PMEC	pmec	dbbf1dc99f61da95149b684009e6b0566f0c393e	2022-08-09 14:25:46.104687+08
94	PWYW	pwyw	904318456b0f0fd9a8546c098f36697a23db9a8b	2022-08-04 18:52:21.425216+08
167	JYUV	jyuv	9638c1c9e1e9f328923eec19206ddb5c41f06419	2022-08-09 14:25:58.088045+08
168	JBYN	jbyn	a8e95682a271a67a277544fce86d25e5240217c2	2022-08-09 14:29:15.45711+08
97	FKDX	fkdx	a796bb989100b4633722582498c452cbf0c95879	2022-08-04 20:47:33.68835+08
98	MSNH	msnh	539badbc4672269cdd04ecd3428cc56a80060eb0	2022-08-04 20:59:05.963961+08
169	DGRH	dgrh	13a22ea868a395d4b8d96ac70d03d611a68000c6	2022-08-09 14:30:23.832689+08
100	VZQL	vzql	334b82fb5dce32087651bda5e6b7ef8c3de7550b	2022-08-05 09:48:13.878177+08
170	EARL	earl	bbda19d525471fbb27f79c0f6081e74a2b5f7a3f	2022-08-09 14:30:31.029491+08
171	RMAS	rmas	e077e803eeaddf4016c6a0a30da3149593d39e72	2022-08-09 14:51:51.668114+08
172	TYEX	tyex	f9d31e5b1fc60b838c13f3c41c7a02e230b79439	2022-08-09 14:51:59.211668+08
104	QRFC	qrfc	e44eda538e2642863c063b56c912b7319f0d12d9	2022-08-05 13:40:59.818+08
173	PEEC	peec	9d726b179bf22f85f8ef17650eedbbb18ccb5189	2022-08-09 14:52:13.421029+08
175	JTNQ	jtnq	a2d2363e867b4e4f905abddff6ca4bb920ad818d	2022-08-09 14:54:01.746688+08
108	SJXN	sjxn	37a4850cb599c136e28f059fd6947f7e7305be09	2022-08-05 16:13:11.527085+08
176	SHTO	shto	3d336ec52e41c5956d145581275c94bb765341a7	2022-08-09 14:54:36.49778+08
177	QIIG	qiig	7a434795d46f6363d8719528c3b8a14d5014724a	2022-08-09 15:01:28.472917+08
178	WMMT	wmmt	31b3976ab2c81746c79d6fcce0c5319ae1b0fb78	2022-08-09 15:01:30.10314+08
112	TIJE	tije	3c2d9c8a2d06a99e6ee4739d926cb27bdbecfcc5	2022-08-05 18:21:28.841468+08
113	HOEF	hoef	d48cc9316c80ee69a1be7055616f3563eadd47f9	2022-08-05 18:22:18.935629+08
114	PVOX	pvox	57148763b9f81746f3088c8f0576fd73eb90ce95	2022-08-05 18:56:21.955996+08
179	ZSMF	zsmf	49d8a71346d5534c2c1aa8e6d44e568f4f806fb5	2022-08-09 15:05:45.776955+08
116	GQVG	gqvg	fcba6f7ffb55a8d394ec7fd5f64c87f588755ae1	2022-08-05 20:05:04.428641+08
180	WZOW	wzow	52376c019c92ac880d39a4ccb60dea7388bdcaf6	2022-08-09 15:06:19.621561+08
118	MFLH	mflh	eb2157d2d9c64a6dacb37eab98fdb30bc467fc32	2022-08-05 21:00:47.813408+08
181	EZAJ	ezaj	68805189d5416b28fac8f0437aaf441582944127	2022-08-09 15:06:21.06296+08
120	HTTT	httt	b6c93fb980823f3d71fe04b5a07ebd200c46d081	2022-08-06 09:46:19.108556+08
121	QIQG	qiqg	f1847a0213649cfcda731f61c1f1626baf60969f	2022-08-06 10:13:44.864818+08
182	DIGD	digd	542aae982e22cfc27b5ed9ea46219f494fa00452	2022-08-09 15:11:53.889765+08
123	HBWN	hbwn	ac9692d684617c243a4e1155b3372c194c78a8ff	2022-08-06 11:34:13.277976+08
124	XQKB	xqkb	71d721d2a875a08b82d1fc1ca6fd0d2e5e852743	2022-08-06 11:43:45.333632+08
183	QGNT	qgnt	929ecb078dcd76d01b65838930e40d4891210184	2022-08-09 15:11:55.859897+08
184	OYYQ	oyyq	8761d2af6ab9898db0d345d28953a651b549e301	2022-08-09 15:24:12.333716+08
127	VQNP	vqnp	4d176a80473114ca0b23962e12a275402a5b0659	2022-08-06 14:08:25.402063+08
185	LGGQ	lggq	613758753136ead10cacb961043c38407071a3b1	2022-08-09 15:26:19.670391+08
129	GIEP	giep	c917d6f4326029abcd8d83d93c599e291d841370	2022-08-06 14:45:18.340948+08
132	YCBI	ycbi	20cf26f26a9a9e80a665b4a67d77c82747b5db2e	2022-08-06 17:26:11.584778+08
192	BPNL	bpnl	2365a8a13a5a938a0db8d65b7a3985a2fdbf8ad5	2022-08-12 14:07:36.143961+08
202	FAEW	faew	600d2107943fae727b722e5b45a33967ba77d411	2022-08-15 13:51:54.307206+08
204	UXKX	uxkx	dbd123d569b1f79fe0c0c2089e89d2cfd2a06c6e	2022-08-15 14:44:47.654915+08
211	EZJF	ezjf	e1119adb790826290ce7274ced3cd9f8f7f02440	2022-08-16 20:47:14.72414+08
228	DKTY	dkty	65edf25c486506defa0594809919e5ca3997a07a	2022-08-19 10:48:27.224715+08
234	NPXH	npxh	4b29910804a8d5471d90a178d3b38e7204f0517e	2022-08-19 11:59:12.465933+08
235	XIBP	xibp	8098952aad350e791fb9e3bf02341920321cea53	2022-08-19 13:37:03.929618+08
236	AIJA	aija	ee09f18d28e5c3d98a13837450780bd7d3c8ba0f	2022-08-19 13:47:41.498091+08
237	IYHF	iyhf	1dc7737675c22a8f59e16ce6b215302192d00a90	2022-08-19 13:49:06.514737+08
241	YGOE	ygoe	c542758a87e3259fc49d54b57baf043fcf858470	2022-08-19 14:00:06.083395+08
244	GTEQ	gteq	bf2b7b0e7ad3314a8f2c12d058e457b088a88bd3	2022-08-19 14:05:09.288717+08
245	IMOR	imor	f0558a43760b2f08d2c961ea8e8f4ea821934d34	2022-08-19 14:11:27.514905+08
246	PLOE	ploe	b96a0e38f0beb04b953587d546ed253cb0e2fb5d	2022-08-19 14:12:16.874176+08
247	AGFW	agfw	efe73588be9f10f6df6f7b0a869106474403fd98	2022-08-19 14:12:18.947992+08
248	VZPF	vzpf	84d2ff7e206d3891d5ca88b14ff3a88e9dc4eda9	2022-08-19 14:12:52.90547+08
249	NVGC	nvgc	40733493314dc825c412697f31f60fa7d8a198c1	2022-08-19 14:14:34.936215+08
250	XWFM	xwfm	92bde08d9243b23ec7b749ef0ec2b065128315ab	2022-08-19 14:14:36.789675+08
251	NYRK	nyrk	760e1db6739b8d30715bd38846ef9c5db430c4f7	2022-08-19 14:15:40.98626+08
252	EGKI	egki	b3db014b9fb51ee0aeb2d9765be18d3424a5815c	2022-08-19 14:15:42.676509+08
253	WLZR	wlzr	9f01801b6d8e5c96e5fa4dc153b38c07eb9772a1	2022-08-19 14:16:13.11677+08
254	KUCX	kucx	3f37a3227047681f7a280d00cc477a8afbc130c7	2022-08-19 14:16:15.017986+08
303	INMN	inmn	39b8ea84c9fbc70fe78db22be91729814717d5f9	2022-08-20 09:38:18.478901+08
257	JBUV	jbuv	a629d42522bf82345fa336d123d5af86c51a22c5	2022-08-19 14:22:58.079259+08
309	TMEY	tmey	03bc25082faf3439dc172ce1dc7320bcc91023fc	2022-08-20 17:07:36.02128+08
310	ENGI	engi	752cca8983a7874e0df98f399bd0661fea253cff	2022-08-20 17:14:12.360206+08
264	GRZM	grzm	a849126626d3bdf5a8c81a2ab17f9cbeb23cff2a	2022-08-19 14:43:21.82558+08
265	ACKJ	ackj	05b396bf25705832a40ad8088af1821140a30046	2022-08-19 14:43:57.407782+08
266	JTMN	jtmn	2282e6a2477e520b8a03f4195dd98e873ed8577f	2022-08-19 14:43:58.043284+08
267	OLYB	olyb	85c6bab694894128fe983d71a477499677b7d40e	2022-08-19 14:44:40.343788+08
268	ULBR	ulbr	9f6c39d956e2396fecb7343456b18f9c1b8a0da7	2022-08-19 14:44:40.919949+08
272	SQEE	sqee	ba5ed1af0fb12b3a1020043ceb7000a64b2a3044	2022-08-19 14:54:22.405979+08
273	HOLH	holh	75904312b0ebf06127b24d342cd9294058c22d5f	2022-08-19 14:54:39.265794+08
274	PLGZ	plgz	d651ae1c7f65acd2587d9f89c0d7d46c5dfdde71	2022-08-19 14:54:46.359013+08
275	ORLH	orlh	afc076f759823c3e8c4c80a6ccbe77422c4ed6f7	2022-08-19 14:54:50.968086+08
276	LSZJ	lszj	93b7abccdbb40c0b182121683fafeeaf1297ae30	2022-08-19 14:54:57.666388+08
277	IDAJ	idaj	ad7f1eb6dd17c357a5896436f65d4d0ee18ee85e	2022-08-19 14:56:09.517981+08
278	ZOYX	zoyx	596f00fbce97fd7a87af6b6cf07603e7948040bb	2022-08-19 14:56:48.517138+08
279	VJJK	vjjk	d1f406ebad3a38ad0060d4b745b5b77d1dd24c6c	2022-08-19 14:56:49.466741+08
282	GTHC	gthc	cd6252994583ec9db328bea6bd05f854fe378103	2022-08-19 15:58:26.235091+08
283	GSVK	gsvk	a5f89d310e9d74390453bc314013a791432b9b58	2022-08-19 15:59:17.812739+08
284	EEMR	eemr	5b76093fbdeb91a500a2a1a6f06a8fb13c73c343	2022-08-19 15:59:18.564153+08
285	CQJM	cqjm	e4a469e7e4246b18c1ddebad850f1cffac2c91eb	2022-08-19 16:00:06.913855+08
286	NKOQ	nkoq	862ba0513363d34924a75128170d5c138bd17465	2022-08-19 16:00:07.648776+08
287	QYRN	qyrn	c6e6e1d888cce6e3f89e85cb7e043ad69b93e769	2022-08-19 16:00:37.016223+08
288	JHUD	jhud	6bfaf626cd3848bc11396d45f7fe91b5770e2ae6	2022-08-19 16:00:37.869443+08
289	HJOL	hjol	9f3dd3306244fcaf2c98539210b98241d2242afd	2022-08-19 16:00:51.23848+08
293	VVUC	vvuc	d2ddc64dcbf14b23299f0a80eece4f071d55e015	2022-08-19 16:11:58.92954+08
294	WABN	wabn	acecbafff6c050a84954614d7f7ba0889a476d16	2022-08-19 16:12:23.452423+08
295	GNVI	gnvi	906cf7b0eb5c933843793147a297d8f60fa5bf4e	2022-08-19 16:12:24.996916+08
297	IOSJ	iosj	4d91021d72553885b1248f2a1263489017be33f5	2022-08-19 16:16:46.325698+08
298	EZXA	ezxa	fdaa21f5926130e23465d6d8c7a5e2072efbc2e1	2022-08-19 16:17:24.376245+08
300	TDUH	tduh	299f17901ce452c482bda7f37d9dcc479c424ff6	2022-08-19 16:18:57.032142+08
302	BUEN	buen	1768e7fb38d63f1f055732df1416280aa9cfbf64	2022-08-19 16:19:24.149502+08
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
25	ptms	testlog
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
26	ptms	0005_remove_protocolfield_tags_remove_testcase_target_and_more	2022-08-04 16:57:32.583636+08
27	ptms	0006_alter_job_name_alter_protocoltype_name_and_more	2022-08-04 18:00:04.227897+08
28	ptms	0007_alter_protocoltype_name	2022-08-05 11:50:34.695199+08
29	ptms	0008_alter_protocoltype_name	2022-08-05 13:14:49.018897+08
30	ptms	0009_protocolfield_isjx_alter_protocolfield_issx_and_more	2022-08-05 14:13:18.985197+08
31	ptms	0010_alter_testcase_field	2022-08-05 17:03:17.181129+08
32	ptms	0011_remove_job_concurrent_remove_job_cronexpression_and_more	2022-08-05 20:13:44.468877+08
33	ptms	0012_alter_job_params	2022-08-05 20:13:44.501181+08
34	ptms	0013_alter_job_cases_alter_job_env	2022-08-05 20:14:09.316434+08
35	ptms	0014_remove_joblog_testcase_joblog_cases	2022-08-06 11:48:09.154383+08
36	ptms	0015_remove_joblog_cases_joblog_testcase	2022-08-06 16:15:27.685685+08
37	ptms	0016_job_desc	2022-08-06 17:03:26.877751+08
38	ptms	0017_remove_joblog_actual_remove_joblog_detail_and_more	2022-08-08 08:33:25.525922+08
39	ptms	0018_remove_caselog_job_remove_joblog_caselog_and_more	2022-08-08 15:36:33.85145+08
40	ptms	0019_alter_protocolfield_protocol_alter_testcase_field_and_more	2022-08-08 16:04:47.261871+08
41	ptms	0020_rename_caselog_testlog_alter_testlog_table	2022-08-09 13:53:03.700803+08
42	ptms	0021_alter_job_cases_alter_job_env_alter_job_group_and_more	2022-08-09 15:55:47.21741+08
43	ptms	0022_alter_testcase_expect	2022-08-09 16:51:25.054262+08
44	ptms	0023_job_progress	2022-08-10 20:44:40.862766+08
45	ptms	0024_job_target	2022-08-10 20:50:28.254006+08
46	ptms	0025_job_isdt_job_isline_alter_job_params	2022-08-10 21:07:07.941244+08
47	ptms	0026_job_product	2022-08-11 10:15:38.567325+08
48	monitor	0003_online_uuid	2022-08-11 14:03:01.601932+08
49	ptms	0003_job_uuid_joblog_uuid_protocolfield_uuid_and_more	2022-08-11 14:03:01.88841+08
50	system	0002_config_uuid_dept_uuid_dictdata_uuid_dicttype_uuid_and_more	2022-08-11 14:03:02.431913+08
51	monitor	0004_remove_online_uuid	2022-08-11 14:04:35.318066+08
52	ptms	0004_remove_job_uuid_remove_joblog_uuid_and_more	2022-08-11 14:04:35.494161+08
53	system	0003_remove_config_uuid_remove_dept_uuid_and_more	2022-08-11 14:04:35.929443+08
54	ptms	0003_alter_job_target_alter_testcase_expect_and_more	2022-08-13 14:08:51.956421+08
55	ptms	0004_rename_validtime_job_valid_time_job_end_time	2022-08-15 11:12:08.849485+08
56	ptms	0005_rename_end_time_job_time_cost_and_more	2022-08-15 13:42:13.822725+08
57	ptms	0006_rename_time_valid_job_validtime_remove_job_time_cost_and_more	2022-08-15 17:49:12.567473+08
58	ptms	0007_remove_testcase_endtime_remove_testcase_starttime_and_more	2022-08-15 19:22:59.853292+08
59	ptms	0008_alter_job_options_alter_joblog_options	2022-08-16 20:55:35.137478+08
60	ptms	0009_rename_progress_job_percentage_alter_job_isdt_and_more	2022-08-17 17:40:55.770784+08
61	ptms	0010_joblog_detail	2022-08-17 18:07:26.296095+08
62	system	0002_alter_menu_icon	2022-08-19 10:04:58.588679+08
63	system	0003_alter_menu_component_alter_menu_path_and_more	2022-08-19 10:15:51.278263+08
64	system	0004_rename_noticecontent_notice_content_and_more	2022-08-19 10:23:32.000755+08
65	system	0005_remove_dept_ancestors	2022-08-19 16:52:16.661169+08
66	system	0006_alter_menu_visible	2022-08-20 11:30:44.62202+08
67	system	0007_alter_menu_query	2022-08-20 15:06:35.246029+08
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
-- Name: api_ptms_caselog_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_ptms_caselog_id_seq', 1, false);


--
-- Name: api_ptms_job_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_ptms_job_id_seq', 8, true);


--
-- Name: api_ptms_joblog_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_ptms_joblog_id_seq', 1, false);


--
-- Name: api_ptms_protocol_field_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_ptms_protocol_field_id_seq', 140, true);


--
-- Name: api_ptms_protocol_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_ptms_protocol_type_id_seq', 346, true);


--
-- Name: api_ptms_testcase_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_ptms_testcase_id_seq', 59, true);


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

SELECT pg_catalog.setval('public.api_system_dict_data_id_seq', 31, true);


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

SELECT pg_catalog.setval('public.api_system_login_log_id_seq', 170, true);


--
-- Name: api_system_menu_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_menu_id_seq', 83, true);


--
-- Name: api_system_notice_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_notice_id_seq', 2, true);


--
-- Name: api_system_operation_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_operation_log_id_seq', 1308, true);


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

SELECT pg_catalog.setval('public.api_system_users_id_seq', 5, true);


--
-- Name: api_system_users_post_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_users_post_id_seq', 4, true);


--
-- Name: api_system_users_role_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_users_role_id_seq', 4, true);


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

SELECT pg_catalog.setval('public.auth_permission_id_seq', 104, true);


--
-- Name: captcha_captchastore_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.captcha_captchastore_id_seq', 311, true);


--
-- Name: django_content_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.django_content_type_id_seq', 25, true);


--
-- Name: django_migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.django_migrations_id_seq', 67, true);


--
-- Name: api_monitor_online api_monitor_online_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_monitor_online
    ADD CONSTRAINT api_monitor_online_pkey PRIMARY KEY (id);


--
-- Name: api_ptms_testlog api_ptms_caselog_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_testlog
    ADD CONSTRAINT api_ptms_caselog_pkey PRIMARY KEY (id);


--
-- Name: api_ptms_job api_ptms_job_name_1d29dab3_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_job
    ADD CONSTRAINT api_ptms_job_name_1d29dab3_uniq UNIQUE (name);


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
-- Name: api_ptms_protocol_type api_ptms_protocol_type_name_5fcb28bc_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_protocol_type
    ADD CONSTRAINT api_ptms_protocol_type_name_5fcb28bc_uniq UNIQUE (name);


--
-- Name: api_ptms_protocol_type api_ptms_protocol_type_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_protocol_type
    ADD CONSTRAINT api_ptms_protocol_type_pkey PRIMARY KEY (id);


--
-- Name: api_ptms_testcase api_ptms_testcase_number_501121c0_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_testcase
    ADD CONSTRAINT api_ptms_testcase_number_501121c0_uniq UNIQUE (number);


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
-- Name: api_ptms_caselog_creator_id_7b84316d; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_caselog_creator_id_7b84316d ON public.api_ptms_testlog USING btree (creator_id);


--
-- Name: api_ptms_caselog_joblog_id_5f3da768; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_caselog_joblog_id_5f3da768 ON public.api_ptms_testlog USING btree (joblog_id);


--
-- Name: api_ptms_caselog_testcase_id_77a86471; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_caselog_testcase_id_77a86471 ON public.api_ptms_testlog USING btree (testcase_id);


--
-- Name: api_ptms_job_creator_id_16eeb5f3; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_job_creator_id_16eeb5f3 ON public.api_ptms_job USING btree (creator_id);


--
-- Name: api_ptms_job_name_1d29dab3_like; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_job_name_1d29dab3_like ON public.api_ptms_job USING btree (name varchar_pattern_ops);


--
-- Name: api_ptms_joblog_creator_id_95d3a9cc; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_joblog_creator_id_95d3a9cc ON public.api_ptms_joblog USING btree (creator_id);


--
-- Name: api_ptms_joblog_job_id_dc945614; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_joblog_job_id_dc945614 ON public.api_ptms_joblog USING btree (job_id);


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
-- Name: api_ptms_protocol_type_name_5fcb28bc_like; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_protocol_type_name_5fcb28bc_like ON public.api_ptms_protocol_type USING btree (name varchar_pattern_ops);


--
-- Name: api_ptms_testcase_creator_id_dfdc2bcf; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_testcase_creator_id_dfdc2bcf ON public.api_ptms_testcase USING btree (creator_id);


--
-- Name: api_ptms_testcase_field_id_e94ba002; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_testcase_field_id_e94ba002 ON public.api_ptms_testcase USING btree (field_id);


--
-- Name: api_ptms_testcase_number_501121c0_like; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_testcase_number_501121c0_like ON public.api_ptms_testcase USING btree (number varchar_pattern_ops);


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

