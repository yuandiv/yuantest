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
-- Name: api_pfms_job; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_pfms_job (
    id bigint NOT NULL,
    "create_time" timestamp with time zone,
    "update_time" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    remark text,
    name character varying(128) NOT NULL,
    "group" character varying(128) NOT NULL,
    cases text NOT NULL,
    env character varying(256) NOT NULL,
    product character varying(256),
    params character varying(256),
    type character varying(256) NOT NULL,
    isdt character varying(256) NOT NULL,
    "desc" character varying(256),
    policy character varying(256),
    percentage integer NOT NULL,
    target character varying(256),
    "validTime" timestamp with time zone,
    creator_id bigint,
    parent_id bigint
);


ALTER TABLE public.api_pfms_job OWNER TO postgres;

--
-- Name: TABLE api_pfms_job; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_pfms_job IS '任务管理表';


--
-- Name: COLUMN api_pfms_job.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_job.id IS 'Id';


--
-- Name: COLUMN api_pfms_job."create_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_job."create_time" IS '创建时间';


--
-- Name: COLUMN api_pfms_job."update_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_job."update_time" IS '修改时间';


--
-- Name: COLUMN api_pfms_job.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_job.modifier IS '修改人';


--
-- Name: COLUMN api_pfms_job.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_job.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_pfms_job.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_job.status IS '状态';


--
-- Name: COLUMN api_pfms_job.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_job.sort IS '显示排序';


--
-- Name: COLUMN api_pfms_job."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_job."searchValue" IS '查询';


--
-- Name: COLUMN api_pfms_job.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_job.remark IS '备注信息';


--
-- Name: COLUMN api_pfms_job.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_job.name IS '任务名称';


--
-- Name: COLUMN api_pfms_job."group"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_job."group" IS '任务分组';


--
-- Name: COLUMN api_pfms_job.cases; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_job.cases IS '执行用例';


--
-- Name: COLUMN api_pfms_job.env; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_job.env IS '执行环境';


--
-- Name: COLUMN api_pfms_job.product; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_job.product IS '产品参数';


--
-- Name: COLUMN api_pfms_job.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_job.params IS '比对参数';


--
-- Name: COLUMN api_pfms_job.type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_job.type IS '任务类型';


--
-- Name: COLUMN api_pfms_job.isdt; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_job.isdt IS '是否动态比对';


--
-- Name: COLUMN api_pfms_job."desc"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_job."desc" IS '任务描述';


--
-- Name: COLUMN api_pfms_job.policy; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_job.policy IS '执行策略';


--
-- Name: COLUMN api_pfms_job.percentage; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_job.percentage IS '执行进度';


--
-- Name: COLUMN api_pfms_job.target; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_job.target IS '目标路径';


--
-- Name: COLUMN api_pfms_job."validTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_job."validTime" IS '生效时间';


--
-- Name: COLUMN api_pfms_job.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_job.creator_id IS '创建人';


--
-- Name: COLUMN api_pfms_job.parent_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_job.parent_id IS '父任务';


--
-- Name: api_pfms_job_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_pfms_job ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_pfms_job_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_pfms_joblog; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_pfms_joblog (
    id bigint NOT NULL,
    "create_time" timestamp with time zone,
    "update_time" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    "endTime" timestamp with time zone,
    detail text NOT NULL,
    creator_id bigint,
    job_id bigint NOT NULL
);


ALTER TABLE public.api_pfms_joblog OWNER TO postgres;

--
-- Name: TABLE api_pfms_joblog; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_pfms_joblog IS '执行日志表';


--
-- Name: COLUMN api_pfms_joblog.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_joblog.id IS 'Id';


--
-- Name: COLUMN api_pfms_joblog."create_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_joblog."create_time" IS '创建时间';


--
-- Name: COLUMN api_pfms_joblog."update_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_joblog."update_time" IS '修改时间';


--
-- Name: COLUMN api_pfms_joblog.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_joblog.modifier IS '修改人';


--
-- Name: COLUMN api_pfms_joblog.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_joblog.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_pfms_joblog.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_joblog.status IS '状态';


--
-- Name: COLUMN api_pfms_joblog.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_joblog.sort IS '显示排序';


--
-- Name: COLUMN api_pfms_joblog."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_joblog."searchValue" IS '查询';


--
-- Name: COLUMN api_pfms_joblog.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_joblog.params IS '参数';


--
-- Name: COLUMN api_pfms_joblog.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_joblog.remark IS '备注信息';


--
-- Name: COLUMN api_pfms_joblog."endTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_joblog."endTime" IS '结束时间';


--
-- Name: COLUMN api_pfms_joblog.detail; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_joblog.detail IS '详细日志';


--
-- Name: COLUMN api_pfms_joblog.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_joblog.creator_id IS '创建人';


--
-- Name: COLUMN api_pfms_joblog.job_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_joblog.job_id IS '定时任务';


--
-- Name: api_pfms_joblog_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_pfms_joblog ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_pfms_joblog_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_pfms_protocol; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_pfms_protocol (
    id bigint NOT NULL,
    "create_time" timestamp with time zone,
    "update_time" timestamp with time zone,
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


ALTER TABLE public.api_pfms_protocol OWNER TO postgres;

--
-- Name: TABLE api_pfms_protocol; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_pfms_protocol IS '协议信息表';


--
-- Name: COLUMN api_pfms_protocol.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol.id IS 'Id';


--
-- Name: COLUMN api_pfms_protocol."create_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol."create_time" IS '创建时间';


--
-- Name: COLUMN api_pfms_protocol."update_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol."update_time" IS '修改时间';


--
-- Name: COLUMN api_pfms_protocol.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol.modifier IS '修改人';


--
-- Name: COLUMN api_pfms_protocol.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_pfms_protocol.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol.status IS '状态';


--
-- Name: COLUMN api_pfms_protocol.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol.sort IS '显示排序';


--
-- Name: COLUMN api_pfms_protocol."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol."searchValue" IS '查询';


--
-- Name: COLUMN api_pfms_protocol.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol.params IS '参数';


--
-- Name: COLUMN api_pfms_protocol.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol.remark IS '备注信息';


--
-- Name: COLUMN api_pfms_protocol.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol.name IS '协议名称';


--
-- Name: COLUMN api_pfms_protocol.type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol.type IS '协议类别';


--
-- Name: COLUMN api_pfms_protocol."desc"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol."desc" IS '协议描述';


--
-- Name: COLUMN api_pfms_protocol.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol.creator_id IS '创建人';


--
-- Name: api_pfms_protocol_field; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_pfms_protocol_field (
    id bigint NOT NULL,
    "create_time" timestamp with time zone,
    "update_time" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    name character varying(256) NOT NULL,
    sdx character varying(256),
    type character varying(256),
    length integer,
    "desc" character varying(256),
    tshark character varying(256),
    demo text,
    isjx character varying(256) NOT NULL,
    istl character varying(256) NOT NULL,
    issx character varying(256) NOT NULL,
    creator_id bigint,
    protocol_id bigint NOT NULL
);


ALTER TABLE public.api_pfms_protocol_field OWNER TO postgres;

--
-- Name: TABLE api_pfms_protocol_field; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_pfms_protocol_field IS '字段信息表';


--
-- Name: COLUMN api_pfms_protocol_field.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol_field.id IS 'Id';


--
-- Name: COLUMN api_pfms_protocol_field."create_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol_field."create_time" IS '创建时间';


--
-- Name: COLUMN api_pfms_protocol_field."update_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol_field."update_time" IS '修改时间';


--
-- Name: COLUMN api_pfms_protocol_field.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol_field.modifier IS '修改人';


--
-- Name: COLUMN api_pfms_protocol_field.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol_field.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_pfms_protocol_field.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol_field.status IS '状态';


--
-- Name: COLUMN api_pfms_protocol_field.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol_field.sort IS '显示排序';


--
-- Name: COLUMN api_pfms_protocol_field."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol_field."searchValue" IS '查询';


--
-- Name: COLUMN api_pfms_protocol_field.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol_field.params IS '参数';


--
-- Name: COLUMN api_pfms_protocol_field.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol_field.remark IS '备注信息';


--
-- Name: COLUMN api_pfms_protocol_field.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol_field.name IS '字段名称';


--
-- Name: COLUMN api_pfms_protocol_field.sdx; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol_field.sdx IS '字段别名';


--
-- Name: COLUMN api_pfms_protocol_field.type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol_field.type IS '字段类型';


--
-- Name: COLUMN api_pfms_protocol_field.length; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol_field.length IS '字段长度';


--
-- Name: COLUMN api_pfms_protocol_field."desc"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol_field."desc" IS '字段描述';


--
-- Name: COLUMN api_pfms_protocol_field.tshark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol_field.tshark IS '过滤条件';


--
-- Name: COLUMN api_pfms_protocol_field.demo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol_field.demo IS '字段示例';


--
-- Name: COLUMN api_pfms_protocol_field.isjx; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol_field.isjx IS '是否解析';


--
-- Name: COLUMN api_pfms_protocol_field.istl; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol_field.istl IS '是否通联';


--
-- Name: COLUMN api_pfms_protocol_field.issx; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol_field.issx IS '是否筛选';


--
-- Name: COLUMN api_pfms_protocol_field.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol_field.creator_id IS '创建人';


--
-- Name: COLUMN api_pfms_protocol_field.protocol_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_protocol_field.protocol_id IS '网络协议';


--
-- Name: api_pfms_protocol_field_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_pfms_protocol_field ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_pfms_protocol_field_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_pfms_protocol_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_pfms_protocol ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_pfms_protocol_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_pfms_testcase; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_pfms_testcase (
    id bigint NOT NULL,
    "create_time" timestamp with time zone,
    "update_time" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    number character varying(256) NOT NULL,
    pcap character varying(256),
    rule character varying(256),
    level character varying(50) NOT NULL,
    expect text NOT NULL,
    creator_id bigint,
    field_id bigint NOT NULL
);


ALTER TABLE public.api_pfms_testcase OWNER TO postgres;

--
-- Name: TABLE api_pfms_testcase; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_pfms_testcase IS '测试用例信息表';


--
-- Name: COLUMN api_pfms_testcase.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_testcase.id IS 'Id';


--
-- Name: COLUMN api_pfms_testcase."create_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_testcase."create_time" IS '创建时间';


--
-- Name: COLUMN api_pfms_testcase."update_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_testcase."update_time" IS '修改时间';


--
-- Name: COLUMN api_pfms_testcase.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_testcase.modifier IS '修改人';


--
-- Name: COLUMN api_pfms_testcase.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_testcase.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_pfms_testcase.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_testcase.status IS '状态';


--
-- Name: COLUMN api_pfms_testcase.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_testcase.sort IS '显示排序';


--
-- Name: COLUMN api_pfms_testcase."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_testcase."searchValue" IS '查询';


--
-- Name: COLUMN api_pfms_testcase.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_testcase.params IS '参数';


--
-- Name: COLUMN api_pfms_testcase.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_testcase.remark IS '备注信息';


--
-- Name: COLUMN api_pfms_testcase.number; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_testcase.number IS '用例编号';


--
-- Name: COLUMN api_pfms_testcase.pcap; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_testcase.pcap IS 'Pcap';


--
-- Name: COLUMN api_pfms_testcase.rule; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_testcase.rule IS 'Rule';


--
-- Name: COLUMN api_pfms_testcase.level; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_testcase.level IS '用例级别';


--
-- Name: COLUMN api_pfms_testcase.expect; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_testcase.expect IS '期望结果';


--
-- Name: COLUMN api_pfms_testcase.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_testcase.creator_id IS '创建人';


--
-- Name: COLUMN api_pfms_testcase.field_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_testcase.field_id IS '关联字段';


--
-- Name: api_pfms_testcase_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_pfms_testcase ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_pfms_testcase_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_pfms_testcase_testcases; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_pfms_testcase_testcases (
    id integer NOT NULL,
    from_pftestcase_id bigint NOT NULL,
    to_pftestcase_id bigint NOT NULL
);


ALTER TABLE public.api_pfms_testcase_testcases OWNER TO postgres;

--
-- Name: api_pfms_testcase_testcases_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_pfms_testcase_testcases ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_pfms_testcase_testcases_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_pfms_testlog; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_pfms_testlog (
    id bigint NOT NULL,
    "create_time" timestamp with time zone,
    "update_time" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    actual text,
    detail text NOT NULL,
    "startTime" timestamp with time zone,
    "endTime" timestamp with time zone,
    creator_id bigint,
    joblog_id bigint,
    testcase_id bigint NOT NULL
);


ALTER TABLE public.api_pfms_testlog OWNER TO postgres;

--
-- Name: TABLE api_pfms_testlog; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_pfms_testlog IS '用例执行结果表';


--
-- Name: COLUMN api_pfms_testlog.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_testlog.id IS 'Id';


--
-- Name: COLUMN api_pfms_testlog."create_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_testlog."create_time" IS '创建时间';


--
-- Name: COLUMN api_pfms_testlog."update_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_testlog."update_time" IS '修改时间';


--
-- Name: COLUMN api_pfms_testlog.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_testlog.modifier IS '修改人';


--
-- Name: COLUMN api_pfms_testlog.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_testlog.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_pfms_testlog.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_testlog.status IS '状态';


--
-- Name: COLUMN api_pfms_testlog.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_testlog.sort IS '显示排序';


--
-- Name: COLUMN api_pfms_testlog."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_testlog."searchValue" IS '查询';


--
-- Name: COLUMN api_pfms_testlog.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_testlog.params IS '参数';


--
-- Name: COLUMN api_pfms_testlog.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_testlog.remark IS '备注信息';


--
-- Name: COLUMN api_pfms_testlog.actual; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_testlog.actual IS '实际值';


--
-- Name: COLUMN api_pfms_testlog.detail; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_testlog.detail IS '详细日志';


--
-- Name: COLUMN api_pfms_testlog."startTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_testlog."startTime" IS '开始时间';


--
-- Name: COLUMN api_pfms_testlog."endTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_testlog."endTime" IS '结束时间';


--
-- Name: COLUMN api_pfms_testlog.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_testlog.creator_id IS '创建人';


--
-- Name: COLUMN api_pfms_testlog.joblog_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_testlog.joblog_id IS '任务日志';


--
-- Name: COLUMN api_pfms_testlog.testcase_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_pfms_testlog.testcase_id IS '关联用例';


--
-- Name: api_pfms_testlog_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_pfms_testlog ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_pfms_testlog_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_ptms_bug; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_ptms_bug (
    id bigint NOT NULL,
    "create_time" timestamp with time zone,
    "update_time" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    name character varying(128) NOT NULL,
    owner character varying(256) NOT NULL,
    type character varying(128) NOT NULL,
    priority character varying(50) NOT NULL,
    gravity character varying(50) NOT NULL,
    tag character varying(50) NOT NULL,
    closedTime timestamp with time zone NOT NULL,
    "desc" text NOT NULL,
    creator_id bigint,
    feature_id bigint NOT NULL,
    requirement_id bigint NOT NULL,
    version_actual_id bigint NOT NULL,
    version_occur_id bigint NOT NULL,
    version_resolve_id bigint NOT NULL
);


ALTER TABLE public.api_ptms_bug OWNER TO postgres;

--
-- Name: TABLE api_ptms_bug; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_ptms_bug IS '产品缺陷信息表';


--
-- Name: COLUMN api_ptms_bug.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_bug.id IS 'Id';


--
-- Name: COLUMN api_ptms_bug."create_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_bug."create_time" IS '创建时间';


--
-- Name: COLUMN api_ptms_bug."update_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_bug."update_time" IS '修改时间';


--
-- Name: COLUMN api_ptms_bug.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_bug.modifier IS '修改人';


--
-- Name: COLUMN api_ptms_bug.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_bug.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_ptms_bug.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_bug.status IS '状态';


--
-- Name: COLUMN api_ptms_bug.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_bug.sort IS '显示排序';


--
-- Name: COLUMN api_ptms_bug."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_bug."searchValue" IS '查询';


--
-- Name: COLUMN api_ptms_bug.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_bug.params IS '参数';


--
-- Name: COLUMN api_ptms_bug.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_bug.remark IS '备注信息';


--
-- Name: COLUMN api_ptms_bug.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_bug.name IS '缺陷名称';


--
-- Name: COLUMN api_ptms_bug.owner; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_bug.owner IS '负责人';


--
-- Name: COLUMN api_ptms_bug.type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_bug.type IS '缺陷类型';


--
-- Name: COLUMN api_ptms_bug.priority; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_bug.priority IS '优先级';


--
-- Name: COLUMN api_ptms_bug.gravity; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_bug.gravity IS '严重性';


--
-- Name: COLUMN api_ptms_bug.tag; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_bug.tag IS '标签';


--
-- Name: COLUMN api_ptms_bug.closedTime; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_bug.closedTime IS '完成时间';


--
-- Name: COLUMN api_ptms_bug."desc"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_bug."desc" IS '缺陷描述';


--
-- Name: COLUMN api_ptms_bug.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_bug.creator_id IS '创建人';


--
-- Name: COLUMN api_ptms_bug.feature_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_bug.feature_id IS '父模块';


--
-- Name: COLUMN api_ptms_bug.requirement_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_bug.requirement_id IS '父需求';


--
-- Name: COLUMN api_ptms_bug.version_actual_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_bug.version_actual_id IS '实际修复的版本';


--
-- Name: COLUMN api_ptms_bug.version_occur_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_bug.version_occur_id IS '影响版本';


--
-- Name: COLUMN api_ptms_bug.version_resolve_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_bug.version_resolve_id IS '计划修复的版本';


--
-- Name: api_ptms_bug_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_ptms_bug ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_ptms_bug_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_ptms_bug_testcases; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_ptms_bug_testcases (
    id integer NOT NULL,
    bug_id bigint NOT NULL,
    testcase_id bigint NOT NULL
);


ALTER TABLE public.api_ptms_bug_testcases OWNER TO postgres;

--
-- Name: api_ptms_bug_testcases_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_ptms_bug_testcases ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_ptms_bug_testcases_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_ptms_device; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_ptms_device (
    id bigint NOT NULL,
    "create_time" timestamp with time zone,
    "update_time" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    ip character varying(32),
    username character varying(32),
    password character varying(128),
    os character varying(200),
    loginType character varying(50) NOT NULL,
    creator_id bigint
);


ALTER TABLE public.api_ptms_device OWNER TO postgres;

--
-- Name: TABLE api_ptms_device; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_ptms_device IS '测试环境信息表';


--
-- Name: COLUMN api_ptms_device.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_device.id IS 'Id';


--
-- Name: COLUMN api_ptms_device."create_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_device."create_time" IS '创建时间';


--
-- Name: COLUMN api_ptms_device."update_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_device."update_time" IS '修改时间';


--
-- Name: COLUMN api_ptms_device.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_device.modifier IS '修改人';


--
-- Name: COLUMN api_ptms_device.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_device.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_ptms_device.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_device.status IS '状态';


--
-- Name: COLUMN api_ptms_device.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_device.sort IS '显示排序';


--
-- Name: COLUMN api_ptms_device."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_device."searchValue" IS '查询';


--
-- Name: COLUMN api_ptms_device.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_device.params IS '参数';


--
-- Name: COLUMN api_ptms_device.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_device.remark IS '备注信息';


--
-- Name: COLUMN api_ptms_device.ip; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_device.ip IS '设备IP';


--
-- Name: COLUMN api_ptms_device.username; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_device.username IS '用户名';


--
-- Name: COLUMN api_ptms_device.password; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_device.password IS '密码';


--
-- Name: COLUMN api_ptms_device.os; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_device.os IS '操作系统';


--
-- Name: COLUMN api_ptms_device.loginType; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_device.loginType IS '登录类型';


--
-- Name: COLUMN api_ptms_device.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_device.creator_id IS '创建人';


--
-- Name: api_ptms_feature; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_ptms_feature (
    id bigint NOT NULL,
    "create_time" timestamp with time zone,
    "update_time" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    name character varying(128) NOT NULL,
    "desc" text NOT NULL,
    creator_id bigint,
    parent_id bigint,
    product_id bigint NOT NULL
);


ALTER TABLE public.api_ptms_feature OWNER TO postgres;

--
-- Name: TABLE api_ptms_feature; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_ptms_feature IS '产品模块信息表';


--
-- Name: COLUMN api_ptms_feature.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_feature.id IS 'Id';


--
-- Name: COLUMN api_ptms_feature."create_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_feature."create_time" IS '创建时间';


--
-- Name: COLUMN api_ptms_feature."update_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_feature."update_time" IS '修改时间';


--
-- Name: COLUMN api_ptms_feature.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_feature.modifier IS '修改人';


--
-- Name: COLUMN api_ptms_feature.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_feature.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_ptms_feature.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_feature.status IS '状态';


--
-- Name: COLUMN api_ptms_feature.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_feature.sort IS '显示排序';


--
-- Name: COLUMN api_ptms_feature."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_feature."searchValue" IS '查询';


--
-- Name: COLUMN api_ptms_feature.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_feature.params IS '参数';


--
-- Name: COLUMN api_ptms_feature.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_feature.remark IS '备注信息';


--
-- Name: COLUMN api_ptms_feature.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_feature.name IS '模块名称';


--
-- Name: COLUMN api_ptms_feature."desc"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_feature."desc" IS '模块描述';


--
-- Name: COLUMN api_ptms_feature.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_feature.creator_id IS '创建人';


--
-- Name: COLUMN api_ptms_feature.parent_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_feature.parent_id IS '父模块';


--
-- Name: COLUMN api_ptms_feature.product_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_feature.product_id IS '产品信息';


--
-- Name: api_ptms_feature_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_ptms_feature ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_ptms_feature_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_ptms_feature_version; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_ptms_feature_version (
    id integer NOT NULL,
    feature_id bigint NOT NULL,
    version_id bigint NOT NULL
);


ALTER TABLE public.api_ptms_feature_version OWNER TO postgres;

--
-- Name: api_ptms_feature_version_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_ptms_feature_version ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_ptms_feature_version_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_ptms_iterate; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_ptms_iterate (
    id bigint NOT NULL,
    "create_time" timestamp with time zone,
    "update_time" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    name character varying(128) NOT NULL,
    closedTime timestamp with time zone NOT NULL,
    creator_id bigint,
    "desc" character varying(256)
);


ALTER TABLE public.api_ptms_iterate OWNER TO postgres;

--
-- Name: TABLE api_ptms_iterate; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_ptms_iterate IS '产品迭代信息表';


--
-- Name: COLUMN api_ptms_iterate.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_iterate.id IS 'Id';


--
-- Name: COLUMN api_ptms_iterate."create_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_iterate."create_time" IS '创建时间';


--
-- Name: COLUMN api_ptms_iterate."update_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_iterate."update_time" IS '修改时间';


--
-- Name: COLUMN api_ptms_iterate.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_iterate.modifier IS '修改人';


--
-- Name: COLUMN api_ptms_iterate.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_iterate.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_ptms_iterate.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_iterate.status IS '状态';


--
-- Name: COLUMN api_ptms_iterate.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_iterate.sort IS '显示排序';


--
-- Name: COLUMN api_ptms_iterate."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_iterate."searchValue" IS '查询';


--
-- Name: COLUMN api_ptms_iterate.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_iterate.params IS '参数';


--
-- Name: COLUMN api_ptms_iterate.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_iterate.remark IS '备注信息';


--
-- Name: COLUMN api_ptms_iterate.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_iterate.name IS '迭代名称';


--
-- Name: COLUMN api_ptms_iterate.closedTime; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_iterate.closedTime IS '完成时间';


--
-- Name: COLUMN api_ptms_iterate.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_iterate.creator_id IS '创建人';


--
-- Name: api_ptms_iterate_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_ptms_iterate ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_ptms_iterate_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_ptms_iterate_version; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_ptms_iterate_version (
    id integer NOT NULL,
    iterate_id bigint NOT NULL,
    version_id bigint NOT NULL
);


ALTER TABLE public.api_ptms_iterate_version OWNER TO postgres;

--
-- Name: api_ptms_iterate_version_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_ptms_iterate_version ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_ptms_iterate_version_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_ptms_job; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_ptms_job (
    id bigint NOT NULL,
    "create_time" timestamp with time zone,
    "update_time" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    remark text,
    name character varying(128) NOT NULL,
    "group" character varying(128) NOT NULL,
    env character varying(256) NOT NULL,
    params character varying(256),
    type character varying(256) NOT NULL,
    "desc" text NOT NULL,
    policy character varying(256),
    percentage integer NOT NULL,
    target character varying(256),
    creator_id bigint,
    parent_id bigint,
    closedTime timestamp with time zone,
    feature_id bigint NOT NULL,
    owner character varying(256) NOT NULL,
    priority character varying(50) NOT NULL,
    tag character varying(50) NOT NULL,
    version_id bigint NOT NULL
);


ALTER TABLE public.api_ptms_job OWNER TO postgres;

--
-- Name: TABLE api_ptms_job; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_ptms_job IS '任务管理表';


--
-- Name: COLUMN api_ptms_job.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job.id IS 'Id';


--
-- Name: COLUMN api_ptms_job."create_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job."create_time" IS '创建时间';


--
-- Name: COLUMN api_ptms_job."update_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job."update_time" IS '修改时间';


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
-- Name: COLUMN api_ptms_job.env; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job.env IS '执行环境';


--
-- Name: COLUMN api_ptms_job.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job.params IS '参数';


--
-- Name: COLUMN api_ptms_job.type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job.type IS '任务类型';


--
-- Name: COLUMN api_ptms_job."desc"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job."desc" IS '任务描述';


--
-- Name: COLUMN api_ptms_job.policy; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job.policy IS '执行策略';


--
-- Name: COLUMN api_ptms_job.percentage; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job.percentage IS '任务进度';


--
-- Name: COLUMN api_ptms_job.target; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job.target IS '目标信息';


--
-- Name: COLUMN api_ptms_job.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job.creator_id IS '创建人';


--
-- Name: COLUMN api_ptms_job.parent_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job.parent_id IS '父任务';


--
-- Name: COLUMN api_ptms_job.closedTime; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job.closedTime IS '完成时间';


--
-- Name: COLUMN api_ptms_job.feature_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job.feature_id IS '父模块';


--
-- Name: COLUMN api_ptms_job.owner; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job.owner IS '负责人';


--
-- Name: COLUMN api_ptms_job.priority; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job.priority IS '优先级';


--
-- Name: COLUMN api_ptms_job.tag; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job.tag IS '标签';


--
-- Name: COLUMN api_ptms_job.version_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_job.version_id IS '实际修复的版本';


--
-- Name: api_ptms_job_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_ptms_job ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_ptms_job_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_ptms_job_testcases; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_ptms_job_testcases (
    id integer NOT NULL,
    job_id bigint NOT NULL,
    testcase_id bigint NOT NULL
);


ALTER TABLE public.api_ptms_job_testcases OWNER TO postgres;

--
-- Name: api_ptms_job_testcases_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_ptms_job_testcases ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_ptms_job_testcases_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_ptms_joblog; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_ptms_joblog (
    id bigint NOT NULL,
    "create_time" timestamp with time zone,
    "update_time" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    "endTime" timestamp with time zone,
    detail text NOT NULL,
    creator_id bigint,
    job_id bigint NOT NULL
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
-- Name: COLUMN api_ptms_joblog."create_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_joblog."create_time" IS '创建时间';


--
-- Name: COLUMN api_ptms_joblog."update_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_joblog."update_time" IS '修改时间';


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
-- Name: COLUMN api_ptms_joblog."endTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_joblog."endTime" IS '结束时间';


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
-- Name: api_ptms_joblog_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_ptms_joblog ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_ptms_joblog_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_ptms_plan; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_ptms_plan (
    id bigint NOT NULL,
    "create_time" timestamp with time zone,
    "update_time" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    name character varying(128) NOT NULL,
    "desc" character varying(256),
    percentage integer NOT NULL,
    owner character varying(256) NOT NULL,
    creator_id bigint,
    parent_id bigint
);


ALTER TABLE public.api_ptms_plan OWNER TO postgres;

--
-- Name: TABLE api_ptms_plan; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_ptms_plan IS '测试计划管理表';


--
-- Name: COLUMN api_ptms_plan.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_plan.id IS 'Id';


--
-- Name: COLUMN api_ptms_plan."create_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_plan."create_time" IS '创建时间';


--
-- Name: COLUMN api_ptms_plan."update_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_plan."update_time" IS '修改时间';


--
-- Name: COLUMN api_ptms_plan.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_plan.modifier IS '修改人';


--
-- Name: COLUMN api_ptms_plan.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_plan.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_ptms_plan.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_plan.status IS '状态';


--
-- Name: COLUMN api_ptms_plan.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_plan.sort IS '显示排序';


--
-- Name: COLUMN api_ptms_plan."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_plan."searchValue" IS '查询';


--
-- Name: COLUMN api_ptms_plan.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_plan.params IS '参数';


--
-- Name: COLUMN api_ptms_plan.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_plan.remark IS '备注信息';


--
-- Name: COLUMN api_ptms_plan.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_plan.name IS '任务名称';


--
-- Name: COLUMN api_ptms_plan."desc"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_plan."desc" IS '计划描述';


--
-- Name: COLUMN api_ptms_plan.percentage; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_plan.percentage IS '完成进度';


--
-- Name: COLUMN api_ptms_plan.owner; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_plan.owner IS '负责人';


--
-- Name: COLUMN api_ptms_plan.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_plan.creator_id IS '创建人';


--
-- Name: COLUMN api_ptms_plan.parent_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_plan.parent_id IS '父任务';


--
-- Name: api_ptms_plan_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_ptms_plan ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_ptms_plan_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_ptms_plan_testcases; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_ptms_plan_testcases (
    id integer NOT NULL,
    plan_id bigint NOT NULL,
    testcase_id bigint NOT NULL
);


ALTER TABLE public.api_ptms_plan_testcases OWNER TO postgres;

--
-- Name: api_ptms_plan_testcases_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_ptms_plan_testcases ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_ptms_plan_testcases_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_ptms_product; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_ptms_product (
    id bigint NOT NULL,
    "create_time" timestamp with time zone,
    "update_time" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    name character varying(128) NOT NULL,
    type character varying(128) NOT NULL,
    "desc" character varying(256),
    creator_id bigint,
    number character varying(128) NOT NULL
);


ALTER TABLE public.api_ptms_product OWNER TO postgres;

--
-- Name: TABLE api_ptms_product; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_ptms_product IS '产品对象信息表';


--
-- Name: COLUMN api_ptms_product.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_product.id IS 'Id';


--
-- Name: COLUMN api_ptms_product."create_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_product."create_time" IS '创建时间';


--
-- Name: COLUMN api_ptms_product."update_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_product."update_time" IS '修改时间';


--
-- Name: COLUMN api_ptms_product.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_product.modifier IS '修改人';


--
-- Name: COLUMN api_ptms_product.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_product.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_ptms_product.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_product.status IS '状态';


--
-- Name: COLUMN api_ptms_product.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_product.sort IS '显示排序';


--
-- Name: COLUMN api_ptms_product."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_product."searchValue" IS '查询';


--
-- Name: COLUMN api_ptms_product.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_product.params IS '参数';


--
-- Name: COLUMN api_ptms_product.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_product.remark IS '备注信息';


--
-- Name: COLUMN api_ptms_product.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_product.name IS '产品名称';


--
-- Name: COLUMN api_ptms_product.type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_product.type IS '产品类型';


--
-- Name: COLUMN api_ptms_product."desc"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_product."desc" IS '产品描述';


--
-- Name: COLUMN api_ptms_product.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_product.creator_id IS '创建人';


--
-- Name: COLUMN api_ptms_product.number; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_product.number IS '产品编号';


--
-- Name: api_ptms_product_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_ptms_product ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_ptms_product_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_ptms_requirement; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_ptms_requirement (
    id bigint NOT NULL,
    "create_time" timestamp with time zone,
    "update_time" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    name character varying(128) NOT NULL,
    priority character varying(50) NOT NULL,
    creator_id bigint,
    parent_id bigint,
    version_id bigint,
    "desc" text NOT NULL,
    owner character varying(256) NOT NULL,
    product_id bigint NOT NULL
);


ALTER TABLE public.api_ptms_requirement OWNER TO postgres;

--
-- Name: TABLE api_ptms_requirement; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_ptms_requirement IS '测试环境信息表';


--
-- Name: COLUMN api_ptms_requirement.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_requirement.id IS 'Id';


--
-- Name: COLUMN api_ptms_requirement."create_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_requirement."create_time" IS '创建时间';


--
-- Name: COLUMN api_ptms_requirement."update_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_requirement."update_time" IS '修改时间';


--
-- Name: COLUMN api_ptms_requirement.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_requirement.modifier IS '修改人';


--
-- Name: COLUMN api_ptms_requirement.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_requirement.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_ptms_requirement.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_requirement.status IS '状态';


--
-- Name: COLUMN api_ptms_requirement.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_requirement.sort IS '显示排序';


--
-- Name: COLUMN api_ptms_requirement."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_requirement."searchValue" IS '查询';


--
-- Name: COLUMN api_ptms_requirement.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_requirement.params IS '参数';


--
-- Name: COLUMN api_ptms_requirement.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_requirement.remark IS '备注信息';


--
-- Name: COLUMN api_ptms_requirement.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_requirement.name IS '需求名称';


--
-- Name: COLUMN api_ptms_requirement.priority; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_requirement.priority IS '优先级';


--
-- Name: COLUMN api_ptms_requirement.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_requirement.creator_id IS '创建人';


--
-- Name: COLUMN api_ptms_requirement.parent_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_requirement.parent_id IS '父需求';


--
-- Name: COLUMN api_ptms_requirement.version_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_requirement.version_id IS '产品版本信息';


--
-- Name: COLUMN api_ptms_requirement."desc"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_requirement."desc" IS '需求描述';


--
-- Name: COLUMN api_ptms_requirement.owner; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_requirement.owner IS '负责人';


--
-- Name: COLUMN api_ptms_requirement.product_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_requirement.product_id IS '产品信息';


--
-- Name: api_ptms_requirement_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_ptms_requirement ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_ptms_requirement_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_ptms_scene; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_ptms_scene (
    id bigint NOT NULL,
    "create_time" timestamp with time zone,
    "update_time" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    name character varying(256),
    type character varying(256) NOT NULL,
    "desc" text NOT NULL,
    creator_id bigint
);


ALTER TABLE public.api_ptms_scene OWNER TO postgres;

--
-- Name: TABLE api_ptms_scene; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_ptms_scene IS '测试用例信息表';


--
-- Name: COLUMN api_ptms_scene.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_scene.id IS 'Id';


--
-- Name: COLUMN api_ptms_scene."create_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_scene."create_time" IS '创建时间';


--
-- Name: COLUMN api_ptms_scene."update_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_scene."update_time" IS '修改时间';


--
-- Name: COLUMN api_ptms_scene.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_scene.modifier IS '修改人';


--
-- Name: COLUMN api_ptms_scene.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_scene.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_ptms_scene.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_scene.status IS '状态';


--
-- Name: COLUMN api_ptms_scene.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_scene.sort IS '显示排序';


--
-- Name: COLUMN api_ptms_scene."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_scene."searchValue" IS '查询';


--
-- Name: COLUMN api_ptms_scene.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_scene.params IS '参数';


--
-- Name: COLUMN api_ptms_scene.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_scene.remark IS '备注信息';


--
-- Name: COLUMN api_ptms_scene.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_scene.name IS '场景名称';


--
-- Name: COLUMN api_ptms_scene.type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_scene.type IS '场景类型';


--
-- Name: COLUMN api_ptms_scene."desc"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_scene."desc" IS '场景描述';


--
-- Name: COLUMN api_ptms_scene.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_scene.creator_id IS '创建人';


--
-- Name: api_ptms_scene_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_ptms_scene ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_ptms_scene_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_ptms_scene_testcases; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_ptms_scene_testcases (
    id integer NOT NULL,
    scene_id bigint NOT NULL,
    testcase_id bigint NOT NULL
);


ALTER TABLE public.api_ptms_scene_testcases OWNER TO postgres;

--
-- Name: api_ptms_scene_testcases_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_ptms_scene_testcases ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_ptms_scene_testcases_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_ptms_testcase; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_ptms_testcase (
    id bigint NOT NULL,
    "create_time" timestamp with time zone,
    "update_time" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    number character varying(256) NOT NULL,
    name character varying(256),
    precondition text,
    net text NOT NULL,
    level character varying(50) NOT NULL,
    steps text NOT NULL,
    expect text NOT NULL,
    automation boolean NOT NULL,
    autoparams character varying(256),
    "desc" text NOT NULL,
    creator_id bigint,
    feature_id bigint,
    version_id bigint
);


ALTER TABLE public.api_ptms_testcase OWNER TO postgres;

--
-- Name: TABLE api_ptms_testcase; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_ptms_testcase IS '测试用例信息表';


--
-- Name: COLUMN api_ptms_testcase.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testcase.id IS 'Id';


--
-- Name: COLUMN api_ptms_testcase."create_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testcase."create_time" IS '创建时间';


--
-- Name: COLUMN api_ptms_testcase."update_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testcase."update_time" IS '修改时间';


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
-- Name: COLUMN api_ptms_testcase.number; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testcase.number IS '用例编号';


--
-- Name: COLUMN api_ptms_testcase.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testcase.name IS '用例名称';


--
-- Name: COLUMN api_ptms_testcase.precondition; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testcase.precondition IS '预置条件';


--
-- Name: COLUMN api_ptms_testcase.net; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testcase.net IS '组网环境';


--
-- Name: COLUMN api_ptms_testcase.level; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testcase.level IS '用例级别';


--
-- Name: COLUMN api_ptms_testcase.steps; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testcase.steps IS '操作步骤';


--
-- Name: COLUMN api_ptms_testcase.expect; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testcase.expect IS '期望结果';


--
-- Name: COLUMN api_ptms_testcase.automation; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testcase.automation IS '是否可自动化';


--
-- Name: COLUMN api_ptms_testcase.autoparams; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testcase.autoparams IS '自动化参数';


--
-- Name: COLUMN api_ptms_testcase."desc"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testcase."desc" IS '用例描述';


--
-- Name: COLUMN api_ptms_testcase.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testcase.creator_id IS '创建人';


--
-- Name: COLUMN api_ptms_testcase.feature_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testcase.feature_id IS '关联模块';


--
-- Name: COLUMN api_ptms_testcase.version_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testcase.version_id IS '关联版本';


--
-- Name: api_ptms_testcase_bugs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_ptms_testcase_bugs (
    id integer NOT NULL,
    testcase_id bigint NOT NULL,
    bug_id bigint NOT NULL
);


ALTER TABLE public.api_ptms_testcase_bugs OWNER TO postgres;

--
-- Name: api_ptms_testcase_bugs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_ptms_testcase_bugs ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_ptms_testcase_bugs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_ptms_testcase_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_ptms_testcase ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_ptms_testcase_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_ptms_testcase_testcases; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_ptms_testcase_testcases (
    id integer NOT NULL,
    from_testcase_id bigint NOT NULL,
    to_testcase_id bigint NOT NULL
);


ALTER TABLE public.api_ptms_testcase_testcases OWNER TO postgres;

--
-- Name: api_ptms_testcase_testcases_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_ptms_testcase_testcases ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_ptms_testcase_testcases_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_ptms_testenv_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_ptms_device ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_ptms_testenv_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_ptms_testlog; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_ptms_testlog (
    id bigint NOT NULL,
    "create_time" timestamp with time zone,
    "update_time" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    actual text,
    detail text NOT NULL,
    "startTime" timestamp with time zone,
    "endTime" timestamp with time zone,
    creator_id bigint,
    joblog_id bigint,
    testcase_id bigint NOT NULL
);


ALTER TABLE public.api_ptms_testlog OWNER TO postgres;

--
-- Name: TABLE api_ptms_testlog; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_ptms_testlog IS '用例执行结果表';


--
-- Name: COLUMN api_ptms_testlog.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testlog.id IS 'Id';


--
-- Name: COLUMN api_ptms_testlog."create_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testlog."create_time" IS '创建时间';


--
-- Name: COLUMN api_ptms_testlog."update_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testlog."update_time" IS '修改时间';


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
-- Name: COLUMN api_ptms_testlog."startTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testlog."startTime" IS '开始时间';


--
-- Name: COLUMN api_ptms_testlog."endTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testlog."endTime" IS '结束时间';


--
-- Name: COLUMN api_ptms_testlog.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testlog.creator_id IS '创建人';


--
-- Name: COLUMN api_ptms_testlog.joblog_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testlog.joblog_id IS '任务日志';


--
-- Name: COLUMN api_ptms_testlog.testcase_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_testlog.testcase_id IS '关联用例';


--
-- Name: api_ptms_testlog_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_ptms_testlog ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_ptms_testlog_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_ptms_version; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_ptms_version (
    id bigint NOT NULL,
    "create_time" timestamp with time zone,
    "update_time" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    name character varying(128) NOT NULL,
    type character varying(128) NOT NULL,
    "desc" character varying(256),
    creator_id bigint,
    parent_id bigint NOT NULL,
    product_id bigint NOT NULL
);


ALTER TABLE public.api_ptms_version OWNER TO postgres;

--
-- Name: TABLE api_ptms_version; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_ptms_version IS '产品版本信息表';


--
-- Name: COLUMN api_ptms_version.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_version.id IS 'Id';


--
-- Name: COLUMN api_ptms_version."create_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_version."create_time" IS '创建时间';


--
-- Name: COLUMN api_ptms_version."update_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_version."update_time" IS '修改时间';


--
-- Name: COLUMN api_ptms_version.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_version.modifier IS '修改人';


--
-- Name: COLUMN api_ptms_version.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_version.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_ptms_version.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_version.status IS '状态';


--
-- Name: COLUMN api_ptms_version.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_version.sort IS '显示排序';


--
-- Name: COLUMN api_ptms_version."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_version."searchValue" IS '查询';


--
-- Name: COLUMN api_ptms_version.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_version.params IS '参数';


--
-- Name: COLUMN api_ptms_version.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_version.remark IS '备注信息';


--
-- Name: COLUMN api_ptms_version.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_version.name IS '版本名称';


--
-- Name: COLUMN api_ptms_version.type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_version.type IS '版本类型';


--
-- Name: COLUMN api_ptms_version."desc"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_version."desc" IS '版本描述';


--
-- Name: COLUMN api_ptms_version.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_version.creator_id IS '创建人';


--
-- Name: COLUMN api_ptms_version.parent_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_version.parent_id IS '父版本';


--
-- Name: COLUMN api_ptms_version.product_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_ptms_version.product_id IS '产品信息';


--
-- Name: api_ptms_version_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_ptms_version ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_ptms_version_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_system_config; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_config (
    id bigint NOT NULL,
    "create_time" timestamp with time zone,
    "update_time" timestamp with time zone,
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
-- Name: COLUMN api_system_config."create_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config."create_time" IS '创建时间';


--
-- Name: COLUMN api_system_config."update_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config."update_time" IS '修改时间';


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

ALTER TABLE public.api_system_config ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_system_config_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_system_dept; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_dept (
    id bigint NOT NULL,
    "create_time" timestamp with time zone,
    "update_time" timestamp with time zone,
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
-- Name: COLUMN api_system_dept."create_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept."create_time" IS '创建时间';


--
-- Name: COLUMN api_system_dept."update_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept."update_time" IS '修改时间';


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

ALTER TABLE public.api_system_dept ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_system_dept_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_system_dictdata; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_dictdata (
    id bigint NOT NULL,
    "create_time" timestamp with time zone,
    "update_time" timestamp with time zone,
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


ALTER TABLE public.api_system_dictdata OWNER TO postgres;

--
-- Name: TABLE api_system_dictdata; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_system_dictdata IS '字典表';


--
-- Name: COLUMN api_system_dictdata.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dictdata.id IS 'Id';


--
-- Name: COLUMN api_system_dictdata."create_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dictdata."create_time" IS '创建时间';


--
-- Name: COLUMN api_system_dictdata."update_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dictdata."update_time" IS '修改时间';


--
-- Name: COLUMN api_system_dictdata.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dictdata.modifier IS '修改人';


--
-- Name: COLUMN api_system_dictdata.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dictdata.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_dictdata.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dictdata.status IS '状态';


--
-- Name: COLUMN api_system_dictdata.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dictdata.sort IS '显示排序';


--
-- Name: COLUMN api_system_dictdata."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dictdata."searchValue" IS '查询';


--
-- Name: COLUMN api_system_dictdata.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dictdata.params IS '参数';


--
-- Name: COLUMN api_system_dictdata.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dictdata.remark IS '备注信息';


--
-- Name: COLUMN api_system_dictdata.type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dictdata.type IS '类型';


--
-- Name: COLUMN api_system_dictdata."tagClass"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dictdata."tagClass" IS 'CSS';


--
-- Name: COLUMN api_system_dictdata."default"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dictdata."default" IS '默认状态';


--
-- Name: COLUMN api_system_dictdata.label; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dictdata.label IS '描述';


--
-- Name: COLUMN api_system_dictdata.value; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dictdata.value IS '值';


--
-- Name: COLUMN api_system_dictdata."isDefault"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dictdata."isDefault" IS '是否默认';


--
-- Name: COLUMN api_system_dictdata."tagType"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dictdata."tagType" IS '类列表';


--
-- Name: COLUMN api_system_dictdata.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dictdata.creator_id IS '创建人';


--
-- Name: api_system_dictdata_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_system_dictdata ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_system_dictdata_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_system_dicttype; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_dicttype (
    id bigint NOT NULL,
    "create_time" timestamp with time zone,
    "update_time" timestamp with time zone,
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


ALTER TABLE public.api_system_dicttype OWNER TO postgres;

--
-- Name: TABLE api_system_dicttype; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_system_dicttype IS '字典类型表';


--
-- Name: COLUMN api_system_dicttype.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dicttype.id IS 'Id';


--
-- Name: COLUMN api_system_dicttype."create_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dicttype."create_time" IS '创建时间';


--
-- Name: COLUMN api_system_dicttype."update_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dicttype."update_time" IS '修改时间';


--
-- Name: COLUMN api_system_dicttype.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dicttype.modifier IS '修改人';


--
-- Name: COLUMN api_system_dicttype.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dicttype.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_dicttype.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dicttype.status IS '状态';


--
-- Name: COLUMN api_system_dicttype.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dicttype.sort IS '显示排序';


--
-- Name: COLUMN api_system_dicttype."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dicttype."searchValue" IS '查询';


--
-- Name: COLUMN api_system_dicttype.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dicttype.params IS '参数';


--
-- Name: COLUMN api_system_dicttype.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dicttype.remark IS '备注信息';


--
-- Name: COLUMN api_system_dicttype.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dicttype.name IS '名称';


--
-- Name: COLUMN api_system_dicttype.type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dicttype.type IS '类型';


--
-- Name: COLUMN api_system_dicttype.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dicttype.creator_id IS '创建人';


--
-- Name: api_system_dicttype_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_system_dicttype ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_system_dicttype_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_system_filelist; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_filelist (
    id bigint NOT NULL,
    "create_time" timestamp with time zone,
    "update_time" timestamp with time zone,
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


ALTER TABLE public.api_system_filelist OWNER TO postgres;

--
-- Name: TABLE api_system_filelist; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_system_filelist IS '文件管理';


--
-- Name: COLUMN api_system_filelist.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_filelist.id IS 'Id';


--
-- Name: COLUMN api_system_filelist."create_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_filelist."create_time" IS '创建时间';


--
-- Name: COLUMN api_system_filelist."update_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_filelist."update_time" IS '修改时间';


--
-- Name: COLUMN api_system_filelist.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_filelist.modifier IS '修改人';


--
-- Name: COLUMN api_system_filelist.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_filelist.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_filelist.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_filelist.status IS '状态';


--
-- Name: COLUMN api_system_filelist.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_filelist.sort IS '显示排序';


--
-- Name: COLUMN api_system_filelist."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_filelist."searchValue" IS '查询';


--
-- Name: COLUMN api_system_filelist.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_filelist.params IS '参数';


--
-- Name: COLUMN api_system_filelist.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_filelist.remark IS '备注信息';


--
-- Name: COLUMN api_system_filelist.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_filelist.name IS '名称';


--
-- Name: COLUMN api_system_filelist.md5sum; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_filelist.md5sum IS '文件md5';


--
-- Name: COLUMN api_system_filelist.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_filelist.creator_id IS '创建人';


--
-- Name: api_system_filelist_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_system_filelist ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_system_filelist_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_system_loginlog; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_loginlog (
    id bigint NOT NULL,
    "create_time" timestamp with time zone,
    "update_time" timestamp with time zone,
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
    loginType integer NOT NULL,
    creator_id bigint
);


ALTER TABLE public.api_system_loginlog OWNER TO postgres;

--
-- Name: TABLE api_system_loginlog; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_system_loginlog IS '登录日志';


--
-- Name: COLUMN api_system_loginlog.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_loginlog.id IS 'Id';


--
-- Name: COLUMN api_system_loginlog."create_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_loginlog."create_time" IS '创建时间';


--
-- Name: COLUMN api_system_loginlog."update_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_loginlog."update_time" IS '修改时间';


--
-- Name: COLUMN api_system_loginlog.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_loginlog.modifier IS '修改人';


--
-- Name: COLUMN api_system_loginlog.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_loginlog.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_loginlog.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_loginlog.status IS '状态';


--
-- Name: COLUMN api_system_loginlog.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_loginlog.sort IS '显示排序';


--
-- Name: COLUMN api_system_loginlog."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_loginlog."searchValue" IS '查询';


--
-- Name: COLUMN api_system_loginlog.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_loginlog.params IS '参数';


--
-- Name: COLUMN api_system_loginlog.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_loginlog.remark IS '备注信息';


--
-- Name: COLUMN api_system_loginlog.username; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_loginlog.username IS '登录用户名';


--
-- Name: COLUMN api_system_loginlog.ip; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_loginlog.ip IS '登录ip';


--
-- Name: COLUMN api_system_loginlog.agent; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_loginlog.agent IS 'agent信息';


--
-- Name: COLUMN api_system_loginlog.browser; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_loginlog.browser IS '浏览器名';


--
-- Name: COLUMN api_system_loginlog.os; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_loginlog.os IS '操作系统';


--
-- Name: COLUMN api_system_loginlog.continent; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_loginlog.continent IS '州';


--
-- Name: COLUMN api_system_loginlog.country; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_loginlog.country IS '国家';


--
-- Name: COLUMN api_system_loginlog.province; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_loginlog.province IS '省份';


--
-- Name: COLUMN api_system_loginlog.city; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_loginlog.city IS '城市';


--
-- Name: COLUMN api_system_loginlog.district; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_loginlog.district IS '县区';


--
-- Name: COLUMN api_system_loginlog.isp; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_loginlog.isp IS '运营商';


--
-- Name: COLUMN api_system_loginlog.area_code; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_loginlog.area_code IS '区域代码';


--
-- Name: COLUMN api_system_loginlog.country_english; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_loginlog.country_english IS '英文全称';


--
-- Name: COLUMN api_system_loginlog.country_code; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_loginlog.country_code IS '简称';


--
-- Name: COLUMN api_system_loginlog.longitude; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_loginlog.longitude IS '经度';


--
-- Name: COLUMN api_system_loginlog.latitude; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_loginlog.latitude IS '纬度';


--
-- Name: COLUMN api_system_loginlog.loginType; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_loginlog.loginType IS '登录类型';


--
-- Name: COLUMN api_system_loginlog.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_loginlog.creator_id IS '创建人';


--
-- Name: api_system_loginlog_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_system_loginlog ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_system_loginlog_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_system_menu; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_menu (
    id bigint NOT NULL,
    "create_time" timestamp with time zone,
    "update_time" timestamp with time zone,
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
    path character varying(128),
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
-- Name: COLUMN api_system_menu."create_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu."create_time" IS '创建时间';


--
-- Name: COLUMN api_system_menu."update_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu."update_time" IS '修改时间';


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

ALTER TABLE public.api_system_menu ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_system_menu_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_system_notice; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_notice (
    id bigint NOT NULL,
    "create_time" timestamp with time zone,
    "update_time" timestamp with time zone,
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
-- Name: COLUMN api_system_notice."create_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_notice."create_time" IS '创建时间';


--
-- Name: COLUMN api_system_notice."update_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_notice."update_time" IS '修改时间';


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

ALTER TABLE public.api_system_notice ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_system_notice_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_system_operlog; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_operlog (
    id bigint NOT NULL,
    "create_time" timestamp with time zone,
    "update_time" timestamp with time zone,
    modifier character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    sort integer,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    modular character varying(64),
    path character varying(400),
    body text,
    method character varying(8),
    msg text,
    ip character varying(32),
    browser character varying(64),
    code character varying(32),
    os character varying(64),
    result text,
    creator_id bigint
);


ALTER TABLE public.api_system_operlog OWNER TO postgres;

--
-- Name: TABLE api_system_operlog; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_system_operlog IS '操作日志';


--
-- Name: COLUMN api_system_operlog.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operlog.id IS 'Id';


--
-- Name: COLUMN api_system_operlog."create_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operlog."create_time" IS '创建时间';


--
-- Name: COLUMN api_system_operlog."update_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operlog."update_time" IS '修改时间';


--
-- Name: COLUMN api_system_operlog.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operlog.modifier IS '修改人';


--
-- Name: COLUMN api_system_operlog.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operlog.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_operlog.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operlog.status IS '状态';


--
-- Name: COLUMN api_system_operlog.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operlog.sort IS '显示排序';


--
-- Name: COLUMN api_system_operlog."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operlog."searchValue" IS '查询';


--
-- Name: COLUMN api_system_operlog.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operlog.params IS '参数';


--
-- Name: COLUMN api_system_operlog.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operlog.remark IS '备注信息';


--
-- Name: COLUMN api_system_operlog.modular; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operlog.modular IS '请求模块';


--
-- Name: COLUMN api_system_operlog.path; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operlog.path IS '请求地址';


--
-- Name: COLUMN api_system_operlog.body; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operlog.body IS '请求参数';


--
-- Name: COLUMN api_system_operlog.method; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operlog.method IS '请求方式';


--
-- Name: COLUMN api_system_operlog.msg; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operlog.msg IS '操作说明';


--
-- Name: COLUMN api_system_operlog.ip; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operlog.ip IS '请求ip地址';


--
-- Name: COLUMN api_system_operlog.browser; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operlog.browser IS '请求浏览器';


--
-- Name: COLUMN api_system_operlog.code; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operlog.code IS '响应状态码';


--
-- Name: COLUMN api_system_operlog.os; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operlog.os IS '操作系统';


--
-- Name: COLUMN api_system_operlog.result; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operlog.result IS '返回信息';


--
-- Name: COLUMN api_system_operlog.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operlog.creator_id IS '创建人';


--
-- Name: api_system_operlog_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_system_operlog ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_system_operlog_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_system_post; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_post (
    id bigint NOT NULL,
    "create_time" timestamp with time zone,
    "update_time" timestamp with time zone,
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
-- Name: COLUMN api_system_post."create_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post."create_time" IS '创建时间';


--
-- Name: COLUMN api_system_post."update_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post."update_time" IS '修改时间';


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

ALTER TABLE public.api_system_post ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_system_post_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_system_role; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_role (
    id bigint NOT NULL,
    "create_time" timestamp with time zone,
    "update_time" timestamp with time zone,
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
-- Name: COLUMN api_system_role."create_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role."create_time" IS '创建时间';


--
-- Name: COLUMN api_system_role."update_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role."update_time" IS '修改时间';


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

ALTER TABLE public.api_system_role_dept ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_system_role_dept_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_system_role_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_system_role ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_system_role_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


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

ALTER TABLE public.api_system_role_menu ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_system_role_menu_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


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
    "create_time" timestamp with time zone,
    "update_time" timestamp with time zone,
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
-- Name: COLUMN api_system_users."create_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users."create_time" IS '创建时间';


--
-- Name: COLUMN api_system_users."update_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users."update_time" IS '修改时间';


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

ALTER TABLE public.api_system_users_groups ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_system_users_groups_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_system_users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_system_users ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_system_users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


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

ALTER TABLE public.api_system_users_post ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_system_users_post_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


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

ALTER TABLE public.api_system_users_role ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_system_users_role_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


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

ALTER TABLE public.api_system_users_user_permissions ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_system_users_user_permissions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_system_whitelist; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_whitelist (
    id bigint NOT NULL,
    "create_time" timestamp with time zone,
    "update_time" timestamp with time zone,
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


ALTER TABLE public.api_system_whitelist OWNER TO postgres;

--
-- Name: TABLE api_system_whitelist; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_system_whitelist IS '接口白名单';


--
-- Name: COLUMN api_system_whitelist.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_whitelist.id IS 'Id';


--
-- Name: COLUMN api_system_whitelist."create_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_whitelist."create_time" IS '创建时间';


--
-- Name: COLUMN api_system_whitelist."update_time"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_whitelist."update_time" IS '修改时间';


--
-- Name: COLUMN api_system_whitelist.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_whitelist.modifier IS '修改人';


--
-- Name: COLUMN api_system_whitelist.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_whitelist.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_whitelist.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_whitelist.status IS '状态';


--
-- Name: COLUMN api_system_whitelist.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_whitelist.sort IS '显示排序';


--
-- Name: COLUMN api_system_whitelist."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_whitelist."searchValue" IS '查询';


--
-- Name: COLUMN api_system_whitelist.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_whitelist.params IS '参数';


--
-- Name: COLUMN api_system_whitelist.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_whitelist.remark IS '备注信息';


--
-- Name: COLUMN api_system_whitelist.url; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_whitelist.url IS 'url地址';


--
-- Name: COLUMN api_system_whitelist.method; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_whitelist.method IS '接口请求方法';


--
-- Name: COLUMN api_system_whitelist.enable_datasource; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_whitelist.enable_datasource IS '激活数据权限';


--
-- Name: COLUMN api_system_whitelist.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_whitelist.creator_id IS '创建人';


--
-- Name: api_system_whitelist_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.api_system_whitelist ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_system_whitelist_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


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

ALTER TABLE public.auth_group ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.auth_group_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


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

ALTER TABLE public.auth_group_permissions ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.auth_group_permissions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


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

ALTER TABLE public.auth_permission ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.auth_permission_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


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

ALTER TABLE public.captcha_captchastore ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.captcha_captchastore_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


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

ALTER TABLE public.django_content_type ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.django_content_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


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

ALTER TABLE public.django_migrations ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.django_migrations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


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
-- Data for Name: api_pfms_job; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_pfms_job (id, "create_time", "update_time", modifier, dept_belong_id, status, sort, "searchValue", remark, name, "group", cases, env, product, params, type, isdt, "desc", policy, percentage, target, "validTime", creator_id, parent_id) FROM stdin;
\.


--
-- Data for Name: api_pfms_joblog; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_pfms_joblog (id, "create_time", "update_time", modifier, dept_belong_id, status, sort, "searchValue", params, remark, "endTime", detail, creator_id, job_id) FROM stdin;
\.


--
-- Data for Name: api_pfms_protocol; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_pfms_protocol (id, "create_time", "update_time", modifier, dept_belong_id, status, sort, "searchValue", params, remark, name, type, "desc", creator_id) FROM stdin;
\.


--
-- Data for Name: api_pfms_protocol_field; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_pfms_protocol_field (id, "create_time", "update_time", modifier, dept_belong_id, status, sort, "searchValue", params, remark, name, sdx, type, length, "desc", tshark, demo, isjx, istl, issx, creator_id, protocol_id) FROM stdin;
\.


--
-- Data for Name: api_pfms_testcase; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_pfms_testcase (id, "create_time", "update_time", modifier, dept_belong_id, status, sort, "searchValue", params, remark, number, pcap, rule, level, expect, creator_id, field_id) FROM stdin;
\.


--
-- Data for Name: api_pfms_testcase_testcases; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_pfms_testcase_testcases (id, from_pftestcase_id, to_pftestcase_id) FROM stdin;
\.


--
-- Data for Name: api_pfms_testlog; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_pfms_testlog (id, "create_time", "update_time", modifier, dept_belong_id, status, sort, "searchValue", params, remark, actual, detail, "startTime", "endTime", creator_id, joblog_id, testcase_id) FROM stdin;
\.


--
-- Data for Name: api_ptms_bug; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_ptms_bug (id, "create_time", "update_time", modifier, dept_belong_id, status, sort, "searchValue", params, remark, name, owner, type, priority, gravity, tag, closedTime, "desc", creator_id, feature_id, requirement_id, version_actual_id, version_occur_id, version_resolve_id) FROM stdin;
\.


--
-- Data for Name: api_ptms_bug_testcases; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_ptms_bug_testcases (id, bug_id, testcase_id) FROM stdin;
\.


--
-- Data for Name: api_ptms_device; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_ptms_device (id, "create_time", "update_time", modifier, dept_belong_id, status, sort, "searchValue", params, remark, ip, username, password, os, loginType, creator_id) FROM stdin;
\.


--
-- Data for Name: api_ptms_feature; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_ptms_feature (id, "create_time", "update_time", modifier, dept_belong_id, status, sort, "searchValue", params, remark, name, "desc", creator_id, parent_id, product_id) FROM stdin;
1	2022-09-09 16:43:17.083726+08	2022-09-09 16:43:17.083726+08	1	1	0	1	\N	\N	a	aa	a	1	\N	6
3	2022-09-09 17:10:58.14647+08	2022-09-09 17:10:58.14647+08	1	1	0	1	\N	\N	sdfsd	aaa	asa	1	\N	6
\.


--
-- Data for Name: api_ptms_feature_version; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_ptms_feature_version (id, feature_id, version_id) FROM stdin;
\.


--
-- Data for Name: api_ptms_iterate; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_ptms_iterate (id, "create_time", "update_time", modifier, dept_belong_id, status, sort, "searchValue", params, remark, name, closedTime, creator_id, "desc") FROM stdin;
\.


--
-- Data for Name: api_ptms_iterate_version; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_ptms_iterate_version (id, iterate_id, version_id) FROM stdin;
\.


--
-- Data for Name: api_ptms_job; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_ptms_job (id, "create_time", "update_time", modifier, dept_belong_id, status, sort, "searchValue", remark, name, "group", env, params, type, "desc", policy, percentage, target, creator_id, parent_id, closedTime, feature_id, owner, priority, tag, version_id) FROM stdin;
\.


--
-- Data for Name: api_ptms_job_testcases; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_ptms_job_testcases (id, job_id, testcase_id) FROM stdin;
\.


--
-- Data for Name: api_ptms_joblog; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_ptms_joblog (id, "create_time", "update_time", modifier, dept_belong_id, status, sort, "searchValue", params, remark, "endTime", detail, creator_id, job_id) FROM stdin;
\.


--
-- Data for Name: api_ptms_plan; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_ptms_plan (id, "create_time", "update_time", modifier, dept_belong_id, status, sort, "searchValue", params, remark, name, "desc", percentage, owner, creator_id, parent_id) FROM stdin;
\.


--
-- Data for Name: api_ptms_plan_testcases; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_ptms_plan_testcases (id, plan_id, testcase_id) FROM stdin;
\.


--
-- Data for Name: api_ptms_product; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_ptms_product (id, "create_time", "update_time", modifier, dept_belong_id, status, sort, "searchValue", params, remark, name, type, "desc", creator_id, number) FROM stdin;
2	2022-09-03 15:14:46.482576+08	2022-09-03 15:14:46.482576+08	1	1	0	1	\N	\N	a	a	0	a	1	a
3	2022-09-05 14:10:31.274206+08	2022-09-05 14:10:31.274206+08	1	1	0	1	\N	\N	sdvsf	ab	0	sds	1	b
4	2022-09-06 09:32:58.884163+08	2022-09-06 09:32:58.884163+08	1	1	0	1	\N	\N	ac	ac	0	ac	1	sds
5	2022-09-06 09:33:05.087821+08	2022-09-06 09:33:05.087821+08	1	1	0	1	\N	\N	sfdds	sdfs	0	sdfs	1	dsfsf
6	2022-09-06 09:33:12.624914+08	2022-09-06 09:33:12.624914+08	1	1	0	1	\N	\N	sfs	sdfs	0	sfs	1	fsfdsfs
7	2022-09-06 09:33:20.570473+08	2022-09-06 09:33:20.570473+08	1	1	0	1	\N	\N	ds	ws	0	sdfs	1	ererew
8	2022-09-08 18:00:00.469435+08	2022-09-08 18:00:00.469435+08	1	1	0	1	\N	\N	adfd	a	0	a	1	aasdf
9	2022-09-08 18:00:15.682838+08	2022-09-08 18:00:15.682838+08	1	1	0	1	\N	\N	c	c	0	c	1	c
\.


--
-- Data for Name: api_ptms_requirement; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_ptms_requirement (id, "create_time", "update_time", modifier, dept_belong_id, status, sort, "searchValue", params, remark, name, priority, creator_id, parent_id, version_id, "desc", owner, product_id) FROM stdin;
2	2022-09-09 18:03:21.540408+08	2022-09-09 18:03:21.540408+08	1	1	0	1	\N	\N	a	a	0	1	\N	\N	a	admin	9
\.


--
-- Data for Name: api_ptms_scene; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_ptms_scene (id, "create_time", "update_time", modifier, dept_belong_id, status, sort, "searchValue", params, remark, name, type, "desc", creator_id) FROM stdin;
\.


--
-- Data for Name: api_ptms_scene_testcases; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_ptms_scene_testcases (id, scene_id, testcase_id) FROM stdin;
\.


--
-- Data for Name: api_ptms_testcase; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_ptms_testcase (id, "create_time", "update_time", modifier, dept_belong_id, status, sort, "searchValue", params, remark, number, name, precondition, net, level, steps, expect, automation, autoparams, "desc", creator_id, feature_id, version_id) FROM stdin;
\.


--
-- Data for Name: api_ptms_testcase_bugs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_ptms_testcase_bugs (id, testcase_id, bug_id) FROM stdin;
\.


--
-- Data for Name: api_ptms_testcase_testcases; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_ptms_testcase_testcases (id, from_testcase_id, to_testcase_id) FROM stdin;
\.


--
-- Data for Name: api_ptms_testlog; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_ptms_testlog (id, "create_time", "update_time", modifier, dept_belong_id, status, sort, "searchValue", params, remark, actual, detail, "startTime", "endTime", creator_id, joblog_id, testcase_id) FROM stdin;
\.


--
-- Data for Name: api_ptms_version; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_ptms_version (id, "create_time", "update_time", modifier, dept_belong_id, status, sort, "searchValue", params, remark, name, type, "desc", creator_id, parent_id, product_id) FROM stdin;
\.


--
-- Data for Name: api_system_config; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_config (id, "create_time", "update_time", modifier, dept_belong_id, status, sort, "searchValue", params, remark, name, key, value, type, creator_id) FROM stdin;
1	2022-08-31 19:33:08.422842+08	2022-08-31 19:33:08.422842+08	\N	1	0	1	\N	\N	蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow	主框架页-默认皮肤样式名称	sys.index.skinName	skin-blue	Y	1
2	2022-08-31 19:33:08.425833+08	2022-08-31 19:33:08.425833+08	\N	1	0	1	\N	\N	初始化密码 123456	用户管理-账号初始密码	sys.user.initPassword	123456	Y	1
3	2022-08-31 19:33:08.427984+08	2022-08-31 19:33:08.427984+08	\N	1	0	1	\N	\N	深色主题theme-dark，浅色主题theme-light	主框架页-侧边栏主题	sys.index.sideTheme	theme-dark	Y	1
4	2022-08-31 19:33:08.430063+08	2022-08-31 19:33:08.430063+08	\N	1	0	1	\N	\N	是否开启验证码功能（true开启，false关闭）	账号自助-验证码开关	sys.account.captchaEnabled	true	Y	1
\.


--
-- Data for Name: api_system_dept; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_dept (id, "create_time", "update_time", modifier, dept_belong_id, status, sort, "searchValue", params, remark, name, owner, phone, email, creator_id, parent_id) FROM stdin;
1	2022-08-31 19:33:08.402473+08	2022-08-31 19:33:08.402473+08	\N	1	0	1	\N	\N	\N	研发部门			\N	1	\N
2	2022-08-31 19:33:08.405529+08	2022-08-31 19:33:08.405529+08	\N	1	0	1	\N	\N	\N	测试部门			\N	1	1
3	2022-08-31 19:33:08.407716+08	2022-08-31 19:33:08.407716+08	\N	1	0	1	\N	\N	\N	运维部门			\N	1	1
4	2022-08-31 19:33:08.409812+08	2022-08-31 19:33:08.409812+08	\N	1	0	1	\N	\N	\N	开发一部			\N	1	1
\.


--
-- Data for Name: api_system_dictdata; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_dictdata (id, "create_time", "update_time", modifier, dept_belong_id, status, sort, "searchValue", params, remark, type, "tagClass", "default", label, value, "isDefault", "tagType", creator_id) FROM stdin;
1	2022-08-31 19:33:08.315718+08	2022-08-31 19:33:08.315718+08	\N	1	0	1	\N	\N	性别男	sys_user_sex		t	男	0	\N	default	1
2	2022-08-31 19:33:08.31871+08	2022-08-31 19:33:08.31871+08	\N	1	0	2	\N	\N	性别女	sys_user_sex		t	女	1	\N	default	1
3	2022-08-31 19:33:08.320704+08	2022-08-31 19:33:08.320704+08	\N	1	0	3	\N	\N	未知	sys_user_sex		t	未知	2	\N	default	1
4	2022-08-31 19:33:08.322814+08	2022-08-31 19:33:08.323811+08	\N	1	0	1	\N	\N	显示菜单	sys_show_hide		t	显示	0	\N	primary	1
5	2022-08-31 19:33:08.326769+08	2022-08-31 19:33:08.326769+08	\N	1	0	2	\N	\N	显示菜单	sys_show_hide		t	隐藏	1	\N	danger	1
6	2022-08-31 19:33:08.329092+08	2022-08-31 19:33:08.329092+08	\N	1	0	1	\N	\N	正常状态	sys_normal_disable		t	正常	0	\N	primary	1
7	2022-08-31 19:33:08.331467+08	2022-08-31 19:33:08.331467+08	\N	1	0	2	\N	\N	停用状态	sys_normal_disable		t	停用	1	\N	danger	1
8	2022-08-31 19:33:08.333857+08	2022-08-31 19:33:08.333857+08	\N	1	0	1	\N	\N	未执行状态	sys_job_status		t	未执行	0	\N	default	1
9	2022-08-31 19:33:08.336246+08	2022-08-31 19:33:08.336246+08	\N	1	0	2	\N	\N	初始化状态	sys_job_status		t	初始化	1	\N	default	1
10	2022-08-31 19:33:08.338718+08	2022-08-31 19:33:08.338718+08	\N	1	0	3	\N	\N	执行中状态	sys_job_status		t	执行中	2	\N	primary	1
11	2022-08-31 19:33:08.341712+08	2022-08-31 19:33:08.341712+08	\N	1	0	4	\N	\N	成功状态	sys_job_status		t	成功	3	\N	success	1
12	2022-08-31 19:33:08.344682+08	2022-08-31 19:33:08.344682+08	\N	1	0	5	\N	\N	阻塞状态	sys_job_status		t	阻塞	4	\N	warning	1
13	2022-08-31 19:33:08.347065+08	2022-08-31 19:33:08.347065+08	\N	1	0	6	\N	\N	失败状态	sys_job_status		t	失败	5	\N	warning	1
14	2022-08-31 19:33:08.349563+08	2022-08-31 19:33:08.349563+08	\N	1	0	1	\N	\N	系统默认是	sys_yes_no		t	是	Y	\N	primary	1
15	2022-08-31 19:33:08.351977+08	2022-08-31 19:33:08.351977+08	\N	1	0	2	\N	\N	系统默认否	sys_yes_no		t	否	N	\N	danger	1
16	2022-08-31 19:33:08.353975+08	2022-08-31 19:33:08.353975+08	\N	1	0	1	\N	\N	系统通知	sys_notice_type		t	通知	0	\N	warning	1
17	2022-08-31 19:33:08.356809+08	2022-08-31 19:33:08.356809+08	\N	1	0	2	\N	\N	系统公告	sys_notice_type		t	公告	1	\N	success	1
18	2022-08-31 19:33:08.359212+08	2022-08-31 19:33:08.359212+08	\N	1	0	1	\N	\N	正常状态	sys_notice_status		t	正常	0	\N	primary	1
19	2022-08-31 19:33:08.361552+08	2022-08-31 19:33:08.361552+08	\N	1	0	2	\N	\N	关闭状态	sys_notice_status		t	关闭	1	\N	danger	1
20	2022-08-31 19:33:08.363953+08	2022-08-31 19:33:08.363953+08	\N	1	0	1	\N	\N	新增操作	sys_oper_type		t	新增	0	\N	info	1
21	2022-08-31 19:33:08.366337+08	2022-08-31 19:33:08.366337+08	\N	1	0	2	\N	\N	修改操作	sys_oper_type		t	修改	1	\N	info	1
22	2022-08-31 19:33:08.368738+08	2022-08-31 19:33:08.368738+08	\N	1	0	3	\N	\N	删除操作	sys_oper_type		t	删除	2	\N	danger	1
23	2022-08-31 19:33:08.371735+08	2022-08-31 19:33:08.371735+08	\N	1	0	4	\N	\N	授权操作	sys_oper_type		t	授权	3	\N	primary	1
24	2022-08-31 19:33:08.373813+08	2022-08-31 19:33:08.373813+08	\N	1	0	5	\N	\N	导入操作	sys_oper_type		t	导入	4	\N	warning	1
26	2022-08-31 19:33:08.37594+08	2022-08-31 19:33:08.37594+08	\N	1	0	6	\N	\N	导出操作	sys_oper_type		t	导出	5	\N	warning	1
27	2022-08-31 19:33:08.378062+08	2022-08-31 19:33:08.378062+08	\N	1	0	7	\N	\N	强退操作	sys_oper_type		t	强退	6	\N	danger	1
28	2022-08-31 19:33:08.380187+08	2022-08-31 19:33:08.380187+08	\N	1	0	8	\N	\N	生成代码操作	sys_oper_type		t	生成代码	7	\N	warning	1
29	2022-08-31 19:33:08.382278+08	2022-08-31 19:33:08.382278+08	\N	1	0	9	\N	\N	清空数据操作	sys_oper_type		t	清空数据	8	\N	warning	1
30	2022-08-31 19:33:08.384511+08	2022-08-31 19:33:08.384511+08	\N	1	0	1	\N	\N	成功状态	sys_common_status		t	成功	0	\N	primary	1
31	2022-08-31 19:33:08.386505+08	2022-08-31 19:33:08.386505+08	\N	1	0	2	\N	\N	失败状态	sys_common_status		t	失败	1	\N	danger	1
32	2022-08-31 19:33:08.388871+08	2022-08-31 19:33:08.388871+08	\N	1	0	1	\N	\N	解析测试	sys_job_group		t	解析测试	0	\N	primary	1
33	2022-08-31 19:33:08.390977+08	2022-08-31 19:33:08.390977+08	\N	1	0	2	\N	\N	解析测试	sys_job_group		t	规则测试	1	\N	primary	1
34	2022-08-31 19:33:08.393102+08	2022-08-31 19:33:08.393102+08	\N	1	0	1	\N	\N	主线任务	sys_job_type		t	主线任务	0	\N	primary	1
35	2022-08-31 19:33:08.395233+08	2022-08-31 19:33:08.395233+08	\N	1	0	2	\N	\N	支线任务	sys_job_type		t	支线任务	1	\N	warning	1
36	2022-08-31 19:33:08.397353+08	2022-08-31 19:33:08.397353+08	\N	1	0	3	\N	\N	情景任务	sys_job_type		t	情景任务	2	\N	info	1
25	2022-09-01 10:22:58.803382+08	2022-09-01 10:22:58.803382+08	1	1	0	0	\N	\N	\N	ptms_product_type	\N	t	安防产品	0	\N	default	1
37	2022-09-01 20:08:26.869611+08	2022-09-01 20:08:26.869611+08	1	1	0	1	\N	\N	V版本	ptms_version_type	\N	t	V版本	V	\N	default	1
38	2022-09-01 20:08:51.838126+08	2022-09-01 20:08:51.838126+08	1	1	0	2	\N	\N	R版本	ptms_version_type	\N	t	R版本	R	\N	default	1
39	2022-09-01 20:09:08.787147+08	2022-09-01 20:09:08.787147+08	1	1	0	3	\N	\N	C版本	ptms_version_type	\N	t	C版本	C	\N	default	1
40	2022-09-01 20:09:32.087562+08	2022-09-01 20:09:32.087562+08	1	1	0	4	\N	\N	B版本	ptms_version_type	\N	t	B版本	B	\N	default	1
41	2022-09-09 16:29:16.730092+08	2022-09-09 16:29:16.730092+08	1	1	0	1	\N	\N	高优先级	sys_priority_level	\N	t	高	0	\N	danger	1
42	2022-09-09 16:29:41.590958+08	2022-09-09 16:29:41.590958+08	1	1	0	2	\N	\N	中优先级	sys_priority_level	\N	t	中	1	\N	warning	1
43	2022-09-09 16:30:07.149298+08	2022-09-09 16:30:07.149298+08	1	1	0	3	\N	\N	低优先级	sys_priority_level	\N	t	低	2	\N	default	1
\.


--
-- Data for Name: api_system_dicttype; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_dicttype (id, "create_time", "update_time", modifier, dept_belong_id, status, sort, "searchValue", params, remark, name, type, creator_id) FROM stdin;
1	2022-08-31 19:33:08.287791+08	2022-08-31 19:33:08.287791+08	\N	1	0	1	\N	\N	用户性别列表	用户性别	sys_user_sex	1
2	2022-08-31 19:33:08.290784+08	2022-08-31 19:33:08.290784+08	\N	1	0	1	\N	\N	菜单状态列表	菜单状态	sys_show_hide	1
3	2022-08-31 19:33:08.292778+08	2022-08-31 19:33:08.292778+08	\N	1	0	1	\N	\N	系统开关列表	系统开关	sys_normal_disable	1
4	2022-08-31 19:33:08.294772+08	2022-08-31 19:33:08.294772+08	\N	1	0	1	\N	\N	任务状态列表	任务状态	sys_job_status	1
5	2022-08-31 19:33:08.296767+08	2022-08-31 19:33:08.296767+08	\N	1	0	1	\N	\N	任务分组列表	任务分组	sys_job_group	1
6	2022-08-31 19:33:08.298762+08	2022-08-31 19:33:08.298762+08	\N	1	0	1	\N	\N	系统是否列表	系统是否	sys_yes_no	1
7	2022-08-31 19:33:08.300757+08	2022-08-31 19:33:08.300757+08	\N	1	0	1	\N	\N	通知类型列表	通知类型	sys_notice_type	1
8	2022-08-31 19:33:08.302751+08	2022-08-31 19:33:08.302751+08	\N	1	0	1	\N	\N	通知状态列表	通知状态	sys_notice_status	1
9	2022-08-31 19:33:08.304746+08	2022-08-31 19:33:08.304746+08	\N	1	0	1	\N	\N	操作类型列表	操作类型	sys_oper_type	1
10	2022-08-31 19:33:08.306741+08	2022-08-31 19:33:08.306741+08	\N	1	0	1	\N	\N	系统状态列表	系统状态	sys_common_status	1
11	2022-08-31 19:33:08.31073+08	2022-08-31 19:33:08.31073+08	\N	1	0	1	\N	\N	任务类型列表	任务类型	sys_job_type	1
12	2022-09-01 10:19:26.527034+08	2022-09-01 10:19:26.527034+08	1	1	0	1	\N	\N	产品类型	产品类型	ptms_product_type	1
13	2022-09-01 20:06:10.071728+08	2022-09-01 20:07:10.027576+08	1	1	0	1	\N	\N	版本类型列表	版本类型	ptms_version_type	1
14	2022-09-09 16:26:16.288184+08	2022-09-09 16:27:26.945807+08	1	1	0	1	\N	\N	系统优先级	系统优先级	sys_priority_level	1
\.


--
-- Data for Name: api_system_filelist; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_filelist (id, "create_time", "update_time", modifier, dept_belong_id, status, sort, "searchValue", params, remark, name, url, md5sum, creator_id) FROM stdin;
\.


--
-- Data for Name: api_system_loginlog; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_loginlog (id, "create_time", "update_time", modifier, dept_belong_id, status, sort, "searchValue", params, remark, username, ip, agent, browser, os, continent, country, province, city, district, isp, area_code, country_english, country_code, longitude, latitude, loginType, creator_id) FROM stdin;
1	2022-08-31 20:28:38.432673+08	2022-08-31 20:28:38.432673+08	\N	1	0	1	\N	\N	\N	admin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	2
2	2022-08-31 20:48:14.702412+08	2022-08-31 20:48:14.702412+08	\N	1	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
3	2022-09-01 09:15:31.756723+08	2022-09-01 09:15:31.756723+08	\N	1	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
4	2022-09-01 10:15:44.656231+08	2022-09-01 10:15:44.656231+08	\N	1	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
5	2022-09-01 15:56:35.120303+08	2022-09-01 15:56:35.120303+08	\N	1	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
6	2022-09-01 17:18:39.04977+08	2022-09-01 17:18:39.04977+08	\N	1	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
7	2022-09-01 18:19:52.489837+08	2022-09-01 18:19:52.489837+08	\N	1	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
8	2022-09-01 19:34:29.371367+08	2022-09-01 19:34:29.371367+08	\N	1	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
9	2022-09-01 20:53:30.700122+08	2022-09-01 20:53:30.700122+08	\N	1	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
10	2022-09-01 21:04:25.586465+08	2022-09-01 21:04:25.586465+08	\N	1	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Edge 104.0.1293	Edge 104.0.1293	Windows 10												1	1
11	2022-09-02 20:47:26.994517+08	2022-09-02 20:47:26.994517+08	\N	1	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
12	2022-09-03 09:33:08.721904+08	2022-09-03 09:33:08.721904+08	\N	1	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
13	2022-09-03 10:59:45.585587+08	2022-09-03 10:59:45.585587+08	\N	1	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
14	2022-09-03 14:03:06.512087+08	2022-09-03 14:03:06.512087+08	\N	1	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
15	2022-09-03 15:10:05.261469+08	2022-09-03 15:10:05.261469+08	\N	1	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
16	2022-09-03 16:18:04.851845+08	2022-09-03 16:18:04.851845+08	\N	1	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
17	2022-09-05 08:28:35.327958+08	2022-09-05 08:28:35.327958+08	\N	1	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
18	2022-09-05 10:25:06.898973+08	2022-09-05 10:25:06.898973+08	\N	1	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
19	2022-09-05 13:57:31.422337+08	2022-09-05 13:57:31.422337+08	\N	1	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
20	2022-09-05 15:24:27.39875+08	2022-09-05 15:24:27.39875+08	\N	1	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
21	2022-09-05 16:31:41.868423+08	2022-09-05 16:31:41.868423+08	\N	1	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
22	2022-09-05 18:07:13.064206+08	2022-09-05 18:07:13.064206+08	\N	1	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
23	2022-09-05 19:51:55.282123+08	2022-09-05 19:51:55.282123+08	\N	1	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
24	2022-09-05 20:52:28.863005+08	2022-09-05 20:52:28.863005+08	\N	1	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
25	2022-09-06 09:26:11.89126+08	2022-09-06 09:26:11.89126+08	\N	1	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
26	2022-09-06 11:19:21.236926+08	2022-09-06 11:19:21.236926+08	\N	1	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
27	2022-09-06 13:41:10.142014+08	2022-09-06 13:41:10.142014+08	\N	1	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
28	2022-09-06 15:51:53.577012+08	2022-09-06 15:51:53.577012+08	\N	1	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
29	2022-09-06 16:54:36.334337+08	2022-09-06 16:54:36.334337+08	\N	1	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
30	2022-09-06 20:52:12.990327+08	2022-09-06 20:52:12.990327+08	\N	1	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
31	2022-09-07 09:26:22.320408+08	2022-09-07 09:26:22.320408+08	\N	1	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
32	2022-09-07 10:51:50.493278+08	2022-09-07 10:51:50.493278+08	\N	1	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
33	2022-09-08 11:22:49.722857+08	2022-09-08 11:22:49.722857+08	\N	1	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
34	2022-09-09 11:32:52.387196+08	2022-09-09 11:32:52.387196+08	\N	1	0	1	\N	\N	\N	superadmin	127.0.0.1	PC / Windows 10 / Chrome 104.0.0	Chrome 104.0.0	Windows 10												1	1
\.


--
-- Data for Name: api_system_menu; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_menu (id, "create_time", "update_time", modifier, dept_belong_id, status, sort, "searchValue", params, remark, icon, name, type, link, path, component, cache, visible, query, perms, nesting, redirect, creator_id, parent_id) FROM stdin;
2	2022-08-31 19:33:08.441242+08	2022-08-31 19:33:08.441242+08	\N	1	0	1	\N	\N	\N	user	用户管理	C	\N	user	system/user/index	0	0	\N	system:user:list	\N	\N	1	1
3	2022-08-31 19:33:08.44354+08	2022-08-31 19:33:08.44354+08	\N	1	0	1	\N	\N	\N	#	用户查询	F	\N	\N	\N	0	0	\N	system:user:query	\N	\N	1	2
4	2022-08-31 19:33:08.445796+08	2022-08-31 19:33:08.445796+08	\N	1	0	2	\N	\N	\N	#	用户新增	F	\N	\N	\N	0	0	\N	system:user:add	\N	\N	1	2
5	2022-08-31 19:33:08.448198+08	2022-08-31 19:33:08.448198+08	\N	1	0	3	\N	\N	\N	#	用户修改	F	\N	\N	\N	0	0	\N	system:user:edit	\N	\N	1	2
6	2022-08-31 19:33:08.452186+08	2022-08-31 19:33:08.452186+08	\N	1	0	4	\N	\N	\N	#	用户删除	F	\N	\N	\N	0	0	\N	system:user:remove	\N	\N	1	2
7	2022-08-31 19:33:08.454181+08	2022-08-31 19:33:08.454181+08	\N	1	0	5	\N	\N	\N	#	用户导入	F	\N	\N	\N	0	0	\N	system:user:import	\N	\N	1	2
8	2022-08-31 19:33:08.456615+08	2022-08-31 19:33:08.456615+08	\N	1	0	6	\N	\N	\N	#	用户导出	F	\N	\N	\N	0	0	\N	system:user:export	\N	\N	1	2
9	2022-08-31 19:33:08.458862+08	2022-08-31 19:33:08.458862+08	\N	1	0	7	\N	\N	\N	#	重置密码	F	\N	\N	\N	0	0	\N	system:user:resetPwd	\N	\N	1	2
10	2022-08-31 19:33:08.461084+08	2022-08-31 19:33:08.461084+08	\N	1	0	2	\N	\N	\N	peoples	角色管理	C	\N	role	system/role/index	0	0	\N	system:role:list	\N	\N	1	1
11	2022-08-31 19:33:08.463295+08	2022-08-31 19:33:08.463295+08	\N	1	0	1	\N	\N	\N	#	角色查询	F	\N	\N	\N	0	0	\N	system:role:query	\N	\N	1	10
12	2022-08-31 19:33:08.466322+08	2022-08-31 19:33:08.466322+08	\N	1	0	2	\N	\N	\N	#	角色新增	F	\N	\N	\N	0	0	\N	system:role:add	\N	\N	1	10
13	2022-08-31 19:33:08.468301+08	2022-08-31 19:33:08.468301+08	\N	1	0	3	\N	\N	\N	#	角色修改	F	\N	\N	\N	0	0	\N	system:role:edit	\N	\N	1	10
14	2022-08-31 19:33:08.471451+08	2022-08-31 19:33:08.471451+08	\N	1	0	4	\N	\N	\N	#	角色删除	F	\N	\N	\N	0	0	\N	system:role:remove	\N	\N	1	10
15	2022-08-31 19:33:08.473713+08	2022-08-31 19:33:08.473713+08	\N	1	0	5	\N	\N	\N	#	角色导出	F	\N	\N	\N	0	0	\N	system:role:export	\N	\N	1	10
16	2022-08-31 19:33:08.475938+08	2022-08-31 19:33:08.475938+08	\N	1	0	3	\N	\N	\N	tree-table	菜单管理	C	\N	menu	system/menu/index	0	0	\N	system:menu:list	\N	\N	1	1
17	2022-08-31 19:33:08.47816+08	2022-08-31 19:33:08.47816+08	\N	1	0	1	\N	\N	\N	#	菜单查询	F	\N	\N	\N	0	0	\N	system:menu:query	\N	\N	1	16
18	2022-08-31 19:33:08.480373+08	2022-08-31 19:33:08.480373+08	\N	1	0	2	\N	\N	\N	#	菜单新增	F	\N	\N	\N	0	0	\N	system:menu:add	\N	\N	1	16
19	2022-08-31 19:33:08.483368+08	2022-08-31 19:33:08.483368+08	\N	1	0	3	\N	\N	\N	#	菜单编辑	F	\N	\N	\N	0	0	\N	system:menu:edit	\N	\N	1	16
20	2022-08-31 19:33:08.48536+08	2022-08-31 19:33:08.48536+08	\N	1	0	4	\N	\N	\N	#	菜单删除	F	\N	\N	\N	0	0	\N	system:menu:remove	\N	\N	1	16
21	2022-08-31 19:33:08.487565+08	2022-08-31 19:33:08.487565+08	\N	1	0	4	\N	\N	\N	tree	部门管理	C	\N	dept	system/dept/index	0	0	\N	system:dept:list	\N	\N	1	1
22	2022-08-31 19:33:08.489791+08	2022-08-31 19:33:08.489791+08	\N	1	0	1	\N	\N	\N	#	部门查询	F	\N	\N	\N	0	0	\N	system:dept:query	\N	\N	1	21
23	2022-08-31 19:33:08.492013+08	2022-08-31 19:33:08.492013+08	\N	1	0	2	\N	\N	\N	#	部门新增	F	\N	\N	\N	0	0	\N	system:dept:add	\N	\N	1	21
24	2022-08-31 19:33:08.494255+08	2022-08-31 19:33:08.494255+08	\N	1	0	3	\N	\N	\N	#	部门编辑	F	\N	\N	\N	0	0	\N	system:dept:edit	\N	\N	1	21
25	2022-08-31 19:33:08.496486+08	2022-08-31 19:33:08.496486+08	\N	1	0	4	\N	\N	\N	#	部门删除	F	\N	\N	\N	0	0	\N	system:dept:remove	\N	\N	1	21
26	2022-08-31 19:33:08.49848+08	2022-08-31 19:33:08.49848+08	\N	1	0	5	\N	\N	\N	post	岗位管理	C	\N	post	system/post/index	0	0	\N	system:post:list	\N	\N	1	1
27	2022-08-31 19:33:08.501506+08	2022-08-31 19:33:08.501506+08	\N	1	0	1	\N	\N	\N	#	岗位查询	F	\N	\N	\N	0	0	\N	system:post:query	\N	\N	1	26
28	2022-08-31 19:33:08.503359+08	2022-08-31 19:33:08.503359+08	\N	1	0	2	\N	\N	\N	#	岗位新增	F	\N	\N	\N	0	0	\N	system:post:add	\N	\N	1	26
29	2022-08-31 19:33:08.505613+08	2022-08-31 19:33:08.505613+08	\N	1	0	3	\N	\N	\N	#	岗位编辑	F	\N	\N	\N	0	0	\N	system:post:edit	\N	\N	1	26
30	2022-08-31 19:33:08.507859+08	2022-08-31 19:33:08.507859+08	\N	1	0	4	\N	\N	\N	#	岗位删除	F	\N	\N	\N	0	0	\N	system:post:remove	\N	\N	1	26
31	2022-08-31 19:33:08.510127+08	2022-08-31 19:33:08.510127+08	\N	1	0	5	\N	\N	\N	#	岗位导出	F	\N	\N	\N	0	0	\N	system:post:export	\N	\N	1	26
32	2022-08-31 19:33:08.51237+08	2022-08-31 19:33:08.51237+08	\N	1	0	6	\N	\N	\N	dict	字典管理	C	\N	dict	system/dict/index	0	0	\N	system:dict:list	\N	\N	1	1
33	2022-08-31 19:33:08.5144+08	2022-08-31 19:33:08.5144+08	\N	1	0	1	\N	\N	\N	#	字典查询	F	\N	\N	\N	0	0	\N	system:dict:query	\N	\N	1	32
34	2022-08-31 19:33:08.516901+08	2022-08-31 19:33:08.516901+08	\N	1	0	2	\N	\N	\N	#	字典新增	F	\N	\N	\N	0	0	\N	system:dict:add	\N	\N	1	32
35	2022-08-31 19:33:08.519208+08	2022-08-31 19:33:08.519208+08	\N	1	0	3	\N	\N	\N	#	字典编辑	F	\N	\N	\N	0	0	\N	system:dict:edit	\N	\N	1	32
36	2022-08-31 19:33:08.521439+08	2022-08-31 19:33:08.521439+08	\N	1	0	4	\N	\N	\N	#	字典删除	F	\N	\N	\N	0	0	\N	system:dict:remove	\N	\N	1	32
37	2022-08-31 19:33:08.523696+08	2022-08-31 19:33:08.523696+08	\N	1	0	5	\N	\N	\N	#	字典导出	F	\N	\N	\N	0	0	\N	system:dict:export	\N	\N	1	32
38	2022-08-31 19:33:08.525939+08	2022-08-31 19:33:08.525939+08	\N	1	0	7	\N	\N	\N	edit	配置管理	C	\N	config	system/config/index	0	0	\N	system:config:list	\N	\N	1	1
39	2022-08-31 19:33:08.528189+08	2022-08-31 19:33:08.528189+08	\N	1	0	1	\N	\N	\N	#	配置查询	F	\N	\N	\N	0	0	\N	system:config:query	\N	\N	1	38
40	2022-08-31 19:33:08.530187+08	2022-08-31 19:33:08.530187+08	\N	1	0	2	\N	\N	\N	#	配置新增	F	\N	\N	\N	0	0	\N	system:config:add	\N	\N	1	38
41	2022-08-31 19:33:08.533209+08	2022-08-31 19:33:08.533209+08	\N	1	0	3	\N	\N	\N	#	配置编辑	F	\N	\N	\N	0	0	\N	system:config:edit	\N	\N	1	38
42	2022-08-31 19:33:08.535115+08	2022-08-31 19:33:08.535115+08	\N	1	0	4	\N	\N	\N	#	配置删除	F	\N	\N	\N	0	0	\N	system:config:remove	\N	\N	1	38
43	2022-08-31 19:33:08.537357+08	2022-08-31 19:33:08.537357+08	\N	1	0	5	\N	\N	\N	#	配置导出	F	\N	\N	\N	0	0	\N	system:config:export	\N	\N	1	38
44	2022-08-31 19:33:08.539618+08	2022-08-31 19:33:08.539618+08	\N	1	0	8	\N	\N	\N	message	通知公告	C	\N	notice	system/notice/index	0	0	\N	system:notice:list	\N	\N	1	1
45	2022-08-31 19:33:08.541873+08	2022-08-31 19:33:08.541873+08	\N	1	0	1	\N	\N	\N	#	公告查询	F	\N	\N	\N	0	0	\N	system:notice:query	\N	\N	1	44
46	2022-08-31 19:33:08.544096+08	2022-08-31 19:33:08.544096+08	\N	1	0	2	\N	\N	\N	#	公告新增	F	\N	\N	\N	0	0	\N	system:notice:add	\N	\N	1	44
47	2022-08-31 19:33:08.546109+08	2022-08-31 19:33:08.546109+08	\N	1	0	3	\N	\N	\N	#	公告编辑	F	\N	\N	\N	0	0	\N	system:notice:edit	\N	\N	1	44
48	2022-08-31 19:33:08.548613+08	2022-08-31 19:33:08.548613+08	\N	1	0	4	\N	\N	\N	#	公告删除	F	\N	\N	\N	0	0	\N	system:notice:remove	\N	\N	1	44
50	2022-08-31 19:33:08.553128+08	2022-08-31 19:33:08.553128+08	\N	1	0	1	\N	\N	\N	form	操作日志	C	\N	operlog	system/operlog/index	0	0	\N	system:operlog:list	\N	\N	1	49
51	2022-08-31 19:33:08.55512+08	2022-08-31 19:33:08.55512+08	\N	1	0	2	\N	\N	\N	form	登录日志	C	\N	loginlog	system/loginlog/index	0	0	\N	system:loginlog:list	\N	\N	1	49
59	2022-09-03 16:21:37.835907+08	2022-09-03 16:21:37.835907+08	1	1	0	7	\N	\N	\N	textarea	缺陷管理	C	1	bug	ptms/bug/index	0	0	\N	ptms:bug:list	\N	\N	1	52
61	2022-09-03 16:28:18.397713+08	2022-09-06 17:10:29.673813+08	1	1	0	4	\N	\N	\N	dashboard	场景管理	C	1	scene	ptms/scene/index	0	0	\N	ptms:scene:list	\N	\N	1	52
63	2022-09-05 08:32:41.088244+08	2022-09-06 17:11:05.701005+08	1	1	0	7	\N	\N	\N	log	日志管理	C	1	log	ptms/log/index	0	0	\N	ptms:log:list	\N	\N	1	52
49	2022-08-31 19:33:08.550874+08	2022-08-31 19:33:08.550874+08	\N	1	0	9	\N	\N	\N	log	日志管理	M	\N	log	ParentView	0	0	\N	\N	t		1	1
64	2022-09-05 08:44:33.250583+08	2022-09-06 17:09:21.255362+08	1	1	0	2	\N	\N	\N	guide	计划管理	C	1	plan	ptms/plan/index	0	0	\N	ptms:plan:list	\N	\N	1	52
58	2022-09-03 16:19:10.145517+08	2022-09-06 17:10:04.970478+08	1	1	0	3	\N	\N	\N	international	设备管理	C	1	device	ptms/device/index	0	0	\N	ptms:device:list	\N	\N	1	52
60	2022-09-03 16:24:14.842216+08	2022-09-06 17:10:36.615901+08	1	1	0	5	\N	\N	\N	color	用例管理	C	1	testcase	ptms/testcase/index	0	0	\N	ptms:testcase:index	\N	\N	1	52
62	2022-09-05 08:31:38.615591+08	2022-09-06 17:11:00.566603+08	1	1	0	6	\N	\N	\N	checkbox	任务管理	C	1	job	ptms/job/index	0	0	\N	ptms:job:list	\N	\N	1	52
1	2022-08-31 19:33:08.438141+08	2022-08-31 20:43:50.254729+08	\N	1	0	1	\N	\N	\N	system	系统管理	M	1	/system	Layout	0	0	\N	\N	t	noRedirect	1	\N
52	2022-08-31 20:39:12.703459+08	2022-08-31 20:44:04.443948+08	2	1	0	2	\N	\N	\N	swagger	产品测试	M	1	/ptms	Layout	0	0	\N	\N	t	noRedirect	1	\N
53	2022-08-31 20:40:24.196902+08	2022-09-01 09:17:21.297238+08	2	1	0	1	\N	\N	\N	redis	产品管理	C	1	product	ptms/product/index	0	0	\N	ptms:product:list	\N	\N	2	52
\.


--
-- Data for Name: api_system_notice; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_notice (id, "create_time", "update_time", modifier, dept_belong_id, status, sort, "searchValue", params, remark, title, type, content, creator_id) FROM stdin;
\.


--
-- Data for Name: api_system_operlog; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_operlog (id, "create_time", "update_time", modifier, dept_belong_id, status, sort, "searchValue", params, remark, modular, path, body, method, msg, ip, browser, code, os, result, creator_id) FROM stdin;
1	2022-08-31 19:35:57.93218+08	2022-08-31 19:35:57.93218+08	\N	\N	0	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	\N
2	2022-08-31 20:28:37.769695+08	2022-08-31 20:28:38.444277+08	\N	1	0	1	\N	\N	\N		/system/login	{'username': 'admin', 'password': '***********', 'captcha': 'dixw', 'id': 3}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	2
3	2022-08-31 20:36:11.405007+08	2022-08-31 20:36:11.529675+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品管理', 'icon': 'shopping', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'product'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(1)" 已经存在\\n'}	2
4	2022-08-31 20:36:19.977271+08	2022-08-31 20:36:20.022493+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品管理', 'icon': 'shopping', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'product'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(2)" 已经存在\\n'}	2
5	2022-08-31 20:37:58.711048+08	2022-08-31 20:37:58.751939+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(3)" 已经存在\\n'}	2
65	2022-09-01 10:10:40.551424+08	2022-09-01 10:10:40.608272+08	\N	1	0	1	\N	\N	\N	产品对象信息表	/ptms/product/1/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
6	2022-08-31 20:38:00.105953+08	2022-08-31 20:38:00.148728+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(4)" 已经存在\\n'}	2
7	2022-08-31 20:38:05.667094+08	2022-08-31 20:38:05.712943+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(5)" 已经存在\\n'}	2
8	2022-08-31 20:38:07.750376+08	2022-08-31 20:38:07.794269+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(6)" 已经存在\\n'}	2
9	2022-08-31 20:38:08.849302+08	2022-08-31 20:38:08.899166+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(7)" 已经存在\\n'}	2
10	2022-08-31 20:38:10.042875+08	2022-08-31 20:38:10.089749+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(8)" 已经存在\\n'}	2
11	2022-08-31 20:38:11.792503+08	2022-08-31 20:38:11.837382+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(9)" 已经存在\\n'}	2
12	2022-08-31 20:38:13.775024+08	2022-08-31 20:38:13.818849+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(10)" 已经存在\\n'}	2
13	2022-08-31 20:38:15.358367+08	2022-08-31 20:38:15.420522+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(11)" 已经存在\\n'}	2
14	2022-08-31 20:38:16.5664+08	2022-08-31 20:38:16.615901+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(12)" 已经存在\\n'}	2
15	2022-08-31 20:38:18.251029+08	2022-08-31 20:38:18.301892+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(13)" 已经存在\\n'}	2
16	2022-08-31 20:38:19.915181+08	2022-08-31 20:38:19.962057+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(14)" 已经存在\\n'}	2
17	2022-08-31 20:38:20.94845+08	2022-08-31 20:38:20.990821+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(15)" 已经存在\\n'}	2
18	2022-08-31 20:38:22.335162+08	2022-08-31 20:38:22.380119+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(16)" 已经存在\\n'}	2
19	2022-08-31 20:38:23.624993+08	2022-08-31 20:38:23.667769+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(17)" 已经存在\\n'}	2
60	2022-08-31 20:48:14.054304+08	2022-08-31 20:48:14.710271+08	\N	1	0	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'zdyg', 'id': 5}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
20	2022-08-31 20:38:24.934954+08	2022-08-31 20:38:24.982764+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(18)" 已经存在\\n'}	2
21	2022-08-31 20:38:25.951901+08	2022-08-31 20:38:25.994785+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(19)" 已经存在\\n'}	2
22	2022-08-31 20:38:27.629629+08	2022-08-31 20:38:27.672705+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(20)" 已经存在\\n'}	2
23	2022-08-31 20:38:29.10872+08	2022-08-31 20:38:29.15449+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(21)" 已经存在\\n'}	2
24	2022-08-31 20:38:30.168231+08	2022-08-31 20:38:30.223086+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(22)" 已经存在\\n'}	2
25	2022-08-31 20:38:31.352201+08	2022-08-31 20:38:31.400028+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(23)" 已经存在\\n'}	2
26	2022-08-31 20:38:32.756104+08	2022-08-31 20:38:32.802025+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(24)" 已经存在\\n'}	2
27	2022-08-31 20:38:34.000602+08	2022-08-31 20:38:34.053459+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(25)" 已经存在\\n'}	2
28	2022-08-31 20:38:35.277904+08	2022-08-31 20:38:35.329764+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(26)" 已经存在\\n'}	2
29	2022-08-31 20:38:36.411079+08	2022-08-31 20:38:36.459947+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(27)" 已经存在\\n'}	2
30	2022-08-31 20:38:37.444415+08	2022-08-31 20:38:37.498262+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(28)" 已经存在\\n'}	2
31	2022-08-31 20:38:39.289799+08	2022-08-31 20:38:39.346648+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(29)" 已经存在\\n'}	2
32	2022-08-31 20:38:40.422721+08	2022-08-31 20:38:40.564343+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(30)" 已经存在\\n'}	2
33	2022-08-31 20:38:41.566231+08	2022-08-31 20:38:41.61011+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(31)" 已经存在\\n'}	2
34	2022-08-31 20:38:42.989166+08	2022-08-31 20:38:43.045981+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(32)" 已经存在\\n'}	2
35	2022-08-31 20:38:45.98781+08	2022-08-31 20:38:46.041664+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(33)" 已经存在\\n'}	2
36	2022-08-31 20:38:47.795326+08	2022-08-31 20:38:47.837225+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(34)" 已经存在\\n'}	2
61	2022-09-01 09:15:25.155226+08	2022-09-01 09:15:25.155226+08	\N	\N	0	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	\N
37	2022-08-31 20:38:49.519476+08	2022-08-31 20:38:49.563063+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(35)" 已经存在\\n'}	2
38	2022-08-31 20:38:51.476527+08	2022-08-31 20:38:51.524397+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(36)" 已经存在\\n'}	2
39	2022-08-31 20:38:53.393041+08	2022-08-31 20:38:53.437819+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(37)" 已经存在\\n'}	2
40	2022-08-31 20:38:55.22598+08	2022-08-31 20:38:55.272163+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(38)" 已经存在\\n'}	2
41	2022-08-31 20:38:56.313515+08	2022-08-31 20:38:56.360049+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(39)" 已经存在\\n'}	2
42	2022-08-31 20:38:57.36474+08	2022-08-31 20:38:57.413025+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(40)" 已经存在\\n'}	2
43	2022-08-31 20:38:59.408357+08	2022-08-31 20:38:59.458223+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(41)" 已经存在\\n'}	2
44	2022-08-31 20:39:00.618181+08	2022-08-31 20:39:00.673035+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(42)" 已经存在\\n'}	2
45	2022-08-31 20:39:01.648757+08	2022-08-31 20:39:01.691957+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(43)" 已经存在\\n'}	2
46	2022-08-31 20:39:02.790225+08	2022-08-31 20:39:02.840507+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(44)" 已经存在\\n'}	2
47	2022-08-31 20:39:03.911918+08	2022-08-31 20:39:03.960107+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(45)" 已经存在\\n'}	2
48	2022-08-31 20:39:05.295083+08	2022-08-31 20:39:05.337686+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(46)" 已经存在\\n'}	2
49	2022-08-31 20:39:06.498607+08	2022-08-31 20:39:06.540422+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(47)" 已经存在\\n'}	2
50	2022-08-31 20:39:07.683346+08	2022-08-31 20:39:07.726417+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(48)" 已经存在\\n'}	2
51	2022-08-31 20:39:08.959548+08	2022-08-31 20:39:09.019389+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(49)" 已经存在\\n'}	2
52	2022-08-31 20:39:10.166324+08	2022-08-31 20:39:10.211608+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(50)" 已经存在\\n'}	2
53	2022-08-31 20:39:11.376813+08	2022-08-31 20:39:11.42318+08	\N	1	1	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(51)" 已经存在\\n'}	2
59	2022-08-31 20:44:04.411365+08	2022-08-31 20:48:05.524612+08	\N	\N	0	1	\N	\N	\N	菜单表	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	2
54	2022-08-31 20:39:12.682517+08	2022-08-31 20:39:12.715429+08	\N	1	0	1	\N	\N	\N	菜单表	/system/menu/	{'parent': None, 'name': '产品测试', 'icon': 'swagger', 'type': 'M', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'Layout', 'path': 'ptms'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
55	2022-08-31 20:40:24.168856+08	2022-08-31 20:40:24.207816+08	\N	1	0	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 52, 'name': '产品管理', 'icon': 'redis', 'type': 'C', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'path': 'product', 'component': 'ptms/product/index', 'perms': 'ptms:product:list'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	2
62	2022-09-01 09:15:31.025343+08	2022-09-01 09:15:31.765701+08	\N	1	0	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'mire', 'id': 6}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
56	2022-08-31 20:41:03.345645+08	2022-08-31 20:41:03.388628+08	\N	1	0	1	\N	\N	\N	菜单表	/system/menu/52/	{'id': 52, 'modifier_name': None, 'creator_name': '管理员', 'create_time': '2022-08-31 20:39:12', 'update_time': '2022-08-31 20:39:12', 'modifier': '2', 'dept_belong_id': '1', 'status': '0', 'sort': 2, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'swagger', 'name': '产品测试', 'type': 'M', 'link': '1', 'path': '/ptms', 'component': 'Layout', 'cache': '0', 'visible': '0', 'query': None, 'perms': None, 'nesting': None, 'redirect': None, 'creator': 2, 'parent': None}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	2
63	2022-09-01 09:17:21.266614+08	2022-09-01 09:17:21.308728+08	\N	1	0	1	\N	\N	\N	菜单表	/system/menu/53/	{'id': 53, 'modifier_name': None, 'creator_name': '管理员', 'create_time': '2022-08-31 20:40:24', 'update_time': '2022-08-31 20:40:24', 'modifier': '2', 'dept_belong_id': '1', 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'redis', 'name': '产品管理', 'type': 'C', 'link': '1', 'path': 'product', 'component': 'ptms/product/index', 'cache': '0', 'visible': '0', 'query': None, 'perms': 'ptms:product:list', 'nesting': None, 'redirect': None, 'creator': 2, 'parent': 52}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
57	2022-08-31 20:42:11.574893+08	2022-08-31 20:42:11.617769+08	\N	1	0	1	\N	\N	\N	菜单表	/system/menu/52/	{'id': 52, 'modifier_name': None, 'creator_name': '管理员', 'create_time': '2022-08-31 20:39:12', 'update_time': '2022-08-31 20:41:03', 'modifier': '2', 'dept_belong_id': '1', 'status': '0', 'sort': 2, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'swagger', 'name': '产品测试', 'type': 'M', 'link': '1', 'path': '/ptms', 'component': 'Layout', 'cache': '0', 'visible': '0', 'query': None, 'perms': None, 'nesting': None, 'redirect': None, 'creator': 2, 'parent': None}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	2
64	2022-09-01 10:09:50.662606+08	2022-09-01 10:09:50.70214+08	\N	1	0	1	\N	\N	\N	产品对象信息表	/ptms/product/	{'name': 'a', 'remark': 'a', 'number': 'a', 'desc': 'a', 'type': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
58	2022-08-31 20:43:50.222548+08	2022-08-31 20:43:50.265975+08	\N	1	0	1	\N	\N	\N	菜单表	/system/menu/1/	{'id': 1, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': '2022-08-31 19:33:08', 'update_time': '2022-08-31 19:33:08', 'modifier': None, 'dept_belong_id': '1', 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'system', 'name': '系统管理', 'type': 'M', 'link': '1', 'path': '/system', 'component': 'Layout', 'cache': '0', 'visible': '0', 'query': None, 'perms': None, 'nesting': True, 'redirect': 'noRedirect', 'creator': 1, 'parent': None}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	2
66	2022-09-01 10:15:34.694753+08	2022-09-01 10:15:34.694753+08	\N	\N	0	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	\N
67	2022-09-01 10:15:43.914753+08	2022-09-01 10:15:44.665207+08	\N	1	0	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'zldd', 'id': 8}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
68	2022-09-01 10:19:02.251568+08	2022-09-01 10:19:02.339253+08	\N	1	1	1	\N	\N	\N	字典类型表	/system/dict/type/	{'name': '产品类型', 'type': 'ptms_product_type', 'status': '0', 'remark': '产品类型'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dicttype_pkey"\\nDETAIL:  键值"(id)=(1)" 已经存在\\n'}	1
69	2022-09-01 10:19:04.48542+08	2022-09-01 10:19:04.527846+08	\N	1	1	1	\N	\N	\N	字典类型表	/system/dict/type/	{'name': '产品类型', 'type': 'ptms_product_type', 'status': '0', 'remark': '产品类型'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dicttype_pkey"\\nDETAIL:  键值"(id)=(2)" 已经存在\\n'}	1
70	2022-09-01 10:19:08.347424+08	2022-09-01 10:19:08.388203+08	\N	1	1	1	\N	\N	\N	字典类型表	/system/dict/type/	{'name': '产品类型', 'type': 'ptms_product_type', 'status': '0', 'remark': '产品类型'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dicttype_pkey"\\nDETAIL:  键值"(id)=(3)" 已经存在\\n'}	1
71	2022-09-01 10:19:11.301292+08	2022-09-01 10:19:11.342108+08	\N	1	1	1	\N	\N	\N	字典类型表	/system/dict/type/	{'name': '产品类型', 'type': 'ptms_product_type', 'status': '0', 'remark': '产品类型'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dicttype_pkey"\\nDETAIL:  键值"(id)=(4)" 已经存在\\n'}	1
72	2022-09-01 10:19:13.34072+08	2022-09-01 10:19:13.382296+08	\N	1	1	1	\N	\N	\N	字典类型表	/system/dict/type/	{'name': '产品类型', 'type': 'ptms_product_type', 'status': '0', 'remark': '产品类型'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dicttype_pkey"\\nDETAIL:  键值"(id)=(5)" 已经存在\\n'}	1
73	2022-09-01 10:19:15.019879+08	2022-09-01 10:19:15.065729+08	\N	1	1	1	\N	\N	\N	字典类型表	/system/dict/type/	{'name': '产品类型', 'type': 'ptms_product_type', 'status': '0', 'remark': '产品类型'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dicttype_pkey"\\nDETAIL:  键值"(id)=(6)" 已经存在\\n'}	1
74	2022-09-01 10:19:17.362942+08	2022-09-01 10:19:17.401681+08	\N	1	1	1	\N	\N	\N	字典类型表	/system/dict/type/	{'name': '产品类型', 'type': 'ptms_product_type', 'status': '0', 'remark': '产品类型'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dicttype_pkey"\\nDETAIL:  键值"(id)=(7)" 已经存在\\n'}	1
75	2022-09-01 10:19:18.74208+08	2022-09-01 10:19:18.781866+08	\N	1	1	1	\N	\N	\N	字典类型表	/system/dict/type/	{'name': '产品类型', 'type': 'ptms_product_type', 'status': '0', 'remark': '产品类型'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dicttype_pkey"\\nDETAIL:  键值"(id)=(8)" 已经存在\\n'}	1
216	2022-09-09 17:28:40.402487+08	2022-09-09 17:28:40.456426+08	\N	1	0	1	\N	\N	\N	测试环境信息表	/ptms/requirement/	{'name': 'a', 'type': '1', 'desc': 'a', 'remark': 'a', 'owner': 'admin', 'product': 5}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
131	2022-09-02 20:47:26.276005+08	2022-09-03 09:11:03.392716+08	\N	\N	0	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	\N
150	2022-09-05 08:31:38.590659+08	2022-09-05 08:31:38.62756+08	\N	1	0	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 52, 'name': '任务管理', 'icon': 'checkbox', 'type': 'C', 'sort': 10, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'path': 'job', 'perms': 'ptms:job:list', 'component': 'ptms/job/index'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
169	2022-09-06 13:41:09.43171+08	2022-09-06 13:41:10.152618+08	\N	1	0	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'shcn', 'id': 43}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
188	2022-09-08 18:00:00.429576+08	2022-09-08 18:00:00.491376+08	\N	1	0	1	\N	\N	\N	产品对象信息表	/ptms/product/	{'number': 'aasdf', 'name': 'a', 'type': '0', 'desc': 'a', 'remark': 'adfd'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
207	2022-09-09 16:41:03.85116+08	2022-09-09 16:41:03.877749+08	\N	1	1	1	\N	\N	\N		/ptms/module/	{'name': 'aa', 'type': '0', 'desc': 'a', 'remark': 'a', 'product': 'ws', 'users': 'admin'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': {'product': [ErrorDetail(string='类型错误。期望为主键，获得的类型为 str。', code='incorrect_type')]}}	1
76	2022-09-01 10:19:20.370791+08	2022-09-01 10:19:20.408907+08	\N	1	1	1	\N	\N	\N	字典类型表	/system/dict/type/	{'name': '产品类型', 'type': 'ptms_product_type', 'status': '0', 'remark': '产品类型'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dicttype_pkey"\\nDETAIL:  键值"(id)=(9)" 已经存在\\n'}	1
132	2022-09-03 09:33:08.015757+08	2022-09-03 09:33:08.731461+08	\N	1	0	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'zdwu', 'id': 25}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
217	2022-09-09 17:28:49.576809+08	2022-09-09 17:28:49.634653+08	\N	1	0	1	\N	\N	\N	测试环境信息表	/ptms/requirement/1/	{'id': 1, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': '2022-09-09 17:28:40', 'update_time': '2022-09-09 17:28:40', 'modifier': '1', 'dept_belong_id': '1', 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': 'a', 'name': 'a', 'desc': 'a', 'priority': '0', 'owner': 'admin', 'creator': 1, 'product': 5, 'version': None, 'parent': None, 'type': '1'}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
151	2022-09-05 08:32:41.062952+08	2022-09-05 08:32:41.09965+08	\N	1	0	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 52, 'name': '日志管理', 'icon': 'log', 'type': 'C', 'sort': 11, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'path': 'log', 'component': 'ptms/log/index', 'perms': 'ptms:log:list'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
170	2022-09-06 15:51:52.767236+08	2022-09-06 16:51:59.440969+08	\N	\N	0	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	\N
189	2022-09-08 18:00:15.658904+08	2022-09-08 18:00:15.695806+08	\N	1	0	1	\N	\N	\N	产品对象信息表	/ptms/product/	{'number': 'c', 'name': 'c', 'type': '0', 'desc': 'c', 'remark': 'c'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
208	2022-09-09 16:41:09.035085+08	2022-09-09 16:41:09.061012+08	\N	1	1	1	\N	\N	\N		/ptms/module/	{'name': 'aa', 'type': '0', 'desc': 'a', 'remark': 'a', 'product': 'ws', 'users': 'admin'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': {'product': [ErrorDetail(string='类型错误。期望为主键，获得的类型为 str。', code='incorrect_type')]}}	1
77	2022-09-01 10:19:22.3448+08	2022-09-01 10:19:22.387685+08	\N	1	1	1	\N	\N	\N	字典类型表	/system/dict/type/	{'name': '产品类型', 'type': 'ptms_product_type', 'status': '0', 'remark': '产品类型'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dicttype_pkey"\\nDETAIL:  键值"(id)=(10)" 已经存在\\n'}	1
218	2022-09-09 17:29:35.62697+08	2022-09-09 17:29:35.689176+08	\N	1	0	1	\N	\N	\N	测试环境信息表	/ptms/requirement/1/	{'id': 1, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': '2022-09-09 17:28:40', 'update_time': '2022-09-09 17:28:49', 'modifier': '1', 'dept_belong_id': '1', 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': 'a', 'name': 'a', 'desc': 'a', 'priority': '0', 'owner': 'admin', 'creator': 1, 'product': 4, 'version': None, 'parent': None, 'type': '1'}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
133	2022-09-03 10:59:44.891111+08	2022-09-03 14:03:00.856615+08	\N	\N	0	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	\N
152	2022-09-05 08:44:33.220111+08	2022-09-05 08:44:33.262552+08	\N	1	0	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 52, 'name': '计划管理', 'icon': 'guide', 'type': 'C', 'sort': 12, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'path': 'plan', 'component': 'ptms/plan/index', 'perms': 'ptms:plan:list'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
171	2022-09-06 16:54:35.639017+08	2022-09-06 16:54:36.347303+08	\N	1	0	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'phhm', 'id': 45}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
190	2022-09-08 18:10:16.309088+08	2022-09-08 18:10:16.558111+08	\N	1	1	1	\N	\N	\N	产品对象信息表	/ptms/product/9/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  字段 api_ptms_iterate.product_id 不存在\\nLINE 1: ..._ptms_iterate"."id" FROM "api_ptms_iterate" WHERE "api_ptms_...\\n                                                             ^\\n'}	1
209	2022-09-09 16:41:10.475023+08	2022-09-09 16:41:10.514209+08	\N	1	1	1	\N	\N	\N		/ptms/module/	{'name': 'aa', 'type': '0', 'desc': 'a', 'remark': 'a', 'product': 'ws', 'users': 'admin'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': {'product': [ErrorDetail(string='类型错误。期望为主键，获得的类型为 str。', code='incorrect_type')]}}	1
78	2022-09-01 10:19:23.7581+08	2022-09-01 10:19:23.800988+08	\N	1	1	1	\N	\N	\N	字典类型表	/system/dict/type/	{'name': '产品类型', 'type': 'ptms_product_type', 'status': '0', 'remark': '产品类型'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dicttype_pkey"\\nDETAIL:  键值"(id)=(11)" 已经存在\\n'}	1
134	2022-09-03 14:03:05.851391+08	2022-09-03 14:03:06.520429+08	\N	1	0	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'sxhg', 'id': 28}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
219	2022-09-09 17:29:46.712702+08	2022-09-09 17:29:46.7885+08	\N	1	0	1	\N	\N	\N	测试环境信息表	/ptms/requirement/1/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
153	2022-09-05 10:25:06.230798+08	2022-09-05 10:25:06.906696+08	\N	1	0	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'pvjb', 'id': 32}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
172	2022-09-06 17:08:50.756895+08	2022-09-06 17:08:50.816736+08	\N	1	0	1	\N	\N	\N	菜单表	/system/menu/54/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
191	2022-09-08 18:10:22.210041+08	2022-09-08 18:10:22.278857+08	\N	1	1	1	\N	\N	\N	产品对象信息表	/ptms/product/9/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  字段 api_ptms_iterate.product_id 不存在\\nLINE 1: ..._ptms_iterate"."id" FROM "api_ptms_iterate" WHERE "api_ptms_...\\n                                                             ^\\n'}	1
210	2022-09-09 16:41:36.229972+08	2022-09-09 16:41:36.422008+08	\N	1	1	1	\N	\N	\N		/ptms/module/	{'name': 'aa', 'type': '0', 'desc': 'a', 'remark': 'a', 'product': 6, 'users': 'admin'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  关系 "api_ptms_feature" 的 "product_id" 字段不存在\\nLINE 1: ...atus", "sort", "searchValue", "params", "remark", "product_i...\\n                                                             ^\\n'}	1
79	2022-09-01 10:19:26.510306+08	2022-09-01 10:19:26.539967+08	\N	1	0	1	\N	\N	\N	字典类型表	/system/dict/type/	{'name': '产品类型', 'type': 'ptms_product_type', 'status': '0', 'remark': '产品类型'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
135	2022-09-03 15:10:04.540419+08	2022-09-03 15:10:05.270869+08	\N	1	0	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'hias', 'id': 29}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
220	2022-09-09 18:03:21.507134+08	2022-09-09 18:03:21.550305+08	\N	1	0	1	\N	\N	\N	测试环境信息表	/ptms/requirement/	{'name': 'a', 'type': '0', 'desc': 'a', 'remark': 'a', 'owner': 'admin', 'product': 9}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
154	2022-09-05 13:57:30.731105+08	2022-09-05 13:57:31.432311+08	\N	1	0	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'nfea', 'id': 33}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
173	2022-09-06 17:08:54.914123+08	2022-09-06 17:08:54.951025+08	\N	1	0	1	\N	\N	\N	菜单表	/system/menu/56/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
192	2022-09-08 18:10:39.674548+08	2022-09-08 18:10:39.745357+08	\N	1	1	1	\N	\N	\N	产品对象信息表	/ptms/product/9/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  字段 api_ptms_iterate.product_id 不存在\\nLINE 1: ..._ptms_iterate"."id" FROM "api_ptms_iterate" WHERE "api_ptms_...\\n                                                             ^\\n'}	1
211	2022-09-09 16:43:17.05731+08	2022-09-09 16:43:17.121266+08	\N	1	0	1	\N	\N	\N	测试环境信息表	/ptms/module/	{'name': 'aa', 'type': '0', 'desc': 'a', 'remark': 'a', 'product': 6, 'users': 'admin'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
80	2022-09-01 10:22:21.338536+08	2022-09-01 10:22:21.380663+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '安防产品', 'value': '0', 'tagType': 'default', 'sort': 0, 'status': '0', 'type': 'ptms_product_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(1)" 已经存在\\n'}	1
136	2022-09-03 15:14:46.436896+08	2022-09-03 15:14:46.531325+08	\N	1	0	1	\N	\N	\N	产品对象信息表	/ptms/product/	{'number': 'a', 'name': 'a', 'type': '0', 'desc': 'a', 'remark': 'a'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
155	2022-09-05 13:58:01.760894+08	2022-09-05 13:58:01.806416+08	\N	1	1	1	\N	\N	\N	产品版本信息表	/ptms/version/	{'name': 'a', 'type': 'R', 'desc': 'a', 'remark': 'a'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': {'product': [ErrorDetail(string='该字段是必填项。', code='required')], 'parent': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
174	2022-09-06 17:08:58.03134+08	2022-09-06 17:08:58.076217+08	\N	1	0	1	\N	\N	\N	菜单表	/system/menu/55/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
193	2022-09-08 18:12:07.378164+08	2022-09-08 18:12:07.438005+08	\N	1	1	1	\N	\N	\N	产品对象信息表	/ptms/product/7/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  字段 api_ptms_iterate.product_id 不存在\\nLINE 1: ..._ptms_iterate"."id" FROM "api_ptms_iterate" WHERE "api_ptms_...\\n                                                             ^\\n'}	1
212	2022-09-09 16:44:16.21213+08	2022-09-09 16:44:16.262502+08	\N	1	0	1	\N	\N	\N	测试环境信息表	/ptms/module/	{'name': 'aaa', 'type': '1', 'desc': 'aa', 'remark': 'aaaaa', 'users': 'admin', 'product': 8}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
81	2022-09-01 10:22:22.484082+08	2022-09-01 10:22:22.52474+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '安防产品', 'value': '0', 'tagType': 'default', 'sort': 0, 'status': '0', 'type': 'ptms_product_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(2)" 已经存在\\n'}	1
137	2022-09-03 15:24:43.493671+08	2022-09-03 15:24:43.79574+08	\N	1	1	1	\N	\N	\N	产品对象信息表	/ptms/product/2/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  字段 api_ptms_iterate.product_id 不存在\\nLINE 1: ..._ptms_iterate"."id" FROM "api_ptms_iterate" WHERE "api_ptms_...\\n                                                             ^\\n'}	1
156	2022-09-05 14:10:31.250269+08	2022-09-05 14:10:31.290878+08	\N	1	0	1	\N	\N	\N	产品对象信息表	/ptms/product/	{'number': 'b', 'name': 'ab', 'type': '0', 'desc': 'sds', 'remark': 'sdvsf'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
175	2022-09-06 17:09:01.648346+08	2022-09-06 17:09:01.696219+08	\N	1	0	1	\N	\N	\N	菜单表	/system/menu/57/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
194	2022-09-08 18:13:09.446966+08	2022-09-08 18:13:09.511099+08	\N	1	1	1	\N	\N	\N	产品对象信息表	/ptms/product/6/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  字段 api_ptms_iterate.product_id 不存在\\nLINE 1: ..._ptms_iterate"."id" FROM "api_ptms_iterate" WHERE "api_ptms_...\\n                                                             ^\\n'}	1
213	2022-09-09 17:09:20.639183+08	2022-09-09 17:09:20.743791+08	\N	1	0	1	\N	\N	\N	测试环境信息表	/ptms/module/2/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	1
82	2022-09-01 10:22:24.105024+08	2022-09-01 10:22:24.154896+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '安防产品', 'value': '0', 'tagType': 'default', 'sort': 0, 'status': '0', 'type': 'ptms_product_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(3)" 已经存在\\n'}	1
138	2022-09-03 15:53:55.527985+08	2022-09-03 15:53:55.574651+08	\N	1	0	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 52, 'name': '模块管理', 'icon': 'documentation', 'type': 'C', 'sort': 3, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'path': 'module', 'component': 'ptms/module/index', 'perms': 'ptms:module:list'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
157	2022-09-05 15:24:26.644438+08	2022-09-05 16:31:36.752916+08	\N	\N	0	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	\N
176	2022-09-06 17:09:21.217463+08	2022-09-06 17:09:21.269326+08	\N	1	0	1	\N	\N	\N	菜单表	/system/menu/64/	{'id': 64, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': '2022-09-05 08:44:33', 'update_time': '2022-09-05 08:44:33', 'modifier': '1', 'dept_belong_id': '1', 'status': '0', 'sort': 2, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'guide', 'name': '计划管理', 'type': 'C', 'link': '1', 'path': 'plan', 'component': 'ptms/plan/index', 'cache': '0', 'visible': '0', 'query': None, 'perms': 'ptms:plan:list', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 52}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
195	2022-09-08 18:13:31.031413+08	2022-09-08 18:13:31.102223+08	\N	1	1	1	\N	\N	\N	产品对象信息表	/ptms/product/7/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  字段 api_ptms_iterate.product_id 不存在\\nLINE 1: ..._ptms_iterate"."id" FROM "api_ptms_iterate" WHERE "api_ptms_...\\n                                                             ^\\n'}	1
214	2022-09-09 17:10:58.115919+08	2022-09-09 17:10:58.165494+08	\N	1	0	1	\N	\N	\N	测试环境信息表	/ptms/module/	{'name': 'aaa', 'type': '0', 'desc': 'asa', 'remark': 'sdfsd', 'product': 6, 'users': 'admin'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
83	2022-09-01 10:22:25.221548+08	2022-09-01 10:22:25.265105+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '安防产品', 'value': '0', 'tagType': 'default', 'sort': 0, 'status': '0', 'type': 'ptms_product_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(4)" 已经存在\\n'}	1
139	2022-09-03 15:54:14.841468+08	2022-09-03 15:54:14.896297+08	\N	1	0	1	\N	\N	\N	菜单表	/system/menu/55/	{'id': 55, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': '2022-09-01 20:14:31', 'update_time': '2022-09-01 20:14:31', 'modifier': '1', 'dept_belong_id': '1', 'status': '0', 'sort': 4, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'fullscreen', 'name': '迭代管理', 'type': 'C', 'link': '1', 'path': 'iterate', 'component': 'ptms/iterate/index', 'cache': '0', 'visible': '0', 'query': None, 'perms': 'ptms:iterate:list', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 52}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
158	2022-09-05 16:31:41.14675+08	2022-09-05 17:53:19.272875+08	\N	\N	0	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	\N
177	2022-09-06 17:09:42.066882+08	2022-09-06 17:09:42.121298+08	\N	1	0	1	\N	\N	\N	菜单表	/system/menu/58/	{'id': 58, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': '2022-09-03 16:19:10', 'update_time': '2022-09-03 16:19:10', 'modifier': '1', 'dept_belong_id': '1', 'status': '0', 'sort': 2, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'international', 'name': '设备管理', 'type': 'C', 'link': '1', 'path': 'device', 'component': 'ptms/device/index', 'cache': '0', 'visible': '0', 'query': None, 'perms': 'ptms:device:list', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 52}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
196	2022-09-08 18:13:38.603313+08	2022-09-08 18:13:38.702049+08	\N	1	1	1	\N	\N	\N	产品对象信息表	/ptms/product/7/	{}	DELETE	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  字段 api_ptms_iterate.product_id 不存在\\nLINE 1: ..._ptms_iterate"."id" FROM "api_ptms_iterate" WHERE "api_ptms_...\\n                                                             ^\\n'}	1
215	2022-09-09 17:26:21.18792+08	2022-09-09 17:26:21.255313+08	\N	1	1	1	\N	\N	\N	测试环境信息表	/ptms/requirement/	{'name': 'aa', 'type': '1', 'desc': 'a', 'remark': 'aa', 'product': 5, 'users': 'admin'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': {'owner': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
84	2022-09-01 10:22:27.944071+08	2022-09-01 10:22:27.988162+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '安防产品', 'value': '0', 'tagType': 'default', 'sort': 0, 'status': '0', 'type': 'ptms_product_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(5)" 已经存在\\n'}	1
140	2022-09-03 16:07:41.595555+08	2022-09-03 16:07:41.639041+08	\N	1	0	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 52, 'name': '需求管理', 'icon': 'cascader', 'type': 'C', 'sort': 5, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'path': 'requirement', 'component': 'ptms/requirement/index', 'perms': 'ptms:requirement:list'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
159	2022-09-05 18:07:08.552238+08	2022-09-05 18:07:08.577141+08	\N	\N	1	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'stnq', 'id': 37}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '验证码过期'}	\N
178	2022-09-06 17:10:04.935612+08	2022-09-06 17:10:04.982447+08	\N	1	0	1	\N	\N	\N	菜单表	/system/menu/58/	{'id': 58, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': '2022-09-03 16:19:10', 'update_time': '2022-09-06 17:09:42', 'modifier': '1', 'dept_belong_id': '1', 'status': '0', 'sort': 3, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'international', 'name': '设备管理', 'type': 'C', 'link': '1', 'path': 'device', 'component': 'ptms/device/index', 'cache': '0', 'visible': '0', 'query': None, 'perms': 'ptms:device:list', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 52}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
197	2022-09-09 11:32:51.586651+08	2022-09-09 11:32:52.402155+08	\N	1	0	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'thgd', 'id': 53}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
85	2022-09-01 10:22:29.140927+08	2022-09-01 10:22:29.181061+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '安防产品', 'value': '0', 'tagType': 'default', 'sort': 0, 'status': '0', 'type': 'ptms_product_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(6)" 已经存在\\n'}	1
141	2022-09-03 16:17:59.860184+08	2022-09-03 16:17:59.860184+08	\N	\N	0	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	\N
160	2022-09-05 18:07:12.392312+08	2022-09-05 18:07:13.073412+08	\N	1	0	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ihaj', 'id': 38}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
179	2022-09-06 17:10:14.756251+08	2022-09-06 17:10:14.804233+08	\N	1	0	1	\N	\N	\N	菜单表	/system/menu/60/	{'id': 60, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': '2022-09-03 16:24:14', 'update_time': '2022-09-03 16:24:14', 'modifier': '1', 'dept_belong_id': '1', 'status': '0', 'sort': 4, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'color', 'name': '用例管理', 'type': 'C', 'link': '1', 'path': 'testcase', 'component': 'ptms/testcase/index', 'cache': '0', 'visible': '0', 'query': None, 'perms': 'ptms:testcase:index', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 52}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
198	2022-09-09 16:26:16.259993+08	2022-09-09 16:26:16.302264+08	\N	1	0	1	\N	\N	\N	字典类型表	/system/dict/type/	{'name': '系统优先级', 'type': 'sys_priority', 'status': '0', 'remark': '系统优先级'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
86	2022-09-01 10:22:30.326577+08	2022-09-01 10:22:30.368028+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '安防产品', 'value': '0', 'tagType': 'default', 'sort': 0, 'status': '0', 'type': 'ptms_product_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(7)" 已经存在\\n'}	1
142	2022-09-03 16:18:04.138875+08	2022-09-03 16:18:04.859824+08	\N	1	0	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'kvjq', 'id': 30}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
161	2022-09-05 19:51:54.560844+08	2022-09-05 19:51:55.299739+08	\N	1	0	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ivlb', 'id': 39}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
180	2022-09-06 17:10:29.63948+08	2022-09-06 17:10:29.686779+08	\N	1	0	1	\N	\N	\N	菜单表	/system/menu/61/	{'id': 61, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': '2022-09-03 16:28:18', 'update_time': '2022-09-03 16:28:18', 'modifier': '1', 'dept_belong_id': '1', 'status': '0', 'sort': 4, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'dashboard', 'name': '场景管理', 'type': 'C', 'link': '1', 'path': 'scene', 'component': 'ptms/scene/index', 'cache': '0', 'visible': '0', 'query': None, 'perms': 'ptms:scene:list', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 52}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
199	2022-09-09 16:27:26.91287+08	2022-09-09 16:27:26.95781+08	\N	1	0	1	\N	\N	\N	字典类型表	/system/dict/type/14/	{'id': 14, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': '2022-09-09 16:26:16', 'update_time': '2022-09-09 16:26:16', 'modifier': '1', 'dept_belong_id': '1', 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': '系统优先级', 'name': '系统优先级', 'type': 'sys_priority_level', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
87	2022-09-01 10:22:32.138593+08	2022-09-01 10:22:32.18046+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '安防产品', 'value': '0', 'tagType': 'default', 'sort': 0, 'status': '0', 'type': 'ptms_product_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(8)" 已经存在\\n'}	1
143	2022-09-03 16:19:10.12221+08	2022-09-03 16:19:10.157203+08	\N	1	0	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 52, 'name': '设备管理', 'icon': 'international', 'type': 'C', 'sort': 6, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'path': 'device', 'component': 'ptms/device/index', 'perms': 'ptms:device:list'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
162	2022-09-05 20:52:28.111151+08	2022-09-06 09:26:06.971729+08	\N	\N	0	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	\N
181	2022-09-06 17:10:36.579965+08	2022-09-06 17:10:36.627842+08	\N	1	0	1	\N	\N	\N	菜单表	/system/menu/60/	{'id': 60, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': '2022-09-03 16:24:14', 'update_time': '2022-09-06 17:10:14', 'modifier': '1', 'dept_belong_id': '1', 'status': '0', 'sort': 5, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'color', 'name': '用例管理', 'type': 'C', 'link': '1', 'path': 'testcase', 'component': 'ptms/testcase/index', 'cache': '0', 'visible': '0', 'query': None, 'perms': 'ptms:testcase:index', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 52}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
200	2022-09-09 16:29:16.711459+08	2022-09-09 16:29:16.746992+08	\N	1	0	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '高', 'value': '0', 'tagType': 'danger', 'sort': 1, 'status': '0', 'remark': '高优先级', 'type': 'sys_priority_level'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
88	2022-09-01 10:22:33.30924+08	2022-09-01 10:22:33.350566+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '安防产品', 'value': '0', 'tagType': 'default', 'sort': 0, 'status': '0', 'type': 'ptms_product_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(9)" 已经存在\\n'}	1
144	2022-09-03 16:21:37.81297+08	2022-09-03 16:21:37.854908+08	\N	1	0	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 52, 'name': '缺陷管理', 'icon': 'textarea', 'type': 'C', 'sort': 7, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'path': 'bug', 'component': 'ptms/bug/index', 'perms': 'ptms:bug:list'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
163	2022-09-06 09:26:10.999087+08	2022-09-06 09:26:11.961203+08	\N	1	0	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ukgq', 'id': 41}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
182	2022-09-06 17:11:00.51474+08	2022-09-06 17:11:00.580566+08	\N	1	0	1	\N	\N	\N	菜单表	/system/menu/62/	{'id': 62, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': '2022-09-05 08:31:38', 'update_time': '2022-09-05 08:31:38', 'modifier': '1', 'dept_belong_id': '1', 'status': '0', 'sort': 6, 'searchValue': None, 'params': None, 'remark': None, 'icon': 'checkbox', 'name': '任务管理', 'type': 'C', 'link': '1', 'path': 'job', 'component': 'ptms/job/index', 'cache': '0', 'visible': '0', 'query': None, 'perms': 'ptms:job:list', 'nesting': None, 'redirect': None, 'creator': 1, 'parent': 52}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
201	2022-09-09 16:29:41.570985+08	2022-09-09 16:29:41.605577+08	\N	1	0	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '中', 'value': '1', 'tagType': 'warning', 'sort': 2, 'status': '0', 'remark': '中优先级', 'type': 'sys_priority_level'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
89	2022-09-01 10:22:35.116601+08	2022-09-01 10:22:35.160487+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '安防产品', 'value': '0', 'tagType': 'default', 'sort': 0, 'status': '0', 'type': 'ptms_product_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(10)" 已经存在\\n'}	1
145	2022-09-03 16:24:14.811826+08	2022-09-03 16:24:14.854019+08	\N	1	0	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 52, 'name': '用例管理', 'icon': 'color', 'type': 'C', 'sort': 8, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'path': 'testcase', 'component': 'ptms/testcase/index', 'perms': 'ptms:testcase:index'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
164	2022-09-06 09:32:58.834598+08	2022-09-06 09:32:58.901876+08	\N	1	0	1	\N	\N	\N	产品对象信息表	/ptms/product/	{'number': 'sds', 'name': 'ac', 'type': '0', 'desc': 'ac', 'remark': 'ac'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
183	2022-09-06 17:11:05.666693+08	2022-09-06 20:51:43.877743+08	\N	\N	0	1	\N	\N	\N	菜单表	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	\N
202	2022-09-09 16:30:07.129905+08	2022-09-09 16:30:07.162752+08	\N	1	0	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '低', 'value': '2', 'tagType': 'default', 'sort': 3, 'status': '0', 'remark': '低优先级', 'type': 'sys_priority_level'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
90	2022-09-01 10:22:37.359823+08	2022-09-01 10:22:37.403672+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '安防产品', 'value': '0', 'tagType': 'default', 'sort': 0, 'status': '0', 'type': 'ptms_product_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(11)" 已经存在\\n'}	1
146	2022-09-03 16:28:18.371783+08	2022-09-03 16:28:18.409648+08	\N	1	0	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 52, 'name': '场景管理', 'icon': 'dashboard', 'type': 'C', 'sort': 9, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'path': 'scene', 'component': 'ptms/scene/index', 'perms': 'ptms:scene:list'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
165	2022-09-06 09:33:05.063798+08	2022-09-06 09:33:05.09763+08	\N	1	0	1	\N	\N	\N	产品对象信息表	/ptms/product/	{'number': 'dsfsf', 'name': 'sdfs', 'type': '0', 'desc': 'sdfs', 'remark': 'sfdds'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
184	2022-09-06 20:52:12.291886+08	2022-09-07 09:06:53.687428+08	\N	\N	0	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	\N
203	2022-09-09 16:32:48.404486+08	2022-09-09 16:32:48.430229+08	\N	1	1	1	\N	\N	\N	测试环境信息表	/ptms/module/	{'name': '啊啊', 'type': '0', 'desc': 'aaaa', 'remark': '啊', 'products': 'c', 'users': 'admin'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': {'version': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
91	2022-09-01 10:22:40.292738+08	2022-09-01 10:22:40.337649+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '安防产品', 'value': '0', 'tagType': 'default', 'sort': 0, 'status': '0', 'type': 'ptms_product_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(12)" 已经存在\\n'}	1
147	2022-09-05 08:28:20.623715+08	2022-09-05 08:28:20.623715+08	\N	\N	1	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	\N
166	2022-09-06 09:33:12.600981+08	2022-09-06 09:33:12.634889+08	\N	1	0	1	\N	\N	\N	产品对象信息表	/ptms/product/	{'number': 'fsfdsfs', 'name': 'sdfs', 'type': '0', 'desc': 'sfs', 'remark': 'sfs'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
185	2022-09-07 09:26:21.596619+08	2022-09-07 09:26:22.330046+08	\N	1	0	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'cupr', 'id': 49}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
204	2022-09-09 16:35:32.087969+08	2022-09-09 16:35:32.117187+08	\N	1	1	1	\N	\N	\N	测试环境信息表	/ptms/module/	{'name': 'aaa', 'type': '0', 'desc': 'aa', 'remark': 'aa', 'products': 'ws', 'users': 'admin'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': {'version': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
92	2022-09-01 10:22:42.067583+08	2022-09-01 10:22:42.114006+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '安防产品', 'value': '0', 'tagType': 'default', 'sort': 0, 'status': '0', 'type': 'ptms_product_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(13)" 已经存在\\n'}	1
148	2022-09-05 08:28:27.865528+08	2022-09-05 08:28:27.865528+08	\N	\N	0	1	\N	\N	\N	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	\N
167	2022-09-06 09:33:20.544619+08	2022-09-06 09:33:20.579501+08	\N	1	0	1	\N	\N	\N	产品对象信息表	/ptms/product/	{'number': 'ererew', 'name': 'ws', 'type': '0', 'desc': 'sdfs', 'remark': 'ds'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
186	2022-09-07 10:51:49.728975+08	2022-09-07 10:51:50.509195+08	\N	1	0	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ktbz', 'id': 51}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
205	2022-09-09 16:38:27.62752+08	2022-09-09 16:38:27.69933+08	\N	1	1	1	\N	\N	\N		/ptms/module/	{'name': 'aaa', 'type': '0', 'desc': 'aa', 'remark': 'aa', 'products': 'ws', 'users': 'admin'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': {'product': [ErrorDetail(string='该字段是必填项。', code='required')]}}	1
93	2022-09-01 10:22:43.557958+08	2022-09-01 10:22:43.600608+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '安防产品', 'value': '0', 'tagType': 'default', 'sort': 0, 'status': '0', 'type': 'ptms_product_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(14)" 已经存在\\n'}	1
94	2022-09-01 10:22:44.592544+08	2022-09-01 10:22:44.639269+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '安防产品', 'value': '0', 'tagType': 'default', 'sort': 0, 'status': '0', 'type': 'ptms_product_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(15)" 已经存在\\n'}	1
95	2022-09-01 10:22:46.771942+08	2022-09-01 10:22:46.821809+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '安防产品', 'value': '0', 'tagType': 'default', 'sort': 0, 'status': '0', 'type': 'ptms_product_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(16)" 已经存在\\n'}	1
96	2022-09-01 10:22:47.812606+08	2022-09-01 10:22:47.854954+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '安防产品', 'value': '0', 'tagType': 'default', 'sort': 0, 'status': '0', 'type': 'ptms_product_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(17)" 已经存在\\n'}	1
97	2022-09-01 10:22:49.251007+08	2022-09-01 10:22:49.291892+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '安防产品', 'value': '0', 'tagType': 'default', 'sort': 0, 'status': '0', 'type': 'ptms_product_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(18)" 已经存在\\n'}	1
98	2022-09-01 10:22:50.258208+08	2022-09-01 10:22:50.305294+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '安防产品', 'value': '0', 'tagType': 'default', 'sort': 0, 'status': '0', 'type': 'ptms_product_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(19)" 已经存在\\n'}	1
99	2022-09-01 10:22:51.434522+08	2022-09-01 10:22:51.478692+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '安防产品', 'value': '0', 'tagType': 'default', 'sort': 0, 'status': '0', 'type': 'ptms_product_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(20)" 已经存在\\n'}	1
100	2022-09-01 10:22:52.835091+08	2022-09-01 10:22:52.879621+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '安防产品', 'value': '0', 'tagType': 'default', 'sort': 0, 'status': '0', 'type': 'ptms_product_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(21)" 已经存在\\n'}	1
101	2022-09-01 10:22:53.843755+08	2022-09-01 10:22:53.885577+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '安防产品', 'value': '0', 'tagType': 'default', 'sort': 0, 'status': '0', 'type': 'ptms_product_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(22)" 已经存在\\n'}	1
102	2022-09-01 10:22:56.268238+08	2022-09-01 10:22:56.31262+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '安防产品', 'value': '0', 'tagType': 'default', 'sort': 0, 'status': '0', 'type': 'ptms_product_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(23)" 已经存在\\n'}	1
103	2022-09-01 10:22:57.538462+08	2022-09-01 10:22:57.583469+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '安防产品', 'value': '0', 'tagType': 'default', 'sort': 0, 'status': '0', 'type': 'ptms_product_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(24)" 已经存在\\n'}	1
104	2022-09-01 10:22:58.783439+08	2022-09-01 10:22:58.814357+08	\N	1	0	1	\N	\N	\N	字典表	/system/dict/data/	{'label': '安防产品', 'value': '0', 'tagType': 'default', 'sort': 0, 'status': '0', 'type': 'ptms_product_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
105	2022-09-01 15:56:34.431311+08	2022-09-01 15:56:35.128606+08	\N	1	0	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'uztx', 'id': 9}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
106	2022-09-01 15:57:48.503407+08	2022-09-01 15:57:48.539523+08	\N	1	0	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 52, 'name': '版本管理', 'icon': 'example', 'type': 'C', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'path': 'version', 'component': 'ptms/version/index', 'perms': 'ptms:version:list'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
107	2022-09-01 17:18:38.162488+08	2022-09-01 17:18:39.058234+08	\N	1	0	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'uteo', 'id': 10}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
108	2022-09-01 18:19:51.753094+08	2022-09-01 19:34:23.541443+08	\N	\N	0	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	\N
109	2022-09-01 19:34:28.677037+08	2022-09-01 19:34:29.378887+08	\N	1	0	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'htig', 'id': 12}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
110	2022-09-01 20:06:10.044101+08	2022-09-01 20:06:10.088017+08	\N	1	0	1	\N	\N	\N	字典类型表	/system/dict/type/	{'name': '版本类型', 'type': 'ptms_version_type', 'status': '0'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
111	2022-09-01 20:07:01.763335+08	2022-09-01 20:07:01.806221+08	\N	1	0	1	\N	\N	\N	字典类型表	/system/dict/type/13/	{'id': 13, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': '2022-09-01 20:06:10', 'update_time': '2022-09-01 20:06:10', 'modifier': '1', 'dept_belong_id': '1', 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': '版本类型信息', 'name': '版本类型', 'type': 'ptms_version_type', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
112	2022-09-01 20:07:09.994629+08	2022-09-01 20:07:10.037513+08	\N	1	0	1	\N	\N	\N	字典类型表	/system/dict/type/13/	{'id': 13, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': '2022-09-01 20:06:10', 'update_time': '2022-09-01 20:07:01', 'modifier': '1', 'dept_belong_id': '1', 'status': '0', 'sort': 1, 'searchValue': None, 'params': None, 'remark': '版本类型列表', 'name': '版本类型', 'type': 'ptms_version_type', 'creator': 1}	PUT	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	1
113	2022-09-01 20:08:08.848818+08	2022-09-01 20:08:08.943875+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': 'V版本', 'value': 'V', 'tagType': 'default', 'sort': 1, 'status': '0', 'remark': 'V版本', 'type': 'ptms_version_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(26)" 已经存在\\n'}	1
114	2022-09-01 20:08:10.51158+08	2022-09-01 20:08:10.555459+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': 'V版本', 'value': 'V', 'tagType': 'default', 'sort': 1, 'status': '0', 'remark': 'V版本', 'type': 'ptms_version_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(27)" 已经存在\\n'}	1
149	2022-09-05 08:28:34.646972+08	2022-09-05 08:28:35.336953+08	\N	1	0	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'osmi', 'id': 31}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
115	2022-09-01 20:08:12.316099+08	2022-09-01 20:08:12.362556+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': 'V版本', 'value': 'V', 'tagType': 'default', 'sort': 1, 'status': '0', 'remark': 'V版本', 'type': 'ptms_version_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(28)" 已经存在\\n'}	1
168	2022-09-06 11:19:20.405945+08	2022-09-06 11:19:21.251024+08	\N	1	0	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'qtxc', 'id': 42}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
116	2022-09-01 20:08:13.579693+08	2022-09-01 20:08:13.623074+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': 'V版本', 'value': 'V', 'tagType': 'default', 'sort': 1, 'status': '0', 'remark': 'V版本', 'type': 'ptms_version_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(29)" 已经存在\\n'}	1
187	2022-09-08 11:22:48.899088+08	2022-09-08 11:22:49.736834+08	\N	1	0	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'vsmy', 'id': 52}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
117	2022-09-01 20:08:14.624827+08	2022-09-01 20:08:14.669439+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': 'V版本', 'value': 'V', 'tagType': 'default', 'sort': 1, 'status': '0', 'remark': 'V版本', 'type': 'ptms_version_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(30)" 已经存在\\n'}	1
206	2022-09-09 16:40:42.918977+08	2022-09-09 16:40:42.946411+08	\N	1	1	1	\N	\N	\N		/ptms/module/	{'name': 'aa', 'type': '0', 'desc': 'a', 'remark': 'a', 'product': 'ws', 'users': 'admin'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': {'product': [ErrorDetail(string='类型错误。期望为主键，获得的类型为 str。', code='incorrect_type')]}}	1
118	2022-09-01 20:08:17.026471+08	2022-09-01 20:08:17.070354+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': 'V版本', 'value': 'V', 'tagType': 'default', 'sort': 1, 'status': '0', 'remark': 'V版本', 'type': 'ptms_version_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(31)" 已经存在\\n'}	1
119	2022-09-01 20:08:18.308801+08	2022-09-01 20:08:18.353683+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': 'V版本', 'value': 'V', 'tagType': 'default', 'sort': 1, 'status': '0', 'remark': 'V版本', 'type': 'ptms_version_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(32)" 已经存在\\n'}	1
120	2022-09-01 20:08:20.267618+08	2022-09-01 20:08:20.313507+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': 'V版本', 'value': 'V', 'tagType': 'default', 'sort': 1, 'status': '0', 'remark': 'V版本', 'type': 'ptms_version_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(33)" 已经存在\\n'}	1
121	2022-09-01 20:08:21.411417+08	2022-09-01 20:08:21.458537+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': 'V版本', 'value': 'V', 'tagType': 'default', 'sort': 1, 'status': '0', 'remark': 'V版本', 'type': 'ptms_version_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(34)" 已经存在\\n'}	1
122	2022-09-01 20:08:23.968191+08	2022-09-01 20:08:24.015553+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': 'V版本', 'value': 'V', 'tagType': 'default', 'sort': 1, 'status': '0', 'remark': 'V版本', 'type': 'ptms_version_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(35)" 已经存在\\n'}	1
123	2022-09-01 20:08:25.299853+08	2022-09-01 20:08:25.343629+08	\N	1	1	1	\N	\N	\N	字典表	/system/dict/data/	{'label': 'V版本', 'value': 'V', 'tagType': 'default', 'sort': 1, 'status': '0', 'remark': 'V版本', 'type': 'ptms_version_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dictdata_pkey"\\nDETAIL:  键值"(id)=(36)" 已经存在\\n'}	1
124	2022-09-01 20:08:26.851859+08	2022-09-01 20:08:26.881805+08	\N	1	0	1	\N	\N	\N	字典表	/system/dict/data/	{'label': 'V版本', 'value': 'V', 'tagType': 'default', 'sort': 1, 'status': '0', 'remark': 'V版本', 'type': 'ptms_version_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
125	2022-09-01 20:08:51.817182+08	2022-09-01 20:08:51.850095+08	\N	1	0	1	\N	\N	\N	字典表	/system/dict/data/	{'label': 'R版本', 'value': 'R', 'tagType': 'default', 'sort': 2, 'status': '0', 'remark': 'R版本', 'type': 'ptms_version_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
126	2022-09-01 20:09:08.75523+08	2022-09-01 20:09:08.800112+08	\N	1	0	1	\N	\N	\N	字典表	/system/dict/data/	{'label': 'C版本', 'value': 'C', 'tagType': 'default', 'sort': 3, 'status': '0', 'remark': 'C版本', 'type': 'ptms_version_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
127	2022-09-01 20:09:32.069632+08	2022-09-01 20:09:32.099484+08	\N	1	0	1	\N	\N	\N	字典表	/system/dict/data/	{'label': 'B版本', 'value': 'B', 'tagType': 'default', 'sort': 4, 'status': '0', 'remark': 'B版本', 'type': 'ptms_version_type'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
128	2022-09-01 20:14:31.848643+08	2022-09-01 20:14:31.884582+08	\N	1	0	1	\N	\N	\N	菜单表	/system/menu/	{'parent': 52, 'name': '迭代管理', 'icon': 'fullscreen', 'type': 'C', 'sort': 3, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'path': 'iterate', 'component': 'ptms/iterate/index', 'perms': 'ptms:iterate:list'}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	1
129	2022-09-01 20:53:29.970865+08	2022-09-01 20:53:30.70819+08	\N	1	0	1	\N	\N	\N		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'sjxp', 'id': 13}	POST	\N	127.0.0.1	Chrome 104.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	1
130	2022-09-01 21:04:24.902132+08	2022-09-02 09:05:29.311505+08	\N	\N	0	1	\N	\N	\N		/system/logout	{}	POST	\N	127.0.0.1	Edge 104.0.1293	200	Windows 10	{'code': 200, 'msg': '注销成功'}	\N
\.


--
-- Data for Name: api_system_post; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_post (id, "create_time", "update_time", modifier, dept_belong_id, status, sort, "searchValue", params, remark, name, code, creator_id) FROM stdin;
1	2022-08-31 19:33:08.413872+08	2022-08-31 19:33:08.413872+08	\N	1	0	1	\N	\N	\N	测试工程师	tester	1
\.


--
-- Data for Name: api_system_role; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_role (id, "create_time", "update_time", modifier, dept_belong_id, status, sort, "searchValue", params, remark, name, key, admin, data_scope, dept_check_strictly, menu_check_strictly, del_flag, creator_id) FROM stdin;
1	2022-08-31 19:33:08.560611+08	2022-08-31 19:33:08.560611+08	\N	1	0	1	\N	\N	超级管理员	超级管理员	superadmin	t	0	t	t	\N	1
\.


--
-- Data for Name: api_system_role_dept; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_role_dept (id, role_id, dept_id) FROM stdin;
\.


--
-- Data for Name: api_system_role_menu; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_role_menu (id, role_id, menu_id) FROM stdin;
1	1	1
2	1	2
3	1	3
4	1	4
5	1	5
6	1	6
7	1	7
8	1	8
9	1	9
10	1	10
11	1	11
12	1	12
13	1	13
14	1	14
15	1	15
16	1	16
17	1	17
18	1	18
19	1	19
20	1	20
21	1	21
22	1	22
23	1	23
24	1	24
25	1	25
26	1	26
27	1	27
28	1	28
29	1	29
30	1	30
31	1	31
32	1	32
33	1	33
34	1	34
35	1	35
36	1	36
37	1	37
38	1	38
39	1	39
40	1	40
41	1	41
42	1	42
43	1	43
44	1	44
45	1	45
46	1	46
47	1	47
48	1	48
49	1	49
50	1	50
51	1	51
\.


--
-- Data for Name: api_system_users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_users (password, last_login, is_superuser, first_name, last_name, is_staff, is_active, date_joined, id, "create_time", "update_time", modifier, dept_belong_id, status, sort, "searchValue", params, remark, username, email, mobile, avatar, name, gender, creator_id, dept_id) FROM stdin;
pbkdf2_sha256$390000$RFCn5C2xX2oneRbQbT7VhL$LI74cMRe25REcGfmx2g7/IzO9rn8n4oGrhEgnzDTm6I=	2022-08-31 20:28:38.42553+08	f			t	t	2022-08-31 19:33:08.593466+08	2	2022-08-31 19:33:08.593466+08	2022-08-31 20:28:38.426531+08	\N	1	0	1	\N	\N	\N	admin	superadmin@yuantest.com	13333333333	\N	管理员	1	1	1
pbkdf2_sha256$390000$RFCn5C2xX2oneRbQbT7VhL$LI74cMRe25REcGfmx2g7/IzO9rn8n4oGrhEgnzDTm6I=	2022-09-09 11:32:52.370709+08	t			t	t	2022-08-31 19:33:08.587256+08	1	2022-08-31 19:33:08.588254+08	2022-09-09 11:32:52.371707+08	\N	1	0	1	\N	\N	\N	superadmin	superadmin@yuantest.com	13333333333	\N	超级管理员	1	\N	1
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
\.


--
-- Data for Name: api_system_users_role; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_users_role (id, users_id, role_id) FROM stdin;
1	2	1
\.


--
-- Data for Name: api_system_users_user_permissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_users_user_permissions (id, users_id, permission_id) FROM stdin;
\.


--
-- Data for Name: api_system_whitelist; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_whitelist (id, "create_time", "update_time", modifier, dept_belong_id, status, sort, "searchValue", params, remark, url, method, enable_datasource, creator_id) FROM stdin;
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
45	Can add 操作日志	12	add_operlog
46	Can change 操作日志	12	change_operlog
47	Can delete 操作日志	12	delete_operlog
48	Can view 操作日志	12	view_operlog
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
73	Can add 产品缺陷信息表	19	add_bug
74	Can change 产品缺陷信息表	19	change_bug
75	Can delete 产品缺陷信息表	19	delete_bug
76	Can view 产品缺陷信息表	19	view_bug
77	Can add 测试环境信息表	20	add_feature
78	Can change 测试环境信息表	20	change_feature
79	Can delete 测试环境信息表	20	delete_feature
80	Can view 测试环境信息表	20	view_feature
81	Can add 产品迭代信息表	21	add_iterate
82	Can change 产品迭代信息表	21	change_iterate
83	Can delete 产品迭代信息表	21	delete_iterate
84	Can view 产品迭代信息表	21	view_iterate
85	Can add 任务管理表	22	add_job
86	Can change 任务管理表	22	change_job
87	Can delete 任务管理表	22	delete_job
88	Can view 任务管理表	22	view_job
89	Can add 执行日志表	23	add_joblog
90	Can change 执行日志表	23	change_joblog
91	Can delete 执行日志表	23	delete_joblog
92	Can view 执行日志表	23	view_joblog
93	Can add 产品对象信息表	24	add_product
94	Can change 产品对象信息表	24	change_product
95	Can delete 产品对象信息表	24	delete_product
96	Can view 产品对象信息表	24	view_product
97	Can add 测试环境信息表	25	add_requirement
98	Can change 测试环境信息表	25	change_requirement
99	Can delete 测试环境信息表	25	delete_requirement
100	Can view 测试环境信息表	25	view_requirement
101	Can add 测试用例信息表	26	add_scene
102	Can change 测试用例信息表	26	change_scene
103	Can delete 测试用例信息表	26	delete_scene
104	Can view 测试用例信息表	26	view_scene
105	Can add 测试用例信息表	27	add_testcase
106	Can change 测试用例信息表	27	change_testcase
107	Can delete 测试用例信息表	27	delete_testcase
108	Can view 测试用例信息表	27	view_testcase
109	Can add 测试环境信息表	28	add_testenv
110	Can change 测试环境信息表	28	change_testenv
111	Can delete 测试环境信息表	28	delete_testenv
112	Can view 测试环境信息表	28	view_testenv
113	Can add 用例执行结果表	29	add_testlog
114	Can change 用例执行结果表	29	change_testlog
115	Can delete 用例执行结果表	29	delete_testlog
116	Can view 用例执行结果表	29	view_testlog
117	Can add 产品版本信息表	30	add_version
118	Can change 产品版本信息表	30	change_version
119	Can delete 产品版本信息表	30	delete_version
120	Can view 产品版本信息表	30	view_version
121	Can add 任务管理表	31	add_pfjob
122	Can change 任务管理表	31	change_pfjob
123	Can delete 任务管理表	31	delete_pfjob
124	Can view 任务管理表	31	view_pfjob
125	Can add 执行日志表	32	add_pfjoblog
126	Can change 执行日志表	32	change_pfjoblog
127	Can delete 执行日志表	32	delete_pfjoblog
128	Can view 执行日志表	32	view_pfjoblog
129	Can add 测试用例信息表	33	add_pftestcase
130	Can change 测试用例信息表	33	change_pftestcase
131	Can delete 测试用例信息表	33	delete_pftestcase
132	Can view 测试用例信息表	33	view_pftestcase
133	Can add 用例执行结果表	34	add_pftestlog
134	Can change 用例执行结果表	34	change_pftestlog
135	Can delete 用例执行结果表	34	delete_pftestlog
136	Can view 用例执行结果表	34	view_pftestlog
137	Can add 协议信息表	35	add_protocol
138	Can change 协议信息表	35	change_protocol
139	Can delete 协议信息表	35	delete_protocol
140	Can view 协议信息表	35	view_protocol
141	Can add 字段信息表	36	add_protocolfield
142	Can change 字段信息表	36	change_protocolfield
143	Can delete 字段信息表	36	delete_protocolfield
144	Can view 字段信息表	36	view_protocolfield
145	Can add 测试环境信息表	28	add_device
146	Can change 测试环境信息表	28	change_device
147	Can delete 测试环境信息表	28	delete_device
148	Can view 测试环境信息表	28	view_device
149	Can add 测试计划管理表	37	add_plan
150	Can change 测试计划管理表	37	change_plan
151	Can delete 测试计划管理表	37	delete_plan
152	Can view 测试计划管理表	37	view_plan
\.


--
-- Data for Name: captcha_captchastore; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.captcha_captchastore (id, challenge, response, hashkey, expiration) FROM stdin;
1	DUCM	ducm	ec9deaaddb142066e3e39366b03045f040bda41b	2022-08-31 19:36:56.455273+08
2	PCWR	pcwr	7d5161d1d64f83007c2f7e27f10bac5458c8e602	2022-08-31 19:36:58.362031+08
4	AGBH	agbh	a6993c8413f2e3299da5e0e5a58d7515189b00c6	2022-08-31 20:35:54.589333+08
7	LZJF	lzjf	d8fcc133cffe4298dd190418074887b15a3a8e3a	2022-09-01 10:16:34.875274+08
15	GRAL	gral	bb620c505aaaf00c06c911b8b4d092e15d777f48	2022-09-02 09:06:26.538265+08
16	TAKY	taky	004d88d0935790bdc32c1e38c5a6cb4a046ef3cb	2022-09-02 09:06:32.894969+08
17	VTPN	vtpn	09f3699b71681011e5b08fea3cd89e25bb53358a	2022-09-02 15:10:30.72973+08
18	YTRW	ytrw	77bd08edfbced4164514ed49ce5e2a2b26b7b6e0	2022-09-02 15:10:31.425868+08
19	JORY	jory	2f4cfb538a0e88c214f0ad46814600dc89add92d	2022-09-02 20:39:05.841612+08
20	OOLQ	oolq	ad37ea5c2e75ed04533a8e7566975b03a9fc8a91	2022-09-02 20:39:07.148551+08
22	FFJY	ffjy	1f5aadbd1d09fddea4466ad4d24941fd01a48558	2022-09-02 21:03:29.685076+08
23	VDIL	vdil	f3a88cd50e0a0fa2ad903a9863ace0c9f4112843	2022-09-03 09:12:04.06419+08
24	RMPY	rmpy	c085839712122f23fae527ac00435cae09b166cb	2022-09-03 09:12:05.175416+08
26	ETPA	etpa	d5895b2122e05818c4de06baa754220f15cc7139	2022-09-03 10:18:51.130518+08
36	LUML	luml	71f34bc5944f55d146a23608a590bacff85b712e	2022-09-05 17:54:19.736704+08
46	ZUGL	zugl	77a38a06c17d3e9060408f978f045f5acaf9d216	2022-09-06 20:52:44.053275+08
48	GGOE	ggoe	4b721d4d0836321542122cb1bfb4be321ca6ab18	2022-09-07 09:07:53.909+08
50	MQHU	mqhu	fb8d4a9b0241869c92e43ff082e22707822b44b4	2022-09-07 10:51:33.209125+08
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
12	system	operlog
13	system	notice
14	system	loginlog
15	system	filelist
16	system	dicttype
17	system	dictdata
18	system	config
19	ptms	bug
20	ptms	module
21	ptms	iterate
22	ptms	job
23	ptms	joblog
24	ptms	product
25	ptms	requirement
26	ptms	scene
27	ptms	testcase
29	ptms	testlog
30	ptms	version
31	stms	pfjob
32	stms	pfjoblog
33	stms	pftestcase
34	stms	pftestlog
35	stms	protocol
36	stms	protocolfield
28	ptms	device
37	ptms	plan
\.


--
-- Data for Name: django_migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.django_migrations (id, app, name, applied) FROM stdin;
1	contenttypes	0001_initial	2022-08-31 19:32:55.1792+08
2	contenttypes	0002_remove_content_type_name	2022-08-31 19:32:55.205893+08
3	auth	0001_initial	2022-08-31 19:32:55.281471+08
4	auth	0002_alter_permission_name_max_length	2022-08-31 19:32:55.288964+08
5	auth	0003_alter_user_email_max_length	2022-08-31 19:32:55.296222+08
6	auth	0004_alter_user_username_opts	2022-08-31 19:32:55.303544+08
7	auth	0005_alter_user_last_login_null	2022-08-31 19:32:55.314748+08
8	auth	0006_require_contenttypes_0002	2022-08-31 19:32:55.318105+08
9	auth	0007_alter_validators_add_error_messages	2022-08-31 19:32:55.328651+08
10	auth	0008_alter_user_username_max_length	2022-08-31 19:32:55.335992+08
11	auth	0009_alter_user_last_name_max_length	2022-08-31 19:32:55.345449+08
12	auth	0010_alter_group_name_max_length	2022-08-31 19:32:55.360003+08
13	auth	0011_update_proxy_permissions	2022-08-31 19:32:55.366723+08
14	auth	0012_alter_user_first_name_max_length	2022-08-31 19:32:55.377977+08
15	captcha	0001_initial	2022-08-31 19:32:55.392905+08
16	captcha	0002_alter_captchastore_id	2022-08-31 19:32:55.397698+08
17	system	0001_initial	2022-08-31 19:32:55.883614+08
18	stms	0001_initial	2022-08-31 19:32:55.973996+08
19	stms	0002_initial	2022-08-31 19:32:56.419998+08
20	ptms	0001_initial	2022-08-31 19:32:56.606882+08
21	ptms	0002_initial	2022-08-31 19:32:58.360673+08
22	sessions	0001_initial	2022-08-31 19:32:58.382317+08
23	ptms	0003_product_number	2022-08-31 20:58:04.501483+08
24	ptms	0004_remove_product_parent_alter_product_name	2022-09-01 10:06:14.492592+08
25	ptms	0002_iterate_desc	2022-09-01 20:28:27.835442+08
26	ptms	0003_rename_testenv_device_alter_device_table	2022-09-03 16:15:06.544969+08
27	ptms	0004_rename_principal_bug_owner_remove_job_cases_and_more	2022-09-05 14:08:43.666473+08
28	ptms	0005_remove_feature_type_feature_product_and_more	2022-09-09 16:43:12.479512+08
29	ptms	0006_alter_feature_options_remove_requirement_content_and_more	2022-09-09 17:18:10.118103+08
\.


--
-- Data for Name: django_session; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.django_session (session_key, session_data, expire_date) FROM stdin;
\.


--
-- Name: api_pfms_job_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_pfms_job_id_seq', 1, false);


--
-- Name: api_pfms_joblog_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_pfms_joblog_id_seq', 1, false);


--
-- Name: api_pfms_protocol_field_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_pfms_protocol_field_id_seq', 1, false);


--
-- Name: api_pfms_protocol_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_pfms_protocol_id_seq', 1, false);


--
-- Name: api_pfms_testcase_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_pfms_testcase_id_seq', 1, false);


--
-- Name: api_pfms_testcase_testcases_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_pfms_testcase_testcases_id_seq', 1, false);


--
-- Name: api_pfms_testlog_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_pfms_testlog_id_seq', 1, false);


--
-- Name: api_ptms_bug_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_ptms_bug_id_seq', 1, false);


--
-- Name: api_ptms_bug_testcases_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_ptms_bug_testcases_id_seq', 1, false);


--
-- Name: api_ptms_feature_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_ptms_feature_id_seq', 3, true);


--
-- Name: api_ptms_feature_version_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_ptms_feature_version_id_seq', 1, false);


--
-- Name: api_ptms_iterate_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_ptms_iterate_id_seq', 1, false);


--
-- Name: api_ptms_iterate_version_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_ptms_iterate_version_id_seq', 1, false);


--
-- Name: api_ptms_job_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_ptms_job_id_seq', 1, false);


--
-- Name: api_ptms_job_testcases_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_ptms_job_testcases_id_seq', 1, false);


--
-- Name: api_ptms_joblog_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_ptms_joblog_id_seq', 1, false);


--
-- Name: api_ptms_plan_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_ptms_plan_id_seq', 1, false);


--
-- Name: api_ptms_plan_testcases_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_ptms_plan_testcases_id_seq', 1, false);


--
-- Name: api_ptms_product_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_ptms_product_id_seq', 9, true);


--
-- Name: api_ptms_requirement_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_ptms_requirement_id_seq', 2, true);


--
-- Name: api_ptms_scene_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_ptms_scene_id_seq', 1, false);


--
-- Name: api_ptms_scene_testcases_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_ptms_scene_testcases_id_seq', 1, false);


--
-- Name: api_ptms_testcase_bugs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_ptms_testcase_bugs_id_seq', 1, false);


--
-- Name: api_ptms_testcase_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_ptms_testcase_id_seq', 1, false);


--
-- Name: api_ptms_testcase_testcases_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_ptms_testcase_testcases_id_seq', 1, false);


--
-- Name: api_ptms_testenv_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_ptms_testenv_id_seq', 1, false);


--
-- Name: api_ptms_testlog_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_ptms_testlog_id_seq', 1, false);


--
-- Name: api_ptms_version_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_ptms_version_id_seq', 1, false);


--
-- Name: api_system_config_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_config_id_seq', 1, false);


--
-- Name: api_system_dept_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_dept_id_seq', 1, false);


--
-- Name: api_system_dictdata_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_dictdata_id_seq', 43, true);


--
-- Name: api_system_dicttype_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_dicttype_id_seq', 14, true);


--
-- Name: api_system_filelist_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_filelist_id_seq', 1, false);


--
-- Name: api_system_loginlog_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_loginlog_id_seq', 34, true);


--
-- Name: api_system_menu_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_menu_id_seq', 64, true);


--
-- Name: api_system_notice_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_notice_id_seq', 1, false);


--
-- Name: api_system_operlog_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_operlog_id_seq', 220, true);


--
-- Name: api_system_post_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_post_id_seq', 1, false);


--
-- Name: api_system_role_dept_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_role_dept_id_seq', 1, false);


--
-- Name: api_system_role_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_role_id_seq', 1, false);


--
-- Name: api_system_role_menu_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_role_menu_id_seq', 51, true);


--
-- Name: api_system_users_groups_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_users_groups_id_seq', 1, false);


--
-- Name: api_system_users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_users_id_seq', 1, false);


--
-- Name: api_system_users_post_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_users_post_id_seq', 1, false);


--
-- Name: api_system_users_role_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_users_role_id_seq', 1, true);


--
-- Name: api_system_users_user_permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_users_user_permissions_id_seq', 1, false);


--
-- Name: api_system_whitelist_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_whitelist_id_seq', 1, false);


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

SELECT pg_catalog.setval('public.auth_permission_id_seq', 152, true);


--
-- Name: captcha_captchastore_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.captcha_captchastore_id_seq', 53, true);


--
-- Name: django_content_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.django_content_type_id_seq', 37, true);


--
-- Name: django_migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.django_migrations_id_seq', 29, true);


--
-- Name: api_pfms_job api_pfms_job_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_pfms_job
    ADD CONSTRAINT api_pfms_job_name_key UNIQUE (name);


--
-- Name: api_pfms_job api_pfms_job_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_pfms_job
    ADD CONSTRAINT api_pfms_job_pkey PRIMARY KEY (id);


--
-- Name: api_pfms_joblog api_pfms_joblog_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_pfms_joblog
    ADD CONSTRAINT api_pfms_joblog_pkey PRIMARY KEY (id);


--
-- Name: api_pfms_protocol_field api_pfms_protocol_field_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_pfms_protocol_field
    ADD CONSTRAINT api_pfms_protocol_field_pkey PRIMARY KEY (id);


--
-- Name: api_pfms_protocol api_pfms_protocol_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_pfms_protocol
    ADD CONSTRAINT api_pfms_protocol_name_key UNIQUE (name);


--
-- Name: api_pfms_protocol api_pfms_protocol_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_pfms_protocol
    ADD CONSTRAINT api_pfms_protocol_pkey PRIMARY KEY (id);


--
-- Name: api_pfms_testcase api_pfms_testcase_number_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_pfms_testcase
    ADD CONSTRAINT api_pfms_testcase_number_key UNIQUE (number);


--
-- Name: api_pfms_testcase api_pfms_testcase_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_pfms_testcase
    ADD CONSTRAINT api_pfms_testcase_pkey PRIMARY KEY (id);


--
-- Name: api_pfms_testcase_testcases api_pfms_testcase_testca_from_pftestcase_id_to_pf_e29e1e78_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_pfms_testcase_testcases
    ADD CONSTRAINT api_pfms_testcase_testca_from_pftestcase_id_to_pf_e29e1e78_uniq UNIQUE (from_pftestcase_id, to_pftestcase_id);


--
-- Name: api_pfms_testcase_testcases api_pfms_testcase_testcases_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_pfms_testcase_testcases
    ADD CONSTRAINT api_pfms_testcase_testcases_pkey PRIMARY KEY (id);


--
-- Name: api_pfms_testlog api_pfms_testlog_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_pfms_testlog
    ADD CONSTRAINT api_pfms_testlog_pkey PRIMARY KEY (id);


--
-- Name: api_ptms_bug api_ptms_bug_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_bug
    ADD CONSTRAINT api_ptms_bug_name_key UNIQUE (name);


--
-- Name: api_ptms_bug api_ptms_bug_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_bug
    ADD CONSTRAINT api_ptms_bug_pkey PRIMARY KEY (id);


--
-- Name: api_ptms_bug_testcases api_ptms_bug_testcases_bug_id_testcase_id_4049c1d4_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_bug_testcases
    ADD CONSTRAINT api_ptms_bug_testcases_bug_id_testcase_id_4049c1d4_uniq UNIQUE (bug_id, testcase_id);


--
-- Name: api_ptms_bug_testcases api_ptms_bug_testcases_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_bug_testcases
    ADD CONSTRAINT api_ptms_bug_testcases_pkey PRIMARY KEY (id);


--
-- Name: api_ptms_feature api_ptms_feature_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_feature
    ADD CONSTRAINT api_ptms_feature_name_key UNIQUE (name);


--
-- Name: api_ptms_feature api_ptms_feature_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_feature
    ADD CONSTRAINT api_ptms_feature_pkey PRIMARY KEY (id);


--
-- Name: api_ptms_feature_version api_ptms_feature_version_feature_id_version_id_d9b7baba_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_feature_version
    ADD CONSTRAINT api_ptms_feature_version_feature_id_version_id_d9b7baba_uniq UNIQUE (feature_id, version_id);


--
-- Name: api_ptms_feature_version api_ptms_feature_version_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_feature_version
    ADD CONSTRAINT api_ptms_feature_version_pkey PRIMARY KEY (id);


--
-- Name: api_ptms_iterate api_ptms_iterate_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_iterate
    ADD CONSTRAINT api_ptms_iterate_name_key UNIQUE (name);


--
-- Name: api_ptms_iterate api_ptms_iterate_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_iterate
    ADD CONSTRAINT api_ptms_iterate_pkey PRIMARY KEY (id);


--
-- Name: api_ptms_iterate_version api_ptms_iterate_version_iterate_id_version_id_ce16cf9e_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_iterate_version
    ADD CONSTRAINT api_ptms_iterate_version_iterate_id_version_id_ce16cf9e_uniq UNIQUE (iterate_id, version_id);


--
-- Name: api_ptms_iterate_version api_ptms_iterate_version_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_iterate_version
    ADD CONSTRAINT api_ptms_iterate_version_pkey PRIMARY KEY (id);


--
-- Name: api_ptms_job api_ptms_job_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_job
    ADD CONSTRAINT api_ptms_job_name_key UNIQUE (name);


--
-- Name: api_ptms_job api_ptms_job_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_job
    ADD CONSTRAINT api_ptms_job_pkey PRIMARY KEY (id);


--
-- Name: api_ptms_job_testcases api_ptms_job_testcases_job_id_testcase_id_90b83def_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_job_testcases
    ADD CONSTRAINT api_ptms_job_testcases_job_id_testcase_id_90b83def_uniq UNIQUE (job_id, testcase_id);


--
-- Name: api_ptms_job_testcases api_ptms_job_testcases_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_job_testcases
    ADD CONSTRAINT api_ptms_job_testcases_pkey PRIMARY KEY (id);


--
-- Name: api_ptms_joblog api_ptms_joblog_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_joblog
    ADD CONSTRAINT api_ptms_joblog_pkey PRIMARY KEY (id);


--
-- Name: api_ptms_plan api_ptms_plan_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_plan
    ADD CONSTRAINT api_ptms_plan_name_key UNIQUE (name);


--
-- Name: api_ptms_plan api_ptms_plan_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_plan
    ADD CONSTRAINT api_ptms_plan_pkey PRIMARY KEY (id);


--
-- Name: api_ptms_plan_testcases api_ptms_plan_testcases_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_plan_testcases
    ADD CONSTRAINT api_ptms_plan_testcases_pkey PRIMARY KEY (id);


--
-- Name: api_ptms_plan_testcases api_ptms_plan_testcases_plan_id_testcase_id_72bf5cb6_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_plan_testcases
    ADD CONSTRAINT api_ptms_plan_testcases_plan_id_testcase_id_72bf5cb6_uniq UNIQUE (plan_id, testcase_id);


--
-- Name: api_ptms_product api_ptms_product_number_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_product
    ADD CONSTRAINT api_ptms_product_number_key UNIQUE (number);


--
-- Name: api_ptms_product api_ptms_product_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_product
    ADD CONSTRAINT api_ptms_product_pkey PRIMARY KEY (id);


--
-- Name: api_ptms_requirement api_ptms_requirement_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_requirement
    ADD CONSTRAINT api_ptms_requirement_name_key UNIQUE (name);


--
-- Name: api_ptms_requirement api_ptms_requirement_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_requirement
    ADD CONSTRAINT api_ptms_requirement_pkey PRIMARY KEY (id);


--
-- Name: api_ptms_scene api_ptms_scene_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_scene
    ADD CONSTRAINT api_ptms_scene_pkey PRIMARY KEY (id);


--
-- Name: api_ptms_scene_testcases api_ptms_scene_testcases_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_scene_testcases
    ADD CONSTRAINT api_ptms_scene_testcases_pkey PRIMARY KEY (id);


--
-- Name: api_ptms_scene_testcases api_ptms_scene_testcases_scene_id_testcase_id_088d37f6_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_scene_testcases
    ADD CONSTRAINT api_ptms_scene_testcases_scene_id_testcase_id_088d37f6_uniq UNIQUE (scene_id, testcase_id);


--
-- Name: api_ptms_testcase_bugs api_ptms_testcase_bugs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_testcase_bugs
    ADD CONSTRAINT api_ptms_testcase_bugs_pkey PRIMARY KEY (id);


--
-- Name: api_ptms_testcase_bugs api_ptms_testcase_bugs_testcase_id_bug_id_5819859b_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_testcase_bugs
    ADD CONSTRAINT api_ptms_testcase_bugs_testcase_id_bug_id_5819859b_uniq UNIQUE (testcase_id, bug_id);


--
-- Name: api_ptms_testcase api_ptms_testcase_number_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_testcase
    ADD CONSTRAINT api_ptms_testcase_number_key UNIQUE (number);


--
-- Name: api_ptms_testcase api_ptms_testcase_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_testcase
    ADD CONSTRAINT api_ptms_testcase_pkey PRIMARY KEY (id);


--
-- Name: api_ptms_testcase_testcases api_ptms_testcase_testca_from_testcase_id_to_test_2d15dc65_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_testcase_testcases
    ADD CONSTRAINT api_ptms_testcase_testca_from_testcase_id_to_test_2d15dc65_uniq UNIQUE (from_testcase_id, to_testcase_id);


--
-- Name: api_ptms_testcase_testcases api_ptms_testcase_testcases_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_testcase_testcases
    ADD CONSTRAINT api_ptms_testcase_testcases_pkey PRIMARY KEY (id);


--
-- Name: api_ptms_device api_ptms_testenv_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_device
    ADD CONSTRAINT api_ptms_testenv_pkey PRIMARY KEY (id);


--
-- Name: api_ptms_testlog api_ptms_testlog_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_testlog
    ADD CONSTRAINT api_ptms_testlog_pkey PRIMARY KEY (id);


--
-- Name: api_ptms_version api_ptms_version_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_version
    ADD CONSTRAINT api_ptms_version_name_key UNIQUE (name);


--
-- Name: api_ptms_version api_ptms_version_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_ptms_version
    ADD CONSTRAINT api_ptms_version_pkey PRIMARY KEY (id);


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
-- Name: api_system_dictdata api_system_dictdata_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_dictdata
    ADD CONSTRAINT api_system_dictdata_pkey PRIMARY KEY (id);


--
-- Name: api_system_dicttype api_system_dicttype_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_dicttype
    ADD CONSTRAINT api_system_dicttype_pkey PRIMARY KEY (id);


--
-- Name: api_system_filelist api_system_filelist_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_filelist
    ADD CONSTRAINT api_system_filelist_pkey PRIMARY KEY (id);


--
-- Name: api_system_loginlog api_system_loginlog_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_loginlog
    ADD CONSTRAINT api_system_loginlog_pkey PRIMARY KEY (id);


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
-- Name: api_system_operlog api_system_operlog_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_operlog
    ADD CONSTRAINT api_system_operlog_pkey PRIMARY KEY (id);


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
-- Name: api_system_whitelist api_system_whitelist_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_whitelist
    ADD CONSTRAINT api_system_whitelist_pkey PRIMARY KEY (id);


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
-- Name: api_pfms_job_creator_id_a571aeff; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_pfms_job_creator_id_a571aeff ON public.api_pfms_job USING btree (creator_id);


--
-- Name: api_pfms_job_name_8735d177_like; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_pfms_job_name_8735d177_like ON public.api_pfms_job USING btree (name varchar_pattern_ops);


--
-- Name: api_pfms_job_parent_id_008cae49; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_pfms_job_parent_id_008cae49 ON public.api_pfms_job USING btree (parent_id);


--
-- Name: api_pfms_joblog_creator_id_4f8ba216; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_pfms_joblog_creator_id_4f8ba216 ON public.api_pfms_joblog USING btree (creator_id);


--
-- Name: api_pfms_joblog_job_id_8ebda413; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_pfms_joblog_job_id_8ebda413 ON public.api_pfms_joblog USING btree (job_id);


--
-- Name: api_pfms_protocol_creator_id_d3e41cf1; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_pfms_protocol_creator_id_d3e41cf1 ON public.api_pfms_protocol USING btree (creator_id);


--
-- Name: api_pfms_protocol_field_creator_id_b1ce9d23; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_pfms_protocol_field_creator_id_b1ce9d23 ON public.api_pfms_protocol_field USING btree (creator_id);


--
-- Name: api_pfms_protocol_field_protocol_id_e64d3642; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_pfms_protocol_field_protocol_id_e64d3642 ON public.api_pfms_protocol_field USING btree (protocol_id);


--
-- Name: api_pfms_protocol_name_50ea3c4d_like; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_pfms_protocol_name_50ea3c4d_like ON public.api_pfms_protocol USING btree (name varchar_pattern_ops);


--
-- Name: api_pfms_testcase_creator_id_5baa3376; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_pfms_testcase_creator_id_5baa3376 ON public.api_pfms_testcase USING btree (creator_id);


--
-- Name: api_pfms_testcase_field_id_b686a4d6; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_pfms_testcase_field_id_b686a4d6 ON public.api_pfms_testcase USING btree (field_id);


--
-- Name: api_pfms_testcase_number_93e6ad92_like; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_pfms_testcase_number_93e6ad92_like ON public.api_pfms_testcase USING btree (number varchar_pattern_ops);


--
-- Name: api_pfms_testcase_testcases_from_pftestcase_id_ebbfa7cd; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_pfms_testcase_testcases_from_pftestcase_id_ebbfa7cd ON public.api_pfms_testcase_testcases USING btree (from_pftestcase_id);


--
-- Name: api_pfms_testcase_testcases_to_pftestcase_id_6b125197; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_pfms_testcase_testcases_to_pftestcase_id_6b125197 ON public.api_pfms_testcase_testcases USING btree (to_pftestcase_id);


--
-- Name: api_pfms_testlog_creator_id_559c9c7d; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_pfms_testlog_creator_id_559c9c7d ON public.api_pfms_testlog USING btree (creator_id);


--
-- Name: api_pfms_testlog_joblog_id_384e5688; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_pfms_testlog_joblog_id_384e5688 ON public.api_pfms_testlog USING btree (joblog_id);


--
-- Name: api_pfms_testlog_testcase_id_55926f48; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_pfms_testlog_testcase_id_55926f48 ON public.api_pfms_testlog USING btree (testcase_id);


--
-- Name: api_ptms_bug_creator_id_2e8aa366; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_bug_creator_id_2e8aa366 ON public.api_ptms_bug USING btree (creator_id);


--
-- Name: api_ptms_bug_feature_id_cf5a7a55; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_bug_feature_id_cf5a7a55 ON public.api_ptms_bug USING btree (feature_id);


--
-- Name: api_ptms_bug_name_7f08d83c_like; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_bug_name_7f08d83c_like ON public.api_ptms_bug USING btree (name varchar_pattern_ops);


--
-- Name: api_ptms_bug_requirement_id_cfa82f88; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_bug_requirement_id_cfa82f88 ON public.api_ptms_bug USING btree (requirement_id);


--
-- Name: api_ptms_bug_testcases_bug_id_558e21af; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_bug_testcases_bug_id_558e21af ON public.api_ptms_bug_testcases USING btree (bug_id);


--
-- Name: api_ptms_bug_testcases_testcase_id_682b6d59; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_bug_testcases_testcase_id_682b6d59 ON public.api_ptms_bug_testcases USING btree (testcase_id);


--
-- Name: api_ptms_bug_version_actual_id_8a45bef4; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_bug_version_actual_id_8a45bef4 ON public.api_ptms_bug USING btree (version_actual_id);


--
-- Name: api_ptms_bug_version_occur_id_d586874c; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_bug_version_occur_id_d586874c ON public.api_ptms_bug USING btree (version_occur_id);


--
-- Name: api_ptms_bug_version_resolve_id_dd75564d; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_bug_version_resolve_id_dd75564d ON public.api_ptms_bug USING btree (version_resolve_id);


--
-- Name: api_ptms_feature_creator_id_bcbd7804; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_feature_creator_id_bcbd7804 ON public.api_ptms_feature USING btree (creator_id);


--
-- Name: api_ptms_feature_name_8a4da411_like; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_feature_name_8a4da411_like ON public.api_ptms_feature USING btree (name varchar_pattern_ops);


--
-- Name: api_ptms_feature_parent_id_bd7f0af0; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_feature_parent_id_bd7f0af0 ON public.api_ptms_feature USING btree (parent_id);


--
-- Name: api_ptms_feature_product_id_e9969974; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_feature_product_id_e9969974 ON public.api_ptms_feature USING btree (product_id);


--
-- Name: api_ptms_feature_version_feature_id_4078d25c; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_feature_version_feature_id_4078d25c ON public.api_ptms_feature_version USING btree (feature_id);


--
-- Name: api_ptms_feature_version_version_id_d0c62c11; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_feature_version_version_id_d0c62c11 ON public.api_ptms_feature_version USING btree (version_id);


--
-- Name: api_ptms_iterate_creator_id_d5abe72f; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_iterate_creator_id_d5abe72f ON public.api_ptms_iterate USING btree (creator_id);


--
-- Name: api_ptms_iterate_name_a11740d9_like; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_iterate_name_a11740d9_like ON public.api_ptms_iterate USING btree (name varchar_pattern_ops);


--
-- Name: api_ptms_iterate_version_iterate_id_5c58416f; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_iterate_version_iterate_id_5c58416f ON public.api_ptms_iterate_version USING btree (iterate_id);


--
-- Name: api_ptms_iterate_version_version_id_374188ca; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_iterate_version_version_id_374188ca ON public.api_ptms_iterate_version USING btree (version_id);


--
-- Name: api_ptms_job_creator_id_16eeb5f3; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_job_creator_id_16eeb5f3 ON public.api_ptms_job USING btree (creator_id);


--
-- Name: api_ptms_job_feature_id_4192e0b0; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_job_feature_id_4192e0b0 ON public.api_ptms_job USING btree (feature_id);


--
-- Name: api_ptms_job_name_1d29dab3_like; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_job_name_1d29dab3_like ON public.api_ptms_job USING btree (name varchar_pattern_ops);


--
-- Name: api_ptms_job_parent_id_d07623fb; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_job_parent_id_d07623fb ON public.api_ptms_job USING btree (parent_id);


--
-- Name: api_ptms_job_testcases_job_id_f1dc2753; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_job_testcases_job_id_f1dc2753 ON public.api_ptms_job_testcases USING btree (job_id);


--
-- Name: api_ptms_job_testcases_testcase_id_3e0b56cc; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_job_testcases_testcase_id_3e0b56cc ON public.api_ptms_job_testcases USING btree (testcase_id);


--
-- Name: api_ptms_job_version_id_7c8b2f96; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_job_version_id_7c8b2f96 ON public.api_ptms_job USING btree (version_id);


--
-- Name: api_ptms_joblog_creator_id_95d3a9cc; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_joblog_creator_id_95d3a9cc ON public.api_ptms_joblog USING btree (creator_id);


--
-- Name: api_ptms_joblog_job_id_dc945614; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_joblog_job_id_dc945614 ON public.api_ptms_joblog USING btree (job_id);


--
-- Name: api_ptms_plan_creator_id_99a5576e; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_plan_creator_id_99a5576e ON public.api_ptms_plan USING btree (creator_id);


--
-- Name: api_ptms_plan_name_23a6bc09_like; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_plan_name_23a6bc09_like ON public.api_ptms_plan USING btree (name varchar_pattern_ops);


--
-- Name: api_ptms_plan_parent_id_fbdc2f38; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_plan_parent_id_fbdc2f38 ON public.api_ptms_plan USING btree (parent_id);


--
-- Name: api_ptms_plan_testcases_plan_id_c8a1bdd0; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_plan_testcases_plan_id_c8a1bdd0 ON public.api_ptms_plan_testcases USING btree (plan_id);


--
-- Name: api_ptms_plan_testcases_testcase_id_a21236d7; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_plan_testcases_testcase_id_a21236d7 ON public.api_ptms_plan_testcases USING btree (testcase_id);


--
-- Name: api_ptms_product_creator_id_9b572962; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_product_creator_id_9b572962 ON public.api_ptms_product USING btree (creator_id);


--
-- Name: api_ptms_product_number_5291affe_like; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_product_number_5291affe_like ON public.api_ptms_product USING btree (number varchar_pattern_ops);


--
-- Name: api_ptms_requirement_creator_id_06c4a6f0; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_requirement_creator_id_06c4a6f0 ON public.api_ptms_requirement USING btree (creator_id);


--
-- Name: api_ptms_requirement_name_1b563ac5_like; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_requirement_name_1b563ac5_like ON public.api_ptms_requirement USING btree (name varchar_pattern_ops);


--
-- Name: api_ptms_requirement_parent_id_e2be6c89; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_requirement_parent_id_e2be6c89 ON public.api_ptms_requirement USING btree (parent_id);


--
-- Name: api_ptms_requirement_product_id_7c29a32a; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_requirement_product_id_7c29a32a ON public.api_ptms_requirement USING btree (product_id);


--
-- Name: api_ptms_requirement_version_id_ce0e1000; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_requirement_version_id_ce0e1000 ON public.api_ptms_requirement USING btree (version_id);


--
-- Name: api_ptms_scene_creator_id_0466f22e; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_scene_creator_id_0466f22e ON public.api_ptms_scene USING btree (creator_id);


--
-- Name: api_ptms_scene_testcases_scene_id_42f13d33; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_scene_testcases_scene_id_42f13d33 ON public.api_ptms_scene_testcases USING btree (scene_id);


--
-- Name: api_ptms_scene_testcases_testcase_id_449c7cb3; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_scene_testcases_testcase_id_449c7cb3 ON public.api_ptms_scene_testcases USING btree (testcase_id);


--
-- Name: api_ptms_testcase_bugs_bug_id_20fd4936; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_testcase_bugs_bug_id_20fd4936 ON public.api_ptms_testcase_bugs USING btree (bug_id);


--
-- Name: api_ptms_testcase_bugs_testcase_id_089167e1; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_testcase_bugs_testcase_id_089167e1 ON public.api_ptms_testcase_bugs USING btree (testcase_id);


--
-- Name: api_ptms_testcase_creator_id_dfdc2bcf; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_testcase_creator_id_dfdc2bcf ON public.api_ptms_testcase USING btree (creator_id);


--
-- Name: api_ptms_testcase_feature_id_0de2887d; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_testcase_feature_id_0de2887d ON public.api_ptms_testcase USING btree (feature_id);


--
-- Name: api_ptms_testcase_number_501121c0_like; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_testcase_number_501121c0_like ON public.api_ptms_testcase USING btree (number varchar_pattern_ops);


--
-- Name: api_ptms_testcase_testcases_from_testcase_id_c2fb0674; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_testcase_testcases_from_testcase_id_c2fb0674 ON public.api_ptms_testcase_testcases USING btree (from_testcase_id);


--
-- Name: api_ptms_testcase_testcases_to_testcase_id_1db46bad; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_testcase_testcases_to_testcase_id_1db46bad ON public.api_ptms_testcase_testcases USING btree (to_testcase_id);


--
-- Name: api_ptms_testcase_version_id_772b1d70; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_testcase_version_id_772b1d70 ON public.api_ptms_testcase USING btree (version_id);


--
-- Name: api_ptms_testenv_creator_id_402dce05; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_testenv_creator_id_402dce05 ON public.api_ptms_device USING btree (creator_id);


--
-- Name: api_ptms_testlog_creator_id_69db8864; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_testlog_creator_id_69db8864 ON public.api_ptms_testlog USING btree (creator_id);


--
-- Name: api_ptms_testlog_joblog_id_690de118; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_testlog_joblog_id_690de118 ON public.api_ptms_testlog USING btree (joblog_id);


--
-- Name: api_ptms_testlog_testcase_id_d3093960; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_testlog_testcase_id_d3093960 ON public.api_ptms_testlog USING btree (testcase_id);


--
-- Name: api_ptms_version_creator_id_56568caa; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_version_creator_id_56568caa ON public.api_ptms_version USING btree (creator_id);


--
-- Name: api_ptms_version_name_d1d706c5_like; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_version_name_d1d706c5_like ON public.api_ptms_version USING btree (name varchar_pattern_ops);


--
-- Name: api_ptms_version_parent_id_f1909380; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_version_parent_id_f1909380 ON public.api_ptms_version USING btree (parent_id);


--
-- Name: api_ptms_version_product_id_a9f51559; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_ptms_version_product_id_a9f51559 ON public.api_ptms_version USING btree (product_id);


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
-- Name: api_system_dictdata_creator_id_7fba7c89; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_dictdata_creator_id_7fba7c89 ON public.api_system_dictdata USING btree (creator_id);


--
-- Name: api_system_dicttype_creator_id_5429206f; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_dicttype_creator_id_5429206f ON public.api_system_dicttype USING btree (creator_id);


--
-- Name: api_system_filelist_creator_id_dd8e91bc; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_filelist_creator_id_dd8e91bc ON public.api_system_filelist USING btree (creator_id);


--
-- Name: api_system_loginlog_creator_id_48886867; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_loginlog_creator_id_48886867 ON public.api_system_loginlog USING btree (creator_id);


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
-- Name: api_system_operlog_creator_id_9f0f94df; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_operlog_creator_id_9f0f94df ON public.api_system_operlog USING btree (creator_id);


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
-- Name: api_system_whitelist_creator_id_468b890f; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_whitelist_creator_id_468b890f ON public.api_system_whitelist USING btree (creator_id);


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

