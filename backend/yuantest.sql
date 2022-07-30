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
-- Name: api_monitor_job; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_monitor_job (
    id bigint NOT NULL,
    "updateBy" character varying(256),
    dept_belong_id character varying(255),
    "updateTime" timestamp with time zone,
    "createTime" timestamp with time zone,
    concurrent character varying(64) NOT NULL,
    "cronExpression" text,
    "invokeTarget" character varying(256) NOT NULL,
    "group" character varying(128) NOT NULL,
    "misfirePolicy" character varying(64) NOT NULL,
    status character varying(32) NOT NULL,
    "nextValidTime" timestamp with time zone,
    "createBy_id" bigint,
    remark text,
    params character varying(256),
    "searchValue" character varying(256),
    name character varying(128) NOT NULL
);


ALTER TABLE public.api_monitor_job OWNER TO postgres;

--
-- Name: TABLE api_monitor_job; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_monitor_job IS '监控定时任务表';


--
-- Name: COLUMN api_monitor_job.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_job.id IS 'Id';


--
-- Name: COLUMN api_monitor_job."updateBy"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_job."updateBy" IS '修改人';


--
-- Name: COLUMN api_monitor_job.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_job.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_monitor_job."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_job."updateTime" IS '修改时间';


--
-- Name: COLUMN api_monitor_job."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_job."createTime" IS '创建时间';


--
-- Name: COLUMN api_monitor_job.concurrent; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_job.concurrent IS '任务组名';


--
-- Name: COLUMN api_monitor_job."cronExpression"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_job."cronExpression" IS 'corn执行表达式';


--
-- Name: COLUMN api_monitor_job."invokeTarget"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_job."invokeTarget" IS '调用目标字符串';


--
-- Name: COLUMN api_monitor_job."group"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_job."group" IS '任务组名';


--
-- Name: COLUMN api_monitor_job."misfirePolicy"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_job."misfirePolicy" IS '执行策略';


--
-- Name: COLUMN api_monitor_job.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_job.status IS '状态';


--
-- Name: COLUMN api_monitor_job."nextValidTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_job."nextValidTime" IS '下次生效时间';


--
-- Name: COLUMN api_monitor_job."createBy_id"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_job."createBy_id" IS '创建人';


--
-- Name: COLUMN api_monitor_job.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_job.remark IS '备注信息';


--
-- Name: COLUMN api_monitor_job.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_job.params IS '参数';


--
-- Name: COLUMN api_monitor_job."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_job."searchValue" IS '查询';


--
-- Name: COLUMN api_monitor_job.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_job.name IS '任务名称';


--
-- Name: api_monitor_job_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_monitor_job_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_monitor_job_id_seq OWNER TO postgres;

--
-- Name: api_monitor_job_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_monitor_job_id_seq OWNED BY public.api_monitor_job.id;


--
-- Name: api_monitor_job_log; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_monitor_job_log (
    id bigint NOT NULL,
    "createTime" timestamp with time zone,
    "updateTime" timestamp with time zone,
    "updateBy" character varying(256),
    dept_belong_id character varying(255),
    status character varying(32) NOT NULL,
    "searchValue" character varying(256),
    params character varying(256),
    remark text,
    "createBy_id" bigint,
    job_id bigint NOT NULL
);


ALTER TABLE public.api_monitor_job_log OWNER TO postgres;

--
-- Name: TABLE api_monitor_job_log; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_monitor_job_log IS '监控定时任务表';


--
-- Name: COLUMN api_monitor_job_log.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_job_log.id IS 'Id';


--
-- Name: COLUMN api_monitor_job_log."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_job_log."createTime" IS '创建时间';


--
-- Name: COLUMN api_monitor_job_log."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_job_log."updateTime" IS '修改时间';


--
-- Name: COLUMN api_monitor_job_log."updateBy"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_job_log."updateBy" IS '修改人';


--
-- Name: COLUMN api_monitor_job_log.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_job_log.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_monitor_job_log.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_job_log.status IS '状态';


--
-- Name: COLUMN api_monitor_job_log."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_job_log."searchValue" IS '查询';


--
-- Name: COLUMN api_monitor_job_log.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_job_log.params IS '参数';


--
-- Name: COLUMN api_monitor_job_log.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_job_log.remark IS '备注信息';


--
-- Name: COLUMN api_monitor_job_log."createBy_id"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_job_log."createBy_id" IS '创建人';


--
-- Name: COLUMN api_monitor_job_log.job_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_job_log.job_id IS '定时任务';


--
-- Name: api_monitor_job_log_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_monitor_job_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_monitor_job_log_id_seq OWNER TO postgres;

--
-- Name: api_monitor_job_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_monitor_job_log_id_seq OWNED BY public.api_monitor_job_log.id;


--
-- Name: api_monitor_online; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_monitor_online (
    id bigint NOT NULL,
    "updateBy" character varying(256),
    dept_belong_id character varying(255),
    "updateTime" timestamp with time zone,
    "createTime" timestamp with time zone,
    browser character varying(64) NOT NULL,
    os character varying(64) NOT NULL,
    ipaddr character varying(64) NOT NULL,
    location text,
    "createBy_id" bigint,
    remark text,
    status character varying(32) NOT NULL,
    params character varying(256),
    "searchValue" character varying(256)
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
-- Name: COLUMN api_monitor_online."updateBy"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_online."updateBy" IS '修改人';


--
-- Name: COLUMN api_monitor_online.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_online.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_monitor_online."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_online."updateTime" IS '修改时间';


--
-- Name: COLUMN api_monitor_online."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_online."createTime" IS '创建时间';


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
-- Name: COLUMN api_monitor_online."createBy_id"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_online."createBy_id" IS '创建人';


--
-- Name: COLUMN api_monitor_online.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_online.remark IS '备注信息';


--
-- Name: COLUMN api_monitor_online.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_online.status IS '状态';


--
-- Name: COLUMN api_monitor_online.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_online.params IS '参数';


--
-- Name: COLUMN api_monitor_online."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_monitor_online."searchValue" IS '查询';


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
-- Name: api_system_config; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_config (
    id bigint NOT NULL,
    "updateBy" character varying(256),
    dept_belong_id character varying(255),
    "updateTime" timestamp with time zone,
    "createTime" timestamp with time zone,
    key character varying(100) NOT NULL,
    value character varying(50) NOT NULL,
    "createBy_id" bigint,
    name character varying(100) NOT NULL,
    params character varying(256),
    remark text,
    "searchValue" character varying(256),
    type character varying(50) NOT NULL,
    status character varying(32) NOT NULL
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
-- Name: COLUMN api_system_config."updateBy"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config."updateBy" IS '修改人';


--
-- Name: COLUMN api_system_config.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_config."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config."updateTime" IS '修改时间';


--
-- Name: COLUMN api_system_config."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config."createTime" IS '创建时间';


--
-- Name: COLUMN api_system_config.key; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.key IS '参数键名';


--
-- Name: COLUMN api_system_config.value; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.value IS '参数键值';


--
-- Name: COLUMN api_system_config."createBy_id"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config."createBy_id" IS '创建人';


--
-- Name: COLUMN api_system_config.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.name IS '参数名称';


--
-- Name: COLUMN api_system_config.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.params IS '参数';


--
-- Name: COLUMN api_system_config.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.remark IS '备注信息';


--
-- Name: COLUMN api_system_config."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config."searchValue" IS '查询';


--
-- Name: COLUMN api_system_config.type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.type IS '系统内置';


--
-- Name: COLUMN api_system_config.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.status IS '状态';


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
    "updateBy" character varying(256),
    dept_belong_id character varying(255),
    "updateTime" timestamp with time zone,
    "createTime" timestamp with time zone,
    name character varying(64) NOT NULL,
    sort integer NOT NULL,
    owner character varying(32),
    phone character varying(32),
    email character varying(32),
    status character varying(32) NOT NULL,
    params character varying(256),
    ancestors character varying(100),
    "searchValue" character varying(256),
    remark text,
    "createBy_id" bigint,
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
-- Name: COLUMN api_system_dept."updateBy"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept."updateBy" IS '修改人';


--
-- Name: COLUMN api_system_dept.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_dept."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept."updateTime" IS '修改时间';


--
-- Name: COLUMN api_system_dept."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept."createTime" IS '创建时间';


--
-- Name: COLUMN api_system_dept.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept.name IS '部门名称';


--
-- Name: COLUMN api_system_dept.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept.sort IS '显示排序';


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
-- Name: COLUMN api_system_dept.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept.status IS '状态';


--
-- Name: COLUMN api_system_dept.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept.params IS '参数';


--
-- Name: COLUMN api_system_dept.ancestors; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept.ancestors IS '参数';


--
-- Name: COLUMN api_system_dept."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept."searchValue" IS '查询';


--
-- Name: COLUMN api_system_dept.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept.remark IS '备注信息';


--
-- Name: COLUMN api_system_dept."createBy_id"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept."createBy_id" IS '创建人';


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
    "updateBy" character varying(256),
    dept_belong_id character varying(255),
    "updateTime" timestamp with time zone,
    "createTime" timestamp with time zone,
    type character varying(100) NOT NULL,
    css character varying(100),
    "default" boolean,
    label character varying(100),
    sort character varying(100),
    value character varying(100),
    "isDefault" character varying(100),
    classes character varying(100),
    remark text,
    status character varying(32) NOT NULL,
    "createBy_id" bigint,
    params character varying(256),
    "searchValue" character varying(256)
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
-- Name: COLUMN api_system_dict_data."updateBy"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data."updateBy" IS '修改人';


--
-- Name: COLUMN api_system_dict_data.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_dict_data."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data."updateTime" IS '修改时间';


--
-- Name: COLUMN api_system_dict_data."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data."createTime" IS '创建时间';


--
-- Name: COLUMN api_system_dict_data.type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data.type IS '类型';


--
-- Name: COLUMN api_system_dict_data.css; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data.css IS 'CSS';


--
-- Name: COLUMN api_system_dict_data."default"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data."default" IS '默认状态';


--
-- Name: COLUMN api_system_dict_data.label; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data.label IS '描述';


--
-- Name: COLUMN api_system_dict_data.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data.sort IS '排序';


--
-- Name: COLUMN api_system_dict_data.value; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data.value IS '值';


--
-- Name: COLUMN api_system_dict_data."isDefault"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data."isDefault" IS '是否默认';


--
-- Name: COLUMN api_system_dict_data.classes; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data.classes IS '类列表';


--
-- Name: COLUMN api_system_dict_data.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data.remark IS '备注信息';


--
-- Name: COLUMN api_system_dict_data.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data.status IS '状态';


--
-- Name: COLUMN api_system_dict_data."createBy_id"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data."createBy_id" IS '创建人';


--
-- Name: COLUMN api_system_dict_data.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data.params IS '参数';


--
-- Name: COLUMN api_system_dict_data."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data."searchValue" IS '查询';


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
    "updateBy" character varying(256),
    dept_belong_id character varying(255),
    "updateTime" timestamp with time zone,
    "createTime" timestamp with time zone,
    name character varying(100),
    type character varying(100) NOT NULL,
    params character varying(256),
    remark text,
    "searchValue" character varying(256),
    status character varying(32) NOT NULL,
    sort integer,
    "createBy_id" bigint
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
-- Name: COLUMN api_system_dict_type."updateBy"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type."updateBy" IS '修改人';


--
-- Name: COLUMN api_system_dict_type.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_dict_type."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type."updateTime" IS '修改时间';


--
-- Name: COLUMN api_system_dict_type."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type."createTime" IS '创建时间';


--
-- Name: COLUMN api_system_dict_type.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type.name IS '名称';


--
-- Name: COLUMN api_system_dict_type.type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type.type IS '类型';


--
-- Name: COLUMN api_system_dict_type.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type.params IS '参数';


--
-- Name: COLUMN api_system_dict_type.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type.remark IS '备注信息';


--
-- Name: COLUMN api_system_dict_type."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type."searchValue" IS '查询';


--
-- Name: COLUMN api_system_dict_type.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type.status IS '状态';


--
-- Name: COLUMN api_system_dict_type.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type.sort IS '排序';


--
-- Name: COLUMN api_system_dict_type."createBy_id"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type."createBy_id" IS '创建人';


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
    "updateBy" character varying(256),
    dept_belong_id character varying(255),
    "updateTime" timestamp with time zone,
    "createTime" timestamp with time zone,
    name character varying(50),
    url character varying(100) NOT NULL,
    md5sum character varying(36) NOT NULL,
    "createBy_id" bigint,
    remark text,
    status character varying(32) NOT NULL,
    params character varying(256),
    "searchValue" character varying(256)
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
-- Name: COLUMN api_system_file_list."updateBy"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_file_list."updateBy" IS '修改人';


--
-- Name: COLUMN api_system_file_list.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_file_list.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_file_list."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_file_list."updateTime" IS '修改时间';


--
-- Name: COLUMN api_system_file_list."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_file_list."createTime" IS '创建时间';


--
-- Name: COLUMN api_system_file_list.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_file_list.name IS '名称';


--
-- Name: COLUMN api_system_file_list.md5sum; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_file_list.md5sum IS '文件md5';


--
-- Name: COLUMN api_system_file_list."createBy_id"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_file_list."createBy_id" IS '创建人';


--
-- Name: COLUMN api_system_file_list.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_file_list.remark IS '备注信息';


--
-- Name: COLUMN api_system_file_list.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_file_list.status IS '状态';


--
-- Name: COLUMN api_system_file_list.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_file_list.params IS '参数';


--
-- Name: COLUMN api_system_file_list."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_file_list."searchValue" IS '查询';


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
    "updateBy" character varying(256),
    dept_belong_id character varying(255),
    "updateTime" timestamp with time zone,
    "createTime" timestamp with time zone,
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
    "createBy_id" bigint,
    remark text,
    status character varying(32) NOT NULL,
    params character varying(256),
    "searchValue" character varying(256)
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
-- Name: COLUMN api_system_login_log."updateBy"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log."updateBy" IS '修改人';


--
-- Name: COLUMN api_system_login_log.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_login_log."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log."updateTime" IS '修改时间';


--
-- Name: COLUMN api_system_login_log."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log."createTime" IS '创建时间';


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
-- Name: COLUMN api_system_login_log."createBy_id"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log."createBy_id" IS '创建人';


--
-- Name: COLUMN api_system_login_log.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log.remark IS '备注信息';


--
-- Name: COLUMN api_system_login_log.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log.status IS '状态';


--
-- Name: COLUMN api_system_login_log.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log.params IS '参数';


--
-- Name: COLUMN api_system_login_log."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log."searchValue" IS '查询';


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
    "updateBy" character varying(256),
    dept_belong_id character varying(255),
    "updateTime" timestamp with time zone,
    "createTime" timestamp with time zone,
    icon character varying(64),
    name character varying(64) NOT NULL,
    sort integer,
    type character varying(64) NOT NULL,
    link character varying(64),
    path character varying(128),
    component character varying(128),
    component_name character varying(50),
    status character varying(32) NOT NULL,
    cache character varying(32) NOT NULL,
    query character varying(64),
    perms character varying(128),
    params character varying(256),
    nesting boolean,
    redirect character varying(128),
    remark text,
    "createBy_id" bigint,
    parent_id bigint,
    visible character varying(64),
    "searchValue" character varying(256)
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
-- Name: COLUMN api_system_menu."updateBy"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu."updateBy" IS '修改人';


--
-- Name: COLUMN api_system_menu.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_menu."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu."updateTime" IS '修改时间';


--
-- Name: COLUMN api_system_menu."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu."createTime" IS '创建时间';


--
-- Name: COLUMN api_system_menu.icon; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.icon IS '菜单图标';


--
-- Name: COLUMN api_system_menu.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.name IS '菜单名称';


--
-- Name: COLUMN api_system_menu.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.sort IS '显示排序';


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
-- Name: COLUMN api_system_menu.component_name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.component_name IS '组件名称';


--
-- Name: COLUMN api_system_menu.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.status IS '状态';


--
-- Name: COLUMN api_system_menu.cache; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.cache IS '缓存状态';


--
-- Name: COLUMN api_system_menu.query; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.query IS '查询';


--
-- Name: COLUMN api_system_menu.perms; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.perms IS '权限标识';


--
-- Name: COLUMN api_system_menu.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.params IS '参数';


--
-- Name: COLUMN api_system_menu.nesting; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.nesting IS '是否嵌套';


--
-- Name: COLUMN api_system_menu.redirect; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.redirect IS '是否重定向';


--
-- Name: COLUMN api_system_menu.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.remark IS '备注信息';


--
-- Name: COLUMN api_system_menu."createBy_id"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu."createBy_id" IS '创建人';


--
-- Name: COLUMN api_system_menu.parent_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.parent_id IS '上级菜单';


--
-- Name: COLUMN api_system_menu.visible; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.visible IS '显示状态';


--
-- Name: COLUMN api_system_menu."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu."searchValue" IS '查询';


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
    "updateBy" character varying(256),
    dept_belong_id character varying(255),
    "updateTime" timestamp with time zone,
    "createTime" timestamp with time zone,
    "noticeTitle" character varying(64) NOT NULL,
    "noticeType" character varying(32) NOT NULL,
    status character varying(32) NOT NULL,
    "noticeContent" text,
    remark text,
    "createBy_id" bigint,
    params character varying(256),
    "searchValue" character varying(256)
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
-- Name: COLUMN api_system_notice."updateBy"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_notice."updateBy" IS '修改人';


--
-- Name: COLUMN api_system_notice.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_notice.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_notice."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_notice."updateTime" IS '修改时间';


--
-- Name: COLUMN api_system_notice."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_notice."createTime" IS '创建时间';


--
-- Name: COLUMN api_system_notice."noticeTitle"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_notice."noticeTitle" IS '公告标题';


--
-- Name: COLUMN api_system_notice."noticeType"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_notice."noticeType" IS '公告类型';


--
-- Name: COLUMN api_system_notice.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_notice.status IS '状态';


--
-- Name: COLUMN api_system_notice."noticeContent"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_notice."noticeContent" IS '公告内容';


--
-- Name: COLUMN api_system_notice.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_notice.remark IS '备注信息';


--
-- Name: COLUMN api_system_notice."createBy_id"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_notice."createBy_id" IS '创建人';


--
-- Name: COLUMN api_system_notice.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_notice.params IS '参数';


--
-- Name: COLUMN api_system_notice."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_notice."searchValue" IS '查询';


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
    "updateBy" character varying(256),
    dept_belong_id character varying(255),
    "updateTime" timestamp with time zone,
    "createTime" timestamp with time zone,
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
    status character varying(32) NOT NULL,
    "createBy_id" bigint,
    remark text,
    params character varying(256),
    "searchValue" character varying(256)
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
-- Name: COLUMN api_system_operation_log."updateBy"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log."updateBy" IS '修改人';


--
-- Name: COLUMN api_system_operation_log.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_operation_log."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log."updateTime" IS '修改时间';


--
-- Name: COLUMN api_system_operation_log."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log."createTime" IS '创建时间';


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
-- Name: COLUMN api_system_operation_log.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log.status IS '状态';


--
-- Name: COLUMN api_system_operation_log."createBy_id"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log."createBy_id" IS '创建人';


--
-- Name: COLUMN api_system_operation_log.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log.remark IS '备注信息';


--
-- Name: COLUMN api_system_operation_log.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log.params IS '参数';


--
-- Name: COLUMN api_system_operation_log."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log."searchValue" IS '查询';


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
    "updateBy" character varying(256),
    dept_belong_id character varying(255),
    "updateTime" timestamp with time zone,
    "createTime" timestamp with time zone,
    name character varying(64) NOT NULL,
    code character varying(32) NOT NULL,
    sort integer NOT NULL,
    status character varying(32) NOT NULL,
    remark text,
    "createBy_id" bigint,
    params character varying(256),
    "searchValue" character varying(256)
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
-- Name: COLUMN api_system_post."updateBy"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post."updateBy" IS '修改人';


--
-- Name: COLUMN api_system_post.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_post."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post."updateTime" IS '修改时间';


--
-- Name: COLUMN api_system_post."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post."createTime" IS '创建时间';


--
-- Name: COLUMN api_system_post.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post.name IS '岗位名称';


--
-- Name: COLUMN api_system_post.code; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post.code IS '岗位编码';


--
-- Name: COLUMN api_system_post.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post.sort IS '岗位顺序';


--
-- Name: COLUMN api_system_post.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post.status IS '状态';


--
-- Name: COLUMN api_system_post.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post.remark IS '备注信息';


--
-- Name: COLUMN api_system_post."createBy_id"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post."createBy_id" IS '创建人';


--
-- Name: COLUMN api_system_post.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post.params IS '参数';


--
-- Name: COLUMN api_system_post."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post."searchValue" IS '查询';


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
    "updateBy" character varying(256),
    dept_belong_id character varying(255),
    "updateTime" timestamp with time zone,
    "createTime" timestamp with time zone,
    name character varying(64) NOT NULL,
    key character varying(64) NOT NULL,
    sort integer NOT NULL,
    status character varying(32) NOT NULL,
    admin boolean NOT NULL,
    remark text,
    "createBy_id" bigint,
    del_flag character varying(32),
    dept_check_strictly boolean NOT NULL,
    menu_check_strictly boolean NOT NULL,
    "searchValue" character varying(256),
    data_scope integer NOT NULL,
    params character varying(256)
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
-- Name: COLUMN api_system_role."updateBy"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role."updateBy" IS '修改人';


--
-- Name: COLUMN api_system_role.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_role."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role."updateTime" IS '修改时间';


--
-- Name: COLUMN api_system_role."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role."createTime" IS '创建时间';


--
-- Name: COLUMN api_system_role.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.name IS '角色名称';


--
-- Name: COLUMN api_system_role.key; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.key IS '权限字符';


--
-- Name: COLUMN api_system_role.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.sort IS '角色顺序';


--
-- Name: COLUMN api_system_role.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.status IS '状态';


--
-- Name: COLUMN api_system_role.admin; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.admin IS '是否为admin';


--
-- Name: COLUMN api_system_role.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.remark IS '备注信息';


--
-- Name: COLUMN api_system_role."createBy_id"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role."createBy_id" IS '创建人';


--
-- Name: COLUMN api_system_role.del_flag; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.del_flag IS '删除标记';


--
-- Name: COLUMN api_system_role.dept_check_strictly; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.dept_check_strictly IS '是否父子联动';


--
-- Name: COLUMN api_system_role.menu_check_strictly; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.menu_check_strictly IS '是否父子联动';


--
-- Name: COLUMN api_system_role."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role."searchValue" IS '查询';


--
-- Name: COLUMN api_system_role.data_scope; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.data_scope IS '数据权限范围';


--
-- Name: COLUMN api_system_role.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.params IS '参数';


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
-- Name: api_system_role_menus_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_system_role_menus_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_system_role_menus_id_seq OWNER TO postgres;

--
-- Name: api_system_role_menus_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_system_role_menus_id_seq OWNED BY public.api_system_role_menu.id;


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
    "updateBy" character varying(256),
    dept_belong_id character varying(255),
    "updateTime" timestamp with time zone,
    "createTime" timestamp with time zone,
    username character varying(150) NOT NULL,
    email character varying(255),
    mobile character varying(255),
    avatar character varying(255),
    name character varying(40) NOT NULL,
    gender character varying(32) NOT NULL,
    remark text,
    "createBy_id" bigint,
    dept_id bigint,
    status character varying(32) NOT NULL,
    params character varying(256),
    "searchValue" character varying(256)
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
-- Name: COLUMN api_system_users."updateBy"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users."updateBy" IS '修改人';


--
-- Name: COLUMN api_system_users.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_users."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users."updateTime" IS '修改时间';


--
-- Name: COLUMN api_system_users."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users."createTime" IS '创建时间';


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
-- Name: COLUMN api_system_users.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.remark IS '备注信息';


--
-- Name: COLUMN api_system_users."createBy_id"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users."createBy_id" IS '创建人';


--
-- Name: COLUMN api_system_users.dept_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.dept_id IS '关联部门';


--
-- Name: COLUMN api_system_users.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.status IS '状态';


--
-- Name: COLUMN api_system_users.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.params IS '参数';


--
-- Name: COLUMN api_system_users."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users."searchValue" IS '查询';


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
    "updateBy" character varying(256),
    dept_belong_id character varying(255),
    "updateTime" timestamp with time zone,
    "createTime" timestamp with time zone,
    url character varying(200) NOT NULL,
    method integer,
    enable_datasource boolean NOT NULL,
    "createBy_id" bigint,
    remark text,
    status character varying(32) NOT NULL,
    params character varying(256),
    "searchValue" character varying(256)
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
-- Name: COLUMN api_system_white_list."updateBy"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_white_list."updateBy" IS '修改人';


--
-- Name: COLUMN api_system_white_list.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_white_list.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_white_list."updateTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_white_list."updateTime" IS '修改时间';


--
-- Name: COLUMN api_system_white_list."createTime"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_white_list."createTime" IS '创建时间';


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
-- Name: COLUMN api_system_white_list."createBy_id"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_white_list."createBy_id" IS '创建人';


--
-- Name: COLUMN api_system_white_list.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_white_list.remark IS '备注信息';


--
-- Name: COLUMN api_system_white_list.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_white_list.status IS '状态';


--
-- Name: COLUMN api_system_white_list.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_white_list.params IS '参数';


--
-- Name: COLUMN api_system_white_list."searchValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_white_list."searchValue" IS '查询';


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
-- Name: api_monitor_job id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_monitor_job ALTER COLUMN id SET DEFAULT nextval('public.api_monitor_job_id_seq'::regclass);


--
-- Name: api_monitor_job_log id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_monitor_job_log ALTER COLUMN id SET DEFAULT nextval('public.api_monitor_job_log_id_seq'::regclass);


--
-- Name: api_monitor_online id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_monitor_online ALTER COLUMN id SET DEFAULT nextval('public.api_monitor_online_id_seq'::regclass);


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

ALTER TABLE ONLY public.api_system_role_menu ALTER COLUMN id SET DEFAULT nextval('public.api_system_role_menus_id_seq'::regclass);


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
-- Data for Name: api_monitor_job; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_monitor_job (id, "updateBy", dept_belong_id, "updateTime", "createTime", concurrent, "cronExpression", "invokeTarget", "group", "misfirePolicy", status, "nextValidTime", "createBy_id", remark, params, "searchValue", name) FROM stdin;
4	1	\N	2022-07-30 17:57:16.239544+08	2022-07-30 17:57:16.239544+08	1	a	a	DEFAULT	1	0	2022-07-30 17:57:16.239544+08	1	\N	\N	\N	a
\.


--
-- Data for Name: api_monitor_job_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_monitor_job_log (id, "createTime", "updateTime", "updateBy", dept_belong_id, status, "searchValue", params, remark, "createBy_id", job_id) FROM stdin;
\.


--
-- Data for Name: api_monitor_online; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_monitor_online (id, "updateBy", dept_belong_id, "updateTime", "createTime", browser, os, ipaddr, location, "createBy_id", remark, status, params, "searchValue") FROM stdin;
\.


--
-- Data for Name: api_system_config; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_config (id, "updateBy", dept_belong_id, "updateTime", "createTime", key, value, "createBy_id", name, params, remark, "searchValue", type, status) FROM stdin;
1	1	\N	2022-07-11 15:26:54.199293+08	2022-07-11 15:26:54.199293+08	sys.index.skinName	skin-blue	1	主框架页-默认皮肤样式名称	{}	蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow	\N	Y	0
2	1	\N	2022-07-11 15:37:33.934362+08	2022-07-11 15:37:33.934362+08	sys.user.initPassword	123456	1	用户管理-账号初始密码	{}	初始化密码 123456	\N	Y	0
3	1	\N	2022-07-11 15:38:14.886549+08	2022-07-11 15:38:14.886549+08	sys.index.sideTheme	theme-dark	1	主框架页-侧边栏主题	{}	深色主题theme-dark，浅色主题theme-light	\N	Y	0
4	1	\N	2022-07-11 15:38:58.71737+08	2022-07-11 15:38:58.71737+08	sys.account.captchaOnOff	true	1	账号自助-验证码开关	{}	是否开启验证码功能（true开启，false关闭）	\N	Y	0
5	1	\N	2022-07-11 15:39:29.358688+08	2022-07-11 15:39:29.358688+08	sys.account.registerUser	false	1	账号自助-是否开启用户注册功能	{}	是否开启注册用户功能（true开启，false关闭）	\N	Y	0
\.


--
-- Data for Name: api_system_dept; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_dept (id, "updateBy", dept_belong_id, "updateTime", "createTime", name, sort, owner, phone, email, status, params, ancestors, "searchValue", remark, "createBy_id", parent_id) FROM stdin;
1	\N	\N	\N	2022-06-25 10:08:32+08	若依科技	0	\N	15888888888	ry@qq.com	0	{}	\N	\N	\N	1	\N
2	1	2	2022-07-11 15:48:59.210565+08	2022-07-11 15:48:59.203584+08	深圳总公司	1	\N	15888888888	ry@qq.com	0	{}	\N	\N	\N	1	1
3	1	3	2022-07-11 15:49:38.917732+08	2022-07-11 15:49:38.914741+08	长沙分公司	2	\N	15888888888	ry@qq.com	0	{}	\N	\N	\N	1	1
4	1	4	2022-07-11 15:50:18.625395+08	2022-07-11 15:50:18.623522+08	研发部门	1	\N	15888888888	ry@qq.com	0	{}	\N	\N	\N	1	2
5	1	5	2022-07-11 15:51:28.188367+08	2022-07-11 15:51:28.186371+08	市场部门	2	\N	15888888888	ry@qq.com	0	{}	\N	\N	\N	1	2
6	1	6	2022-07-11 15:52:03.655263+08	2022-07-11 15:52:03.653267+08	测试部门	3	\N	15888888888	ry@qq.com	0	{}	\N	\N	\N	1	2
7	1	7	2022-07-11 15:52:32.554891+08	2022-07-11 15:52:32.553394+08	财务部门	4	\N	15888888888	ry@qq.com	0	{}	\N	\N	\N	1	2
8	1	8	2022-07-11 15:53:05.163254+08	2022-07-11 15:53:05.160261+08	运维部门	5	\N	15888888888	ry@qq.com	0	{}	\N	\N	\N	1	2
9	1	9	2022-07-11 15:53:35.64884+08	2022-07-11 15:53:35.64784+08	市场部门	1	\N	15888888888	ry@qq.com	0	{}	\N	\N	\N	1	3
10	1	10	2022-07-11 15:54:05.837717+08	2022-07-11 15:54:05.836717+08	财务部门	2	\N	15888888888	ry@qq.com	0	{}	\N	\N	\N	1	3
\.


--
-- Data for Name: api_system_dict_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_dict_data (id, "updateBy", dept_belong_id, "updateTime", "createTime", type, css, "default", label, sort, value, "isDefault", classes, remark, status, "createBy_id", params, "searchValue") FROM stdin;
1	1	\N	2022-07-11 09:55:01.38098+08	2022-07-11 09:55:01.38098+08	sys_user_sex	\N	t	男	1	0	\N	default	性别男	0	1	{}	\N
2	1	\N	2022-07-11 09:55:32.139542+08	2022-07-11 09:55:32.139542+08	sys_user_sex	\N	t	女	2	1	\N	default	性别女	0	1	{}	\N
3	1	\N	2022-07-11 09:56:14.808194+08	2022-07-11 09:56:14.808194+08	sys_user_sex	\N	t	未知	3	2	\N	default	性别未知	0	1	{}	\N
25	1	\N	2022-07-11 14:12:47.565112+08	2022-07-11 14:12:47.565112+08	sys_oper_type	\N	t	生成代码	8	8	\N	warning	生成操作	0	1	{}	\N
4	1	\N	2022-07-11 10:55:11.708699+08	2022-07-11 09:58:39.339389+08	sys_show_hide	\N	t	显示	1	0	\N	primary	显示菜单	0	1	{}	\N
5	1	\N	2022-07-11 10:56:59.083702+08	2022-07-11 10:37:49.275055+08	sys_show_hide	\N	t	隐藏	2	1	\N	danger	隐藏菜单	0	1	{}	\N
26	1	\N	2022-07-11 14:13:13.831107+08	2022-07-11 14:13:13.831107+08	sys_oper_type	\N	t	清空数据	9	9	\N	danger	清空操作	0	1	{}	\N
6	1	\N	2022-07-11 10:58:23.927202+08	2022-07-11 10:58:23.927202+08	sys_normal_disable	\N	t	正常	1	0	\N	primary	正常状态	0	1	{}	\N
7	1	\N	2022-07-11 10:58:58.61685+08	2022-07-11 10:58:58.61685+08	sys_normal_disable	\N	t	停用	2	1	\N	danger	停用状态	0	1	{}	\N
8	1	\N	2022-07-11 11:00:38.867663+08	2022-07-11 11:00:38.867663+08	sys_job_status	\N	t	正常	1	0	\N	primary	正常状态	0	1	{}	\N
9	1	\N	2022-07-11 11:02:14.971947+08	2022-07-11 11:01:20.647516+08	sys_job_status	\N	t	停止	2	1	\N	danger	停止状态	0	1	{}	\N
10	1	\N	2022-07-11 11:05:17.4676+08	2022-07-11 11:03:50.907083+08	sys_job_group	\N	t	默认	1	DEFAULT	\N	default	默认分组	0	1	{}	\N
11	1	\N	2022-07-11 11:05:07.49098+08	2022-07-11 11:05:07.49098+08	sys_job_group	\N	t	系统	2	SYSTEM	\N	default	系统分组	0	1	{}	\N
14	1	\N	2022-07-11 11:23:17.164623+08	2022-07-11 11:21:45.381778+08	sys_notice_type	\N	t	通知	1	0	\N	warning	通知	0	1	{}	\N
15	1	\N	2022-07-11 11:22:53.699903+08	2022-07-11 11:22:53.699903+08	sys_notice_type	\N	t	公告	2	1	\N	success	公告	0	1	{}	\N
16	1	\N	2022-07-11 11:24:36.526069+08	2022-07-11 11:24:36.526069+08	sys_notice_status	\N	t	正常	1	0	\N	primary	正常状态	0	1	{}	\N
17	1	\N	2022-07-11 11:25:32.578252+08	2022-07-11 11:25:32.578252+08	sys_notice_status	\N	t	关闭	2	1	\N	danger	关闭状态	0	1	{}	\N
12	1	\N	2022-07-11 14:08:32.731253+08	2022-07-11 11:18:55.808624+08	sys_yes_no	\N	t	是	1	Y	\N	primary	系统默认是	0	1	{}	\N
13	1	\N	2022-07-11 14:08:42.959927+08	2022-07-11 11:19:51.078141+08	sys_yes_no	\N	t	否	2	N	\N	danger	系统默认否	0	1	{}	\N
22	1	\N	2022-07-11 14:10:51.785045+08	2022-07-11 14:10:51.785045+08	sys_oper_type	\N	t	导出	5	5	\N	warning	导出操作	0	1	{}	\N
18	1	\N	2022-07-11 14:11:04.688013+08	2022-07-11 11:27:55.89457+08	sys_oper_type		t	新增	1	1	\N	info	新增操作	0	1	{}	\N
19	1	\N	2022-07-11 14:11:15.662917+08	2022-07-11 11:27:55.89457+08	sys_oper_type		t	修改	2	2	\N	info	修改操作	0	1	{}	\N
20	1	\N	2022-07-11 14:11:20.17255+08	2022-07-11 11:27:55.89457+08	sys_oper_type		t	删除	3	3	\N	danger	删除操作	0	1	{}	\N
21	1	\N	2022-07-11 14:11:24.128504+08	2022-07-11 11:27:55.89457+08	sys_oper_type		t	授权	4	4	\N	primary	授权操作	0	1	{}	\N
23	1	\N	2022-07-11 14:11:50.863729+08	2022-07-11 14:11:50.863729+08	sys_oper_type	\N	t	导入	6	6	\N	warning	导入操作	0	1	{}	\N
24	1	\N	2022-07-11 14:12:15.758389+08	2022-07-11 14:12:15.758389+08	sys_oper_type	\N	t	强退	7	7	\N	danger	强退操作	0	1	{}	\N
\.


--
-- Data for Name: api_system_dict_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_dict_type (id, "updateBy", dept_belong_id, "updateTime", "createTime", name, type, params, remark, "searchValue", status, sort, "createBy_id") FROM stdin;
10	\N	1	\N	2022-06-25 10:10:07+08	系统状态	sys_common_status	{}	系统状态列表	\N	0	10	1
9	\N	1	\N	2022-06-25 10:10:07+08	操作类型	sys_oper_type	{}	操作类型列表	\N	0	9	1
8	\N	1	\N	2022-06-25 10:10:07+08	通知状态	sys_notice_status	{}	通知状态列表	\N	0	8	1
7	\N	1	\N	2022-06-25 10:10:07+08	通知类型	sys_notice_type	{}	通知类型列表	\N	0	7	1
6	\N	1	\N	2022-06-25 10:10:07+08	系统是否	sys_yes_no	{}	系统是否列表	\N	0	6	1
5	\N	1	\N	2022-06-25 10:10:07+08	任务分组	sys_job_group	{}	任务分组列表	\N	0	5	1
4	\N	1	\N	2022-06-25 10:10:07+08	任务状态	sys_job_status	{}	任务状态列表	\N	0	4	1
3	\N	1	\N	2022-06-25 10:10:07+08	系统开关	sys_normal_disable	{}	系统开关列表	\N	0	3	1
2	\N	1	\N	2022-06-25 10:10:07+08	菜单状态	sys_show_hide	{}	菜单状态列表	\N	0	2	1
1	\N	1	\N	2022-06-25 10:10:07+08	用户性别	sys_user_sex	{}	用户性别列表	\N	0	1	1
\.


--
-- Data for Name: api_system_file_list; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_file_list (id, "updateBy", dept_belong_id, "updateTime", "createTime", name, url, md5sum, "createBy_id", remark, status, params, "searchValue") FROM stdin;
\.


--
-- Data for Name: api_system_login_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_login_log (id, "updateBy", dept_belong_id, "updateTime", "createTime", username, ip, agent, browser, os, continent, country, province, city, district, isp, area_code, country_english, country_code, longitude, latitude, login_type, "createBy_id", remark, status, params, "searchValue") FROM stdin;
177	\N	\N	2022-07-30 10:31:57.069193+08	2022-07-30 10:31:57.069193+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	\N	\N
1	\N	\N	2022-07-08 13:51:30.907048+08	2022-07-08 13:51:30.907048+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
2	\N	\N	2022-07-08 17:52:58.732493+08	2022-07-08 17:52:58.733489+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
3	\N	\N	2022-07-11 09:30:17.611686+08	2022-07-11 09:30:17.611686+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	1	\N	0	{}	\N
4	\N	\N	2022-07-11 13:55:23.487538+08	2022-07-11 13:55:23.488535+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
5	\N	\N	2022-07-11 14:06:38.11185+08	2022-07-11 14:06:38.11185+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
6	\N	\N	2022-07-11 18:36:36.797463+08	2022-07-11 18:36:36.797463+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
7	\N	\N	2022-07-11 18:36:53.494141+08	2022-07-11 18:36:53.494141+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
8	\N	\N	2022-07-12 10:47:12.645516+08	2022-07-12 10:47:12.645516+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
9	\N	\N	2022-07-12 13:55:40.150076+08	2022-07-12 13:55:40.150076+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
10	\N	\N	2022-07-12 16:42:43.528884+08	2022-07-12 16:42:43.528884+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
11	\N	\N	2022-07-12 18:14:05.775708+08	2022-07-12 18:14:05.775708+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
12	\N	\N	2022-07-13 11:46:00.265486+08	2022-07-13 11:46:00.265486+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
13	\N	\N	2022-07-13 14:15:50.960946+08	2022-07-13 14:15:50.960946+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
14	\N	\N	2022-07-13 14:16:30.260058+08	2022-07-13 14:16:30.260058+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
15	\N	\N	2022-07-13 16:18:20.667643+08	2022-07-13 16:18:20.667643+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
16	\N	\N	2022-07-13 16:28:26.930208+08	2022-07-13 16:28:26.930208+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
17	\N	\N	2022-07-13 18:19:38.223543+08	2022-07-13 18:19:38.223543+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
18	\N	\N	2022-07-14 10:37:40.870743+08	2022-07-14 10:37:40.870743+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
19	\N	\N	2022-07-14 11:22:37.612074+08	2022-07-14 11:22:37.612074+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
20	\N	\N	2022-07-14 13:58:37.818496+08	2022-07-14 13:58:37.818496+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
21	\N	\N	2022-07-14 16:05:04.878159+08	2022-07-14 16:05:04.878159+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
22	\N	\N	2022-07-14 17:09:58.332146+08	2022-07-14 17:09:58.332146+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
23	\N	\N	2022-07-14 17:35:08.345195+08	2022-07-14 17:35:08.345195+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
24	\N	\N	2022-07-14 17:41:24.745444+08	2022-07-14 17:41:24.745444+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
25	\N	\N	2022-07-15 14:27:24.485556+08	2022-07-15 14:27:24.485556+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
26	\N	\N	2022-07-15 16:32:31.328951+08	2022-07-15 16:32:31.328951+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
27	\N	\N	2022-07-15 17:34:07.946967+08	2022-07-15 17:34:07.946967+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
28	\N	\N	2022-07-15 17:48:10.346725+08	2022-07-15 17:48:10.346725+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
29	\N	\N	2022-07-18 08:26:10.543393+08	2022-07-18 08:26:10.543393+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
30	\N	\N	2022-07-18 09:48:41.614197+08	2022-07-18 09:48:41.614197+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.5060	Chrome 103.0.5060	Windows 10		保留										1	1	\N	0	{}	\N
31	\N	\N	2022-07-18 13:33:31.685185+08	2022-07-18 13:33:31.685185+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.5060	Chrome 103.0.5060	Windows 10		保留										1	1	\N	0	{}	\N
32	\N	\N	2022-07-18 13:41:49.772825+08	2022-07-18 13:41:49.772825+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
33	\N	\N	2022-07-18 14:32:44.703948+08	2022-07-18 14:32:44.703948+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
34	\N	\N	2022-07-18 15:52:50.920517+08	2022-07-18 15:52:50.920517+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
35	\N	\N	2022-07-19 13:14:03.441555+08	2022-07-19 13:14:03.441555+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
36	\N	\N	2022-07-19 13:16:16.123515+08	2022-07-19 13:16:16.123515+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
37	\N	1	2022-07-19 15:11:08.424569+08	2022-07-19 15:11:08.424569+08	admin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	2	\N	0	{}	\N
38	\N	\N	2022-07-19 15:11:39.661279+08	2022-07-19 15:11:39.661279+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
39	\N	\N	2022-07-19 15:35:40.596889+08	2022-07-19 15:35:40.596889+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
40	\N	\N	2022-07-19 15:37:33.226419+08	2022-07-19 15:37:33.226419+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
41	\N	\N	2022-07-19 15:42:24.791051+08	2022-07-19 15:42:24.791051+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
42	\N	\N	2022-07-19 15:48:08.435754+08	2022-07-19 15:48:08.435754+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
43	\N	\N	2022-07-19 17:49:10.448276+08	2022-07-19 17:49:10.448276+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
44	\N	\N	2022-07-20 11:31:38.576011+08	2022-07-20 11:31:38.576011+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
45	\N	\N	2022-07-20 14:39:05.645124+08	2022-07-20 14:39:05.645124+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
46	\N	\N	2022-07-20 15:59:25.674013+08	2022-07-20 15:59:25.674013+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
47	\N	\N	2022-07-20 16:08:51.077212+08	2022-07-20 16:08:51.077212+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
48	\N	\N	2022-07-20 17:34:06.856285+08	2022-07-20 17:34:06.856285+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
49	\N	\N	2022-07-21 13:23:50.424416+08	2022-07-21 13:23:50.424416+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
50	\N	\N	2022-07-21 15:28:41.92801+08	2022-07-21 15:28:41.92801+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
51	\N	\N	2022-07-21 16:13:49.803873+08	2022-07-21 16:13:49.803873+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
52	\N	\N	2022-07-21 18:23:54.090994+08	2022-07-21 18:23:54.090994+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
53	\N	\N	2022-07-22 09:44:47.612192+08	2022-07-22 09:44:47.612192+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
54	\N	\N	2022-07-22 13:53:08.374294+08	2022-07-22 13:53:08.374294+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
55	\N	\N	2022-07-22 14:56:26.48702+08	2022-07-22 14:56:26.48702+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
56	\N	\N	2022-07-22 16:16:15.668201+08	2022-07-22 16:16:15.668201+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
57	\N	\N	2022-07-25 08:07:06.506366+08	2022-07-25 08:07:06.506366+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
58	\N	\N	2022-07-25 08:15:13.389745+08	2022-07-25 08:15:13.389745+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
59	\N	\N	2022-07-25 09:38:45.562731+08	2022-07-25 09:38:45.562731+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
60	\N	\N	2022-07-25 10:10:25.137999+08	2022-07-25 10:10:25.137999+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
61	\N	\N	2022-07-25 15:42:25.060322+08	2022-07-25 15:42:25.060322+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
62	\N	\N	2022-07-26 08:37:34.179081+08	2022-07-26 08:37:34.179081+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
63	\N	\N	2022-07-26 10:42:21.361951+08	2022-07-26 10:42:21.361951+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
64	\N	\N	2022-07-26 13:36:28.554124+08	2022-07-26 13:36:28.554124+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
65	\N	\N	2022-07-26 14:22:19.239516+08	2022-07-26 14:22:19.239516+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
66	\N	6	2022-07-26 14:23:26.894957+08	2022-07-26 14:23:26.894957+08	admin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	2	\N	0	{}	\N
67	\N	\N	2022-07-26 14:30:17.901855+08	2022-07-26 14:30:17.901855+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
68	\N	6	2022-07-26 14:31:16.27048+08	2022-07-26 14:31:16.27048+08	admin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	2	\N	0	{}	\N
69	\N	\N	2022-07-26 19:37:26.350676+08	2022-07-26 19:37:26.350676+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
70	\N	\N	2022-07-26 19:37:57.763218+08	2022-07-26 19:37:57.763218+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
71	\N	\N	2022-07-26 19:59:11.791362+08	2022-07-26 19:59:11.791362+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
72	\N	\N	2022-07-26 21:01:11.704657+08	2022-07-26 21:01:11.704657+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
73	\N	\N	2022-07-27 10:56:32.478401+08	2022-07-27 10:56:32.478401+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
74	\N	\N	2022-07-27 11:23:24.472797+08	2022-07-27 11:23:24.472797+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
75	\N	\N	2022-07-27 11:27:37.580097+08	2022-07-27 11:27:37.580097+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
76	\N	\N	2022-07-27 11:29:46.436654+08	2022-07-27 11:29:46.436654+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
77	\N	\N	2022-07-27 11:30:08.284346+08	2022-07-27 11:30:08.285343+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
78	\N	\N	2022-07-27 11:35:38.243748+08	2022-07-27 11:35:38.243748+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
79	\N	\N	2022-07-27 11:36:22.152241+08	2022-07-27 11:36:22.152241+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
80	\N	\N	2022-07-27 11:37:31.285353+08	2022-07-27 11:37:31.285353+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
81	\N	\N	2022-07-27 13:45:49.976284+08	2022-07-27 13:45:49.976284+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
82	\N	\N	2022-07-27 13:47:33.131241+08	2022-07-27 13:47:33.131241+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
83	\N	\N	2022-07-27 13:51:01.0883+08	2022-07-27 13:51:01.105255+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
84	\N	\N	2022-07-27 14:10:06.035319+08	2022-07-27 14:10:06.035319+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
85	\N	\N	2022-07-27 14:15:25.465532+08	2022-07-27 14:15:25.465532+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
86	\N	\N	2022-07-27 14:16:14.788742+08	2022-07-27 14:16:14.788742+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
87	\N	\N	2022-07-27 14:18:09.319514+08	2022-07-27 14:18:09.319514+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
88	\N	\N	2022-07-27 14:19:16.649016+08	2022-07-27 14:19:16.649016+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
89	\N	\N	2022-07-27 14:24:26.052441+08	2022-07-27 14:24:26.052441+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
90	\N	\N	2022-07-27 14:24:39.917111+08	2022-07-27 14:24:39.917111+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
91	\N	\N	2022-07-27 16:04:20.444158+08	2022-07-27 16:04:20.444158+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
92	\N	\N	2022-07-27 16:05:11.927472+08	2022-07-27 16:05:11.927472+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
93	\N	\N	2022-07-27 16:05:18.555947+08	2022-07-27 16:05:18.555947+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
94	\N	\N	2022-07-27 16:07:14.483462+08	2022-07-27 16:07:14.483462+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
95	\N	\N	2022-07-27 16:07:38.33546+08	2022-07-27 16:07:38.33546+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
96	\N	\N	2022-07-27 16:08:33.190258+08	2022-07-27 16:08:33.190258+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
97	\N	\N	2022-07-27 16:09:32.900761+08	2022-07-27 16:09:32.900761+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
98	\N	\N	2022-07-27 16:16:58.00677+08	2022-07-27 16:16:58.00677+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
99	\N	\N	2022-07-27 16:19:20.063111+08	2022-07-27 16:19:20.063111+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
100	\N	\N	2022-07-27 17:36:25.150954+08	2022-07-27 17:36:25.150954+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
101	\N	\N	2022-07-27 18:46:41.441724+08	2022-07-27 18:46:41.441724+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
102	\N	\N	2022-07-27 18:52:04.620145+08	2022-07-27 18:52:04.620145+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
103	\N	\N	2022-07-27 18:59:39.331428+08	2022-07-27 18:59:39.331428+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
104	\N	\N	2022-07-27 19:15:04.50427+08	2022-07-27 19:15:04.50427+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
105	\N	\N	2022-07-27 20:12:00.864168+08	2022-07-27 20:12:00.864168+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
106	\N	\N	2022-07-27 20:14:23.748645+08	2022-07-27 20:14:23.748645+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
107	\N	\N	2022-07-27 20:14:53.944329+08	2022-07-27 20:14:53.944329+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
108	\N	\N	2022-07-28 09:16:23.109573+08	2022-07-28 09:16:23.109573+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
109	\N	\N	2022-07-28 09:27:32.464757+08	2022-07-28 09:27:32.464757+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
110	\N	\N	2022-07-28 09:27:47.501747+08	2022-07-28 09:27:47.501747+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
111	\N	\N	2022-07-28 09:35:05.48396+08	2022-07-28 09:35:05.48396+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
112	\N	\N	2022-07-28 09:35:29.098835+08	2022-07-28 09:35:29.098835+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
113	\N	\N	2022-07-28 09:36:31.818669+08	2022-07-28 09:36:31.818669+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
114	\N	\N	2022-07-28 09:44:10.40936+08	2022-07-28 09:44:10.40936+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
115	\N	\N	2022-07-28 09:53:16.215668+08	2022-07-28 09:53:16.215668+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
116	\N	\N	2022-07-28 09:53:40.635001+08	2022-07-28 09:53:40.635973+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
117	\N	\N	2022-07-28 09:56:24.543478+08	2022-07-28 09:56:24.544476+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
118	\N	\N	2022-07-28 09:59:02.400695+08	2022-07-28 09:59:02.400695+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
119	\N	6	2022-07-28 10:01:22.477915+08	2022-07-28 10:01:22.477915+08	admin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	2	\N	0	{}	\N
120	\N	\N	2022-07-28 10:16:11.775205+08	2022-07-28 10:16:11.775205+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
121	\N	\N	2022-07-28 10:19:13.308475+08	2022-07-28 10:19:13.308475+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
122	\N	6	2022-07-28 10:19:27.432145+08	2022-07-28 10:19:27.432145+08	admin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	2	\N	0	{}	\N
123	\N	\N	2022-07-28 10:22:02.218474+08	2022-07-28 10:22:02.218474+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
124	\N	\N	2022-07-28 10:32:59.026498+08	2022-07-28 10:32:59.026498+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
125	\N	6	2022-07-28 10:33:18.359387+08	2022-07-28 10:33:18.359387+08	admin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	2	\N	0	{}	\N
126	\N	6	2022-07-28 10:33:39.305539+08	2022-07-28 10:33:39.305539+08	admin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	2	\N	0	{}	\N
127	\N	6	2022-07-28 10:34:06.37408+08	2022-07-28 10:34:06.37408+08	admin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	2	\N	0	{}	\N
128	\N	6	2022-07-28 10:36:51.657795+08	2022-07-28 10:36:51.657795+08	admin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	2	\N	0	{}	\N
129	\N	6	2022-07-28 10:38:01.147933+08	2022-07-28 10:38:01.147933+08	admin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	2	\N	0	{}	\N
130	\N	\N	2022-07-28 10:39:22.553438+08	2022-07-28 10:39:22.553438+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
131	\N	\N	2022-07-28 10:40:49.508983+08	2022-07-28 10:40:49.508983+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
132	\N	\N	2022-07-28 10:43:25.617968+08	2022-07-28 10:43:25.617968+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
133	\N	6	2022-07-28 10:51:01.160273+08	2022-07-28 10:51:01.160273+08	admin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	2	\N	0	{}	\N
134	\N	\N	2022-07-28 11:12:50.46902+08	2022-07-28 11:12:50.46902+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
135	\N	6	2022-07-28 11:14:52.49973+08	2022-07-28 11:14:52.49973+08	admin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	2	\N	0	{}	\N
136	\N	6	2022-07-28 11:16:29.023576+08	2022-07-28 11:16:29.023576+08	admin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	2	\N	0	{}	\N
137	\N	\N	2022-07-28 11:19:59.908448+08	2022-07-28 11:19:59.908448+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
138	\N	6	2022-07-28 11:24:12.109133+08	2022-07-28 11:24:12.109133+08	admin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	2	\N	0	{}	\N
139	\N	\N	2022-07-28 11:25:27.683718+08	2022-07-28 11:25:27.684714+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
140	\N	\N	2022-07-28 11:32:20.166154+08	2022-07-28 11:32:20.166154+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
141	\N	6	2022-07-28 11:48:56.313428+08	2022-07-28 11:48:56.313428+08	admin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	2	\N	0	{}	\N
142	\N	\N	2022-07-28 11:50:54.375107+08	2022-07-28 11:50:54.375107+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
143	\N	6	2022-07-28 11:54:08.569409+08	2022-07-28 11:54:08.569409+08	admin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	2	\N	0	{}	\N
144	\N	\N	2022-07-28 14:36:05.296206+08	2022-07-28 14:36:05.296206+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
145	\N	\N	2022-07-28 14:38:10.129674+08	2022-07-28 14:38:10.129674+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
146	\N	\N	2022-07-28 14:40:10.888951+08	2022-07-28 14:40:10.888951+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
147	\N	6	2022-07-28 14:40:28.996049+08	2022-07-28 14:40:28.996049+08	admin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	2	\N	0	{}	\N
148	\N	\N	2022-07-28 15:45:42.13223+08	2022-07-28 15:45:42.13223+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
149	\N	\N	2022-07-28 15:45:57.122604+08	2022-07-28 15:45:57.122604+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
150	\N	6	2022-07-28 15:46:17.242733+08	2022-07-28 15:46:17.242733+08	admin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	2	\N	0	{}	\N
151	\N	\N	2022-07-28 15:50:41.915555+08	2022-07-28 15:50:41.915555+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
152	\N	\N	2022-07-28 15:50:52.980175+08	2022-07-28 15:50:52.980175+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
153	\N	\N	2022-07-28 15:51:15.294622+08	2022-07-28 15:51:15.294622+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
154	\N	6	2022-07-28 15:51:32.261047+08	2022-07-28 15:51:32.261047+08	admin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	2	\N	0	{}	\N
155	\N	\N	2022-07-28 15:54:58.850056+08	2022-07-28 15:54:58.850056+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
156	\N	\N	2022-07-28 15:55:36.451578+08	2022-07-28 15:55:36.451578+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
157	\N	\N	2022-07-28 16:01:36.775105+08	2022-07-28 16:01:36.775105+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
158	\N	6	2022-07-28 16:01:50.358302+08	2022-07-28 16:01:50.358302+08	admin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	2	\N	0	{}	\N
159	\N	\N	2022-07-28 16:07:24.547096+08	2022-07-28 16:07:24.547096+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
160	\N	6	2022-07-28 16:07:37.737331+08	2022-07-28 16:07:37.737331+08	admin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	2	\N	0	{}	\N
161	\N	\N	2022-07-28 16:15:06.08776+08	2022-07-28 16:15:06.08776+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
162	\N	\N	2022-07-28 16:19:06.87061+08	2022-07-28 16:19:06.87061+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1	\N	0	{}	\N
163	\N	6	2022-07-28 16:19:20.237757+08	2022-07-28 16:19:20.237757+08	admin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	2	\N	0	{}	\N
164	\N	\N	2022-07-28 16:23:40.748566+08	2022-07-28 16:23:40.74956+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
165	\N	\N	2022-07-28 17:05:29.79579+08	2022-07-28 17:05:29.79579+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
166	\N	6	2022-07-28 17:05:49.868185+08	2022-07-28 17:05:49.868185+08	admin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	2	\N	0	{}	\N
167	\N	\N	2022-07-28 17:10:03.802356+08	2022-07-28 17:10:03.802356+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
168	\N	\N	2022-07-28 17:16:36.168412+08	2022-07-28 17:16:36.168412+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
169	\N	\N	2022-07-28 17:27:36.557725+08	2022-07-28 17:27:36.557725+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
170	\N	\N	2022-07-28 18:02:10.931032+08	2022-07-28 18:02:10.931032+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
171	\N	\N	2022-07-28 20:16:22.798075+08	2022-07-28 20:16:22.798075+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
172	\N	\N	2022-07-28 20:26:24.08296+08	2022-07-28 20:26:24.08296+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
173	\N	\N	2022-07-28 20:35:24.911719+08	2022-07-28 20:35:24.911719+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
174	\N	\N	2022-07-30 10:08:42.626924+08	2022-07-30 10:08:42.626924+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
175	\N	\N	2022-07-30 10:17:20.475457+08	2022-07-30 10:17:20.475457+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
176	\N	\N	2022-07-30 10:26:45.054398+08	2022-07-30 10:26:45.054398+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	{}	\N
178	\N	\N	2022-07-30 10:42:44.900533+08	2022-07-30 10:42:44.900533+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	\N	\N
179	\N	\N	2022-07-30 10:50:33.303948+08	2022-07-30 10:50:33.303948+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	\N	\N
180	\N	\N	2022-07-30 11:00:56.046735+08	2022-07-30 11:00:56.046735+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	\N	\N
181	\N	\N	2022-07-30 11:36:14.339467+08	2022-07-30 11:36:14.339467+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	\N	\N
182	\N	\N	2022-07-30 11:42:38.849181+08	2022-07-30 11:42:38.849181+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	\N	\N
183	\N	\N	2022-07-30 11:48:59.544709+08	2022-07-30 11:48:59.544709+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	\N	\N
184	\N	\N	2022-07-30 14:44:40.007748+08	2022-07-30 14:44:40.007748+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	\N	\N
185	\N	\N	2022-07-30 14:50:14.720445+08	2022-07-30 14:50:14.720445+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	\N	\N
186	\N	\N	2022-07-30 17:13:46.398246+08	2022-07-30 17:13:46.398246+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	\N	\N
187	\N	\N	2022-07-30 17:33:30.398229+08	2022-07-30 17:33:30.398229+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	\N	\N
188	\N	\N	2022-07-30 17:56:54.370747+08	2022-07-30 17:56:54.370747+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	\N	\N
189	\N	6	2022-07-30 18:03:10.472437+08	2022-07-30 18:03:10.472437+08	admin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	2	\N	0	\N	\N
190	\N	\N	2022-07-30 18:05:50.447334+08	2022-07-30 18:05:50.447334+08	superadmin	127.0.0.1	PC / Windows 10 / Chrome 103.0.0	Chrome 103.0.0	Windows 10		保留										1	1	\N	0	\N	\N
\.


--
-- Data for Name: api_system_menu; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_menu (id, "updateBy", dept_belong_id, "updateTime", "createTime", icon, name, sort, type, link, path, component, component_name, status, cache, query, perms, params, nesting, redirect, remark, "createBy_id", parent_id, visible, "searchValue") FROM stdin;
18	1	\N	2022-07-13 15:54:41.638717+08	2022-07-13 15:45:04.770158+08	redis	缓存监控	5	C	1	cache	monitor/cache/index	\N	0	0	\N	monitor:cache:list	{}	\N	\N	\N	1	2	0	\N
19	1	\N	2022-07-13 15:54:50.135296+08	2022-07-13 15:53:36.244414+08	code	缓存列表	6	C	1	cacheList	monitor/cache/list	\N	0	0	\N	monitor:cache:list	{}	\N	\N	\N	1	2	0	\N
20	1	\N	2022-07-13 15:56:11.524848+08	2022-07-13 15:56:11.524848+08	build	表单构建	1	C	1	tool:build:list	tool/build/index	\N	0	0	\N	\N	{}	\N	\N	\N	1	3	0	\N
21	1	\N	2022-07-13 15:57:30.554295+08	2022-07-13 15:57:30.554295+08	code	代码生成	2	C	1	gen	tool/gen/index	\N	0	0	\N	tool:gen:list	{}	\N	\N	\N	1	3	0	\N
22	1	\N	2022-07-13 15:58:38.297158+08	2022-07-13 15:58:30.590907+08	swagger	系统接口	3	C	1	swagger	tool/swagger/index	\N	0	0	\N	tool:swagger:list	{}	\N	\N	\N	1	3	0	\N
25	1	\N	2022-07-13 16:00:35.213422+08	2022-07-13 16:00:35.213422+08	#	用户修改	3	F	1	\N	\N	\N	0	0	\N	system:user:edit	{}	\N	\N	\N	1	5	0	\N
1	1	1	2022-07-13 14:20:33.826396+08	2022-07-13 14:20:33.826396+08	system	系统管理	1	M	1	/system	Layout	\N	0	0	\N	\N	{}	t	noRedirect	\N	1	\N	0	\N
12	1	1	2022-07-13 14:20:33.826396+08	2022-07-13 14:20:33.826396+08	message	通知公告	8	C	1	notice	system/notice/index	\N	0	0	\N	system:notice:list	{}	\N	\N	\N	1	1	0	\N
2	1	1	2022-07-13 14:20:33.826396+08	2022-07-13 14:20:33.826396+08	monitor	系统监控	2	M	1	/monitor	Layout	\N	0	0	\N	\N	{}	t	noRedirect	\N	1	\N	0	\N
3	1	1	2022-07-13 14:20:33.826396+08	2022-07-13 14:20:33.826396+08	tool	系统工具	3	M	1	/tool	Layout	\N	0	0	\N	\N	{}	t	noRedirect	\N	1	\N	0	\N
4	1	1	2022-07-13 14:20:33.826396+08	2022-07-13 14:20:33.826396+08	guide	若依官网	4	M	1	http://ruoyi.vip	Layout	\N	0	0	\N	\N	{}	t	noRedirect	\N	1	\N	0	\N
13	1	1	2022-07-28 20:37:05.438762+08	2022-07-13 14:20:33.826396+08	log	日志管理	7	C	1	log	Layout	\N	0	0	\N	\N	{}	\N	\N	\N	1	2	0	\N
14	1	\N	2022-07-13 14:50:08.394069+08	2022-07-13 14:50:08.394069+08	online	在线用户	1	C	1	online	monitor/online/index	\N	0	0	\N	monitor:online:list	{}	\N	\N	\N	1	2	0	\N
15	1	\N	2022-07-13 15:37:04.901484+08	2022-07-13 14:50:08.394069+08	job	定时任务	2	C	1	job	monitor/job/index	\N	0	0	\N	monitor:job:list	{}	\N	\N	\N	1	2	0	\N
16	1	\N	2022-07-13 15:38:29.095185+08	2022-07-13 15:38:29.095185+08	druid	数据监控	3	C	1	druid	monitor/druid/index	\N	0	0	\N	monitor:druid:list	{}	\N	\N	\N	1	2	0	\N
17	1	\N	2022-07-13 15:54:24.430956+08	2022-07-13 15:39:22.677356+08	server	服务监控	4	C	1	server	monitor/server/index	\N	0	0	\N	monitor:server:list	{}	\N	\N	\N	1	2	0	\N
26	1	\N	2022-07-13 16:00:58.132282+08	2022-07-13 16:00:58.133279+08	\N	用户删除	4	F	1	\N	\N	\N	0	0	\N	system:user:remove	{}	\N	\N	\N	1	5	0	\N
27	1	\N	2022-07-13 16:01:18.385528+08	2022-07-13 16:01:18.385528+08	\N	用户导出	5	F	1	\N	\N	\N	0	0	\N	system:user:export	{}	\N	\N	\N	1	5	0	\N
5	1	1	2022-07-13 14:20:33.826396+08	2022-07-13 14:20:33.826396+08	user	用户管理	1	C	1	user	system/user/index	\N	0	0	\N	system:user:list	{}	\N	\N	\N	1	1	0	\N
6	1	1	2022-07-13 14:20:33.826396+08	2022-07-13 14:20:33.826396+08	peoples	角色管理	2	C	1	role	system/role/index	\N	0	0	\N	system:role:list	{}	\N	\N	\N	1	1	0	\N
7	1	1	2022-07-13 14:20:33.826396+08	2022-07-13 14:20:33.826396+08	tree-table	菜单管理	3	C	1	menu	system/menu/index	\N	0	0	\N	system:menu:list	{}	\N	\N	\N	1	1	0	\N
8	1	1	2022-07-13 14:20:33.826396+08	2022-07-13 14:20:33.826396+08	tree	部门管理	4	C	1	dept	system/dept/index	\N	0	0	\N	system:dept:list	{}	\N	\N	\N	1	1	0	\N
9	1	1	2022-07-13 14:20:33.826396+08	2022-07-13 14:20:33.826396+08	post	岗位管理	5	C	1	post	system/post/index	\N	0	0	\N	system:post:list	{}	\N	\N	\N	1	1	0	\N
10	1	1	2022-07-13 14:20:33.826396+08	2022-07-13 14:20:33.826396+08	dict	字典管理	6	C	1	dict	system/dict/index	\N	0	0	\N	system:dict:list	{}	\N	\N	\N	1	1	0	\N
11	1	1	2022-07-13 14:20:33.826396+08	2022-07-13 14:20:33.826396+08	edit	参数设置	7	C	1	config	system/config/index	\N	0	0	\N	system:config:list	{}	\N	\N	\N	1	1	0	\N
23	1	\N	2022-07-13 15:59:47.166324+08	2022-07-13 15:59:47.166324+08	#	用户查询	1	F	1	\N	\N	\N	0	0	\N	system:user:query	{}	\N	\N	\N	1	5	0	\N
24	1	\N	2022-07-13 16:00:16.146633+08	2022-07-13 16:00:16.146633+08	#	用户新增	2	F	1	\N	\N	\N	0	0	\N	system:user:add	{}	\N	\N	\N	1	5	0	\N
28	1	\N	2022-07-13 16:01:38.950323+08	2022-07-13 16:01:38.950323+08	\N	用户导入	6	F	1	\N	\N	\N	0	0	\N	system:user:import	{}	\N	\N	\N	1	5	0	\N
29	1	\N	2022-07-13 16:02:08.018014+08	2022-07-13 16:02:08.018014+08	\N	重置密码	7	F	1	\N	\N	\N	0	0	\N	system:user:resetPwd	{}	\N	\N	\N	1	5	0	\N
30	1	\N	2022-07-13 16:03:11.767373+08	2022-07-13 16:03:11.767373+08	\N	角色查询	1	F	1	\N	\N	\N	0	0	\N	system:role:query	{}	\N	\N	\N	1	6	0	\N
31	1	\N	2022-07-13 16:03:27.719039+08	2022-07-13 16:03:27.719039+08	\N	角色新增	2	F	1	\N	\N	\N	0	0	\N	system:role:add	{}	\N	\N	\N	1	6	0	\N
32	1	\N	2022-07-13 16:03:41.547715+08	2022-07-13 16:03:41.547715+08	\N	角色修改	3	F	1	\N	\N	\N	0	0	\N	system:role:edit	{}	\N	\N	\N	1	6	0	\N
33	1	\N	2022-07-13 16:04:01.988401+08	2022-07-13 16:04:01.988401+08	\N	角色删除	4	F	1	\N	\N	\N	0	0	\N	system:role:remove	{}	\N	\N	\N	1	6	0	\N
34	1	\N	2022-07-13 16:04:21.923149+08	2022-07-13 16:04:21.923149+08	\N	角色导出	5	F	1	\N	\N	\N	0	0	\N	system:role:export	{}	\N	\N	\N	1	6	0	\N
35	1	\N	2022-07-13 16:04:58.94661+08	2022-07-13 16:04:58.94661+08	\N	菜单查询	1	F	1	\N	\N	\N	0	0	\N	system:menu:query	{}	\N	\N	\N	1	7	0	\N
36	1	\N	2022-07-13 16:05:37.290719+08	2022-07-13 16:05:37.290719+08	\N	菜单新增	2	F	1	\N	\N	\N	0	0	\N	system:menu:add	{}	\N	\N	\N	1	7	0	\N
37	1	\N	2022-07-13 16:05:53.699242+08	2022-07-13 16:05:53.699242+08	\N	菜单修改	3	F	1	\N	\N	\N	0	0	\N	system:menu:edit	{}	\N	\N	\N	1	7	0	\N
38	1	\N	2022-07-13 16:06:22.491482+08	2022-07-13 16:06:22.491482+08	\N	菜单删除	4	F	1	\N	\N	\N	0	0	\N	system:menu:remove	{}	\N	\N	\N	1	7	0	\N
39	1	\N	2022-07-13 16:36:41.989328+08	2022-07-13 16:36:41.989328+08	\N	部门查询	1	F	1	\N	\N	\N	0	0	\N	system:dept:query	{}	\N	\N	\N	1	8	0	\N
40	1	\N	2022-07-13 16:37:09.44474+08	2022-07-13 16:37:09.44474+08	\N	部门新增	2	F	1	\N	\N	\N	0	0	\N	system:dept:add	{}	\N	\N	\N	1	8	0	\N
41	1	\N	2022-07-13 16:37:26.158771+08	2022-07-13 16:37:26.158771+08	\N	部门修改	3	F	1	\N	\N	\N	0	0	\N	system:dept:edit	{}	\N	\N	\N	1	8	0	\N
42	1	\N	2022-07-13 16:37:43.887558+08	2022-07-13 16:37:43.887558+08	\N	部门删除	4	F	1	\N	\N	\N	0	0	\N	system:dept:remove	{}	\N	\N	\N	1	8	0	\N
43	1	\N	2022-07-13 16:38:15.244146+08	2022-07-13 16:38:15.244146+08	\N	岗位查询	1	F	1	\N	\N	\N	0	0	\N	system:post:query	{}	\N	\N	\N	1	9	0	\N
44	1	\N	2022-07-13 16:38:33.21614+08	2022-07-13 16:38:33.21614+08	\N	岗位新增	2	F	1	\N	\N	\N	0	0	\N	system:post:add	{}	\N	\N	\N	1	9	0	\N
45	1	\N	2022-07-13 16:38:51.228051+08	2022-07-13 16:38:51.228051+08	\N	岗位修改	3	F	1	\N	\N	\N	0	0	\N	system:post:edit	{}	\N	\N	\N	1	9	0	\N
46	1	\N	2022-07-13 16:39:10.328072+08	2022-07-13 16:39:10.328072+08	\N	岗位删除	4	F	1	\N	\N	\N	0	0	\N	system:post:remove	{}	\N	\N	\N	1	9	0	\N
47	1	\N	2022-07-13 16:39:26.934333+08	2022-07-13 16:39:26.934333+08	\N	岗位导出	5	F	1	\N	\N	\N	0	0	\N	system:post:export	{}	\N	\N	\N	1	9	0	\N
48	1	\N	2022-07-13 16:40:06.330286+08	2022-07-13 16:40:06.330286+08	\N	字典查询	1	F	1	\N	\N	\N	0	0	\N	system:dict:query	{}	\N	\N	\N	1	10	0	\N
49	1	\N	2022-07-13 16:40:18.877515+08	2022-07-13 16:40:18.877515+08	\N	字典新增	2	F	1	\N	\N	\N	0	0	\N	system:dict:add	{}	\N	\N	\N	1	10	0	\N
50	1	\N	2022-07-13 16:40:31.455127+08	2022-07-13 16:40:31.455127+08	\N	字典修改	3	F	1	\N	\N	\N	0	0	\N	system:dict:edit	{}	\N	\N	\N	1	10	0	\N
51	1	\N	2022-07-13 16:40:50.985207+08	2022-07-13 16:40:50.986203+08	\N	字典删除	4	F	1	\N	\N	\N	0	0	\N	system:dict:remove	{}	\N	\N	\N	1	10	0	\N
52	1	\N	2022-07-13 16:41:10.799709+08	2022-07-13 16:41:10.799709+08	\N	字典导出	5	F	1	\N	\N	\N	0	0	\N	system:dict:export	{}	\N	\N	\N	1	10	0	\N
53	1	\N	2022-07-13 17:25:15.832675+08	2022-07-13 17:25:15.832675+08	\N	参数查询	1	F	1	\N	\N	\N	0	0	\N	system:config:query	{}	\N	\N	\N	1	11	0	\N
54	1	\N	2022-07-13 17:25:31.78008+08	2022-07-13 17:25:31.78008+08	\N	参数新增	2	F	1	\N	\N	\N	0	0	\N	system:config:add	{}	\N	\N	\N	1	11	0	\N
55	1	\N	2022-07-13 17:28:11.101318+08	2022-07-13 17:28:11.101318+08	\N	参数修改	3	F	1	\N	\N	\N	0	0	\N	system:config:edit	{}	\N	\N	\N	1	11	0	\N
56	1	\N	2022-07-13 17:28:39.685428+08	2022-07-13 17:28:39.685428+08	\N	参数删除	4	F	1	\N	\N	\N	0	0	\N	system:config:remove	{}	\N	\N	\N	1	11	0	\N
57	1	\N	2022-07-13 17:28:58.16051+08	2022-07-13 17:28:58.16051+08	\N	参数导出	5	F	1	\N	\N	\N	0	0	\N	system:config:export	{}	\N	\N	\N	1	11	0	\N
58	1	\N	2022-07-13 17:29:25.370725+08	2022-07-13 17:29:25.370725+08	\N	公告查询	1	F	1	\N	\N	\N	0	0	\N	system:notice:query	{}	\N	\N	\N	1	12	0	\N
59	1	\N	2022-07-13 17:32:54.196102+08	2022-07-13 17:32:54.196102+08	\N	公告新增	2	F	1	\N	\N	\N	0	0	\N	system:notice:add	{}	\N	\N	\N	1	12	0	\N
60	1	\N	2022-07-13 17:33:15.689921+08	2022-07-13 17:33:15.689921+08	\N	公告修改	3	F	1	\N	\N	\N	0	0	\N	system:notice:edit	{}	\N	\N	\N	1	12	0	\N
61	1	\N	2022-07-13 17:33:31.575898+08	2022-07-13 17:33:31.575898+08	\N	公告删除	4	F	1	\N	\N	\N	0	0	\N	system:notice:remove	{}	\N	\N	\N	1	12	0	\N
62	1	\N	2022-07-13 17:36:44.899873+08	2022-07-13 17:36:44.899873+08	form	操作日志	1	C	1	operlog	monitor/operlog/index	\N	0	0	\N	monitor:operlog:list	{}	\N	\N	\N	1	13	0	\N
63	1	\N	2022-07-13 17:38:46.63613+08	2022-07-13 17:38:46.63613+08	logininfor	登录日志	2	C	1	logininfor	monitor/logininfor/index	\N	0	0	\N	monitor:logininfor:list	{}	\N	\N	\N	1	13	0	\N
65	1	\N	2022-07-13 17:40:27.663774+08	2022-07-13 17:40:27.663774+08	\N	操作删除	2	F	1	\N	\N	\N	0	0	\N	monitor:operlog:remove	{}	\N	\N	\N	1	62	0	\N
64	1	\N	2022-07-13 17:40:38.643122+08	2022-07-13 17:39:47.729154+08	\N	操作查询	1	F	1	\N	\N	\N	0	0	\N	monitor:operlog:query	{}	\N	\N	\N	1	62	0	\N
66	1	\N	2022-07-13 17:41:01.618784+08	2022-07-13 17:41:01.618784+08	\N	日志导出	3	F	1	\N	\N	\N	0	0	\N	monitor:operlog:export	{}	\N	\N	\N	1	62	0	\N
67	1	\N	2022-07-13 17:41:21.807666+08	2022-07-13 17:41:21.807666+08	\N	登录查询	1	F	1	\N	\N	\N	0	0	\N	monitor:logininfor:query	{}	\N	\N	\N	1	63	0	\N
68	1	\N	2022-07-13 17:41:41.516518+08	2022-07-13 17:41:41.516518+08	\N	登录删除	2	F	1	\N	\N	\N	0	0	\N	monitor:logininfor:remove	{}	\N	\N	\N	1	63	0	\N
69	1	\N	2022-07-13 17:41:57.020195+08	2022-07-13 17:41:57.020195+08	\N	日志导出	3	F	1	\N	\N	\N	0	0	\N	monitor:logininfor:export	{}	\N	\N	\N	1	63	0	\N
70	1	\N	2022-07-13 17:42:25.426172+08	2022-07-13 17:42:25.426172+08	\N	在线查询	1	F	1	\N	\N	\N	0	0	\N	monitor:online:query	{}	\N	\N	\N	1	14	0	\N
71	1	\N	2022-07-13 17:42:46.535062+08	2022-07-13 17:42:46.535062+08	\N	批量强退	2	F	1	\N	\N	\N	0	0	\N	monitor:online:batchLogout	{}	\N	\N	\N	1	14	0	\N
72	1	\N	2022-07-13 17:43:10.267423+08	2022-07-13 17:43:10.267423+08	\N	单条强退	3	F	1	\N	\N	\N	0	0	\N	monitor:online:forceLogout	{}	\N	\N	\N	1	14	0	\N
73	1	\N	2022-07-13 17:43:44.708404+08	2022-07-13 17:43:44.708404+08	\N	任务查询	1	F	1	\N	\N	\N	0	0	\N	monitor:job:query	{}	\N	\N	\N	1	15	0	\N
74	1	\N	2022-07-13 17:43:58.805113+08	2022-07-13 17:43:58.805113+08	\N	任务新增	2	F	1	\N	\N	\N	0	0	\N	monitor:job:add	{}	\N	\N	\N	1	15	0	\N
75	1	\N	2022-07-13 17:44:19.706119+08	2022-07-13 17:44:19.706119+08	\N	任务修改	3	F	1	\N	\N	\N	0	0	\N	monitor:job:edit	{}	\N	\N	\N	1	15	0	\N
78	1	\N	2022-07-13 17:47:14.272402+08	2022-07-13 17:47:14.272402+08	\N	任务删除	4	F	1	\N	\N	\N	0	0	\N	monitor:job:remove	{}	\N	\N	\N	1	15	0	\N
76	1	\N	2022-07-13 17:47:27.563867+08	2022-07-13 17:45:55.35278+08	\N	状态修改	5	F	1	\N	\N	\N	0	0	\N	monitor:job:changeStatus	{}	\N	\N	\N	1	15	0	\N
77	1	\N	2022-07-13 17:47:39.818656+08	2022-07-13 17:46:31.237524+08	\N	任务导出	6	F	1	\N	\N	\N	0	0	\N	monitor:job:export	{}	\N	\N	\N	1	15	0	\N
79	1	\N	2022-07-13 17:48:12.748155+08	2022-07-13 17:48:12.748155+08	\N	生成查询	1	F	1	\N	\N	\N	0	0	\N	tool:gen:query	{}	\N	\N	\N	1	20	0	\N
80	1	\N	2022-07-13 17:48:29.907198+08	2022-07-13 17:48:29.907198+08	\N	生成修改	2	F	1	\N	\N	\N	0	0	\N	tool:gen:edit	{}	\N	\N	\N	1	20	0	\N
81	1	\N	2022-07-13 17:48:45.765803+08	2022-07-13 17:48:45.765803+08	\N	导入代码	3	F	1	\N	\N	\N	0	0	\N	tool:gen:import	{}	\N	\N	\N	1	20	0	\N
82	1	\N	2022-07-13 17:49:05.609176+08	2022-07-13 17:49:05.610173+08	\N	生成删除	4	F	1	\N	\N	\N	0	0	\N	tool:gen:remove	{}	\N	\N	\N	1	20	0	\N
83	1	\N	2022-07-13 17:49:23.601551+08	2022-07-13 17:49:23.601551+08	\N	预览代码	5	F	1	\N	\N	\N	0	0	\N	tool:gen:preview	{}	\N	\N	\N	1	20	0	\N
84	1	\N	2022-07-13 17:49:59.657157+08	2022-07-13 17:49:59.657157+08	\N	生成代码	6	F	1	\N	\N	\N	0	0	\N	tool:gen:code	{}	\N	\N	\N	1	20	0	\N
\.


--
-- Data for Name: api_system_notice; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_notice (id, "updateBy", dept_belong_id, "updateTime", "createTime", "noticeTitle", "noticeType", status, "noticeContent", remark, "createBy_id", params, "searchValue") FROM stdin;
\.


--
-- Data for Name: api_system_operation_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_operation_log (id, "updateBy", dept_belong_id, "updateTime", "createTime", request_modular, request_path, request_body, request_method, request_msg, request_ip, request_browser, response_code, request_os, json_result, status, "createBy_id", remark, params, "searchValue") FROM stdin;
826	\N	\N	2022-07-30 10:31:49.215818+08	2022-07-30 10:31:49.215818+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	False	\N	\N	\N	\N
827	\N	\N	2022-07-30 10:31:57.078169+08	2022-07-30 10:31:56.611098+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'rbls', 'id': 451}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	\N	\N
209	\N	\N	2022-07-13 17:51:47.005094+08	2022-07-13 17:51:46.979058+08	角色表	/system/role/	{'name': '普通角色', 'key': '\\t common', 'sort': 2, 'status': '0', 'menuIds': [1, 5, 23, 24, 25, 26, 27, 28, 29, 6, 30, 31, 32, 33, 34, 7, 35, 36, 37, 38, 8, 39, 40, 41, 42, 9, 43, 44, 45, 46, 47, 10, 48, 49, 50, 51, 52, 11, 53, 54, 55, 56, 57, 12, 58, 59, 60, 61, 13, 62, 64, 65, 66, 63, 67, 68, 69], 'deptIds': [], 'menu_check_strictly': True, 'dept_check_strictly': True, 'remark': '普通角色'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': {'dept': [ErrorDetail(string='该字段是必填项。', code='required')], 'menu': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	1	\N	{}	\N
305	\N	\N	2022-07-19 17:46:54.932201+08	2022-07-19 17:46:54.883329+08	用户表	/system/user/changeStatus	{'id': 2, 'status': '1'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "UserViewSet.changeStatus() missing 1 required positional argument: 'pk'"}	False	1	\N	{}	\N
368	\N	\N	2022-07-22 09:44:47.623162+08	2022-07-22 09:44:46.963446+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'mglb', 'id': 115}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
432	\N	\N	2022-07-26 10:54:53.607111+08	2022-07-26 10:54:53.555249+08	用户表	/system/user/authRole/cancel	{'userId': '2', 'roleId': 1}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '取消授权成功'}	True	1	\N	{}	\N
447	\N	\N	2022-07-26 13:37:56.436552+08	2022-07-26 13:37:55.85269+08	角色表	/system/role/	{'name': '超级管理员', 'key': 'superadmin', 'sort': 1, 'status': '0', 'menu': [1, 5, 23, 24, 25, 26, 27, 28, 29, 6, 30, 31, 32, 33, 34, 7, 35, 36, 37, 38, 8, 39, 40, 41, 42, 9, 43, 44, 45, 46, 47, 10, 48, 49, 50, 51, 52, 11, 53, 54, 55, 56, 57, 12, 58, 59, 60, 61, 13, 62, 64, 65, 66, 63, 67, 68, 69, 2, 14, 70, 71, 72, 15, 73, 74, 75, 78, 76, 77, 16, 17, 18, 19, 3, 20, 79, 80, 81, 82, 83, 84, 21, 22, 4], 'dept': [], 'menu_check_strictly': True, 'dept_check_strictly': True, 'remark': '超级管理员角色'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
616	\N	\N	2022-07-27 19:07:11.313423+08	2022-07-27 19:07:11.29248+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1OTAwNTk3OSwiaWF0IjoxNjU4OTE5NTc5LCJqdGkiOiI2ZGIzNDU4NGQyM2M0YzU1OTY3MTAzYTdkYjM3MTM2ZiIsInVzZXJfaWQiOjF9.em1qAoJWEzfBKYx6IcZmSIO5a5QSG4Bh6eru8fa96zc'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	\N	\N	{}	\N
679	\N	\N	2022-07-28 10:50:51.898272+08	2022-07-28 10:49:20.999671+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
742	\N	\N	2022-07-28 14:26:27.584606+08	2022-07-28 14:26:27.561666+08		/token/refresh	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
768	\N	\N	2022-07-28 14:35:31.043384+08	2022-07-28 14:35:31.03255+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'sdsdsdsds', 'id': 371}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'captcha': [ErrorDetail(string='请确保这个字段不能超过 6 个字符。', code='max_length')]}}	False	\N	\N	{}	\N
791	\N	\N	2022-07-28 15:55:20.124159+08	2022-07-28 15:55:20.111195+08		/token/refresh	{}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
710	\N	\N	2022-07-28 11:50:31.507227+08	2022-07-28 11:50:31.483291+08		/token/refresh	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
210	\N	\N	2022-07-13 17:51:51.161277+08	2022-07-13 17:51:51.134198+08	角色表	/system/role/	{'name': '普通角色', 'key': '\\t common', 'sort': 2, 'status': '0', 'menuIds': [1, 5, 23, 24, 25, 26, 27, 28, 29, 6, 30, 31, 32, 33, 34, 7, 35, 36, 37, 38, 8, 39, 40, 41, 42, 9, 43, 44, 45, 46, 47, 10, 48, 49, 50, 51, 52, 11, 53, 54, 55, 56, 57, 12, 58, 59, 60, 61, 13, 62, 64, 65, 66, 63, 67, 68, 69], 'deptIds': [], 'menu_check_strictly': True, 'dept_check_strictly': True, 'remark': '普通角色'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': {'dept': [ErrorDetail(string='该字段是必填项。', code='required')], 'menu': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	1	\N	{}	\N
617	\N	\N	2022-07-27 19:07:11.335364+08	2022-07-27 19:07:11.335364+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
306	\N	\N	2022-07-19 17:47:02.408021+08	2022-07-19 17:47:02.38209+08	用户表	/system/user/changeStatus	{'id': 2, 'status': '1'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "UserViewSet.changeStatus() missing 1 required positional argument: 'pk'"}	False	1	\N	{}	\N
448	\N	\N	2022-07-26 13:39:51.776314+08	2022-07-26 13:39:51.68597+08	角色表	/system/role/	{'name': '普通用户', 'key': 'Users', 'sort': 2, 'status': '0', 'menu': [1, 11, 53, 57], 'dept': [], 'menu_check_strictly': True, 'dept_check_strictly': True}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
369	\N	\N	2022-07-22 13:53:08.396806+08	2022-07-22 13:53:07.705478+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'okzq', 'id': 116}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
211	\N	\N	2022-07-13 17:51:55.186304+08	2022-07-13 17:51:55.157956+08	角色表	/system/role/	{'name': '普通角色', 'key': '\\t common', 'sort': 2, 'status': '0', 'menuIds': [1, 5, 23, 24, 25, 26, 27, 28, 29, 6, 30, 31, 32, 33, 34, 7, 35, 36, 37, 38, 8, 39, 40, 41, 42, 9, 43, 44, 45, 46, 47, 10, 48, 49, 50, 51, 52, 11, 53, 54, 55, 56, 57, 12, 58, 59, 60, 61, 13, 62, 64, 65, 66, 63, 67, 68, 69], 'deptIds': [], 'menu_check_strictly': True, 'dept_check_strictly': True, 'remark': '普通角色'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': {'dept': [ErrorDetail(string='该字段是必填项。', code='required')], 'menu': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	1	\N	{}	\N
307	\N	\N	2022-07-19 17:47:44.329564+08	2022-07-19 17:47:44.276178+08	用户表	/system/user/changeStatus	{'id': 2, 'status': '1'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功'}	True	1	\N	{}	\N
449	\N	\N	2022-07-26 13:42:50.567889+08	2022-07-26 13:42:30.692202+08	角色表	/system/role/4/	{'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-26 13:39:51', 'update_time': '2022-07-26 13:39:51', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '系统管理员', 'key': 'administrators', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 0, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [1, 8, 39, 40, 41, 42, 9, 43, 44, 45, 46, 47, 10, 48, 49, 50, 51, 52, 11, 53, 57, 12, 58, 59, 60, 61]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
434	\N	\N	2022-07-26 10:55:06.312407+08	2022-07-26 10:55:06.278688+08	用户表	/system/user/authRole/select_all	{'userId': '2', 'roleIds': '1,2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "Field 'id' expected a number but got '1,2'."}	False	1	\N	{}	\N
308	\N	\N	2022-07-19 17:47:46.497251+08	2022-07-19 17:47:46.472315+08	用户表	/system/user/changeStatus	{'id': 2, 'status': '0'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功'}	True	1	\N	{}	\N
435	\N	\N	2022-07-26 10:57:11.049166+08	2022-07-26 10:55:56.23777+08	用户表	/system/user/authRole/select_all	{'userId': '2', 'roleIds': '1,2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "Field 'id' expected a number but got '1,2'."}	False	1	\N	{}	\N
213	\N	\N	2022-07-13 17:52:09.80152+08	2022-07-13 17:52:09.766615+08	角色表	/system/role/	{'name': '普通角色', 'key': '\\t common', 'sort': 2, 'status': '0', 'menuIds': [1, 5, 23, 24, 25, 26, 27, 28, 29, 6, 30, 31, 32, 33, 34, 7, 35, 36, 37, 38, 8, 39, 40, 41, 42, 9, 43, 44, 45, 46, 47, 10, 48, 49, 50, 51, 52, 11, 53, 54, 55, 56, 57, 12, 58, 59, 60, 61, 13, 62, 64, 65, 66, 63, 67, 68, 69], 'deptIds': [], 'menu_check_strictly': True, 'dept_check_strictly': True, 'remark': '普通角色'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': {'dept': [ErrorDetail(string='该字段是必填项。', code='required')], 'menu': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	1	\N	{}	\N
309	\N	\N	2022-07-19 17:48:03.931103+08	2022-07-19 17:48:03.90617+08	用户表	/system/user/changeStatus	{'id': 2, 'status': '1'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功'}	True	1	\N	{}	\N
451	\N	\N	2022-07-26 13:45:08.168002+08	2022-07-26 13:45:08.04603+08	角色表	/system/role/	{'name': '开发人员', 'key': 'developers', 'sort': 3, 'status': '0', 'menu': [1, 5, 6, 7, 10, 23, 30, 35, 48], 'dept': [], 'menu_check_strictly': True, 'dept_check_strictly': True, 'remark': '开发人员'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
372	\N	\N	2022-07-22 14:26:14.292022+08	2022-07-22 14:26:14.149404+08	用户表	/system/user/[object Object]/	{}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ''}	False	1	\N	{}	\N
514	\N	\N	2022-07-27 11:00:34.45806+08	2022-07-27 11:00:34.45806+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
436	\N	\N	2022-07-26 11:00:32.97014+08	2022-07-26 10:58:55.15471+08	用户表	/system/user/authRole/select_all	{'userId': '2', 'roleIds': '1'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '用户授权成功'}	True	1	\N	{}	\N
576	\N	\N	2022-07-27 14:51:43.852884+08	2022-07-27 14:51:43.853881+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
214	\N	\N	2022-07-13 17:52:25.877908+08	2022-07-13 17:52:25.839013+08	角色表	/system/role/	{'name': '普通角色', 'key': '\\t common', 'sort': 2, 'status': '0', 'menuIds': [1, 5, 23, 24, 25, 26, 27, 28, 29, 6, 30, 31, 32, 33, 34, 7, 35, 36, 37, 38, 8, 39, 40, 41, 42, 9, 43, 44, 45, 46, 47, 10, 48, 49, 50, 51, 52, 11, 53, 54, 55, 56, 57, 12, 58, 59, 60, 61, 13, 62, 64, 65, 66, 63, 67, 68, 69], 'deptIds': [], 'menu_check_strictly': True, 'dept_check_strictly': True, 'remark': '普通角色'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': {'dept': [ErrorDetail(string='该字段是必填项。', code='required')], 'menu': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	1	\N	{}	\N
452	\N	\N	2022-07-26 13:45:13.700058+08	2022-07-26 13:45:13.616799+08	角色表	/system/role/2/	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-26 13:39:51', 'update_time': '2022-07-26 13:42:52', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '系统管理员', 'key': 'administrators', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 0, 'remark': '系统管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': []}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
310	\N	\N	2022-07-19 17:48:26.522988+08	2022-07-19 17:48:23.23525+08	用户表	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
373	\N	\N	2022-07-22 14:27:22.71767+08	2022-07-22 14:27:22.676064+08	用户表	/system/user/[object Object]/	{}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ''}	False	1	\N	{}	\N
437	\N	\N	2022-07-26 11:00:33.069871+08	2022-07-26 11:00:33.03696+08	用户表	/system/user/authRole/select_all	{'userId': '2', 'roleIds': '1'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '用户授权成功'}	True	1	\N	{}	\N
215	\N	\N	2022-07-13 17:52:38.721673+08	2022-07-13 17:52:38.694744+08	角色表	/system/role/	{'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'menuIds': [1, 5, 23, 24, 25, 26, 27, 28, 29, 6, 30, 31, 32, 33, 34, 7, 35, 36, 37, 38, 8, 39, 40, 41, 42, 9, 43, 44, 45, 46, 47, 10, 48, 49, 50, 51, 52, 11, 53, 54, 55, 56, 57, 12, 58, 59, 60, 61, 13, 62, 64, 65, 66, 63, 67, 68, 69], 'deptIds': [], 'menu_check_strictly': True, 'dept_check_strictly': True, 'remark': '普通角色'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': {'dept': [ErrorDetail(string='该字段是必填项。', code='required')], 'menu': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	1	\N	{}	\N
622	\N	6	2022-07-27 19:22:37.884253+08	2022-07-27 19:22:37.884253+08	\N	/api-auth/login/	{'csrfmiddlewaretoken': '6k5WbR70yoMoEE0CwsYRQ02R6Nf6wAe6k6BpdANS1oTmBKT7RQPJqsYaycJuBVr3', 'next': '/', 'username': 'admin', 'password': '***********', 'submit': 'Log in'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	2	\N	{}	\N
311	\N	\N	2022-07-19 17:49:10.45614+08	2022-07-19 17:49:10.000747+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'gxuy', 'id': 97}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
453	\N	\N	2022-07-26 13:46:20.656921+08	2022-07-26 13:46:20.524916+08	角色表	/system/role/	{'name': '测试人员', 'key': 'testers', 'sort': 4, 'status': '0', 'menu': [1, 7, 8, 3, 38, 40, 22], 'dept': [], 'menu_check_strictly': True, 'dept_check_strictly': True, 'remark': '测试人员'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
374	\N	\N	2022-07-22 14:28:24.875741+08	2022-07-22 14:28:24.827868+08	用户表	/system/user/[object Object]/	{}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ''}	False	1	\N	{}	\N
516	\N	\N	2022-07-27 11:10:39.883169+08	2022-07-27 11:10:39.883169+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
438	\N	\N	2022-07-26 11:01:19.102759+08	2022-07-26 11:01:19.063629+08	用户表	/system/user/authRole/select_all	{'userId': '2', 'roleIds': '2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'django.db.models.fields.related_descriptors.create_forward_many_to_many_manager.<locals>.ManyRelatedManager.add() argument after * must be an iterable, not Role'}	False	1	\N	{}	\N
216	\N	\N	2022-07-13 17:52:39.935523+08	2022-07-13 17:52:39.906938+08	角色表	/system/role/	{'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'menuIds': [1, 5, 23, 24, 25, 26, 27, 28, 29, 6, 30, 31, 32, 33, 34, 7, 35, 36, 37, 38, 8, 39, 40, 41, 42, 9, 43, 44, 45, 46, 47, 10, 48, 49, 50, 51, 52, 11, 53, 54, 55, 56, 57, 12, 58, 59, 60, 61, 13, 62, 64, 65, 66, 63, 67, 68, 69], 'deptIds': [], 'menu_check_strictly': True, 'dept_check_strictly': True, 'remark': '普通角色'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': {'dept': [ErrorDetail(string='该字段是必填项。', code='required')], 'menu': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	1	\N	{}	\N
623	\N	6	2022-07-27 20:10:31.188242+08	2022-07-27 20:10:31.188242+08	\N	/api-auth/login/	{'csrfmiddlewaretoken': '5IxmbO33cBrsil8d9Q1XZVy68aKwjHSfgVUNnGR8tg3mYRzOquAf5GkLsqHgd8A7', 'next': '/', 'username': 'admin', 'password': '***********', 'submit': 'Log in'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	2	\N	{}	\N
454	\N	\N	2022-07-26 13:46:53.593354+08	2022-07-26 13:46:53.486638+08	角色表	/system/role/	{'name': '普通用户', 'key': 'users', 'sort': 5, 'status': '0', 'menu': [1, 5, 13, 62, 23, 66], 'dept': [], 'menu_check_strictly': True, 'dept_check_strictly': True, 'remark': '普通用户'}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
375	\N	\N	2022-07-22 14:56:26.498989+08	2022-07-22 14:56:25.866487+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ttzc', 'id': 117}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
217	\N	\N	2022-07-13 17:53:02.265058+08	2022-07-13 17:53:02.236148+08	角色表	/system/role/	{'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'menuIds': [1, 5, 23, 24, 25, 26, 27, 28, 29, 6, 30, 31, 32, 33, 34, 7, 35, 36, 37, 38, 8, 39, 40, 41, 42, 9, 43, 44, 45, 46, 47, 10, 48, 49, 50, 51, 52, 11, 53, 54, 55, 56, 57, 12, 58, 59, 60, 61, 13, 62, 64, 65, 66, 63, 67, 68, 69], 'deptIds': [], 'menu_check_strictly': True, 'dept_check_strictly': True, 'remark': '普通角色'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': {'dept': [ErrorDetail(string='该字段是必填项。', code='required')], 'menu': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	1	\N	{}	\N
455	\N	\N	2022-07-26 13:47:26.201736+08	2022-07-26 13:47:26.181396+08	角色表	/system/role/authUser/select_all	{'roleId': '2', 'userIds': '2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '用户授权成功'}	True	1	\N	{}	\N
376	\N	\N	2022-07-22 14:56:40.782438+08	2022-07-22 14:56:40.741549+08	用户表	/system/user/[object Object]/	{}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ''}	False	1	\N	{}	\N
440	\N	\N	2022-07-26 11:04:36.2228+08	2022-07-26 11:04:36.203176+08	用户表	/system/user/authRole/select_all	{'userId': '2', 'roleIds': '2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "'Role' object is not iterable"}	False	1	\N	{}	\N
776	\N	\N	2022-07-28 14:40:14.851138+08	2022-07-28 14:40:10.454581+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
218	\N	\N	2022-07-13 17:53:08.615148+08	2022-07-13 17:53:08.588181+08	角色表	/system/role/	{'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'menuIds': [1, 5, 23, 24, 25, 26, 27, 28, 29, 6, 30, 31, 32, 33, 34, 7, 35, 36, 37, 38, 8, 39, 40, 41, 42, 9, 43, 44, 45, 46, 47, 10, 48, 49, 50, 51, 52, 11, 53, 54, 55, 56, 57, 12, 58, 59, 60, 61, 13, 62, 64, 65, 66, 63, 67, 68, 69], 'deptIds': [], 'menu_check_strictly': True, 'dept_check_strictly': True, 'remark': '普通角色'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': {'dept': [ErrorDetail(string='该字段是必填项。', code='required')], 'menu': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	1	\N	{}	\N
456	\N	\N	2022-07-26 13:48:37.692247+08	2022-07-26 13:48:37.643704+08	用户表	/system/user/authRole/select_all	{'userId': '2', 'roleIds': '5,6,7'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "Field 'id' expected a number but got '5,6,7'."}	False	1	\N	{}	\N
219	\N	\N	2022-07-13 17:53:23.221942+08	2022-07-13 17:53:23.188034+08	角色表	/system/role/	{'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'menuIds': [1, 5, 23, 24, 25, 26, 27, 28, 29, 6, 30, 31, 32, 33, 34, 7, 35, 36, 37, 38, 8, 39, 40, 41, 42, 9, 43, 44, 45, 46, 47, 10, 48, 49, 50, 51, 52, 11, 53, 54, 55, 56, 57, 12, 58, 59, 60, 61, 13, 62, 64, 65, 66, 63, 67, 68, 69], 'deptIds': [], 'menu_check_strictly': True, 'dept_check_strictly': True, 'remark': '普通角色'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': {'dept': [ErrorDetail(string='该字段是必填项。', code='required')], 'menu': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	1	\N	{}	\N
315	\N	\N	2022-07-19 17:56:12.100789+08	2022-07-19 17:56:12.080916+08	用户表	/system/user/2/changeStatus	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-19 15:11:08', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'roles': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-12 18:08:26', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'admin': True, 'data_scope': 0, 'remark': '超级管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'creator': 1, 'dept': [], 'menu': []}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 13:47:21', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [1, 5, 6, 31, 25]}], 'posts': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:27:44', 'update_time': '2022-07-11 14:28:06', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '董事长', 'code': 'ceo', 'sort': 1, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:10', 'update_time': '2022-07-11 14:29:10', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '项目经理', 'code': 'se', 'sort': 2, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 3, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:40', 'update_time': '2022-07-11 14:29:40', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '人力资源', 'code': 'hr', 'sort': 3, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:30:20', 'update_time': '2022-07-11 14:30:20', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通员工', 'code': 'user', 'sort': 4, 'status': '0', 'search': None, 'remark': None, 'creator': 1}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': 1, 'remark': None, 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [], 'role': [1], 'status': '0'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功··'}	True	1	\N	{}	\N
221	\N	\N	2022-07-13 18:20:48.343238+08	2022-07-13 18:20:48.0856+08	角色表	/system/role/	{'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'menu': [1, 5, 23, 24, 25, 26, 27, 28, 29, 6, 30, 31, 32, 33, 34, 7, 35, 36, 37, 38, 8, 39, 40, 41, 42, 9, 43, 44, 45, 46, 47, 10, 48, 49, 50, 51, 52, 11, 53, 54, 55, 56, 57, 12, 58, 59, 60, 61, 13, 62, 64, 65, 66, 63, 67, 68, 69, 2, 14, 70, 71, 72, 15, 73, 74, 75, 78, 76, 77, 16, 17, 18, 19, 3, 20, 79, 80, 81, 82, 83, 84, 21, 22, 4], 'dept': [], 'menu_check_strictly': True, 'dept_check_strictly': True, 'remark': '普通角色'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': {'dept': [ErrorDetail(string='列表不能为空。', code='empty')]}}	False	1	\N	{}	\N
223	\N	\N	2022-07-14 11:22:31.12842+08	2022-07-14 11:22:31.097705+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'PBJZ', 'id': 57}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '图片验证码错误'}	False	\N	\N	{}	\N
317	\N	\N	2022-07-19 17:59:52.493559+08	2022-07-19 17:59:52.451414+08	用户表	/system/user/2/changeStatus	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-19 15:11:08', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'roles': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-12 18:08:26', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'admin': True, 'data_scope': 0, 'remark': '超级管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'creator': 1, 'dept': [], 'menu': []}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 13:47:21', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [1, 5, 6, 31, 25]}], 'posts': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:27:44', 'update_time': '2022-07-11 14:28:06', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '董事长', 'code': 'ceo', 'sort': 1, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:10', 'update_time': '2022-07-11 14:29:10', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '项目经理', 'code': 'se', 'sort': 2, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 3, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:40', 'update_time': '2022-07-11 14:29:40', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '人力资源', 'code': 'hr', 'sort': 3, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:30:20', 'update_time': '2022-07-11 14:30:20', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通员工', 'code': 'user', 'sort': 4, 'status': '0', 'search': None, 'remark': None, 'creator': 1}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': 1, 'remark': None, 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [], 'role': [1], 'status': '1'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功··'}	True	1	\N	{}	\N
224	\N	\N	2022-07-14 11:22:37.620054+08	2022-07-14 11:22:37.015306+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'SCNB', 'id': 58}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
460	\N	\N	2022-07-26 13:53:55.42686+08	2022-07-26 13:53:55.404904+08	用户表	/system/user/authRole/select_all	{'userId': '2', 'roleIds': '7,6,5'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'django.db.models.fields.related_descriptors.create_forward_many_to_many_manager.<locals>.ManyRelatedManager.add() argument after * must be an iterable, not Role'}	False	1	\N	{}	\N
445	\N	\N	2022-07-26 11:17:11.617559+08	2022-07-26 11:17:11.54826+08	用户表	/system/user/authRole/cancel_all	{'userId': '2', 'roleIds': ','}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '取消授权成功'}	True	1	\N	{}	\N
629	\N	\N	2022-07-27 20:15:30.115897+08	2022-07-27 20:14:53.517544+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
225	\N	\N	2022-07-14 11:39:28.150811+08	2022-07-14 11:39:28.068033+08	角色表	/system/role/	{'name': '普通用户', 'key': 'common', 'sort': 2, 'status': '0', 'menu': [2, 14, 70, 71, 72, 15, 73, 74, 75, 78, 76, 77, 16, 17, 18, 19], 'dept': [], 'menu_check_strictly': True, 'dept_check_strictly': True, 'remark': '普通用户'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': {'dept': [ErrorDetail(string='列表不能为空。', code='empty')]}}	False	1	\N	{}	\N
226	\N	\N	2022-07-14 11:39:43.699442+08	2022-07-14 11:39:43.620652+08	角色表	/system/role/	{'name': '普通用户', 'key': 'common', 'sort': 2, 'status': '0', 'menu': [2, 14, 70, 71, 72, 15, 73, 74, 75, 78, 76, 77, 16, 17, 18, 19], 'dept': [], 'menu_check_strictly': True, 'dept_check_strictly': True, 'remark': '普通用户'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': {'dept': [ErrorDetail(string='列表不能为空。', code='empty')]}}	False	1	\N	{}	\N
462	\N	\N	2022-07-26 13:54:29.462046+08	2022-07-26 13:54:10.278425+08	用户表	/system/user/authRole/select_all	{'userId': '2', 'roleIds': '7,6,5'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'django.db.models.fields.related_descriptors.create_forward_many_to_many_manager.<locals>.ManyRelatedManager.add() argument after * must be an iterable, not Role'}	False	1	\N	{}	\N
227	\N	\N	2022-07-14 11:40:37.037185+08	2022-07-14 11:40:36.96453+08	角色表	/system/role/	{'name': '普通用户', 'key': 'common', 'sort': 2, 'status': '0', 'menu': [2, 14, 70, 71, 72, 15, 73, 74, 75, 78, 76, 77, 16, 17, 18, 19], 'dept': [], 'menu_check_strictly': True, 'dept_check_strictly': True, 'remark': '普通用户'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': {'dept': [ErrorDetail(string='列表不能为空。', code='empty')]}}	False	1	\N	{}	\N
463	\N	\N	2022-07-26 13:58:35.487421+08	2022-07-26 13:55:54.551589+08	用户表	/system/user/authRole/select_all	{'userId': '2', 'roleIds': '7,6,5'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'django.db.models.fields.related_descriptors.create_forward_many_to_many_manager.<locals>.ManyRelatedManager.add() argument after * must be an iterable, not Role'}	False	1	\N	{}	\N
384	\N	\N	2022-07-22 16:16:15.67816+08	2022-07-22 16:16:15.143251+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'lkry', 'id': 118}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
695	\N	\N	2022-07-28 11:25:27.714675+08	2022-07-28 11:25:27.21996+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'qkpk', 'id': 341}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
633	\N	\N	2022-07-28 09:16:08.96021+08	2022-07-28 09:16:08.96021+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
228	\N	\N	2022-07-14 13:54:25.655352+08	2022-07-14 11:41:52.846677+08	角色表	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
464	\N	\N	2022-07-26 13:58:53.229746+08	2022-07-26 13:58:46.015465+08	用户表	/system/user/authRole/select_all	{'userId': '2', 'roleIds': '7,6,5'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '用户授权成功'}	True	1	\N	{}	\N
229	\N	\N	2022-07-14 13:58:37.826773+08	2022-07-14 13:58:37.370842+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ZMVU', 'id': 59}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
230	\N	\N	2022-07-14 16:01:45.119659+08	2022-07-14 16:01:45.119659+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
528	\N	\N	2022-07-27 13:31:53.931956+08	2022-07-27 13:31:53.931956+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
634	\N	\N	2022-07-28 09:16:09.167668+08	2022-07-28 09:16:09.131753+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1OTAxMDQ5MywiaWF0IjoxNjU4OTI0MDkzLCJqdGkiOiIyZWUzNDJlMGNiMjQ0MDk5YmFhYTRiMWVjMWRkYmMyNSIsInVzZXJfaWQiOjF9.7c821zIHnyAldC7x8LtMOmt8c15HMvvjmHOZEJrRdww'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	1	\N	{}	\N
590	\N	\N	2022-07-27 16:05:11.950304+08	2022-07-27 16:05:11.474875+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'qwuy', 'id': 257}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
697	\N	\N	2022-07-28 11:32:10.915037+08	2022-07-28 11:32:10.891101+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1OTA2NTEyNywiaWF0IjoxNjU4OTc4NzI3LCJqdGkiOiJkZDA2NzRkM2M2MDE0YWYxOWFkNThlNDg0MGE0Mjk5NyIsInVzZXJfaWQiOjF9.EfNu3hjcQEoVvWzOkzNAoCCE4pt8ItP5Ocbdq0ujdSE'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	\N	\N	{}	\N
760	\N	\N	2022-07-28 14:30:33.005409+08	2022-07-28 14:30:32.986459+08		/token/refresh	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
234	\N	\N	2022-07-14 16:05:04.888132+08	2022-07-14 16:05:04.299892+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'FCXB', 'id': 60}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
1	\N	\N	2022-07-07 17:36:51.234542+08	2022-07-07 17:36:51.234542+08	\N	/system/api_login	{'next': '/', 'csrfmiddlewaretoken': 'T6UGj7sSMARQ2T6FkklPiruuOnfriiB21sX0tLrvsXLpkxUUmkx2RrirIEgk79WF', 'username': 'superadmin', 'password': '***********'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '账号/密码错误'}	true	\N	\N	{}	\N
2	\N	\N	2022-07-07 17:37:05.644355+08	2022-07-07 17:37:05.644355+08	\N	/system/api_login	{'next': '/', 'csrfmiddlewaretoken': 'jGc3tBjY2gbkwGGQxxUvo8vKmDdEgqAlr2fnDfiBID5TOku5zx6IX8jHgUex5hVY', 'username': 'superadmin', 'password': '***********'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '账号/密码错误'}	true	\N	\N	{}	\N
3	\N	\N	2022-07-07 17:37:33.510353+08	2022-07-07 17:37:33.510353+08	\N	/system/api_login	{'next': '/', 'csrfmiddlewaretoken': 'Ra4HTVomAj5bouEGWPEwPtpU2D023b8TZw713znZgGZKG8sVYPQJotdRWU1VS2tw', 'username': 'superadmin', 'password': '***********'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '账号/密码错误'}	true	\N	\N	{}	\N
4	\N	\N	2022-07-07 17:38:39.458783+08	2022-07-07 17:38:39.458783+08	\N	/system/api_login	{'next': '/', 'csrfmiddlewaretoken': 'KKfQKQFP465xCTjHPaNCfLeympElbtfqS6iaUuEsKtZ6Ux7WRaZPOL2vgGFe0kA3', 'username': 'superadmin', 'password': '***********'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '账号/密码错误'}	true	\N	\N	{}	\N
5	\N	\N	2022-07-07 17:38:56.951661+08	2022-07-07 17:38:56.951661+08	\N	/system/api_login	{'next': '/', 'csrfmiddlewaretoken': 'ZQnQZ9t7sGFJ6Lf2SwBkvAS5IuHoz87w7cqa9NsK83ziop3hUwNx4AG2CLIhoZs9', 'username': 'superadmin', 'password': '***********'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '账号/密码错误'}	true	\N	\N	{}	\N
6	\N	\N	2022-07-07 17:39:08.2164+08	2022-07-07 17:39:08.2164+08	\N	/api-auth/login/	{'csrfmiddlewaretoken': 'qGgxBtoz4nDwkxoGmOQqWQ58JGFD3RH1y2jRL7ncKKx5CbcVoO2DvQT5DXGwSI2E', 'next': '/system/api_login', 'username': 'superadmin', 'password': '***********', 'submit': 'Log in'}	POST	\N	127.0.0.1	Edge 103.0.1264	\N	Windows 10	{'code': None, 'msg': None}	false	1	\N	{}	\N
7	\N	\N	2022-07-07 17:44:20.247982+08	2022-07-07 17:44:20.247982+08	\N	/system/api_login	{'csrfmiddlewaretoken': 'NvNU5zYb2itTY9x7xt0cLvtPb1HTEZvYjsTuh8dLmECCBRRyFZaFvZ51dx2G6ov7', 'username': 'superadmin', 'password': '***********'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '账号/密码错误'}	true	\N	\N	{}	\N
8	\N	\N	2022-07-07 17:50:38.470254+08	2022-07-07 17:50:38.470254+08	\N	/system/api_login	{'csrfmiddlewaretoken': 'prPNTmRuxUvFvE9ZvaDd3YVNLseKbemjVoVn5V64RgEo8mtqDGNGNsxZNYzxDDms', 'username': 'superadmin', 'password': '***********'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '账号/密码错误'}	true	\N	\N	{}	\N
9	\N	\N	2022-07-07 17:51:08.34491+08	2022-07-07 17:51:08.34491+08	\N	/system/api_login	{'csrfmiddlewaretoken': 'prPNTmRuxUvFvE9ZvaDd3YVNLseKbemjVoVn5V64RgEo8mtqDGNGNsxZNYzxDDms', 'username': 'superadmin', 'password': '***********'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '账号/密码错误'}	true	\N	\N	{}	\N
784	\N	\N	2022-07-28 15:46:03.947564+08	2022-07-28 15:45:56.668034+08		/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
10	\N	\N	2022-07-07 17:52:06.498612+08	2022-07-07 17:52:06.498612+08	\N	/system/api_login	{'next': '/', 'csrfmiddlewaretoken': 'em9snwsJVoGHpqGtpUvXqgp8AOVaR8LkKjf2z5HjfKPq280UxqFqaK1kCkgXjxLt', 'username': 'superadmin', 'password': '***********'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '账号/密码错误'}	true	\N	\N	{}	\N
11	\N	\N	2022-07-07 17:54:26.346312+08	2022-07-07 17:54:26.058179+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '6', 'id': 1}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	true	\N	\N	{}	\N
12	\N	\N	2022-07-07 18:06:28.306345+08	2022-07-07 18:06:28.306345+08	\N	/system/api_login	{'next': '/', 'csrfmiddlewaretoken': 'eocGZzceGufFiRx8q5h9aWSjmzLVpuImKligb8rO0QooVzRzyBrCUquvo56IRTIv', 'username': 'superadmin', 'password': '***********'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '账号/密码错误'}	true	\N	\N	{}	\N
13	\N	\N	2022-07-07 18:20:37.481122+08	2022-07-07 18:20:37.482127+08	\N	/system/api_login	{'next': '/', 'csrfmiddlewaretoken': 'U2qFUJLTsHHpWBvN1Ju1Ro4B3IUZgPYBqZwf6i0tM3Q8zjPe9fEuBSGN5efMIeYK', 'username': 'superadmin', 'password': '***********'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '账号/密码错误'}	true	\N	\N	{}	\N
14	\N	\N	2022-07-08 09:41:09.113754+08	2022-07-08 09:41:09.113754+08	\N	/system/api_login	{'next': '/', 'csrfmiddlewaretoken': 'F1BR88Vn1YwqFAQv8tccE6P8oAVAKDaVbYHrkHaXlkF9iiaWgZmFoArkq6gnc2a4', 'username': 'superadmin', 'password': '***********'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '账号/密码错误'}	true	\N	\N	{}	\N
15	\N	\N	2022-07-08 09:42:16.110817+08	2022-07-08 09:42:16.110817+08	\N	/api-auth/login/	{'csrfmiddlewaretoken': '1Bmeus4LnjsoyKVJzyRZS72NFANMDO7ixysOG1jlHFB7bsfaH41sCBEZH68z5d7r', 'next': '/', 'username': 'superadmin', 'password': '***********', 'submit': 'Log in'}	POST	\N	127.0.0.1	Edge 103.0.1264	\N	Windows 10	{'code': None, 'msg': None}	false	1	\N	{}	\N
16	\N	\N	2022-07-08 09:43:30.513282+08	2022-07-08 09:43:30.201928+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '12', 'id': 4}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	true	\N	\N	{}	\N
468	\N	\N	2022-07-26 14:09:04.381786+08	2022-07-26 14:09:04.345882+08	用户表	/system/user/authRole/cancel_all	{'userId': '2', 'roleIds': '7,6,5'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '取消授权成功'}	True	1	\N	{}	\N
389	\N	\N	2022-07-25 10:10:25.146978+08	2022-07-25 10:10:24.601836+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'gmij', 'id': 123}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
21	\N	\N	2022-07-08 18:10:34.010729+08	2022-07-08 18:10:33.973862+08	字典表	/system/dict/data/	{'label': '失败', 'value': '1', 'classes': 'danger', 'sort': 2, 'status': '0', 'remark': '停用状态', 'type': 'sys_common_status'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
17	\N	\N	2022-07-08 09:46:30.914351+08	2022-07-08 09:44:40.072739+08		/api-auth/login/	{'csrfmiddlewaretoken': 'SOCLo3Cgf98CcV3Gf313RdD2HJInkpIF8zoQaGU5k2SzzJS4OPyjfDlYRE1Kk52N', 'next': '', 'username': 'superadmin', 'password': '***********', 'submit': 'Log in'}	POST	\N	127.0.0.1	Edge 103.0.1264	\N	Windows 10	{'code': None, 'msg': None}	false	1	\N	{}	\N
18	\N	\N	2022-07-08 13:51:30.926399+08	2022-07-08 13:51:30.069824+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'wfxa', 'id': 7}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	true	1	\N	{}	\N
19	\N	\N	2022-07-08 17:52:58.749055+08	2022-07-08 17:52:58.143995+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'srby', 'id': 8}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	true	1	\N	{}	\N
20	\N	\N	2022-07-08 18:09:49.377062+08	2022-07-08 18:09:49.336173+08	字典表	/system/dict/data/	{'label': '成功', 'value': '0', 'classes': 'primary', 'sort': 1, 'status': '0', 'remark': '正常状态', 'type': 'sys_common_status'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
22	\N	\N	2022-07-11 09:03:25.118772+08	2022-07-11 09:03:13.583152+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'tvlv', 'id': 9}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': "HTTPSConnectionPool(host='ip.django-vue-admin.com', port=443): Max retries exceeded with url: /ip/analysis (Caused by NewConnectionError('<urllib3.connection.HTTPSConnection object at 0x000001CEDC1C8D60>: Failed to establish a new connection: [Errno 11001] getaddrinfo failed'))"}	false	1	\N	{}	\N
23	\N	\N	2022-07-11 09:03:38.005745+08	2022-07-11 09:03:37.678242+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'xdvo', 'id': 10}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': "HTTPSConnectionPool(host='ip.django-vue-admin.com', port=443): Max retries exceeded with url: /ip/analysis (Caused by NewConnectionError('<urllib3.connection.HTTPSConnection object at 0x000001CEDC1DDDE0>: Failed to establish a new connection: [Errno 11001] getaddrinfo failed'))"}	false	1	\N	{}	\N
63	\N	\N	2022-07-11 13:55:34.997708+08	2022-07-11 13:55:22.969491+08		/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '注销成功'}	true	1	\N	{}	\N
64	\N	\N	2022-07-11 14:06:38.156662+08	2022-07-11 14:06:37.659597+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'jcbq', 'id': 37}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	true	1	\N	{}	\N
24	\N	\N	2022-07-11 09:04:08.854857+08	2022-07-11 09:04:08.459888+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'blsh', 'id': 11}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': "HTTPSConnectionPool(host='ip.django-vue-admin.com', port=443): Max retries exceeded with url: /ip/analysis (Caused by NewConnectionError('<urllib3.connection.HTTPSConnection object at 0x000001CEDC1DCC40>: Failed to establish a new connection: [Errno 11001] getaddrinfo failed'))"}	false	1	\N	{}	\N
237	\N	\N	2022-07-14 17:09:58.348104+08	2022-07-14 17:09:57.786126+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'NLBE', 'id': 61}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
390	\N	\N	2022-07-25 10:11:59.640978+08	2022-07-25 10:11:59.640978+08	角色表	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	{}	\N
25	\N	\N	2022-07-11 09:06:19.725214+08	2022-07-11 09:04:58.291608+08		/api-auth/login/	{'csrfmiddlewaretoken': 'VrA680ThCBFDkchSSCtfBIVar89c5WwM5g6hp4WxNaxyN9f3lq7mlCXtvPgB6mU8', 'next': '/', 'username': 'superadmin', 'password': '***********', 'submit': 'Log in'}	POST	\N	192.168.18.212	Edge 103.0.1264	\N	Windows 10	{'code': None, 'msg': None}	false	1	\N	{}	\N
26	\N	\N	2022-07-11 09:06:48.918298+08	2022-07-11 09:06:37.489375+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'hmfh', 'id': 15}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': "HTTPSConnectionPool(host='ip.django-vue-admin.com', port=443): Max retries exceeded with url: /ip/analysis (Caused by NewConnectionError('<urllib3.connection.HTTPSConnection object at 0x000001CEDCC3D840>: Failed to establish a new connection: [Errno 11001] getaddrinfo failed'))"}	false	1	\N	{}	\N
27	\N	\N	2022-07-11 09:06:55.659331+08	2022-07-11 09:06:55.634778+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'hmfh', 'id': 16}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '图片验证码错误'}	false	\N	\N	{}	\N
28	\N	\N	2022-07-11 09:07:16.235775+08	2022-07-11 09:07:04.774066+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'dkfw', 'id': 17}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': "HTTPSConnectionPool(host='ip.django-vue-admin.com', port=443): Max retries exceeded with url: /ip/analysis (Caused by NewConnectionError('<urllib3.connection.HTTPSConnection object at 0x000001CEDCC3CA60>: Failed to establish a new connection: [Errno 11001] getaddrinfo failed'))"}	false	1	\N	{}	\N
29	\N	\N	2022-07-11 09:11:44.466128+08	2022-07-11 09:10:58.663477+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'dkfw', 'id': 18}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '图片验证码错误'}	false	\N	\N	{}	\N
30	\N	\N	2022-07-11 09:12:40.758547+08	2022-07-11 09:11:54.161617+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'hqzj', 'id': 21}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': "HTTPSConnectionPool(host='ip.django-vue-admin.com', port=443): Max retries exceeded with url: /ip/analysis (Caused by NewConnectionError('<urllib3.connection.HTTPSConnection object at 0x000001CEDC1DFBE0>: Failed to establish a new connection: [Errno 11001] getaddrinfo failed'))"}	false	1	\N	{}	\N
31	\N	\N	2022-07-11 09:15:12.556804+08	2022-07-11 09:14:55.864327+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'vvsn', 'id': 23}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': "HTTPSConnectionPool(host='ip.django-vue-admin.com', port=443): Max retries exceeded with url: /ip/analysis (Caused by NewConnectionError('<urllib3.connection.HTTPSConnection object at 0x0000021194DA9FF0>: Failed to establish a new connection: [Errno 11001] getaddrinfo failed'))"}	false	1	\N	{}	\N
32	\N	\N	2022-07-11 09:16:50.821328+08	2022-07-11 09:16:34.131454+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'lcjn', 'id': 25}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': "HTTPSConnectionPool(host='ip.django-vue-admin.com', port=443): Max retries exceeded with url: /ip/analysis (Caused by NewConnectionError('<urllib3.connection.HTTPSConnection object at 0x0000026495A4B190>: Failed to establish a new connection: [Errno 11001] getaddrinfo failed'))"}	false	1	\N	{}	\N
33	\N	\N	2022-07-11 09:17:59.143963+08	2022-07-11 09:17:47.692459+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'SOFR', 'id': 27}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': "HTTPSConnectionPool(host='ip.django-vue-admin.com', port=443): Max retries exceeded with url: /ip/analysis (Caused by NewConnectionError('<urllib3.connection.HTTPSConnection object at 0x0000026495C0B9A0>: Failed to establish a new connection: [Errno 11001] getaddrinfo failed'))"}	false	1	\N	{}	\N
34	\N	\N	2022-07-11 09:18:13.086272+08	2022-07-11 09:18:13.061212+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'SOFR', 'id': 28}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '图片验证码错误'}	false	\N	\N	{}	\N
35	\N	\N	2022-07-11 09:19:23.463475+08	2022-07-11 09:18:27.91998+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'iret', 'id': 29}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': "HTTPSConnectionPool(host='ip.django-vue-admin.com', port=443): Max retries exceeded with url: /ip/analysis (Caused by NewConnectionError('<urllib3.connection.HTTPSConnection object at 0x0000026495BEE860>: Failed to establish a new connection: [Errno 11001] getaddrinfo failed'))"}	false	1	\N	{}	\N
36	\N	\N	2022-07-11 09:29:17.426403+08	2022-07-11 09:29:11.16104+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'xksy', 'id': 31}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': 'list indices must be integers or slices, not str'}	false	1	\N	{}	\N
37	\N	\N	2022-07-11 09:30:17.623462+08	2022-07-11 09:30:17.299737+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'rtqq', 'id': 34}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	true	1	\N	{}	\N
38	\N	\N	2022-07-11 09:55:01.400935+08	2022-07-11 09:55:01.359732+08	字典表	/system/dict/data/	{'label': '男', 'value': '0', 'classes': 'default', 'sort': 1, 'status': '0', 'remark': '性别男', 'type': 'sys_user_sex'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
39	\N	\N	2022-07-11 09:55:32.154929+08	2022-07-11 09:55:32.11965+08	字典表	/system/dict/data/	{'label': '女', 'value': '1', 'classes': 'default', 'sort': 2, 'status': '0', 'remark': '性别女', 'type': 'sys_user_sex'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
40	\N	\N	2022-07-11 09:56:14.824152+08	2022-07-11 09:56:14.788247+08	字典表	/system/dict/data/	{'label': '未知', 'value': '2', 'classes': 'default', 'sort': 3, 'status': '0', 'remark': '性别未知', 'type': 'sys_user_sex'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
239	\N	\N	2022-07-14 17:41:24.754421+08	2022-07-14 17:41:24.264125+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'YHAN', 'id': 65}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
392	\N	\N	2022-07-25 10:14:26.866775+08	2022-07-25 10:14:26.866775+08	角色表	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	{}	\N
41	\N	\N	2022-07-11 09:58:39.364324+08	2022-07-11 09:58:39.31968+08	字典表	/system/dict/data/	{'label': '显示', 'value': '0', 'classes': 'default', 'sort': 1, 'status': '0', 'remark': '菜单显示', 'type': 'sys_show_hide'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
42	\N	\N	2022-07-11 10:37:49.291011+08	2022-07-11 10:37:49.256172+08	字典表	/system/dict/data/	{'label': '隐藏', 'value': '1', 'classes': 'default', 'sort': 2, 'status': '0', 'remark': '菜单隐藏', 'type': 'sys_show_hide'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
195	\N	\N	2022-07-13 17:43:44.721982+08	2022-07-13 17:43:44.680444+08	菜单表	/system/menu/	{'parent': 15, 'name': '任务查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'monitor:job:query'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
43	\N	\N	2022-07-11 10:55:11.728648+08	2022-07-11 10:55:11.675411+08	字典表	/system/dict/data/4/	{'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 09:58:39', 'update_time': '2022-07-11 09:58:39', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'type': 'sys_show_hide', 'css': None, 'default': True, 'label': '显示', 'sort': 1, 'value': '0', 'isDefault': None, 'classes': 'primary', 'remark': '菜单显示', 'status': '0', 'creator': 1}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	true	1	\N	{}	\N
44	\N	\N	2022-07-11 10:56:59.098937+08	2022-07-11 10:56:59.045091+08	字典表	/system/dict/data/5/	{'id': 5, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 10:37:49', 'update_time': '2022-07-11 10:37:49', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'type': 'sys_show_hide', 'css': None, 'default': True, 'label': '隐藏', 'sort': '2', 'value': '1', 'isDefault': None, 'classes': 'danger', 'remark': '隐藏菜单', 'status': '0', 'creator': 1}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	true	1	\N	{}	\N
45	\N	\N	2022-07-11 10:58:23.94213+08	2022-07-11 10:58:23.909217+08	字典表	/system/dict/data/	{'label': '正常', 'value': '0', 'classes': 'primary', 'sort': 1, 'status': '0', 'remark': '正常状态', 'type': 'sys_normal_disable'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
46	\N	\N	2022-07-11 10:58:58.632809+08	2022-07-11 10:58:58.598898+08	字典表	/system/dict/data/	{'label': '停用', 'value': '1', 'classes': 'danger', 'sort': 2, 'status': '0', 'remark': '停用状态', 'type': 'sys_normal_disable'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
47	\N	\N	2022-07-11 11:00:38.883621+08	2022-07-11 11:00:38.849713+08	字典表	/system/dict/data/	{'label': '正常', 'value': '0', 'classes': 'primary', 'sort': 1, 'status': '0', 'remark': '正常状态', 'type': 'sys_job_status'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
48	\N	\N	2022-07-11 11:01:20.662446+08	2022-07-11 11:01:20.630561+08	字典表	/system/dict/data/	{'label': '停止', 'value': '1', 'classes': 'default', 'sort': 2, 'status': '0', 'remark': '停止状态', 'type': 'sys_job_status'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
393	\N	\N	2022-07-25 10:14:55.063581+08	2022-07-25 10:14:55.063581+08	角色表	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	{}	\N
49	\N	\N	2022-07-11 11:02:14.987906+08	2022-07-11 11:02:14.935046+08	字典表	/system/dict/data/11/	{'id': 11, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 11:01:20', 'update_time': '2022-07-11 11:01:20', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'type': 'sys_job_status', 'css': None, 'default': True, 'label': '停止', 'sort': '2', 'value': '1', 'isDefault': None, 'classes': 'danger', 'remark': '停止状态', 'status': '0', 'creator': 1}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	true	1	\N	{}	\N
50	\N	\N	2022-07-11 11:03:50.923005+08	2022-07-11 11:03:50.888217+08	字典表	/system/dict/data/	{'label': '默认', 'value': 'DEFAULT', 'classes': 'default', 'sort': 0, 'status': '0', 'remark': '默认分组', 'type': 'sys_job_group'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
51	\N	\N	2022-07-11 11:05:07.50491+08	2022-07-11 11:05:07.472205+08	字典表	/system/dict/data/	{'label': '系统', 'value': 'SYSTEM', 'classes': 'default', 'sort': 2, 'status': '0', 'remark': '系统分组', 'type': 'sys_job_group'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
52	\N	\N	2022-07-11 11:05:17.480566+08	2022-07-11 11:05:17.429525+08	字典表	/system/dict/data/12/	{'id': 12, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 11:03:50', 'update_time': '2022-07-11 11:03:50', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'type': 'sys_job_group', 'css': None, 'default': True, 'label': '默认', 'sort': 1, 'value': 'DEFAULT', 'isDefault': None, 'classes': 'default', 'remark': '默认分组', 'status': '0', 'creator': 1}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	true	1	\N	{}	\N
53	\N	\N	2022-07-11 11:18:55.829367+08	2022-07-11 11:18:55.789804+08	字典表	/system/dict/data/	{'label': '是', 'value': '0', 'classes': 'primary', 'sort': 1, 'status': '0', 'remark': '系统默认是', 'type': 'sys_yes_no'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
54	\N	\N	2022-07-11 11:19:51.093523+08	2022-07-11 11:19:51.057851+08	字典表	/system/dict/data/	{'label': '否', 'value': '1', 'classes': 'danger', 'sort': 2, 'status': '0', 'remark': '系统默认否', 'type': 'sys_yes_no'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
55	\N	\N	2022-07-11 11:21:45.397153+08	2022-07-11 11:21:45.363684+08	字典表	/system/dict/data/	{'label': '通知', 'value': '0', 'classes': 'info', 'sort': 1, 'status': '0', 'remark': '通知', 'type': 'sys_notice_type'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
56	\N	\N	2022-07-11 11:22:53.714827+08	2022-07-11 11:22:53.677655+08	字典表	/system/dict/data/	{'label': '公告', 'value': '1', 'classes': 'success', 'sort': 2, 'status': '0', 'remark': '公告', 'type': 'sys_notice_type'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
822	\N	\N	2022-07-30 10:17:08.846598+08	2022-07-30 10:17:08.845601+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	False	\N	\N	{}	\N
241	\N	\N	2022-07-15 14:27:15.734533+08	2022-07-15 14:27:15.709454+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'QJMV', 'id': 69}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '验证码过期'}	False	\N	\N	{}	\N
57	\N	\N	2022-07-11 11:23:17.179585+08	2022-07-11 11:23:17.131713+08	字典表	/system/dict/data/16/	{'id': 16, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 11:21:45', 'update_time': '2022-07-11 11:21:45', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'type': 'sys_notice_type', 'css': None, 'default': True, 'label': '通知', 'sort': '1', 'value': '0', 'isDefault': None, 'classes': 'warning', 'remark': '通知', 'status': '0', 'creator': 1}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	true	1	\N	{}	\N
58	\N	\N	2022-07-11 11:24:36.541925+08	2022-07-11 11:24:36.507063+08	字典表	/system/dict/data/	{'label': '正常', 'value': '0', 'classes': 'primary', 'sort': 1, 'status': '0', 'remark': '正常状态', 'type': 'sys_notice_status'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
59	\N	\N	2022-07-11 11:25:32.593734+08	2022-07-11 11:25:32.561293+08	字典表	/system/dict/data/	{'label': '关闭', 'value': '1', 'classes': 'danger', 'sort': 2, 'status': '0', 'remark': '关闭状态', 'type': 'sys_notice_status'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
61	\N	\N	2022-07-11 11:35:36.13027+08	2022-07-11 11:35:36.13027+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	false	\N	\N	{}	\N
60	\N	\N	2022-07-11 11:33:10.755883+08	2022-07-11 11:27:55.873718+08	字典表	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	false	\N	\N	{}	\N
62	\N	\N	2022-07-11 13:53:04.665739+08	2022-07-11 13:53:04.665739+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	false	\N	\N	{}	\N
65	\N	\N	2022-07-11 14:08:32.74618+08	2022-07-11 14:08:32.69962+08	字典表	/system/dict/data/12/	{'id': 12, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 11:18:55', 'update_time': '2022-07-11 11:18:55', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'type': 'sys_yes_no', 'css': None, 'default': True, 'label': '是', 'sort': 1, 'value': 'Y', 'isDefault': None, 'classes': 'primary', 'remark': '系统默认是', 'status': '0', 'creator': 1}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	true	1	\N	{}	\N
83	\N	\N	2022-07-11 15:37:33.949908+08	2022-07-11 15:37:33.916139+08	系统配置表	/system/config/	{'name': '用户管理-账号初始密码', 'key': 'sys.user.initPassword', 'value': '123456', 'type': 'Y', 'remark': '初始化密码 123456'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
66	\N	\N	2022-07-11 14:08:42.974158+08	2022-07-11 14:08:42.922009+08	字典表	/system/dict/data/13/	{'id': 13, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 11:19:51', 'update_time': '2022-07-11 11:19:51', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'type': 'sys_yes_no', 'css': None, 'default': True, 'label': '否', 'sort': '2', 'value': 'N', 'isDefault': None, 'classes': 'danger', 'remark': '系统默认否', 'status': '0', 'creator': 1}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	true	1	\N	{}	\N
84	\N	\N	2022-07-11 15:38:14.901509+08	2022-07-11 15:38:14.870593+08	系统配置表	/system/config/	{'name': '主框架页-侧边栏主题', 'key': 'sys.index.sideTheme', 'value': 'theme-dark', 'type': 'Y', 'remark': '深色主题theme-dark，浅色主题theme-light'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
242	\N	\N	2022-07-15 14:27:24.497559+08	2022-07-15 14:27:23.808541+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'kuop', 'id': 70}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
67	\N	\N	2022-07-11 14:10:48.320299+08	2022-07-11 14:10:48.219642+08	字典表	/system/dict/data/	{'label': '导出', 'value': '5', 'classes': 'warning', 'sort': 5, 'status': '0', 'remark': '导出操作', 'type': 'sys_oper_type'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dict_data_pkey"\\nDETAIL:  键值"(id)=(21)" 已经存在\\n'}	false	1	\N	{}	\N
68	\N	\N	2022-07-11 14:10:51.800158+08	2022-07-11 14:10:51.765073+08	字典表	/system/dict/data/	{'label': '导出', 'value': '5', 'classes': 'warning', 'sort': 5, 'status': '0', 'remark': '导出操作', 'type': 'sys_oper_type'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
69	\N	\N	2022-07-11 14:11:04.70201+08	2022-07-11 14:11:04.653653+08	字典表	/system/dict/data/18/	{'id': 18, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 11:27:55', 'update_time': '2022-07-11 11:27:55', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'type': 'sys_oper_type', 'css': '', 'default': True, 'label': '新增', 'sort': '1', 'value': '1', 'isDefault': None, 'classes': 'info', 'remark': '新增操作', 'status': '0', 'creator': 1}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	true	1	\N	{}	\N
70	\N	\N	2022-07-11 14:11:15.677878+08	2022-07-11 14:11:15.629009+08	字典表	/system/dict/data/19/	{'id': 19, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 11:27:55', 'update_time': '2022-07-11 11:27:55', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'type': 'sys_oper_type', 'css': '', 'default': True, 'label': '修改', 'sort': '2', 'value': '2', 'isDefault': None, 'classes': 'info', 'remark': '修改操作', 'status': '0', 'creator': 1}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	true	1	\N	{}	\N
71	\N	\N	2022-07-11 14:11:20.197484+08	2022-07-11 14:11:20.139048+08	字典表	/system/dict/data/20/	{'id': 20, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 11:27:55', 'update_time': '2022-07-11 11:27:55', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'type': 'sys_oper_type', 'css': '', 'default': True, 'label': '删除', 'sort': '3', 'value': '3', 'isDefault': None, 'classes': 'danger', 'remark': '删除操作', 'status': '0', 'creator': 1}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	true	1	\N	{}	\N
72	\N	\N	2022-07-11 14:11:24.143218+08	2022-07-11 14:11:24.091021+08	字典表	/system/dict/data/21/	{'id': 21, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 11:27:55', 'update_time': '2022-07-11 11:27:55', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'type': 'sys_oper_type', 'css': '', 'default': True, 'label': '授权', 'sort': '4', 'value': '4', 'isDefault': None, 'classes': 'primary', 'remark': '授权操作', 'status': '0', 'creator': 1}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	true	1	\N	{}	\N
396	\N	\N	2022-07-25 10:19:44.53462+08	2022-07-25 10:19:44.53462+08	角色表	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	{}	\N
475	\N	\N	2022-07-26 14:19:35.338002+08	2022-07-26 14:19:35.310048+08		/system/login	{'username': 'admin', 'password': '***********', 'captcha': 'kzgo', 'id': 135}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': ErrorDetail(string='账号/密码不正确', code='no_active_account')}	False	\N	\N	{}	\N
644	\N	\N	2022-07-28 09:44:00.282365+08	2022-07-28 09:43:31.011532+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
73	\N	\N	2022-07-11 14:11:50.879154+08	2022-07-11 14:11:50.844471+08	字典表	/system/dict/data/	{'label': '导入', 'value': '6', 'classes': 'warning', 'sort': 6, 'status': '0', 'remark': '导入操作', 'type': 'sys_oper_type'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
74	\N	\N	2022-07-11 14:12:15.774438+08	2022-07-11 14:12:15.738224+08	字典表	/system/dict/data/	{'label': '强退', 'value': '7', 'classes': 'danger', 'sort': 7, 'status': '0', 'remark': '强退操作', 'type': 'sys_oper_type'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
75	\N	\N	2022-07-11 14:12:47.580217+08	2022-07-11 14:12:47.547268+08	字典表	/system/dict/data/	{'label': '生成代码', 'value': '8', 'classes': 'warning', 'sort': 8, 'status': '0', 'remark': '生成操作', 'type': 'sys_oper_type'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
76	\N	\N	2022-07-11 14:13:13.846035+08	2022-07-11 14:13:13.813123+08	字典表	/system/dict/data/	{'label': '清空数据', 'value': '9', 'classes': 'danger', 'sort': 9, 'status': '0', 'remark': '清空操作', 'type': 'sys_oper_type'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
77	\N	\N	2022-07-11 14:27:44.9051+08	2022-07-11 14:27:44.871985+08	岗位表	/system/post/	{'code': 'ceo', 'name': '董事长', 'sort': 1, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
78	\N	\N	2022-07-11 14:28:06.751329+08	2022-07-11 14:28:06.705957+08	岗位表	/system/post/1/	{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:27:44', 'update_time': '2022-07-11 14:27:44', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '董事长', 'code': 'ceo', 'sort': 1, 'status': '0', 'search': None, 'remark': None, 'creator': 1}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	true	1	\N	{}	\N
79	\N	\N	2022-07-11 14:29:10.966924+08	2022-07-11 14:29:10.933012+08	岗位表	/system/post/	{'code': 'se', 'name': '项目经理', 'sort': 2, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
80	\N	\N	2022-07-11 14:29:40.730802+08	2022-07-11 14:29:40.696452+08	岗位表	/system/post/	{'code': 'hr', 'name': '人力资源', 'sort': 3, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
81	\N	\N	2022-07-11 14:30:20.663977+08	2022-07-11 14:30:20.630951+08	岗位表	/system/post/	{'code': 'user', 'name': '普通员工', 'sort': 4, 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
82	\N	\N	2022-07-11 15:26:54.223229+08	2022-07-11 15:26:54.180286+08	系统配置表	/system/config/	{'name': '主框架页-默认皮肤样式名称', 'key': 'sys.index.skinName', 'value': 'skin-blue', 'type': 'Y', 'remark': '蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
397	\N	\N	2022-07-25 10:23:06.177496+08	2022-07-25 10:23:06.177496+08	角色表	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	{}	\N
85	\N	\N	2022-07-11 15:38:58.731814+08	2022-07-11 15:38:58.700495+08	系统配置表	/system/config/	{'name': '账号自助-验证码开关', 'key': 'sys.account.captchaOnOff', 'value': 'true', 'type': 'Y', 'remark': '是否开启验证码功能（true开启，false关闭）'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
86	\N	\N	2022-07-11 15:39:29.373552+08	2022-07-11 15:39:29.341176+08	系统配置表	/system/config/	{'name': '账号自助-是否开启用户注册功能', 'key': 'sys.account.registerUser', 'value': 'false', 'type': 'Y', 'remark': '是否开启注册用户功能（true开启，false关闭）'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
87	\N	\N	2022-07-11 15:42:19.89134+08	2022-07-11 15:42:19.849453+08	部门表	/system/dept/	{'name': '深圳总公司', 'sort': 1, 'leader': '若依', 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
88	\N	\N	2022-07-11 15:44:20.536533+08	2022-07-11 15:44:20.481244+08	部门表	/system/dept/1/	{}	DELETE	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '删除成功'}	true	1	\N	{}	\N
89	\N	\N	2022-07-11 15:48:59.231509+08	2022-07-11 15:48:59.162108+08	部门表	/system/dept/	{'parent': 1, 'name': '深圳总公司', 'sort': 1, 'leader': '若依', 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
90	\N	\N	2022-07-11 15:49:38.933695+08	2022-07-11 15:49:38.892765+08	部门表	/system/dept/	{'parent': 1, 'name': '长沙分公司', 'sort': 2, 'leader': '若依', 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
91	\N	\N	2022-07-11 15:50:18.640695+08	2022-07-11 15:50:18.59859+08	部门表	/system/dept/	{'parent': 2, 'name': '研发部门', 'sort': 1, 'leader': '若依', 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
398	\N	\N	2022-07-25 10:33:10.139227+08	2022-07-25 10:33:10.139227+08	角色表	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	{}	\N
92	\N	\N	2022-07-11 15:51:28.206444+08	2022-07-11 15:51:28.161439+08	部门表	/system/dept/	{'parent': 2, 'name': '市场部门', 'sort': 2, 'leader': '若依', 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
93	\N	\N	2022-07-11 15:52:03.671227+08	2022-07-11 15:52:03.622352+08	部门表	/system/dept/	{'parent': 2, 'name': '测试部门', 'sort': 3, 'leader': '若依', 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
94	\N	\N	2022-07-11 15:52:32.572879+08	2022-07-11 15:52:32.527093+08	部门表	/system/dept/	{'parent': 2, 'name': '财务部门', 'sort': 4, 'leader': '若依', 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
95	\N	\N	2022-07-11 15:53:05.1832+08	2022-07-11 15:53:05.132338+08	部门表	/system/dept/	{'parent': 2, 'name': '运维部门', 'sort': 5, 'leader': '若依', 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
96	\N	\N	2022-07-11 15:53:35.665794+08	2022-07-11 15:53:35.616925+08	部门表	/system/dept/	{'parent': 3, 'name': '市场部门', 'sort': 1, 'leader': '若依', 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
97	\N	\N	2022-07-11 15:54:05.854672+08	2022-07-11 15:54:05.813779+08	部门表	/system/dept/	{'parent': 3, 'name': '财务部门', 'sort': 2, 'leader': '若依', 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	true	1	\N	{}	\N
98	\N	\N	2022-07-11 18:27:30.111966+08	2022-07-11 18:27:30.111966+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	false	\N	\N	{}	\N
246	\N	\N	2022-07-15 15:58:29.521925+08	2022-07-15 15:58:29.38629+08	角色表	/system/role/2/	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-15 15:53:51', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'admin': False, 'key': 'common', 'name': '普通角色', 'sort': 2, 'status': '0', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'remark': '普通角色', 'creator': 1, 'dept': [6], 'menu': [1, 5, 6, 7, 23, 31, 35]}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
399	\N	\N	2022-07-25 10:37:26.348716+08	2022-07-25 10:37:26.348716+08	角色表	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	{}	\N
478	\N	6	2022-07-26 14:30:11.068939+08	2022-07-26 14:23:26.441572+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	2	\N	{}	\N
99	\N	\N	2022-07-11 18:27:31.067238+08	2022-07-11 18:27:31.067238+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	false	\N	\N	{}	\N
100	\N	\N	2022-07-11 18:27:32.267386+08	2022-07-11 18:27:32.267386+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	false	\N	\N	{}	\N
101	\N	\N	2022-07-11 18:36:41.457072+08	2022-07-11 18:36:36.18915+08		/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '注销成功'}	true	1	\N	{}	\N
102	\N	\N	2022-07-11 18:37:49.401085+08	2022-07-11 18:36:52.990916+08		/system/logout	{}	POST	\N	192.168.18.212	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '注销成功'}	true	1	\N	{}	\N
103	\N	\N	2022-07-12 10:47:12.676004+08	2022-07-12 10:47:12.132462+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'YLQY', 'id': 41}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	true	1	\N	{}	\N
104	\N	\N	2022-07-12 13:55:40.175012+08	2022-07-12 13:55:39.647407+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'AMKP', 'id': 42}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	true	1	\N	{}	\N
105	\N	\N	2022-07-12 16:40:05.97897+08	2022-07-12 16:40:05.97897+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
431	\N	\N	2022-07-26 10:54:51.037967+08	2022-07-26 10:54:51.009045+08	用户表	/system/user/authRole/cancel	{'userId': '2', 'roleId': 2}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '取消授权成功'}	True	1	\N	{}	\N
106	\N	\N	2022-07-12 16:40:07.031503+08	2022-07-12 16:40:07.031503+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
400	\N	\N	2022-07-25 10:38:41.301252+08	2022-07-25 10:38:41.301252+08	角色表	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	{}	\N
648	\N	\N	2022-07-28 09:53:05.918854+08	2022-07-28 09:50:31.633077+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
107	\N	\N	2022-07-12 16:42:43.550193+08	2022-07-12 16:42:42.968627+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'TAEZ', 'id': 44}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
108	\N	\N	2022-07-12 17:28:26.929534+08	2022-07-12 17:28:26.761982+08	菜单表	/system/menu/	{'parent': 5, 'name': '用户查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:user:query'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(1)" 已经存在\\n'}	False	1	\N	{}	\N
109	\N	\N	2022-07-12 17:28:28.902078+08	2022-07-12 17:28:28.823288+08	菜单表	/system/menu/	{'parent': 5, 'name': '用户查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:user:query'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(2)" 已经存在\\n'}	False	1	\N	{}	\N
110	\N	\N	2022-07-12 17:28:30.237368+08	2022-07-12 17:28:30.181289+08	菜单表	/system/menu/	{'parent': 5, 'name': '用户查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:user:query'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(3)" 已经存在\\n'}	False	1	\N	{}	\N
111	\N	\N	2022-07-12 17:28:31.999431+08	2022-07-12 17:28:31.932608+08	菜单表	/system/menu/	{'parent': 5, 'name': '用户查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:user:query'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(4)" 已经存在\\n'}	False	1	\N	{}	\N
112	\N	\N	2022-07-12 17:28:34.541228+08	2022-07-12 17:28:34.483347+08	菜单表	/system/menu/	{'parent': 5, 'name': '用户查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:user:query'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(5)" 已经存在\\n'}	False	1	\N	{}	\N
113	\N	\N	2022-07-12 17:28:36.348102+08	2022-07-12 17:28:36.287266+08	菜单表	/system/menu/	{'parent': 5, 'name': '用户查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:user:query'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(6)" 已经存在\\n'}	False	1	\N	{}	\N
114	\N	\N	2022-07-12 17:28:37.372066+08	2022-07-12 17:28:37.313457+08	菜单表	/system/menu/	{'parent': 5, 'name': '用户查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:user:query'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(7)" 已经存在\\n'}	False	1	\N	{}	\N
115	\N	\N	2022-07-12 17:28:38.507683+08	2022-07-12 17:28:38.448841+08	菜单表	/system/menu/	{'parent': 5, 'name': '用户查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:user:query'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(8)" 已经存在\\n'}	False	1	\N	{}	\N
116	\N	\N	2022-07-12 17:28:40.106508+08	2022-07-12 17:28:40.048665+08	菜单表	/system/menu/	{'parent': 5, 'name': '用户查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:user:query'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(9)" 已经存在\\n'}	False	1	\N	{}	\N
117	\N	\N	2022-07-12 17:28:41.211767+08	2022-07-12 17:28:41.158875+08	菜单表	/system/menu/	{'parent': 5, 'name': '用户查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:user:query'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(10)" 已经存在\\n'}	False	1	\N	{}	\N
401	\N	\N	2022-07-25 10:43:15.191907+08	2022-07-25 10:43:15.191907+08	角色表	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	{}	\N
118	\N	\N	2022-07-12 17:28:42.509216+08	2022-07-12 17:28:42.448345+08	菜单表	/system/menu/	{'parent': 5, 'name': '用户查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:user:query'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_menu_pkey"\\nDETAIL:  键值"(id)=(11)" 已经存在\\n'}	False	1	\N	{}	\N
119	\N	\N	2022-07-12 17:28:43.805775+08	2022-07-12 17:28:43.759736+08	菜单表	/system/menu/	{'parent': 5, 'name': '用户查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:user:query'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
120	\N	\N	2022-07-12 17:30:42.549336+08	2022-07-12 17:30:42.515428+08	角色表	/system/role/	{'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'menuIds': [1, 5, 12, 6, 7, 8, 9, 10, 11, 2, 3, 4], 'deptIds': [], 'menu_check_strictly': True, 'dept_check_strictly': True, 'remark': '超级管理员'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': {'dept': [ErrorDetail(string='该字段是必填项。', code='required')], 'menu': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	1	\N	{}	\N
121	\N	\N	2022-07-12 17:30:55.157228+08	2022-07-12 17:30:55.127308+08	角色表	/system/role/	{'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'menuIds': [1, 5, 12, 6, 7, 8, 9, 10, 11, 2, 3, 4], 'deptIds': [], 'menu_check_strictly': True, 'dept_check_strictly': True, 'remark': '超级管理员'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': {'dept': [ErrorDetail(string='该字段是必填项。', code='required')], 'menu': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	1	\N	{}	\N
122	\N	\N	2022-07-12 18:08:26.282489+08	2022-07-12 18:08:26.220926+08	角色表	/system/role/	{'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'menuIds': [1, 5, 12, 6, 7, 8, 9, 10, 11, 2, 3, 4], 'deptIds': [], 'menu_check_strictly': True, 'dept_check_strictly': True, 'remark': '超级管理员'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
123	\N	\N	2022-07-12 18:14:05.787045+08	2022-07-12 18:14:05.293032+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'HCUG', 'id': 46}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
124	\N	\N	2022-07-13 11:46:00.281156+08	2022-07-13 11:45:59.735037+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'HYRA', 'id': 48}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
125	\N	\N	2022-07-13 14:15:50.978899+08	2022-07-13 14:15:50.454044+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'IOKG', 'id': 49}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
196	\N	\N	2022-07-13 17:43:58.819043+08	2022-07-13 17:43:58.776959+08	菜单表	/system/menu/	{'parent': 15, 'name': '任务新增', 'type': 'F', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'monitor:job:add'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
249	\N	\N	2022-07-15 16:40:07.30397+08	2022-07-15 16:40:07.246125+08	角色表	/system/role/2/	{}	DELETE	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '删除成功'}	True	1	\N	{}	\N
402	\N	\N	2022-07-25 10:44:29.855013+08	2022-07-25 10:44:29.805181+08	角色表	/system/role/authUser/cancel	{'userId': 2, 'roleId': '2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "'QuerySet' object has no attribute 'role'"}	False	1	\N	{}	\N
606	\N	\N	2022-07-27 18:46:41.449703+08	2022-07-27 18:46:40.941741+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'rxxb', 'id': 285}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
126	\N	\N	2022-07-13 14:16:30.272988+08	2022-07-13 14:16:29.702019+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'NVJI', 'id': 50}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
127	\N	\N	2022-07-13 14:20:33.84398+08	2022-07-13 14:20:33.797157+08	菜单表	/system/menu/	{'parent': 1, 'name': '通知公告', 'icon': 'message', 'type': 'C', 'sort': 8, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'path': 'notice', 'component': 'system/notice/index', 'perms': 'system:notice:list'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
128	\N	\N	2022-07-13 14:46:56.016842+08	2022-07-13 14:46:55.969967+08	菜单表	/system/menu/	{'parent': 5, 'name': '用户查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:user:query'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
129	\N	\N	2022-07-13 14:50:08.41202+08	2022-07-13 14:50:08.35617+08	菜单表	/system/menu/	{'parent': 2, 'name': '在线用户', 'icon': 'online', 'type': 'C', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'monitor/online/index', 'path': 'online', 'perms': 'monitor:online:list'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
130	\N	\N	2022-07-13 15:37:04.918439+08	2022-07-13 15:37:04.865579+08	菜单表	/system/menu/15/	{'id': 15, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-13 14:50:08', 'update_time': '2022-07-13 14:50:08', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'icon': 'job', 'name': '定时任务', 'sort': 2, 'type': 'C', 'link': '1', 'path': 'job', 'component': 'monitor/job/index', 'component_name': None, 'status': '0', 'cache': False, 'visible': '0', 'query': None, 'perms': 'monitor:job:list', 'params': None, 'search': None, 'nesting': False, 'redirect': None, 'remark': None, 'creator': 1, 'parent': 2}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
131	\N	\N	2022-07-13 15:38:29.110356+08	2022-07-13 15:38:29.067202+08	菜单表	/system/menu/	{'parent': 2, 'name': '数据监控', 'icon': 'druid', 'type': 'C', 'sort': 3, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'monitor/druid/index', 'perms': 'monitor:druid:list', 'path': 'druid'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
132	\N	\N	2022-07-13 15:39:22.69353+08	2022-07-13 15:39:22.649433+08	菜单表	/system/menu/	{'parent': 2, 'name': '服务监控', 'icon': 'server', 'type': 'C', 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'monitor/server/index', 'path': 'server', 'perms': 'monitor:server:list'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
651	\N	\N	2022-07-28 09:56:17.238567+08	2022-07-28 09:56:17.238567+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
133	\N	\N	2022-07-13 15:45:04.785892+08	2022-07-13 15:45:04.742231+08	菜单表	/system/menu/	{'parent': 2, 'name': '缓存监控', 'icon': 'redis', 'type': 'C', 'sort': 4, 'link': '1', 'cache': '1', 'visible': '0', 'status': '0', 'component': 'monitor/cache/index', 'path': 'cache', 'perms': 'monitor:cache:list'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
134	\N	\N	2022-07-13 15:53:36.267353+08	2022-07-13 15:53:36.218654+08	菜单表	/system/menu/	{'parent': 2, 'name': '缓存列表', 'icon': 'code', 'type': 'C', 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'path': 'cacheList', 'perms': 'monitor:cache:list', 'component': 'monitor/cache/list'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
135	\N	\N	2022-07-13 15:54:24.449907+08	2022-07-13 15:54:24.385114+08	菜单表	/system/menu/17/	{'id': 17, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-13 15:39:22', 'update_time': '2022-07-13 15:39:22', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'icon': 'server', 'name': '服务监控', 'sort': 4, 'type': 'C', 'link': '1', 'path': 'server', 'component': 'monitor/server/index', 'component_name': None, 'status': '0', 'cache': '0', 'visible': '0', 'query': None, 'perms': 'monitor:server:list', 'params': None, 'search': None, 'nesting': False, 'redirect': None, 'remark': None, 'creator': 1, 'parent': 2}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
136	\N	\N	2022-07-13 15:54:41.655673+08	2022-07-13 15:54:41.598402+08	菜单表	/system/menu/18/	{'id': 18, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-13 15:45:04', 'update_time': '2022-07-13 15:45:04', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'icon': 'redis', 'name': '缓存监控', 'sort': 5, 'type': 'C', 'link': '1', 'path': 'cache', 'component': 'monitor/cache/index', 'component_name': None, 'status': '0', 'cache': '0', 'visible': '0', 'query': None, 'perms': 'monitor:cache:list', 'params': None, 'search': None, 'nesting': False, 'redirect': None, 'remark': None, 'creator': 1, 'parent': 2}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
797	\N	\N	2022-07-28 16:18:40.200859+08	2022-07-28 16:15:05.665488+08		/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	False	\N	\N	{}	\N
404	\N	\N	2022-07-25 11:13:07.56982+08	2022-07-25 11:13:07.54033+08	角色表	/system/role/authUser/select_all	{'roleId': '2', 'userIds': '2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
137	\N	\N	2022-07-13 15:54:50.153275+08	2022-07-13 15:54:50.100281+08	菜单表	/system/menu/19/	{'id': 19, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-13 15:53:36', 'update_time': '2022-07-13 15:53:36', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'icon': 'code', 'name': '缓存列表', 'sort': 6, 'type': 'C', 'link': '1', 'path': 'cacheList', 'component': 'monitor/cache/list', 'component_name': None, 'status': '0', 'cache': '0', 'visible': '0', 'query': None, 'perms': 'monitor:cache:list', 'params': None, 'search': None, 'nesting': False, 'redirect': None, 'remark': None, 'creator': 1, 'parent': 2}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
138	\N	\N	2022-07-13 15:56:11.540805+08	2022-07-13 15:56:11.496924+08	菜单表	/system/menu/	{'parent': 3, 'name': '表单构建', 'icon': 'build', 'type': 'C', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'tool/build/index', 'path': 'tool:build:list'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
139	\N	\N	2022-07-13 15:57:30.569255+08	2022-07-13 15:57:30.525374+08	菜单表	/system/menu/	{'parent': 3, 'name': '代码生成', 'icon': 'code', 'type': 'C', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'tool:gen:list', 'component': 'tool/gen/index', 'path': 'gen'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
140	\N	\N	2022-07-13 15:58:30.606864+08	2022-07-13 15:58:30.562297+08	菜单表	/system/menu/	{'parent': 3, 'name': '系统接口', 'icon': 'swagger', 'type': 'C', 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'tool/swagger/index', 'path': 'swagger', 'perms': 'tool:swagger:list'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
164	\N	\N	2022-07-13 16:38:15.256115+08	2022-07-13 16:38:15.215603+08	菜单表	/system/menu/	{'parent': 9, 'name': '岗位查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:post:query'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
141	\N	\N	2022-07-13 15:58:38.313117+08	2022-07-13 15:58:38.263656+08	菜单表	/system/menu/22/	{'id': 22, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-13 15:58:30', 'update_time': '2022-07-13 15:58:30', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'icon': 'swagger', 'name': '系统接口', 'sort': 3, 'type': 'C', 'link': '1', 'path': 'swagger', 'component': 'tool/swagger/index', 'component_name': None, 'status': '0', 'cache': '0', 'visible': '0', 'query': None, 'perms': 'tool:swagger:list', 'params': None, 'search': None, 'nesting': False, 'redirect': None, 'remark': None, 'creator': 1, 'parent': 3}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
142	\N	\N	2022-07-13 15:59:47.179293+08	2022-07-13 15:59:47.141393+08	菜单表	/system/menu/	{'parent': 5, 'name': '用户查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:user:query'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
143	\N	\N	2022-07-13 16:00:16.161594+08	2022-07-13 16:00:16.116714+08	菜单表	/system/menu/	{'parent': 5, 'name': '用户新增', 'type': 'F', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:user:add'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
144	\N	\N	2022-07-13 16:00:35.228383+08	2022-07-13 16:00:35.188619+08	菜单表	/system/menu/	{'parent': 5, 'name': '用户修改', 'type': 'F', 'sort': 3, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:user:edit'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
145	\N	\N	2022-07-13 16:00:58.148237+08	2022-07-13 16:00:58.103447+08	菜单表	/system/menu/	{'parent': 5, 'name': '用户删除', 'type': 'F', 'sort': 4, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:user:remove'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
146	\N	\N	2022-07-13 16:01:18.400799+08	2022-07-13 16:01:18.360544+08	菜单表	/system/menu/	{'parent': 5, 'name': '用户导出', 'type': 'F', 'sort': 5, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:user:export'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
147	\N	\N	2022-07-13 16:01:38.967278+08	2022-07-13 16:01:38.921402+08	菜单表	/system/menu/	{'parent': 5, 'name': '用户导入', 'type': 'F', 'sort': 6, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:user:import'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
148	\N	\N	2022-07-13 16:02:08.032975+08	2022-07-13 16:02:07.99009+08	菜单表	/system/menu/	{'parent': 5, 'name': '重置密码', 'type': 'F', 'sort': 7, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:user:resetPwd'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
149	\N	\N	2022-07-13 16:03:11.782334+08	2022-07-13 16:03:11.740853+08	菜单表	/system/menu/	{'parent': 6, 'name': '角色查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:role:query'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
150	\N	\N	2022-07-13 16:03:27.734997+08	2022-07-13 16:03:27.692032+08	菜单表	/system/menu/	{'parent': 6, 'name': '角色新增', 'type': 'F', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:role:add'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
151	\N	\N	2022-07-13 16:03:41.562794+08	2022-07-13 16:03:41.518885+08	菜单表	/system/menu/	{'parent': 6, 'name': '角色修改', 'type': 'F', 'sort': 3, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:role:edit'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
152	\N	\N	2022-07-13 16:04:02.005323+08	2022-07-13 16:04:01.959299+08	菜单表	/system/menu/	{'parent': 6, 'name': '角色删除', 'type': 'F', 'sort': 4, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:role:remove'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
153	\N	\N	2022-07-13 16:04:21.939109+08	2022-07-13 16:04:21.894228+08	菜单表	/system/menu/	{'parent': 6, 'name': '角色导出', 'type': 'F', 'sort': 5, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:role:export'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
154	\N	\N	2022-07-13 16:04:58.96157+08	2022-07-13 16:04:58.917923+08	菜单表	/system/menu/	{'parent': 7, 'name': '菜单查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:menu:query'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
155	\N	\N	2022-07-13 16:05:37.308671+08	2022-07-13 16:05:37.258804+08	菜单表	/system/menu/	{'parent': 7, 'name': '菜单新增', 'type': 'F', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:menu:add'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
156	\N	\N	2022-07-13 16:05:53.716231+08	2022-07-13 16:05:53.671593+08	菜单表	/system/menu/	{'parent': 7, 'name': '菜单修改', 'type': 'F', 'sort': 3, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:menu:edit'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
485	\N	\N	2022-07-26 19:13:58.497701+08	2022-07-26 19:13:58.47091+08		/system/login	{'username': 'admin', 'password': '********'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '验证码不能为空'}	False	\N	\N	{}	\N
157	\N	\N	2022-07-13 16:06:22.50744+08	2022-07-13 16:06:22.467544+08	菜单表	/system/menu/	{'parent': 7, 'name': '菜单删除', 'type': 'F', 'sort': 4, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:menu:remove'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
158	\N	\N	2022-07-13 16:18:20.683665+08	2022-07-13 16:18:20.184634+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'GNAE', 'id': 51}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
159	\N	\N	2022-07-13 16:28:26.942172+08	2022-07-13 16:28:26.473222+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'QUFU', 'id': 52}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
160	\N	\N	2022-07-13 16:36:42.001459+08	2022-07-13 16:36:41.962403+08	菜单表	/system/menu/	{'parent': 8, 'name': '部门查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:dept:query'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
161	\N	\N	2022-07-13 16:37:09.456708+08	2022-07-13 16:37:09.411795+08	菜单表	/system/menu/	{'parent': 8, 'name': '部门新增', 'type': 'F', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:dept:add'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
162	\N	\N	2022-07-13 16:37:26.169707+08	2022-07-13 16:37:26.131036+08	菜单表	/system/menu/	{'parent': 8, 'name': '部门修改', 'type': 'F', 'sort': 3, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:dept:edit'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
163	\N	\N	2022-07-13 16:37:43.897638+08	2022-07-13 16:37:43.856815+08	菜单表	/system/menu/	{'parent': 8, 'name': '部门删除', 'type': 'F', 'sort': 4, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:dept:remove'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
165	\N	\N	2022-07-13 16:38:33.230102+08	2022-07-13 16:38:33.183227+08	菜单表	/system/menu/	{'parent': 9, 'name': '岗位新增', 'type': 'F', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:post:add'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
166	\N	\N	2022-07-13 16:38:51.240545+08	2022-07-13 16:38:51.198864+08	菜单表	/system/menu/	{'parent': 9, 'name': '岗位修改', 'type': 'F', 'sort': 3, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:post:edit'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
197	\N	\N	2022-07-13 17:44:19.718739+08	2022-07-13 17:44:19.679191+08	菜单表	/system/menu/	{'parent': 15, 'name': '任务修改', 'type': 'F', 'sort': 3, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'monitor:job:edit'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
167	\N	\N	2022-07-13 16:39:10.342035+08	2022-07-13 16:39:10.299148+08	菜单表	/system/menu/	{'parent': 9, 'name': '岗位删除', 'type': 'F', 'sort': 4, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': '\\t system:post:remove'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
168	\N	\N	2022-07-13 16:39:26.946301+08	2022-07-13 16:39:26.904414+08	菜单表	/system/menu/	{'parent': 9, 'name': '岗位导出', 'type': 'F', 'sort': 5, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:post:export'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
169	\N	\N	2022-07-13 16:40:06.341665+08	2022-07-13 16:40:06.300219+08	菜单表	/system/menu/	{'parent': 10, 'name': '字典查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:dict:query'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
547	\N	\N	2022-07-27 14:08:52.877801+08	2022-07-27 14:08:52.878798+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	False	\N	\N	{}	\N
254	\N	\N	2022-07-15 17:34:07.954946+08	2022-07-15 17:34:07.02594+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'jfak', 'id': 73}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
170	\N	\N	2022-07-13 16:40:18.891478+08	2022-07-13 16:40:18.84959+08	菜单表	/system/menu/	{'parent': 10, 'name': '字典新增', 'type': 'F', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:dict:add'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
171	\N	\N	2022-07-13 16:40:31.470499+08	2022-07-13 16:40:31.42421+08	菜单表	/system/menu/	{'parent': 10, 'name': '字典修改', 'type': 'F', 'sort': 3, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:dict:edit'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
172	\N	\N	2022-07-13 16:40:50.99518+08	2022-07-13 16:40:50.956285+08	菜单表	/system/menu/	{'parent': 10, 'name': '字典删除', 'type': 'F', 'sort': 4, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:dict:remove'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
173	\N	\N	2022-07-13 16:41:10.812643+08	2022-07-13 16:41:10.771752+08	菜单表	/system/menu/	{'parent': 10, 'name': '字典导出', 'type': 'F', 'sort': 5, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:dict:export'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
174	\N	\N	2022-07-13 17:25:15.844815+08	2022-07-13 17:25:15.802842+08	菜单表	/system/menu/	{'parent': 11, 'name': '参数查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:config:query'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
175	\N	\N	2022-07-13 17:25:31.793048+08	2022-07-13 17:25:31.751158+08	菜单表	/system/menu/	{'parent': 11, 'name': '参数新增', 'type': 'F', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:config:add'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
176	\N	\N	2022-07-13 17:28:11.11628+08	2022-07-13 17:28:11.071399+08	菜单表	/system/menu/	{'parent': 11, 'name': '参数修改', 'type': 'F', 'sort': 3, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:config:edit'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
177	\N	\N	2022-07-13 17:28:39.697336+08	2022-07-13 17:28:39.657504+08	菜单表	/system/menu/	{'parent': 11, 'name': '参数删除', 'type': 'F', 'sort': 4, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:config:remove'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
178	\N	\N	2022-07-13 17:28:58.172511+08	2022-07-13 17:28:58.130384+08	菜单表	/system/menu/	{'parent': 11, 'name': '参数导出', 'type': 'F', 'sort': 5, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:config:export'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
179	\N	\N	2022-07-13 17:29:25.384688+08	2022-07-13 17:29:25.34177+08	菜单表	/system/menu/	{'parent': 12, 'name': '公告查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:notice:query'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
180	\N	\N	2022-07-13 17:32:54.209068+08	2022-07-13 17:32:54.166978+08	菜单表	/system/menu/	{'parent': 12, 'name': '公告新增', 'type': 'F', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:notice:add'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
181	\N	\N	2022-07-13 17:33:15.702886+08	2022-07-13 17:33:15.663688+08	菜单表	/system/menu/	{'parent': 12, 'name': '公告修改', 'type': 'F', 'sort': 3, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:notice:edit'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
182	\N	\N	2022-07-13 17:33:31.587866+08	2022-07-13 17:33:31.547972+08	菜单表	/system/menu/	{'parent': 12, 'name': '公告删除', 'type': 'F', 'sort': 4, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'system:notice:remove'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
183	\N	\N	2022-07-13 17:36:44.911843+08	2022-07-13 17:36:44.871068+08	菜单表	/system/menu/	{'parent': 13, 'name': '操作日志', 'icon': 'form', 'type': 'C', 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'monitor:operlog:list', 'path': 'operlog', 'component': 'monitor/operlog/index'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
184	\N	\N	2022-07-13 17:38:46.6481+08	2022-07-13 17:38:46.60721+08	菜单表	/system/menu/	{'parent': 13, 'name': '登录日志', 'icon': 'logininfor', 'type': 'C', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'component': 'monitor/logininfor/index', 'path': 'logininfor', 'perms': 'monitor:logininfor:list'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
185	\N	\N	2022-07-13 17:39:47.742086+08	2022-07-13 17:39:47.702652+08	菜单表	/system/menu/	{'parent': 13, 'name': '操作查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'monitor:operlog:query'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
186	\N	\N	2022-07-13 17:40:27.675743+08	2022-07-13 17:40:27.632377+08	菜单表	/system/menu/	{'parent': 62, 'name': '操作删除', 'type': 'F', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'monitor:operlog:remove'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
187	\N	\N	2022-07-13 17:40:38.657094+08	2022-07-13 17:40:38.587281+08	菜单表	/system/menu/64/	{'id': 64, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-13 17:39:47', 'update_time': '2022-07-13 17:39:47', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'icon': None, 'name': '操作查询', 'sort': 1, 'type': 'F', 'link': '1', 'path': None, 'component': None, 'component_name': None, 'status': '0', 'cache': '0', 'visible': '0', 'query': None, 'perms': 'monitor:operlog:query', 'params': None, 'search': None, 'nesting': None, 'redirect': None, 'remark': None, 'creator': 1, 'parent': 62}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
188	\N	\N	2022-07-13 17:41:01.628758+08	2022-07-13 17:41:01.591858+08	菜单表	/system/menu/	{'parent': 62, 'name': '日志导出', 'type': 'F', 'sort': 3, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'monitor:operlog:export'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
198	\N	\N	2022-07-13 17:45:55.367742+08	2022-07-13 17:45:55.321747+08	菜单表	/system/menu/	{'parent': 15, 'name': '状态修改', 'type': 'F', 'sort': 4, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'monitor:job:changeStatus'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
189	\N	\N	2022-07-13 17:41:21.819098+08	2022-07-13 17:41:21.776895+08	菜单表	/system/menu/	{'parent': 63, 'name': '登录查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'monitor:logininfor:query'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
199	\N	\N	2022-07-13 17:46:31.249485+08	2022-07-13 17:46:31.210592+08	菜单表	/system/menu/	{'parent': 15, 'name': '任务导出', 'type': 'F', 'sort': 7, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'monitor:job:export'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
190	\N	\N	2022-07-13 17:41:41.527836+08	2022-07-13 17:41:41.486699+08	菜单表	/system/menu/	{'parent': 63, 'name': '登录删除', 'type': 'F', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'monitor:logininfor:remove'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
200	\N	\N	2022-07-13 17:47:14.283927+08	2022-07-13 17:47:14.244476+08	菜单表	/system/menu/	{'parent': 15, 'name': '任务删除', 'type': 'F', 'sort': 4, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'monitor:job:remove'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
191	\N	\N	2022-07-13 17:41:57.030816+08	2022-07-13 17:41:56.994263+08	菜单表	/system/menu/	{'parent': 63, 'name': '日志导出', 'type': 'F', 'sort': 3, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'monitor:logininfor:export'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
201	\N	\N	2022-07-13 17:47:27.575836+08	2022-07-13 17:47:27.522065+08	菜单表	/system/menu/76/	{'id': 76, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-13 17:45:55', 'update_time': '2022-07-13 17:45:55', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'icon': None, 'name': '状态修改', 'sort': 5, 'type': 'F', 'link': '1', 'path': None, 'component': None, 'component_name': None, 'status': '0', 'cache': '0', 'visible': '0', 'query': None, 'perms': 'monitor:job:changeStatus', 'params': None, 'search': None, 'nesting': None, 'redirect': None, 'remark': None, 'creator': 1, 'parent': 15}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
192	\N	\N	2022-07-13 17:42:25.439511+08	2022-07-13 17:42:25.388274+08	菜单表	/system/menu/	{'parent': 14, 'name': '在线查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'monitor:online:query'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
803	\N	6	2022-07-28 17:05:49.890048+08	2022-07-28 17:05:49.387181+08		/system/login	{'username': 'admin', 'password': '***********', 'captcha': 'kkaw', 'id': 432}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	2	\N	{}	\N
346	\N	\N	2022-07-20 13:24:40.653403+08	2022-07-20 13:23:27.943682+08	用户表	/system/user/2/changeStatus	{'data': 1}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "'int' object is not subscriptable"}	False	1	\N	{}	\N
202	\N	\N	2022-07-13 17:47:39.831623+08	2022-07-13 17:47:39.779988+08	菜单表	/system/menu/77/	{'id': 77, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-13 17:46:31', 'update_time': '2022-07-13 17:46:31', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'icon': None, 'name': '任务导出', 'sort': 6, 'type': 'F', 'link': '1', 'path': None, 'component': None, 'component_name': None, 'status': '0', 'cache': '0', 'visible': '0', 'query': None, 'perms': 'monitor:job:export', 'params': None, 'search': None, 'nesting': None, 'redirect': None, 'remark': None, 'creator': 1, 'parent': 15}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
193	\N	\N	2022-07-13 17:42:46.547+08	2022-07-13 17:42:46.502152+08	菜单表	/system/menu/	{'parent': 14, 'name': '批量强退', 'type': 'F', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'monitor:online:batchLogout'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
203	\N	\N	2022-07-13 17:48:12.761154+08	2022-07-13 17:48:12.718238+08	菜单表	/system/menu/	{'parent': 20, 'name': '生成查询', 'type': 'F', 'sort': 1, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'tool:gen:query'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
194	\N	\N	2022-07-13 17:43:10.279072+08	2022-07-13 17:43:10.235659+08	菜单表	/system/menu/	{'parent': 14, 'name': '单条强退', 'type': 'F', 'sort': 3, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'monitor:online:forceLogout'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
204	\N	\N	2022-07-13 17:48:29.920128+08	2022-07-13 17:48:29.876246+08	菜单表	/system/menu/	{'parent': 20, 'name': '生成修改', 'type': 'F', 'sort': 2, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'tool:gen:edit'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
205	\N	\N	2022-07-13 17:48:45.776775+08	2022-07-13 17:48:45.736888+08	菜单表	/system/menu/	{'parent': 20, 'name': '导入代码', 'type': 'F', 'sort': 3, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'tool:gen:import'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
206	\N	\N	2022-07-13 17:49:05.621019+08	2022-07-13 17:49:05.582415+08	菜单表	/system/menu/	{'parent': 20, 'name': '生成删除', 'type': 'F', 'sort': 4, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'tool:gen:remove'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
207	\N	\N	2022-07-13 17:49:23.615547+08	2022-07-13 17:49:23.57067+08	菜单表	/system/menu/	{'parent': 20, 'name': '预览代码', 'type': 'F', 'sort': 5, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'tool:gen:preview'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
208	\N	\N	2022-07-13 17:49:59.671087+08	2022-07-13 17:49:59.628202+08	菜单表	/system/menu/	{'parent': 20, 'name': '生成代码', 'type': 'F', 'sort': 6, 'link': '1', 'cache': '0', 'visible': '0', 'status': '0', 'perms': 'tool:gen:code'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
220	\N	\N	2022-07-13 18:19:38.231524+08	2022-07-13 18:19:37.768831+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'RRDB', 'id': 53}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
222	\N	\N	2022-07-14 10:37:40.880716+08	2022-07-14 10:37:40.390739+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'HWGM', 'id': 55}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
510	\N	\N	2022-07-27 10:58:04.361028+08	2022-07-27 10:56:31.941721+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
511	\N	\N	2022-07-27 10:58:44.968986+08	2022-07-27 10:58:44.969986+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
433	\N	\N	2022-07-26 10:55:00.840604+08	2022-07-26 10:55:00.726121+08	用户表	/system/user/authRole/select_all	{'userId': '2', 'roleIds': '1,2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "Field 'id' expected a number but got '1,2'."}	False	1	\N	{}	\N
347	\N	\N	2022-07-20 13:25:02.190377+08	2022-07-20 13:25:02.126546+08	用户表	/system/user/2/changeStatus	{'data': 1}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功'}	True	1	\N	{}	\N
573	\N	\N	2022-07-27 14:51:40.810928+08	2022-07-27 14:51:40.810928+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
680	\N	6	2022-07-28 10:51:01.167487+08	2022-07-28 10:51:00.727521+08		/system/login	{'username': 'admin', 'password': '***********', 'captcha': 'qmja', 'id': 334}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	2	\N	{}	\N
769	\N	\N	2022-07-28 14:35:38.145481+08	2022-07-28 14:35:38.126011+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ssss', 'id': 373}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '图片验证码错误'}	False	\N	\N	{}	\N
743	\N	\N	2022-07-28 14:26:35.598211+08	2022-07-28 14:26:27.736198+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
370	\N	\N	2022-07-22 14:11:32.640555+08	2022-07-22 14:11:32.61111+08	用户表	/system/user/2/change_status	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-20 15:32:14', 'dept_id': 6, 'dept': {'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}, 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': '1', 'status': '1', 'remark': 'sss', 'creator': None, 'groups': [], 'user_permissions': [], 'post': [1], 'role': [1]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功'}	True	1	\N	{}	\N
512	\N	\N	2022-07-27 10:59:59.931261+08	2022-07-27 10:59:59.931261+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
348	\N	\N	2022-07-20 13:25:44.718343+08	2022-07-20 13:25:44.693288+08	用户表	/system/user/2/changeStatus	{'data': 0}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功'}	True	1	\N	{}	\N
574	\N	\N	2022-07-27 14:51:41.252746+08	2022-07-27 14:51:41.252746+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
618	\N	\N	2022-07-27 19:07:11.548793+08	2022-07-27 19:07:11.505908+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1OTAwNTk3OSwiaWF0IjoxNjU4OTE5NTc5LCJqdGkiOiI2ZGIzNDU4NGQyM2M0YzU1OTY3MTAzYTdkYjM3MTM2ZiIsInVzZXJfaWQiOjF9.em1qAoJWEzfBKYx6IcZmSIO5a5QSG4Bh6eru8fa96zc'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	1	\N	{}	\N
349	\N	\N	2022-07-20 13:27:50.311599+08	2022-07-20 13:27:50.286665+08	用户表	/system/user/2/changeStatus	{'data': 1}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功'}	True	1	\N	{}	\N
681	\N	\N	2022-07-28 11:11:17.742417+08	2022-07-28 11:11:17.716486+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1OTA2MzA2MSwiaWF0IjoxNjU4OTc2NjYxLCJqdGkiOiJjZmE2Y2JjMzhjZWM0NTBjYTU5YTJmMjcwMTYzOWUzYSIsInVzZXJfaWQiOjJ9.KwFFpUfqpbkxBM6Lq8JBByQV23Bhcj-nuBrO0gqvWH8'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	\N	\N	{}	\N
744	\N	\N	2022-07-28 14:26:35.581257+08	2022-07-28 14:26:35.563304+08		/token/refresh	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
770	\N	\N	2022-07-28 14:35:42.149035+08	2022-07-28 14:35:42.132996+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ssss', 'id': 374}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '图片验证码错误'}	False	\N	\N	{}	\N
265	\N	\N	2022-07-18 08:26:10.558352+08	2022-07-18 08:26:09.560429+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'JQSM', 'id': 77}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
212	\N	\N	2022-07-13 17:52:03.354929+08	2022-07-13 17:52:03.326187+08	角色表	/system/role/	{'name': '普通角色', 'key': '\\t common', 'sort': 2, 'status': '0', 'menuIds': [1, 5, 23, 24, 25, 26, 27, 28, 29, 6, 30, 31, 32, 33, 34, 7, 35, 36, 37, 38, 8, 39, 40, 41, 42, 9, 43, 44, 45, 46, 47, 10, 48, 49, 50, 51, 52, 11, 53, 54, 55, 56, 57, 12, 58, 59, 60, 61, 13, 62, 64, 65, 66, 63, 67, 68, 69], 'deptIds': [], 'menu_check_strictly': True, 'dept_check_strictly': True, 'remark': '普通角色'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': {'dept': [ErrorDetail(string='该字段是必填项。', code='required')], 'menu': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	1	\N	{}	\N
619	\N	\N	2022-07-27 19:14:50.153169+08	2022-07-27 19:14:50.153169+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
450	\N	\N	2022-07-26 13:42:52.843163+08	2022-07-26 13:42:52.6073+08	角色表	/system/role/4/	{'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-26 13:39:51', 'update_time': '2022-07-26 13:39:51', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '系统管理员', 'key': 'administrators', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 0, 'remark': '系统管理员角色', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [1, 8, 39, 40, 41, 42, 9, 43, 44, 45, 46, 47, 10, 48, 49, 50, 51, 52, 11, 53, 57, 12, 58, 59, 60, 61]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
371	\N	\N	2022-07-22 14:11:34.691516+08	2022-07-22 14:11:34.666583+08	用户表	/system/user/2/change_status	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-20 15:32:14', 'dept_id': 6, 'dept': {'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}, 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': '1', 'status': '0', 'remark': 'sss', 'creator': None, 'groups': [], 'user_permissions': [], 'post': [1], 'role': [1]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功'}	True	1	\N	{}	\N
513	\N	\N	2022-07-27 11:00:31.870417+08	2022-07-27 11:00:31.871412+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
575	\N	\N	2022-07-27 14:51:41.878275+08	2022-07-27 14:51:41.878275+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
273	\N	\N	2022-07-18 09:47:35.402654+08	2022-07-18 09:47:35.367747+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ieoK', 'id': 78}	POST	\N	127.0.0.1	Chrome 103.0.5060	500	Windows 10	{'code': 500, 'msg': '图片验证码错误'}	False	\N	\N	{}	\N
682	\N	\N	2022-07-28 11:11:17.761366+08	2022-07-28 11:11:17.761366+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
745	\N	\N	2022-07-28 14:27:37.683737+08	2022-07-28 14:26:35.752798+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
771	\N	\N	2022-07-28 14:35:52.234616+08	2022-07-28 14:35:52.217629+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': "shdzl'", 'id': 375}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '图片验证码错误'}	False	\N	\N	{}	\N
620	\N	\N	2022-07-27 19:14:50.448379+08	2022-07-27 19:14:50.429429+08		/token/refresh	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
683	\N	\N	2022-07-28 11:11:17.949863+08	2022-07-28 11:11:17.916953+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1OTA2MzA2MSwiaWF0IjoxNjU4OTc2NjYxLCJqdGkiOiJjZmE2Y2JjMzhjZWM0NTBjYTU5YTJmMjcwMTYzOWUzYSIsInVzZXJfaWQiOjJ9.KwFFpUfqpbkxBM6Lq8JBByQV23Bhcj-nuBrO0gqvWH8'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	2	\N	{}	\N
746	\N	\N	2022-07-28 14:27:37.573033+08	2022-07-28 14:27:37.55209+08		/token/refresh	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
772	\N	\N	2022-07-28 14:35:57.191961+08	2022-07-28 14:35:57.170021+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'shdzl', 'id': 376}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '图片验证码错误'}	False	\N	\N	{}	\N
515	\N	\N	2022-07-27 11:03:45.729737+08	2022-07-27 11:03:45.729737+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
577	\N	\N	2022-07-27 14:51:44.739513+08	2022-07-27 14:51:44.739513+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
621	\N	\N	2022-07-27 19:15:52.276845+08	2022-07-27 19:15:04.004348+08		/api-auth/login/	{'csrfmiddlewaretoken': 'R5FOGfXmduNB1Z09E1KrvaUnAMbWk00suU6kbLNhypEPAnXyOiq43tKdS7bk0IlU', 'next': '/', 'username': 'superadmin', 'password': '***********', 'submit': 'Log in'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	1	\N	{}	\N
773	\N	\N	2022-07-28 14:36:05.305181+08	2022-07-28 14:36:04.588288+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'hlov', 'id': 377}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
684	\N	\N	2022-07-28 11:12:50.476977+08	2022-07-28 11:12:50.042034+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'mcgz', 'id': 335}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
747	\N	\N	2022-07-28 14:27:45.530593+08	2022-07-28 14:27:38.205342+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
578	\N	\N	2022-07-27 14:51:46.732562+08	2022-07-27 14:51:46.732562+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
685	\N	6	2022-07-28 11:14:52.507565+08	2022-07-28 11:14:52.058768+08		/system/login	{'username': 'admin', 'password': '***********', 'captcha': 'fzpo', 'id': 337}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	2	\N	{}	\N
748	\N	\N	2022-07-28 14:27:45.518624+08	2022-07-28 14:27:45.49768+08		/token/refresh	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
774	\N	\N	2022-07-28 14:38:10.140292+08	2022-07-28 14:38:09.630279+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'kkhs', 'id': 378}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
810	\N	\N	2022-07-28 20:16:09.670002+08	2022-07-28 20:16:09.670002+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	False	\N	\N	{}	\N
275	\N	\N	2022-07-18 09:48:41.622306+08	2022-07-18 09:48:41.132305+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'yspk', 'id': 80}	POST	\N	127.0.0.1	Chrome 103.0.5060	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
312	\N	\N	2022-07-19 17:56:06.172143+08	2022-07-19 17:56:06.127265+08	用户表	/system/user/2/changeStatus	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-19 15:11:08', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'roles': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-12 18:08:26', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'admin': True, 'data_scope': 0, 'remark': '超级管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'creator': 1, 'dept': [], 'menu': []}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 13:47:21', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [1, 5, 6, 31, 25]}], 'posts': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:27:44', 'update_time': '2022-07-11 14:28:06', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '董事长', 'code': 'ceo', 'sort': 1, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:10', 'update_time': '2022-07-11 14:29:10', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '项目经理', 'code': 'se', 'sort': 2, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 3, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:40', 'update_time': '2022-07-11 14:29:40', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '人力资源', 'code': 'hr', 'sort': 3, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:30:20', 'update_time': '2022-07-11 14:30:20', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通员工', 'code': 'user', 'sort': 4, 'status': '0', 'search': None, 'remark': None, 'creator': 1}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': 1, 'remark': None, 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [], 'role': [1], 'status': '1'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功··'}	True	1	\N	{}	\N
517	\N	\N	2022-07-27 11:10:54.365479+08	2022-07-27 11:10:54.365479+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
439	\N	\N	2022-07-26 11:04:22.827532+08	2022-07-26 11:04:22.796615+08	用户表	/system/user/authRole/select_all	{'userId': '2', 'roleIds': '2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "'Role' object is not iterable"}	False	1	\N	{}	\N
579	\N	\N	2022-07-27 14:51:50.00724+08	2022-07-27 14:51:50.00724+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
775	\N	\N	2022-07-28 14:40:05.161839+08	2022-07-28 14:40:05.161839+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
686	\N	6	2022-07-28 11:19:50.796653+08	2022-07-28 11:16:28.529932+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	2	\N	{}	\N
749	\N	\N	2022-07-28 14:28:14.44938+08	2022-07-28 14:27:45.856123+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
811	\N	\N	2022-07-28 20:16:22.811344+08	2022-07-28 20:16:22.318498+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'izdt', 'id': 437}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
609	\N	\N	2022-07-27 18:51:54.718121+08	2022-07-27 18:51:54.679223+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1OTAwNTIwMSwiaWF0IjoxNjU4OTE4ODAxLCJqdGkiOiJmNzc4MDRiNzdjNzc0MDBiOTBlZmU3NGMzY2JkNjU0OSIsInVzZXJfaWQiOjF9.8Za6SQOmwn47mBR8i4vuUDRKO1o3XM6uw-YKq_AwOIg'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	1	\N	{}	\N
313	\N	\N	2022-07-19 17:56:08.535791+08	2022-07-19 17:56:08.513848+08	用户表	/system/user/2/changeStatus	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-19 15:11:08', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'roles': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-12 18:08:26', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'admin': True, 'data_scope': 0, 'remark': '超级管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'creator': 1, 'dept': [], 'menu': []}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 13:47:21', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [1, 5, 6, 31, 25]}], 'posts': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:27:44', 'update_time': '2022-07-11 14:28:06', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '董事长', 'code': 'ceo', 'sort': 1, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:10', 'update_time': '2022-07-11 14:29:10', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '项目经理', 'code': 'se', 'sort': 2, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 3, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:40', 'update_time': '2022-07-11 14:29:40', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '人力资源', 'code': 'hr', 'sort': 3, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:30:20', 'update_time': '2022-07-11 14:30:20', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通员工', 'code': 'user', 'sort': 4, 'status': '0', 'search': None, 'remark': None, 'creator': 1}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': 1, 'remark': None, 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [], 'role': [1], 'status': '0'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功··'}	True	1	\N	{}	\N
518	\N	\N	2022-07-27 11:15:00.383957+08	2022-07-27 11:15:00.383957+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
580	\N	\N	2022-07-27 14:51:50.775892+08	2022-07-27 14:51:50.775892+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
624	\N	\N	2022-07-27 20:11:07.610266+08	2022-07-27 20:11:07.587329+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1OTAwNjkwNCwiaWF0IjoxNjU4OTIwNTA0LCJqdGkiOiJiODAzOTE5YjkzYTQ0YjlkOWZlNTczYWZkYWNlZmUxZSIsInVzZXJfaWQiOjF9.Y0bBL_GFzv2k-EmI_s29pPOhDqQKRmA1zpGMuh3yVSE'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	\N	\N	{}	\N
687	\N	\N	2022-07-28 11:19:59.934396+08	2022-07-28 11:19:59.478949+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'nchv', 'id': 339}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
750	\N	\N	2022-07-28 14:28:15.332384+08	2022-07-28 14:28:14.119263+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
497	\N	\N	2022-07-26 19:37:57.973655+08	2022-07-26 19:37:57.347348+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
812	\N	\N	2022-07-28 20:26:19.939532+08	2022-07-28 20:26:19.913169+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'hjtw', 'id': 439}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '图片验证码错误'}	False	\N	\N	{}	\N
625	\N	\N	2022-07-27 20:11:07.624228+08	2022-07-27 20:11:07.624228+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
314	\N	\N	2022-07-19 17:56:10.440908+08	2022-07-19 17:56:10.409991+08	用户表	/system/user/2/changeStatus	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-19 15:11:08', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'roles': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-12 18:08:26', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'admin': True, 'data_scope': 0, 'remark': '超级管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'creator': 1, 'dept': [], 'menu': []}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 13:47:21', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [1, 5, 6, 31, 25]}], 'posts': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:27:44', 'update_time': '2022-07-11 14:28:06', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '董事长', 'code': 'ceo', 'sort': 1, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:10', 'update_time': '2022-07-11 14:29:10', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '项目经理', 'code': 'se', 'sort': 2, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 3, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:40', 'update_time': '2022-07-11 14:29:40', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '人力资源', 'code': 'hr', 'sort': 3, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:30:20', 'update_time': '2022-07-11 14:30:20', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通员工', 'code': 'user', 'sort': 4, 'status': '0', 'search': None, 'remark': None, 'creator': 1}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': 1, 'remark': None, 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [], 'role': [1], 'status': '1'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功··'}	True	1	\N	{}	\N
377	\N	\N	2022-07-22 14:56:50.768024+08	2022-07-22 14:56:50.72989+08	用户表	/system/user/[object Object]/	{}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ''}	False	1	\N	{}	\N
519	\N	\N	2022-07-27 11:22:28.281312+08	2022-07-27 11:22:28.281312+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
281	\N	\N	2022-07-18 13:41:49.785825+08	2022-07-18 13:41:49.324399+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'duyf', 'id': 84}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
441	\N	\N	2022-07-26 11:15:16.657174+08	2022-07-26 11:10:27.429266+08	用户表	/system/user/authRole/select_all	{'userId': '2', 'roleIds': '2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'django.db.models.fields.related_descriptors.create_forward_many_to_many_manager.<locals>.ManyRelatedManager.add() argument after * must be an iterable, not Role'}	False	1	\N	{}	\N
581	\N	\N	2022-07-27 14:51:53.292462+08	2022-07-27 14:51:53.292462+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
688	\N	\N	2022-07-28 11:20:43.280766+08	2022-07-28 11:20:43.059617+08	角色表	/system/role/2/	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-26 13:39:51', 'update_time': '2022-07-26 20:59:26', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '系统管理员', 'key': 'admin', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 0, 'remark': '系统管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [1, 5, 7, 23, 24, 25, 6, 30, 35, 36, 37, 8, 39, 40, 41, 9, 43, 11, 53]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
751	\N	\N	2022-07-28 14:28:15.327397+08	2022-07-28 14:28:15.28152+08		/token/refresh	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
777	\N	6	2022-07-28 14:40:29.021933+08	2022-07-28 14:40:28.602959+08		/system/login	{'username': 'admin', 'password': '***********', 'captcha': 'uukt', 'id': 380}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	2	\N	{}	\N
813	\N	\N	2022-07-28 20:33:25.616275+08	2022-07-28 20:26:23.620413+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	False	\N	\N	{}	\N
457	\N	\N	2022-07-26 13:53:03.535145+08	2022-07-26 13:49:56.509329+08	用户表	/system/user/authRole/select_all	{'userId': '2', 'roleIds': '5,6,7'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "Field 'id' expected a number but got '5,6,7'."}	False	1	\N	{}	\N
378	\N	\N	2022-07-22 14:57:09.506923+08	2022-07-22 14:57:09.456062+08	用户表	/system/user/[object Object]/	{}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ''}	False	1	\N	{}	\N
442	\N	\N	2022-07-26 11:15:29.71164+08	2022-07-26 11:15:29.669856+08	用户表	/system/user/authRole/select_all	{'userId': '2', 'roleIds': '2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '用户授权成功'}	True	1	\N	{}	\N
626	\N	\N	2022-07-27 20:11:22.235002+08	2022-07-27 20:11:07.802751+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
778	\N	\N	2022-07-28 15:05:30.513886+08	2022-07-28 15:05:30.495935+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1OTA3NjgyOCwiaWF0IjoxNjU4OTkwNDI4LCJqdGkiOiI1OWY4OGIwYzRhZWI0MjM1OGMyZTFlMWFlNGJjOGE1NiIsInVzZXJfaWQiOjJ9.w5AdomZowRN9ib99RLK1joFFMwshZvR7D-hzYc2GtpY'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	\N	\N	{}	\N
520	\N	\N	2022-07-27 11:26:30.677909+08	2022-07-27 11:23:19.610169+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
582	\N	\N	2022-07-27 14:51:58.725586+08	2022-07-27 14:51:58.725586+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
689	\N	\N	2022-07-28 11:23:56.319978+08	2022-07-28 11:21:15.535847+08	角色表	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
752	\N	\N	2022-07-28 14:28:15.548805+08	2022-07-28 14:28:15.528858+08		/token/refresh	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
814	\N	\N	2022-07-28 20:33:25.634225+08	2022-07-28 20:33:25.618269+08		/token/refresh	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
316	\N	\N	2022-07-19 17:59:39.242833+08	2022-07-19 17:57:41.83898+08	用户表	/system/user/2/changeStatus	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-19 15:11:08', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'roles': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-12 18:08:26', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'admin': True, 'data_scope': 0, 'remark': '超级管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'creator': 1, 'dept': [], 'menu': []}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 13:47:21', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [1, 5, 6, 31, 25]}], 'posts': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:27:44', 'update_time': '2022-07-11 14:28:06', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '董事长', 'code': 'ceo', 'sort': 1, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:10', 'update_time': '2022-07-11 14:29:10', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '项目经理', 'code': 'se', 'sort': 2, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 3, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:40', 'update_time': '2022-07-11 14:29:40', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '人力资源', 'code': 'hr', 'sort': 3, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:30:20', 'update_time': '2022-07-11 14:30:20', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通员工', 'code': 'user', 'sort': 4, 'status': '0', 'search': None, 'remark': None, 'creator': 1}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': 1, 'remark': None, 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [], 'role': [1], 'status': '1'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功··'}	True	1	\N	{}	\N
458	\N	\N	2022-07-26 13:53:27.617877+08	2022-07-26 13:53:27.562818+08	用户表	/system/user/authRole/select_all	{'userId': '2', 'roleIds': '5,6,7'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'django.db.models.fields.related_descriptors.create_forward_many_to_many_manager.<locals>.ManyRelatedManager.add() argument after * must be an iterable, not Role'}	False	1	\N	{}	\N
379	\N	\N	2022-07-22 14:57:58.26578+08	2022-07-22 14:57:58.221896+08	用户表	/system/user/2/	{}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'username': [ErrorDetail(string='该字段是必填项。', code='required')], 'name': [ErrorDetail(string='该字段是必填项。', code='required')], 'role': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	1	\N	{}	\N
443	\N	\N	2022-07-26 11:15:36.136706+08	2022-07-26 11:15:36.099805+08	用户表	/system/user/authRole/cancel_all	{'userId': '2', 'roleIds': ','}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '取消授权成功'}	True	1	\N	{}	\N
779	\N	\N	2022-07-28 15:07:23.043323+08	2022-07-28 15:06:23.543437+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
521	\N	\N	2022-07-27 11:29:04.48855+08	2022-07-27 11:27:37.142259+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
583	\N	\N	2022-07-27 14:51:59.992803+08	2022-07-27 14:51:59.992803+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
627	\N	6	2022-07-27 20:12:46.661777+08	2022-07-27 20:12:00.416907+08		/api-auth/login/	{'csrfmiddlewaretoken': 'vEq0Nr7hHNKaHlKqLlulDH1igwFTmzzRp8HVA6JqDFbf1i3OulQGY95uzbiJLhNG', 'next': '/', 'username': 'admin', 'password': '***********', 'submit': 'Log in'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	2	\N	{}	\N
690	\N	\N	2022-07-28 11:23:56.14345+08	2022-07-28 11:23:56.120511+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1OTAwMDk4NCwiaWF0IjoxNjU4OTE0NTg0LCJqdGkiOiI4ZWYyZDM2NDIwOTU0MTdjODVmY2ZlMmRhYmEyM2RmNSIsInVzZXJfaWQiOjF9.iTEvpq8TiEj9SbUwsTi1ATWMSKuwLT591iBWiqNW7YI'}	POST	\N	127.0.0.1	Edge 103.0.1264	\N	Windows 10	{'code': None, 'msg': None}	False	\N	\N	{}	\N
815	\N	\N	2022-07-28 20:35:24.9204+08	2022-07-28 20:35:24.484472+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'qwsm', 'id': 441}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
753	\N	\N	2022-07-28 14:28:56.229029+08	2022-07-28 14:28:15.863391+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
459	\N	\N	2022-07-26 13:53:31.537998+08	2022-07-26 13:53:31.512143+08	用户表	/system/user/authRole/select_all	{'userId': '2', 'roleIds': '5,6,7'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'django.db.models.fields.related_descriptors.create_forward_many_to_many_manager.<locals>.ManyRelatedManager.add() argument after * must be an iterable, not Role'}	False	1	\N	{}	\N
380	\N	\N	2022-07-22 15:01:26.547695+08	2022-07-22 15:01:26.47888+08	用户表	/system/user/2/	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-22 14:11:34', 'dept_id': 6, 'dept': {'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}, 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': '1', 'status': '0', 'remark': 'sss', 'creator': None, 'groups': [], 'user_permissions': [], 'post': [1]}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'dept': [ErrorDetail(string='类型错误。期望为主键，获得的类型为 dict。', code='incorrect_type')], 'role': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	1	\N	{}	\N
444	\N	\N	2022-07-26 11:16:57.238693+08	2022-07-26 11:15:51.212554+08	用户表	/system/user/authRole/cancel_all	{'userId': '2', 'roleIds': ','}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '取消授权成功'}	True	1	\N	{}	\N
522	\N	\N	2022-07-27 11:29:46.448621+08	2022-07-27 11:29:18.565+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'pfoj', 'id': 172}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
584	\N	\N	2022-07-27 14:52:03.298503+08	2022-07-27 14:52:03.298503+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
628	\N	\N	2022-07-27 20:14:24.095598+08	2022-07-27 20:14:23.30605+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
780	\N	\N	2022-07-28 15:07:23.004433+08	2022-07-28 15:07:22.974557+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1OTA3NjgyOCwiaWF0IjoxNjU4OTkwNDI4LCJqdGkiOiI1OWY4OGIwYzRhZWI0MjM1OGMyZTFlMWFlNGJjOGE1NiIsInVzZXJfaWQiOjJ9.w5AdomZowRN9ib99RLK1joFFMwshZvR7D-hzYc2GtpY'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	\N	\N	{}	\N
691	\N	\N	2022-07-28 11:23:56.538393+08	2022-07-28 11:23:56.505482+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1OTAwMDk4NCwiaWF0IjoxNjU4OTE0NTg0LCJqdGkiOiI4ZWYyZDM2NDIwOTU0MTdjODVmY2ZlMmRhYmEyM2RmNSIsInVzZXJfaWQiOjF9.iTEvpq8TiEj9SbUwsTi1ATWMSKuwLT591iBWiqNW7YI'}	POST	\N	127.0.0.1	Edge 103.0.1264	\N	Windows 10	{'code': None, 'msg': None}	False	1	\N	{}	\N
754	\N	\N	2022-07-28 14:28:56.163204+08	2022-07-28 14:28:56.143258+08		/token/refresh	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
816	\N	\N	2022-07-28 20:35:51.356234+08	2022-07-28 20:35:51.307133+08	菜单表	/system/menu/13/	{'id': 13, 'modifier_name': None, 'creator_name': '', 'createTime': '2022-07-13 14:20:33', 'updateTime': '2022-07-13 14:20:33', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'icon': 'log', 'name': '日志管理', 'sort': 9, 'type': 'C', 'link': '1', 'path': 'log', 'component': 'Layout', 'component_name': None, 'status': '0', 'cache': '0', 'visible': '0', 'query': None, 'perms': None, 'params': None, 'search': None, 'nesting': None, 'redirect': None, 'remark': None, 'creator': 1, 'parent': 2}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
656	\N	\N	2022-07-28 10:06:25.263997+08	2022-07-28 10:06:25.24106+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1OTA2MDA4MiwiaWF0IjoxNjU4OTczNjgyLCJqdGkiOiIyZDhmZTg0ZDA5MTE0NTI4ODFiMDhkNWJlMDllM2VlYSIsInVzZXJfaWQiOjJ9.3tU5YAvNGiK9fg37knCBbVnCy9tVUYHlXxafHRCSEbs'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	\N	\N	{}	\N
318	\N	\N	2022-07-19 18:00:43.137727+08	2022-07-19 18:00:43.116775+08	用户表	/system/user/2/changeStatus	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-19 15:11:08', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'roles': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-12 18:08:26', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'admin': True, 'data_scope': 0, 'remark': '超级管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'creator': 1, 'dept': [], 'menu': []}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 13:47:21', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [1, 5, 6, 31, 25]}], 'posts': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:27:44', 'update_time': '2022-07-11 14:28:06', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '董事长', 'code': 'ceo', 'sort': 1, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:10', 'update_time': '2022-07-11 14:29:10', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '项目经理', 'code': 'se', 'sort': 2, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 3, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:40', 'update_time': '2022-07-11 14:29:40', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '人力资源', 'code': 'hr', 'sort': 3, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:30:20', 'update_time': '2022-07-11 14:30:20', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通员工', 'code': 'user', 'sort': 4, 'status': '0', 'search': None, 'remark': None, 'creator': 1}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': 1, 'remark': None, 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [], 'role': [1], 'status': '0'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功··'}	True	1	\N	{}	\N
381	\N	\N	2022-07-22 15:01:33.452988+08	2022-07-22 15:01:33.4049+08	用户表	/system/user/2/	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-22 14:11:34', 'dept_id': 6, 'dept': {'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}, 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': '1', 'status': '0', 'remark': 'sss', 'creator': None, 'groups': [], 'user_permissions': [], 'post': [1]}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'dept': [ErrorDetail(string='类型错误。期望为主键，获得的类型为 dict。', code='incorrect_type')], 'role': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	1	\N	{}	\N
523	\N	\N	2022-07-27 11:30:08.542872+08	2022-07-27 11:30:07.830656+08		/system/logout	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1ODk3OTAwOCwiaWF0IjoxNjU4ODkyNjA4LCJqdGkiOiI5NTAxNzg2MDU2YjE0MjY4OTVjYTExM2U1NTJhOTc1MCIsInVzZXJfaWQiOjF9.4e2MPWcXq7_F10gyz8s2rnNPGiUg_T5icTXXNxkXf_M', 'access': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoiYWNjZXNzIiwiZXhwIjoxNjU4ODkyNjY4LCJpYXQiOjE2NTg4OTI2MDgsImp0aSI6IjA5NGNiZTIxNWRmMDQxYjFhYjc4ZDg2MzM4YmU5NzhiIiwidXNlcl9pZCI6MX0.mv0gi6zTVSlU4RkovYrIaVzbslgeIcY6PiZaws7E3VA'}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Authorization header must contain two space-delimited values', code='authentication_failed'), 'code': ErrorDetail(string='bad_authorization_header', code='authentication_failed')}}	False	\N	\N	{}	\N
585	\N	\N	2022-07-27 15:01:05.968144+08	2022-07-27 15:01:05.968144+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
781	\N	\N	2022-07-28 15:07:23.499104+08	2022-07-28 15:07:23.471181+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1OTA3NjgyOCwiaWF0IjoxNjU4OTkwNDI4LCJqdGkiOiI1OWY4OGIwYzRhZWI0MjM1OGMyZTFlMWFlNGJjOGE1NiIsInVzZXJfaWQiOjJ9.w5AdomZowRN9ib99RLK1joFFMwshZvR7D-hzYc2GtpY'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	2	\N	{}	\N
692	\N	6	2022-07-28 11:24:12.127929+08	2022-07-28 11:24:11.624133+08		/system/login	{'username': 'admin', 'password': '***********', 'captcha': 'tvgr', 'id': 340}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	2	\N	{}	\N
550	\N	\N	2022-07-27 14:17:44.256156+08	2022-07-27 14:16:14.378699+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	False	\N	\N	{}	\N
289	\N	\N	2022-07-19 15:10:49.891581+08	2022-07-19 15:10:49.891581+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
755	\N	\N	2022-07-28 14:28:56.642587+08	2022-07-28 14:28:56.431487+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
817	\N	\N	2022-07-29 08:54:57.726758+08	2022-07-28 20:37:05.401399+08	菜单表	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	False	\N	\N	{}	\N
630	\N	\N	2022-07-28 09:16:04.317183+08	2022-07-28 09:16:04.317183+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
319	\N	\N	2022-07-19 18:00:46.391765+08	2022-07-19 18:00:46.368826+08	用户表	/system/user/2/changeStatus	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-19 15:11:08', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'roles': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-12 18:08:26', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'admin': True, 'data_scope': 0, 'remark': '超级管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'creator': 1, 'dept': [], 'menu': []}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 13:47:21', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [1, 5, 6, 31, 25]}], 'posts': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:27:44', 'update_time': '2022-07-11 14:28:06', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '董事长', 'code': 'ceo', 'sort': 1, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:10', 'update_time': '2022-07-11 14:29:10', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '项目经理', 'code': 'se', 'sort': 2, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 3, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:40', 'update_time': '2022-07-11 14:29:40', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '人力资源', 'code': 'hr', 'sort': 3, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:30:20', 'update_time': '2022-07-11 14:30:20', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通员工', 'code': 'user', 'sort': 4, 'status': '0', 'search': None, 'remark': None, 'creator': 1}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': 1, 'remark': None, 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [], 'role': [1], 'status': '1'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功··'}	True	1	\N	{}	\N
461	\N	\N	2022-07-26 13:53:59.629816+08	2022-07-26 13:53:59.605771+08	用户表	/system/user/authRole/select_all	{'userId': '2', 'roleIds': '7,6,5'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': 'django.db.models.fields.related_descriptors.create_forward_many_to_many_manager.<locals>.ManyRelatedManager.add() argument after * must be an iterable, not Role'}	False	1	\N	{}	\N
382	\N	\N	2022-07-22 15:02:36.147577+08	2022-07-22 15:02:36.099705+08	用户表	/system/user/2/	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-22 14:11:34', 'dept_id': 6, 'dept': {'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}, 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': '1', 'status': '0', 'remark': 'sss', 'creator': None, 'groups': [], 'user_permissions': [], 'post': [1]}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'dept': [ErrorDetail(string='类型错误。期望为主键，获得的类型为 dict。', code='incorrect_type')], 'role': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	1	\N	{}	\N
524	\N	\N	2022-07-27 11:35:03.554228+08	2022-07-27 11:35:03.554228+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Authorization header must contain two space-delimited values', code='authentication_failed'), 'code': ErrorDetail(string='bad_authorization_header', code='authentication_failed')}}	False	\N	\N	{}	\N
446	\N	\N	2022-07-26 13:36:28.578625+08	2022-07-26 13:36:27.966299+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'pxhs', 'id': 127}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
586	\N	\N	2022-07-27 15:01:06.703679+08	2022-07-27 15:01:06.703679+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
693	\N	\N	2022-07-28 11:25:17.895284+08	2022-07-28 11:25:17.882406+08	角色表	/system/role/2/	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-26 13:39:51', 'update_time': '2022-07-28 11:21:15', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '系统管理员', 'key': 'admin', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 0, 'remark': '系统管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [1, 5, 20, 23, 24, 3, 79]}	PUT	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
756	\N	\N	2022-07-28 14:28:56.764261+08	2022-07-28 14:28:56.725367+08		/token/refresh	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
818	\N	\N	2022-07-30 09:42:23.159699+08	2022-07-30 09:42:22.553013+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'sohw', 'id': 443}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "LoginLog() got an unexpected keyword argument 'creator_id'"}	False	1	\N	{}	\N
631	\N	\N	2022-07-28 09:16:04.477753+08	2022-07-28 09:16:04.477753+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
320	\N	\N	2022-07-19 18:02:29.008718+08	2022-07-19 18:02:28.987524+08	用户表	/system/user/2/changeStatus	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-19 15:11:08', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'roles': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-12 18:08:26', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'admin': True, 'data_scope': 0, 'remark': '超级管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'creator': 1, 'dept': [], 'menu': []}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 13:47:21', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [1, 5, 6, 31, 25]}], 'posts': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:27:44', 'update_time': '2022-07-11 14:28:06', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '董事长', 'code': 'ceo', 'sort': 1, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:10', 'update_time': '2022-07-11 14:29:10', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '项目经理', 'code': 'se', 'sort': 2, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 3, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:40', 'update_time': '2022-07-11 14:29:40', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '人力资源', 'code': 'hr', 'sort': 3, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:30:20', 'update_time': '2022-07-11 14:30:20', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通员工', 'code': 'user', 'sort': 4, 'status': '0', 'search': None, 'remark': None, 'creator': 1}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': 1, 'remark': None, 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [], 'role': [1], 'status': '0'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功··'}	True	1	\N	{}	\N
383	\N	\N	2022-07-22 15:04:31.094533+08	2022-07-22 15:04:31.055634+08	用户表	/system/user/2/	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-22 14:11:34', 'dept_id': 6, 'dept': {'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}, 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': '1', 'status': '0', 'remark': 'sss', 'creator': None, 'groups': [], 'user_permissions': [], 'post': [1]}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'dept': [ErrorDetail(string='类型错误。期望为主键，获得的类型为 dict。', code='incorrect_type')], 'role': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	1	\N	{}	\N
525	\N	\N	2022-07-27 11:35:55.43524+08	2022-07-27 11:35:30.21059+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
587	\N	\N	2022-07-27 15:01:23.072298+08	2022-07-27 15:01:23.072298+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
694	\N	\N	2022-07-28 11:25:21.061739+08	2022-07-28 11:25:18.000587+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
819	\N	\N	2022-07-30 09:58:04.262429+08	2022-07-30 09:58:03.813116+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'wmvy', 'id': 445}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "LoginLog() got an unexpected keyword argument 'creator_id'"}	False	1	\N	{}	\N
757	\N	\N	2022-07-28 14:30:28.02247+08	2022-07-28 14:28:56.793184+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
321	\N	\N	2022-07-19 18:03:07.306229+08	2022-07-19 18:03:07.244394+08	用户表	/system/user/2/changeStatus	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-19 15:11:08', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'roles': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-12 18:08:26', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'admin': True, 'data_scope': 0, 'remark': '超级管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'creator': 1, 'dept': [], 'menu': []}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 13:47:21', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [1, 5, 6, 31, 25]}], 'posts': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:27:44', 'update_time': '2022-07-11 14:28:06', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '董事长', 'code': 'ceo', 'sort': 1, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:10', 'update_time': '2022-07-11 14:29:10', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '项目经理', 'code': 'se', 'sort': 2, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 3, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:40', 'update_time': '2022-07-11 14:29:40', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '人力资源', 'code': 'hr', 'sort': 3, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:30:20', 'update_time': '2022-07-11 14:30:20', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通员工', 'code': 'user', 'sort': 4, 'status': '0', 'search': None, 'remark': None, 'creator': 1}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': 1, 'remark': None, 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [], 'role': [1], 'status': '1'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功··'}	True	1	\N	{}	\N
632	\N	\N	2022-07-28 09:16:08.888402+08	2022-07-28 09:16:08.865463+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1OTAxMDQ5MywiaWF0IjoxNjU4OTI0MDkzLCJqdGkiOiIyZWUzNDJlMGNiMjQ0MDk5YmFhYTRiMWVjMWRkYmMyNSIsInVzZXJfaWQiOjF9.7c821zIHnyAldC7x8LtMOmt8c15HMvvjmHOZEJrRdww'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	\N	\N	{}	\N
526	\N	\N	2022-07-27 11:37:19.17877+08	2022-07-27 11:36:21.729596+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
588	\N	\N	2022-07-27 15:01:23.621757+08	2022-07-27 15:01:23.621757+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
758	\N	\N	2022-07-28 14:30:28.015489+08	2022-07-28 14:30:27.99255+08		/token/refresh	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
782	\N	\N	2022-07-28 15:34:29.365255+08	2022-07-28 15:07:24.721355+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	False	\N	\N	{}	\N
820	\N	\N	2022-07-30 10:06:07.51127+08	2022-07-30 10:06:07.016425+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'gdmx', 'id': 447}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "LoginLog() got an unexpected keyword argument 'creator_id'"}	False	1	\N	{}	\N
322	\N	\N	2022-07-19 18:03:11.828645+08	2022-07-19 18:03:11.803745+08	用户表	/system/user/2/changeStatus	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-19 15:11:08', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'roles': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-12 18:08:26', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'admin': True, 'data_scope': 0, 'remark': '超级管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'creator': 1, 'dept': [], 'menu': []}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 13:47:21', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [1, 5, 6, 31, 25]}], 'posts': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:27:44', 'update_time': '2022-07-11 14:28:06', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '董事长', 'code': 'ceo', 'sort': 1, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:10', 'update_time': '2022-07-11 14:29:10', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '项目经理', 'code': 'se', 'sort': 2, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 3, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:40', 'update_time': '2022-07-11 14:29:40', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '人力资源', 'code': 'hr', 'sort': 3, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:30:20', 'update_time': '2022-07-11 14:30:20', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通员工', 'code': 'user', 'sort': 4, 'status': '0', 'search': None, 'remark': None, 'creator': 1}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': 1, 'remark': None, 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [], 'role': [1], 'status': '0'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功··'}	True	1	\N	{}	\N
385	\N	\N	2022-07-25 08:07:06.517337+08	2022-07-25 08:07:05.969401+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'oqbb', 'id': 119}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
783	\N	\N	2022-07-28 15:45:42.152588+08	2022-07-28 15:45:41.700006+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ldkk', 'id': 396}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
527	\N	\N	2022-07-27 11:37:31.434184+08	2022-07-27 11:37:30.840104+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
696	\N	\N	2022-07-28 11:32:10.87614+08	2022-07-28 11:25:54.082152+08	角色表	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
589	\N	\N	2022-07-27 16:04:20.464062+08	2022-07-27 16:04:19.838391+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'pljg', 'id': 255}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
759	\N	\N	2022-07-28 14:30:33.009398+08	2022-07-28 14:30:28.4982+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
821	\N	\N	2022-07-30 10:08:42.635901+08	2022-07-30 10:08:42.177509+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'cbut', 'id': 448}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
231	\N	\N	2022-07-14 16:01:47.054179+08	2022-07-14 16:01:47.054179+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
232	\N	\N	2022-07-14 16:01:48.315597+08	2022-07-14 16:01:48.315597+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
233	\N	\N	2022-07-14 16:01:49.375541+08	2022-07-14 16:01:49.375541+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
612	\N	\N	2022-07-27 18:59:39.339409+08	2022-07-27 18:59:38.882065+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'gjud', 'id': 287}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
323	\N	\N	2022-07-19 18:08:01.403756+08	2022-07-19 18:08:01.295042+08	用户表	/system/user/2/changeStatus	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-19 15:11:08', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'roles': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-12 18:08:26', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'admin': True, 'data_scope': 0, 'remark': '超级管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'creator': 1, 'dept': [], 'menu': []}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 13:47:21', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [1, 5, 6, 31, 25]}], 'posts': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:27:44', 'update_time': '2022-07-11 14:28:06', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '董事长', 'code': 'ceo', 'sort': 1, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:10', 'update_time': '2022-07-11 14:29:10', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '项目经理', 'code': 'se', 'sort': 2, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 3, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:40', 'update_time': '2022-07-11 14:29:40', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '人力资源', 'code': 'hr', 'sort': 3, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:30:20', 'update_time': '2022-07-11 14:30:20', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通员工', 'code': 'user', 'sort': 4, 'status': '0', 'search': None, 'remark': None, 'creator': 1}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': 1, 'remark': None, 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [], 'role': [1], 'status': '1'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "'Users' object has no attribute 'status'"}	False	1	\N	{}	\N
465	\N	\N	2022-07-26 13:59:51.777562+08	2022-07-26 13:59:51.727696+08	用户表	/system/user/authRole/cancel_all	{'userId': '2', 'roleIds': ',,,'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "invalid literal for int() with base 10: ''"}	False	1	\N	{}	\N
386	\N	\N	2022-07-25 08:15:13.39834+08	2022-07-25 08:15:12.920551+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'wssf', 'id': 120}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
719	\N	\N	2022-07-28 14:01:55.68426+08	2022-07-28 14:01:55.66531+08		/token/refresh	{}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
806	\N	\N	2022-07-28 17:23:36.29874+08	2022-07-28 17:23:36.279787+08		/token/refresh	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
300	\N	\N	2022-07-19 17:43:14.009744+08	2022-07-19 17:43:14.009744+08	用户表	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	{}	\N
324	\N	\N	2022-07-19 18:08:06.478618+08	2022-07-19 18:08:06.450657+08	用户表	/system/user/2/changeStatus	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-19 15:11:08', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'roles': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-12 18:08:26', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'admin': True, 'data_scope': 0, 'remark': '超级管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'creator': 1, 'dept': [], 'menu': []}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 13:47:21', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [1, 5, 6, 31, 25]}], 'posts': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:27:44', 'update_time': '2022-07-11 14:28:06', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '董事长', 'code': 'ceo', 'sort': 1, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:10', 'update_time': '2022-07-11 14:29:10', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '项目经理', 'code': 'se', 'sort': 2, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 3, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:40', 'update_time': '2022-07-11 14:29:40', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '人力资源', 'code': 'hr', 'sort': 3, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:30:20', 'update_time': '2022-07-11 14:30:20', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通员工', 'code': 'user', 'sort': 4, 'status': '0', 'search': None, 'remark': None, 'creator': 1}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': 1, 'remark': None, 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [], 'role': [1], 'status': '1'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "'Users' object has no attribute 'status'"}	False	1	\N	{}	\N
466	\N	\N	2022-07-26 14:03:44.059242+08	2022-07-26 14:00:06.055303+08	用户表	/system/user/authRole/cancel_all	{'userId': '2', 'roleIds': ',,,'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "invalid literal for int() with base 10: ''"}	False	1	\N	{}	\N
387	\N	\N	2022-07-25 09:38:45.571708+08	2022-07-25 09:38:44.962496+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'rtra', 'id': 121}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
529	\N	\N	2022-07-27 13:41:28.50855+08	2022-07-27 13:41:28.509547+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
591	\N	\N	2022-07-27 16:05:18.587174+08	2022-07-27 16:05:18.077748+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'nrsi', 'id': 258}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
635	\N	\N	2022-07-28 09:25:19.423142+08	2022-07-28 09:16:22.60896+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
698	\N	\N	2022-07-28 11:32:11.134876+08	2022-07-28 11:32:11.111937+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1OTA2NTEyNywiaWF0IjoxNjU4OTc4NzI3LCJqdGkiOiJkZDA2NzRkM2M2MDE0YWYxOWFkNThlNDg0MGE0Mjk5NyIsInVzZXJfaWQiOjF9.EfNu3hjcQEoVvWzOkzNAoCCE4pt8ItP5Ocbdq0ujdSE'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	\N	\N	{}	\N
785	\N	\N	2022-07-28 15:49:01.364852+08	2022-07-28 15:46:16.839457+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	False	\N	\N	{}	\N
761	\N	\N	2022-07-28 14:31:32.111483+08	2022-07-28 14:30:33.485126+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
823	\N	\N	2022-07-30 10:17:20.483926+08	2022-07-30 10:17:20.050845+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'jglv', 'id': 449}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
235	\N	\N	2022-07-14 16:09:06.563064+08	2022-07-14 16:09:06.004376+08	角色表	/system/role/2/	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-12 18:08:26', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'admin': False, 'key': 'common', 'name': '普通角色', 'sort': 2, 'status': '0', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'remark': '普通角色', 'creator': 1, 'dept': [], 'menu': [1, 5, 23, 24, 25, 26, 27, 28, 29, 6, 30, 31, 32, 33, 34, 7, 35, 36, 37, 38, 8, 39, 40, 41, 42, 9, 43, 44, 45, 46, 47, 10, 48, 49, 50, 51, 52, 11, 53, 54, 55, 56, 57, 12, 58, 59, 60, 61, 13, 62, 64, 65, 66, 63, 67, 68, 69, 2, 14, 70, 71, 72, 15, 73, 74, 75, 78, 76, 77, 16, 17, 18, 19]}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
325	\N	\N	2022-07-19 18:09:29.421554+08	2022-07-19 18:09:23.367098+08	用户表	/system/user/2/changeStatus	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-19 15:11:08', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'roles': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-12 18:08:26', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'admin': True, 'data_scope': 0, 'remark': '超级管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'creator': 1, 'dept': [], 'menu': []}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 13:47:21', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [1, 5, 6, 31, 25]}], 'posts': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:27:44', 'update_time': '2022-07-11 14:28:06', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '董事长', 'code': 'ceo', 'sort': 1, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:10', 'update_time': '2022-07-11 14:29:10', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '项目经理', 'code': 'se', 'sort': 2, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 3, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:40', 'update_time': '2022-07-11 14:29:40', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '人力资源', 'code': 'hr', 'sort': 3, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:30:20', 'update_time': '2022-07-11 14:30:20', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通员工', 'code': 'user', 'sort': 4, 'status': '0', 'search': None, 'remark': None, 'creator': 1}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': 1, 'remark': None, 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [], 'role': [1], 'status': '1'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功'}	True	1	\N	{}	\N
467	\N	\N	2022-07-26 14:07:12.280562+08	2022-07-26 14:04:10.751592+08	用户表	/system/user/authRole/cancel_all	{'userId': '2', 'roleIds': ',,'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "invalid literal for int() with base 10: ''"}	False	1	\N	{}	\N
388	\N	\N	2022-07-25 10:00:23.448073+08	2022-07-25 10:00:23.387047+08	角色表	/system/role/authUser/cancel	{'roleId': '2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "'roleId'"}	False	1	\N	{}	\N
492	\N	\N	2022-07-26 19:34:26.054429+08	2022-07-26 19:34:26.043958+08		/system/login	{'username': 'admin', 'password': '********'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '验证码不能为空'}	False	\N	\N	{}	\N
530	\N	\N	2022-07-27 13:41:29.550208+08	2022-07-27 13:41:29.550208+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
636	\N	\N	2022-07-28 09:25:19.419153+08	2022-07-28 09:25:19.397213+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1OTA1NzM4MiwiaWF0IjoxNjU4OTcwOTgyLCJqdGkiOiI5ZmQ1Y2MzNWE2ZDk0YWJhODkzMmQ0N2I2ODFhZTJiZiIsInVzZXJfaWQiOjF9.vJcisMP9UI7xMRW5FGkyek3SDfbB0C2lYp2oS3CJpt4'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	\N	\N	{}	\N
592	\N	\N	2022-07-27 16:07:14.519258+08	2022-07-27 16:07:13.970184+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'gbpb', 'id': 261}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
699	\N	\N	2022-07-28 11:32:20.174166+08	2022-07-28 11:32:19.756728+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'zfns', 'id': 342}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
762	\N	\N	2022-07-28 14:31:32.131429+08	2022-07-28 14:31:32.106496+08		/token/refresh	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
786	\N	\N	2022-07-28 15:50:41.932095+08	2022-07-28 15:50:41.430382+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ewdt', 'id': 407}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
236	\N	\N	2022-07-14 16:10:52.01197+08	2022-07-14 16:10:51.907284+08	角色表	/system/role/2/	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-14 16:09:06', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'admin': False, 'key': 'common', 'name': '普通角色', 'sort': 2, 'status': '0', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'remark': '普通角色', 'creator': 1, 'dept': [], 'menu': [1, 5, 23]}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
326	\N	\N	2022-07-19 18:09:35.642543+08	2022-07-19 18:09:35.601652+08	用户表	/system/user/2/changeStatus	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-19 15:11:08', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'roles': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-12 18:08:26', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'admin': True, 'data_scope': 0, 'remark': '超级管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'creator': 1, 'dept': [], 'menu': []}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 13:47:21', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [1, 5, 6, 31, 25]}], 'posts': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:27:44', 'update_time': '2022-07-11 14:28:06', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '董事长', 'code': 'ceo', 'sort': 1, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:10', 'update_time': '2022-07-11 14:29:10', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '项目经理', 'code': 'se', 'sort': 2, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 3, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:40', 'update_time': '2022-07-11 14:29:40', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '人力资源', 'code': 'hr', 'sort': 3, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:30:20', 'update_time': '2022-07-11 14:30:20', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通员工', 'code': 'user', 'sort': 4, 'status': '0', 'search': None, 'remark': None, 'creator': 1}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': 1, 'remark': None, 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [], 'role': [1], 'status': '0'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功'}	True	1	\N	{}	\N
531	\N	\N	2022-07-27 13:41:34.661394+08	2022-07-27 13:41:34.661394+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
593	\N	\N	2022-07-27 16:07:30.697555+08	2022-07-27 16:07:30.676611+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'gbpb', 'id': 262}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '图片验证码错误'}	False	\N	\N	{}	\N
637	\N	\N	2022-07-28 09:27:22.401851+08	2022-07-28 09:25:19.597676+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
700	\N	\N	2022-07-28 11:41:48.806857+08	2022-07-28 11:41:48.544552+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
787	\N	\N	2022-07-28 15:51:04.385532+08	2022-07-28 15:50:52.395997+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
763	\N	\N	2022-07-28 14:31:38.195247+08	2022-07-28 14:31:32.642063+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
469	\N	\N	2022-07-26 14:17:46.731139+08	2022-07-26 14:17:46.731139+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
765	\N	\N	2022-07-28 14:32:23.432782+08	2022-07-28 14:31:38.946238+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
327	\N	\N	2022-07-19 18:09:41.566612+08	2022-07-19 18:09:41.519624+08	用户表	/system/user/2/changeStatus	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-19 15:11:08', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'roles': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-12 18:08:26', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'admin': True, 'data_scope': 0, 'remark': '超级管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'creator': 1, 'dept': [], 'menu': []}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 13:47:21', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [1, 5, 6, 31, 25]}], 'posts': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:27:44', 'update_time': '2022-07-11 14:28:06', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '董事长', 'code': 'ceo', 'sort': 1, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:10', 'update_time': '2022-07-11 14:29:10', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '项目经理', 'code': 'se', 'sort': 2, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 3, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:40', 'update_time': '2022-07-11 14:29:40', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '人力资源', 'code': 'hr', 'sort': 3, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:30:20', 'update_time': '2022-07-11 14:30:20', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通员工', 'code': 'user', 'sort': 4, 'status': '0', 'search': None, 'remark': None, 'creator': 1}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': 1, 'remark': None, 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [], 'role': [1], 'status': '1'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功'}	True	1	\N	{}	\N
532	\N	\N	2022-07-27 13:42:21.185437+08	2022-07-27 13:42:21.186434+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
594	\N	\N	2022-07-27 16:07:38.344979+08	2022-07-27 16:07:37.923469+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'fbgt', 'id': 264}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
638	\N	\N	2022-07-28 09:27:32.735849+08	2022-07-28 09:27:32.038647+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
701	\N	\N	2022-07-28 11:41:49.06516+08	2022-07-28 11:41:48.783913+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
764	\N	\N	2022-07-28 14:31:38.175299+08	2022-07-28 14:31:38.158344+08		/token/refresh	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
788	\N	\N	2022-07-28 15:51:21.078208+08	2022-07-28 15:51:14.878627+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
238	\N	\N	2022-07-14 17:35:08.35417+08	2022-07-14 17:35:07.841706+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'IKOO', 'id': 63}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
328	\N	\N	2022-07-19 18:11:13.583855+08	2022-07-19 18:11:13.553928+08	用户表	/system/user/2/changeStatus	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-19 15:11:08', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'roles': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-12 18:08:26', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'admin': True, 'data_scope': 0, 'remark': '超级管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'creator': 1, 'dept': [], 'menu': []}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 13:47:21', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [1, 5, 6, 31, 25]}], 'posts': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:27:44', 'update_time': '2022-07-11 14:28:06', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '董事长', 'code': 'ceo', 'sort': 1, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:10', 'update_time': '2022-07-11 14:29:10', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '项目经理', 'code': 'se', 'sort': 2, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 3, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:40', 'update_time': '2022-07-11 14:29:40', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '人力资源', 'code': 'hr', 'sort': 3, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:30:20', 'update_time': '2022-07-11 14:30:20', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通员工', 'code': 'user', 'sort': 4, 'status': '0', 'search': None, 'remark': None, 'creator': 1}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': 1, 'remark': None, 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [], 'role': [1], 'status': '0'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功'}	True	1	\N	{}	\N
391	\N	\N	2022-07-25 10:13:19.87726+08	2022-07-25 10:13:19.87726+08	角色表	\N	\N	\N	\N	\N	\N	\N	\N	\N	0	\N	\N	{}	\N
470	\N	\N	2022-07-26 14:17:58.122693+08	2022-07-26 14:17:58.085795+08		/system/login	{'username': 'admin', 'password': '***********', 'captcha': 'oopk', 'id': 128}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': ErrorDetail(string='账号/密码不正确', code='no_active_account')}	False	\N	\N	{}	\N
533	\N	\N	2022-07-27 13:42:22.946776+08	2022-07-27 13:42:22.946776+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
595	\N	\N	2022-07-27 16:08:33.199204+08	2022-07-27 16:08:32.762957+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ysyr', 'id': 269}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
639	\N	\N	2022-07-28 09:27:47.79239+08	2022-07-28 09:27:47.066061+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
789	\N	6	2022-07-28 15:51:32.275807+08	2022-07-28 15:51:31.819269+08		/system/login	{'username': 'admin', 'password': '***********', 'captcha': 'bqfh', 'id': 410}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	2	\N	{}	\N
702	\N	\N	2022-07-28 11:41:48.994349+08	2022-07-28 11:41:48.957448+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1OTA2NTU0MCwiaWF0IjoxNjU4OTc5MTQwLCJqdGkiOiI0MWQyZDZkMGRkODc0MmNjYjg0ZTU4MjgyMzg2Y2Q0MiIsInVzZXJfaWQiOjF9.tZEUbbK0jJQ5-QiRwDSUlckeI9dObKn5O-6AsJyMz-U'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	1	\N	{}	\N
704	\N	\N	2022-07-28 11:41:51.214058+08	2022-07-28 11:41:51.194111+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1OTA2NTA1MSwiaWF0IjoxNjU4OTc4NjUxLCJqdGkiOiI3NWQwNjdlYWQ5NzE0YTgyYmU0NmZjYjMyMzlmNGUwMCIsInVzZXJfaWQiOjJ9.pdxE0jnc0u6s7qkwrBk2RkON84jDqaX5Qu3V5HShRpE'}	POST	\N	127.0.0.1	Edge 103.0.1264	\N	Windows 10	{'code': None, 'msg': None}	False	\N	\N	{}	\N
767	\N	\N	2022-07-28 14:32:23.636238+08	2022-07-28 14:32:23.616294+08		/token/refresh	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
329	\N	\N	2022-07-19 18:15:58.26369+08	2022-07-19 18:15:29.849373+08	用户表	/system/user/2/changeStatus	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-19 18:11:13', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'roles': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-12 18:08:26', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'admin': True, 'data_scope': 0, 'remark': '超级管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'creator': 1, 'dept': [], 'menu': []}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 13:47:21', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [1, 5, 6, 31, 25]}], 'posts': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:27:44', 'update_time': '2022-07-11 14:28:06', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '董事长', 'code': 'ceo', 'sort': 1, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:10', 'update_time': '2022-07-11 14:29:10', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '项目经理', 'code': 'se', 'sort': 2, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 3, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:40', 'update_time': '2022-07-11 14:29:40', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '人力资源', 'code': 'hr', 'sort': 3, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:30:20', 'update_time': '2022-07-11 14:30:20', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通员工', 'code': 'user', 'sort': 4, 'status': '0', 'search': None, 'remark': None, 'creator': 1}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': 1, 'status': '1', 'remark': None, 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [], 'role': [1]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功'}	True	1	\N	{}	\N
471	\N	\N	2022-07-26 14:18:08.182816+08	2022-07-26 14:18:08.165065+08		/system/login	{'username': 'admin', 'password': '***********', 'captcha': 'uvlm', 'id': 130}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '图片验证码错误'}	False	\N	\N	{}	\N
534	\N	\N	2022-07-27 13:44:00.038382+08	2022-07-27 13:44:00.03938+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
640	\N	\N	2022-07-28 09:35:05.831001+08	2022-07-28 09:35:04.946265+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
596	\N	\N	2022-07-27 16:15:35.183668+08	2022-07-27 16:09:32.357903+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
790	\N	\N	2022-07-28 15:55:20.13513+08	2022-07-28 15:54:58.337427+08		/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	False	\N	\N	{}	\N
703	\N	\N	2022-07-28 11:41:51.236997+08	2022-07-28 11:41:49.215757+08		/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
766	\N	\N	2022-07-28 14:32:23.428793+08	2022-07-28 14:32:23.405854+08		/token/refresh	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
240	\N	\N	2022-07-14 17:47:13.240198+08	2022-07-14 17:47:13.154425+08	角色表	/system/role/2/	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-14 16:10:51', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'admin': False, 'key': 'common', 'name': '普通角色', 'sort': 2, 'status': '0', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'remark': '普通角色', 'creator': 1, 'dept': [], 'menu': [1, 5, 23]}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
330	\N	\N	2022-07-19 18:16:05.91299+08	2022-07-19 18:16:05.890184+08	用户表	/system/user/2/changeStatus	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-19 18:11:13', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'roles': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-12 18:08:26', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'admin': True, 'data_scope': 0, 'remark': '超级管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'creator': 1, 'dept': [], 'menu': []}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 13:47:21', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [1, 5, 6, 31, 25]}], 'posts': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:27:44', 'update_time': '2022-07-11 14:28:06', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '董事长', 'code': 'ceo', 'sort': 1, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:10', 'update_time': '2022-07-11 14:29:10', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '项目经理', 'code': 'se', 'sort': 2, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 3, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:40', 'update_time': '2022-07-11 14:29:40', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '人力资源', 'code': 'hr', 'sort': 3, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:30:20', 'update_time': '2022-07-11 14:30:20', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通员工', 'code': 'user', 'sort': 4, 'status': '0', 'search': None, 'remark': None, 'creator': 1}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': 1, 'status': '1', 'remark': None, 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [], 'role': [1]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功'}	True	1	\N	{}	\N
472	\N	\N	2022-07-26 14:18:15.850034+08	2022-07-26 14:18:14.133235+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	False	\N	\N	{}	\N
535	\N	\N	2022-07-27 13:44:02.635118+08	2022-07-27 13:44:02.635118+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
597	\N	\N	2022-07-27 16:15:35.178679+08	2022-07-27 16:15:35.155741+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1ODk5NTc3MiwiaWF0IjoxNjU4OTA5MzcyLCJqdGkiOiIzYjFmMGJkOWVhNjE0YjU5ODE1MDdiYjg5YjUzZWRmMiIsInVzZXJfaWQiOjF9.Jn9Edk79upSlgp0RTLy1ANt6KgQby8kSo4RETLXIxks'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	\N	\N	{}	\N
641	\N	\N	2022-07-28 09:35:36.599352+08	2022-07-28 09:35:28.665439+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
331	\N	\N	2022-07-19 18:16:08.867093+08	2022-07-19 18:16:08.840762+08	用户表	/system/user/2/changeStatus	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-19 18:11:13', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'roles': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-12 18:08:26', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'admin': True, 'data_scope': 0, 'remark': '超级管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'creator': 1, 'dept': [], 'menu': []}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 13:47:21', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [1, 5, 6, 31, 25]}], 'posts': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:27:44', 'update_time': '2022-07-11 14:28:06', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '董事长', 'code': 'ceo', 'sort': 1, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:10', 'update_time': '2022-07-11 14:29:10', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '项目经理', 'code': 'se', 'sort': 2, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 3, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:40', 'update_time': '2022-07-11 14:29:40', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '人力资源', 'code': 'hr', 'sort': 3, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:30:20', 'update_time': '2022-07-11 14:30:20', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通员工', 'code': 'user', 'sort': 4, 'status': '0', 'search': None, 'remark': None, 'creator': 1}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': 1, 'status': '0', 'remark': None, 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [], 'role': [1]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功'}	True	1	\N	{}	\N
473	\N	\N	2022-07-26 14:19:01.011285+08	2022-07-26 14:19:00.992328+08		/system/login	{'username': 'admin', 'password': '***********', 'captcha': 'ryqz', 'id': 132}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '图片验证码错误'}	False	\N	\N	{}	\N
394	\N	\N	2022-07-25 10:16:32.678182+08	2022-07-25 10:16:09.519958+08	角色表	/system/role/authUser/cancel	{'roleId': '2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "'roleId'"}	False	1	\N	{}	\N
792	\N	\N	2022-07-28 15:55:36.459864+08	2022-07-28 15:55:36.054367+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'snve', 'id': 412}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
642	\N	\N	2022-07-28 09:43:30.728291+08	2022-07-28 09:36:31.382905+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
536	\N	\N	2022-07-27 13:47:21.538224+08	2022-07-27 13:45:49.466464+08		/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
705	\N	\N	2022-07-28 11:41:51.58102+08	2022-07-28 11:41:51.552105+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1OTA2NTA1MSwiaWF0IjoxNjU4OTc4NjUxLCJqdGkiOiI3NWQwNjdlYWQ5NzE0YTgyYmU0NmZjYjMyMzlmNGUwMCIsInVzZXJfaWQiOjJ9.pdxE0jnc0u6s7qkwrBk2RkON84jDqaX5Qu3V5HShRpE'}	POST	\N	127.0.0.1	Edge 103.0.1264	\N	Windows 10	{'code': None, 'msg': None}	False	2	\N	{}	\N
598	\N	\N	2022-07-27 16:16:43.965826+08	2022-07-27 16:15:35.387123+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
332	\N	\N	2022-07-20 11:31:38.597227+08	2022-07-20 11:31:37.92869+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'kqxp', 'id': 100}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
395	\N	\N	2022-07-25 10:19:26.249662+08	2022-07-25 10:16:37.855812+08	角色表	/system/role/authUser/cancel	{'roleId': '2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "'roleId'"}	False	1	\N	{}	\N
474	\N	\N	2022-07-26 14:19:23.195771+08	2022-07-26 14:19:05.05617+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	False	\N	\N	{}	\N
643	\N	\N	2022-07-28 09:43:30.659543+08	2022-07-28 09:43:30.639596+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1OTA1ODU5MSwiaWF0IjoxNjU4OTcyMTkxLCJqdGkiOiI2N2QzNzBlYWU1ODQ0YzM0YjIzOWNhOTkyYjZkMjU5YiIsInVzZXJfaWQiOjF9.5P5XCWeERotzVnWk140e8vNXoLtFmIQwY7lJFEmRjpw'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	\N	\N	{}	\N
706	\N	\N	2022-07-28 11:48:38.186576+08	2022-07-28 11:48:38.165632+08		/token/refresh	{}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
793	\N	\N	2022-07-28 16:01:36.786721+08	2022-07-28 16:01:36.170249+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'miaz', 'id': 416}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
537	\N	\N	2022-07-27 13:49:33.360775+08	2022-07-27 13:47:32.664028+08		/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
599	\N	\N	2022-07-27 16:17:40.414384+08	2022-07-27 16:16:57.570947+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
243	\N	\N	2022-07-15 15:25:47.303788+08	2022-07-15 15:25:47.181344+08	角色表	/system/role/2/	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-14 17:47:13', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'admin': False, 'key': 'common', 'name': '普通角色', 'sort': 2, 'status': '0', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'remark': '普通角色', 'creator': 1, 'dept': [6], 'menu': [1, 5, 6, 23, 31]}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
245	\N	\N	2022-07-15 15:53:51.09464+08	2022-07-15 15:53:50.975084+08	角色表	/system/role/2/	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-15 15:53:32', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'admin': False, 'key': 'common', 'name': '普通角色', 'sort': 2, 'status': '0', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'remark': '普通角色', 'creator': 1, 'dept': [6], 'menu': [1, 5, 23, 6, 31], 'menuIds': [1, 5, 6, 7, 23, 31, 36, 4]}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
333	\N	\N	2022-07-20 11:39:27.584036+08	2022-07-20 11:39:27.480036+08	用户表	/system/user/2/	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-19 18:16:08', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'roles': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-12 18:08:26', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'admin': True, 'data_scope': 0, 'remark': '超级管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'creator': 1, 'dept': [], 'menu': []}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 13:47:21', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [1, 5, 6, 31, 25]}], 'posts': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:27:44', 'update_time': '2022-07-11 14:28:06', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '董事长', 'code': 'ceo', 'sort': 1, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:10', 'update_time': '2022-07-11 14:29:10', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '项目经理', 'code': 'se', 'sort': 2, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 3, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:40', 'update_time': '2022-07-11 14:29:40', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '人力资源', 'code': 'hr', 'sort': 3, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:30:20', 'update_time': '2022-07-11 14:30:20', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通员工', 'code': 'user', 'sort': 4, 'status': '0', 'search': None, 'remark': None, 'creator': 1}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': 1, 'status': '0', 'remark': None, 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [1], 'role': [1]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
538	\N	\N	2022-07-27 13:54:43.352307+08	2022-07-27 13:51:00.58273+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token has wrong type', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token has wrong type', code='token_not_valid')}]}}	False	\N	\N	{}	\N
707	\N	\N	2022-07-28 11:48:38.202534+08	2022-07-28 11:48:38.202534+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
600	\N	\N	2022-07-27 16:19:20.072054+08	2022-07-27 16:19:19.62972+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'fkkm', 'id': 281}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
794	\N	\N	2022-07-28 16:06:59.047688+08	2022-07-28 16:01:49.903164+08		/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	False	\N	\N	{}	\N
244	\N	\N	2022-07-15 15:53:32.180636+08	2022-07-15 15:53:32.042938+08	角色表	/system/role/2/	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-15 15:25:47', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'admin': False, 'key': 'common', 'name': '普通角色', 'sort': 2, 'status': '0', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'remark': '普通角色', 'creator': 1, 'dept': [6], 'menu': [1, 5, 23, 6, 31], 'menuIds': [1, 5, 6, 7, 23, 31, 35]}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
334	\N	\N	2022-07-20 11:57:09.252715+08	2022-07-20 11:57:09.129105+08	用户表	/system/user/2/	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-20 11:39:27', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'roles': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-12 18:08:26', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'admin': True, 'data_scope': 0, 'remark': '超级管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'creator': 1, 'dept': [], 'menu': []}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 13:47:21', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [1, 5, 6, 31, 25]}], 'posts': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:27:44', 'update_time': '2022-07-11 14:28:06', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '董事长', 'code': 'ceo', 'sort': 1, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:10', 'update_time': '2022-07-11 14:29:10', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '项目经理', 'code': 'se', 'sort': 2, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 3, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:40', 'update_time': '2022-07-11 14:29:40', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '人力资源', 'code': 'hr', 'sort': 3, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:30:20', 'update_time': '2022-07-11 14:30:20', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通员工', 'code': 'user', 'sort': 4, 'status': '0', 'search': None, 'remark': None, 'creator': 1}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': '0', 'status': '0', 'remark': None, 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [1], 'role': [1]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
476	\N	\N	2022-07-26 14:22:19.248014+08	2022-07-26 14:22:18.715358+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'tgdb', 'id': 137}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
539	\N	\N	2022-07-27 13:55:53.452819+08	2022-07-27 13:55:53.452819+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token has wrong type', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token has wrong type', code='token_not_valid')}]}}	False	\N	\N	{}	\N
601	\N	\N	2022-07-27 17:33:23.437517+08	2022-07-27 17:33:23.422572+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1ODk5NjM1OSwiaWF0IjoxNjU4OTA5OTU5LCJqdGkiOiIzYmI4NjdlZTcwODg0N2RiYWU4ZTdmNWQzZGEwZWM2OSIsInVzZXJfaWQiOjF9.0r5NC40q07HqtFkyVlhzkAD2HgZreDm7sZufyB685AA'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	\N	\N	{}	\N
795	\N	\N	2022-07-28 16:07:24.56991+08	2022-07-28 16:07:24.109714+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'hriz', 'id': 418}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
645	\N	\N	2022-07-28 09:50:15.533109+08	2022-07-28 09:44:09.983595+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
708	\N	\N	2022-07-28 11:48:38.425937+08	2022-07-28 11:48:38.405989+08		/token/refresh	{}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
335	\N	\N	2022-07-20 11:57:32.89877+08	2022-07-20 11:57:32.804683+08	用户表	/system/user/2/	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-20 11:57:09', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'roles': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-12 18:08:26', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'admin': True, 'data_scope': 0, 'remark': '超级管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'creator': 1, 'dept': [], 'menu': []}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 13:47:21', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [1, 5, 6, 31, 25]}], 'posts': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:27:44', 'update_time': '2022-07-11 14:28:06', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '董事长', 'code': 'ceo', 'sort': 1, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:10', 'update_time': '2022-07-11 14:29:10', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '项目经理', 'code': 'se', 'sort': 2, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 3, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:40', 'update_time': '2022-07-11 14:29:40', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '人力资源', 'code': 'hr', 'sort': 3, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:30:20', 'update_time': '2022-07-11 14:30:20', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通员工', 'code': 'user', 'sort': 4, 'status': '0', 'search': None, 'remark': None, 'creator': 1}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': '0', 'status': '0', 'remark': None, 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [1], 'role': [1]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
477	\N	\N	2022-07-26 14:22:43.812948+08	2022-07-26 14:22:43.791005+08	用户表	/system/user/2/reset_password	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-22 14:11:34', 'dept_id': 6, 'dept': {'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}, 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': '1', 'status': '0', 'remark': 'sss', 'creator': None, 'groups': [], 'user_permissions': [], 'post': [1], 'role': [2], 'password': '***********'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功'}	True	1	\N	{}	\N
540	\N	\N	2022-07-27 13:55:54.196922+08	2022-07-27 13:55:54.196922+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
646	\N	\N	2022-07-28 09:50:31.350834+08	2022-07-28 09:50:31.319914+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1OTA1OTA1MCwiaWF0IjoxNjU4OTcyNjUwLCJqdGkiOiI4NWJhYjA0ZTVlMjE0MDliODRjNjcwNWRmNmUzN2UyZSIsInVzZXJfaWQiOjF9.JiKM9UHLnJVqmCSgyAgbnz60R_1Obm7B5VhawzbKi5c'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	\N	\N	{}	\N
602	\N	\N	2022-07-27 17:36:25.16154+08	2022-07-27 17:36:24.655639+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'gbnj', 'id': 282}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
796	\N	6	2022-07-28 16:07:37.745112+08	2022-07-28 16:07:37.296166+08		/system/login	{'username': 'admin', 'password': '***********', 'captcha': 'gorv', 'id': 417}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	2	\N	{}	\N
709	\N	\N	2022-07-28 11:50:31.512213+08	2022-07-28 11:48:55.836022+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
647	\N	\N	2022-07-28 09:50:31.358812+08	2022-07-28 09:50:31.358812+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
336	\N	\N	2022-07-20 11:57:54.457331+08	2022-07-20 11:57:54.351583+08	用户表	/system/user/2/	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-20 11:57:32', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'roles': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-12 18:08:26', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'admin': True, 'data_scope': 0, 'remark': '超级管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'creator': 1, 'dept': [], 'menu': []}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 13:47:21', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [1, 5, 6, 31, 25]}], 'posts': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:27:44', 'update_time': '2022-07-11 14:28:06', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '董事长', 'code': 'ceo', 'sort': 1, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:10', 'update_time': '2022-07-11 14:29:10', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '项目经理', 'code': 'se', 'sort': 2, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 3, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:40', 'update_time': '2022-07-11 14:29:40', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '人力资源', 'code': 'hr', 'sort': 3, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:30:20', 'update_time': '2022-07-11 14:30:20', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通员工', 'code': 'user', 'sort': 4, 'status': '0', 'search': None, 'remark': None, 'creator': 1}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': 0, 'status': '0', 'remark': None, 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [1], 'role': [1]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
541	\N	\N	2022-07-27 13:56:28.356278+08	2022-07-27 13:56:28.356278+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token has wrong type', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token has wrong type', code='token_not_valid')}]}}	False	\N	\N	{}	\N
603	\N	\N	2022-07-27 18:46:10.011395+08	2022-07-27 18:46:09.978485+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1ODk5NjM1OSwiaWF0IjoxNjU4OTA5OTU5LCJqdGkiOiIzYmI4NjdlZTcwODg0N2RiYWU4ZTdmNWQzZGEwZWM2OSIsInVzZXJfaWQiOjF9.0r5NC40q07HqtFkyVlhzkAD2HgZreDm7sZufyB685AA'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	\N	\N	{}	\N
247	\N	\N	2022-07-15 15:59:01.445425+08	2022-07-15 15:59:01.312745+08	角色表	/system/role/2/	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-15 15:58:29', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'admin': False, 'key': 'common', 'name': '普通角色', 'sort': 2, 'status': '0', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'remark': '普通角色', 'creator': 1, 'dept': [6], 'menu': [1, 5, 6, 7, 23, 31, 35, 37]}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
337	\N	\N	2022-07-20 11:58:03.150897+08	2022-07-20 11:58:03.055492+08	用户表	/system/user/2/	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-20 11:57:54', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'roles': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-12 18:08:26', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'admin': True, 'data_scope': 0, 'remark': '超级管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'creator': 1, 'dept': [], 'menu': []}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 13:47:21', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [1, 5, 6, 31, 25]}], 'posts': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:27:44', 'update_time': '2022-07-11 14:28:06', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '董事长', 'code': 'ceo', 'sort': 1, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:10', 'update_time': '2022-07-11 14:29:10', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '项目经理', 'code': 'se', 'sort': 2, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 3, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:40', 'update_time': '2022-07-11 14:29:40', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '人力资源', 'code': 'hr', 'sort': 3, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:30:20', 'update_time': '2022-07-11 14:30:20', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通员工', 'code': 'user', 'sort': 4, 'status': '0', 'search': None, 'remark': None, 'creator': 1}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': '0', 'status': '0', 'remark': None, 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [1], 'role': [1]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
479	\N	\N	2022-07-26 14:30:17.936056+08	2022-07-26 14:30:17.440558+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'jkqs', 'id': 139}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
542	\N	\N	2022-07-27 13:56:38.335247+08	2022-07-27 13:56:38.335247+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token has wrong type', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token has wrong type', code='token_not_valid')}]}}	False	\N	\N	{}	\N
604	\N	\N	2022-07-27 18:46:10.025358+08	2022-07-27 18:46:10.025358+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
798	\N	\N	2022-07-28 16:18:58.141789+08	2022-07-28 16:18:58.122957+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'irrz', 'id': 423}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '图片验证码错误'}	False	\N	\N	{}	\N
711	\N	\N	2022-07-28 11:50:31.828424+08	2022-07-28 11:50:31.805487+08		/token/refresh	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
248	\N	\N	2022-07-15 16:32:31.338926+08	2022-07-15 16:32:30.842951+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'sorx', 'id': 71}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
338	\N	\N	2022-07-20 12:02:28.307124+08	2022-07-20 12:02:28.212088+08	用户表	/system/user/2/	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-20 11:58:03', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'roles': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-12 18:08:26', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'admin': True, 'data_scope': 0, 'remark': '超级管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'creator': 1, 'dept': [], 'menu': []}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 13:47:21', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [1, 5, 6, 31, 25]}], 'posts': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:27:44', 'update_time': '2022-07-11 14:28:06', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '董事长', 'code': 'ceo', 'sort': 1, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:10', 'update_time': '2022-07-11 14:29:10', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '项目经理', 'code': 'se', 'sort': 2, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 3, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:40', 'update_time': '2022-07-11 14:29:40', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '人力资源', 'code': 'hr', 'sort': 3, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:30:20', 'update_time': '2022-07-11 14:30:20', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通员工', 'code': 'user', 'sort': 4, 'status': '0', 'search': None, 'remark': None, 'creator': 1}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': '0', 'status': '0', 'remark': None, 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [1], 'role': [1]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
480	\N	6	2022-07-26 14:31:16.278503+08	2022-07-26 14:31:15.840132+08		/system/login	{'username': 'admin', 'password': '***********', 'captcha': 'cfst', 'id': 140}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	2	\N	{}	\N
543	\N	\N	2022-07-27 13:56:39.487596+08	2022-07-27 13:56:39.487596+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
605	\N	\N	2022-07-27 18:46:33.299274+08	2022-07-27 18:46:10.360463+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
649	\N	\N	2022-07-28 09:53:16.528744+08	2022-07-28 09:53:15.746038+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
799	\N	\N	2022-07-28 16:19:06.889255+08	2022-07-28 16:19:06.401953+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'hczc', 'id': 424}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
712	\N	\N	2022-07-28 11:50:54.391092+08	2022-07-28 11:50:53.956659+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'hoyd', 'id': 348}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
825	\N	\N	2022-07-30 10:26:45.063375+08	2022-07-30 10:26:44.58336+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'tqex', 'id': 450}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
339	\N	\N	2022-07-20 12:10:11.409536+08	2022-07-20 12:10:11.307731+08	用户表	/system/user/2/	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-20 12:02:28', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'roles': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-12 18:08:26', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'admin': True, 'data_scope': 0, 'remark': '超级管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'creator': 1, 'dept': [], 'menu': []}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 13:47:21', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [1, 5, 6, 31, 25]}], 'posts': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:27:44', 'update_time': '2022-07-11 14:28:06', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '董事长', 'code': 'ceo', 'sort': 1, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:10', 'update_time': '2022-07-11 14:29:10', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '项目经理', 'code': 'se', 'sort': 2, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 3, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:40', 'update_time': '2022-07-11 14:29:40', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '人力资源', 'code': 'hr', 'sort': 3, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:30:20', 'update_time': '2022-07-11 14:30:20', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通员工', 'code': 'user', 'sort': 4, 'status': '0', 'search': None, 'remark': None, 'creator': 1}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': '1', 'status': '0', 'remark': None, 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [1], 'role': [1]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
481	\N	\N	2022-07-26 14:41:58.937244+08	2022-07-26 14:41:58.794673+08	角色表	/system/role/2/	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-26 13:39:51', 'update_time': '2022-07-26 13:45:13', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '系统管理员', 'key': 'administrators', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 0, 'remark': '系统管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [1, 5, 23, 24, 25, 26, 27, 28, 29]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
544	\N	\N	2022-07-27 14:01:05.194741+08	2022-07-27 14:01:05.194741+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token has wrong type', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token has wrong type', code='token_not_valid')}]}}	False	\N	\N	{}	\N
650	\N	\N	2022-07-28 09:55:32.510462+08	2022-07-28 09:53:40.209719+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
713	\N	6	2022-07-28 11:53:59.312814+08	2022-07-28 11:53:57.256149+08		/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	2	\N	{}	\N
800	\N	\N	2022-07-28 16:23:07.859064+08	2022-07-28 16:19:19.794805+08		/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	False	\N	\N	{}	\N
250	\N	\N	2022-07-15 16:40:47.206385+08	2022-07-15 16:40:47.083713+08	角色表	/system/role/	{'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'menu': [1, 5, 23, 24, 25, 26, 27, 28, 29], 'dept': [], 'menu_check_strictly': True, 'dept_check_strictly': True}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	{}	\N
340	\N	\N	2022-07-20 12:10:17.454773+08	2022-07-20 12:10:17.353779+08	用户表	/system/user/2/	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-20 12:10:11', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'roles': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-12 18:08:26', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'admin': True, 'data_scope': 0, 'remark': '超级管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'creator': 1, 'dept': [], 'menu': []}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 13:47:21', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [1, 5, 6, 31, 25]}], 'posts': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:27:44', 'update_time': '2022-07-11 14:28:06', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '董事长', 'code': 'ceo', 'sort': 1, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:10', 'update_time': '2022-07-11 14:29:10', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '项目经理', 'code': 'se', 'sort': 2, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 3, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:40', 'update_time': '2022-07-11 14:29:40', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '人力资源', 'code': 'hr', 'sort': 3, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:30:20', 'update_time': '2022-07-11 14:30:20', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通员工', 'code': 'user', 'sort': 4, 'status': '0', 'search': None, 'remark': None, 'creator': 1}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': '2', 'status': '0', 'remark': None, 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [1], 'role': [1]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
482	\N	\N	2022-07-26 14:54:51.156141+08	2022-07-26 14:54:51.036494+08	角色表	/system/role/2/	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-26 13:39:51', 'update_time': '2022-07-26 14:41:58', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '系统管理员', 'key': 'administrators', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 0, 'remark': '系统管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [1, 5, 23]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
403	\N	\N	2022-07-25 10:45:46.573375+08	2022-07-25 10:45:46.525505+08	角色表	/system/role/authUser/cancel	{'userId': 2, 'roleId': '2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '取消授权成功'}	True	1	\N	{}	\N
545	\N	\N	2022-07-27 14:03:26.854703+08	2022-07-27 14:03:26.854703+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token has wrong type', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token has wrong type', code='token_not_valid')}]}}	False	\N	\N	{}	\N
607	\N	\N	2022-07-27 18:51:54.448839+08	2022-07-27 18:51:54.425901+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1OTAwNTIwMSwiaWF0IjoxNjU4OTE4ODAxLCJqdGkiOiJmNzc4MDRiNzdjNzc0MDBiOTBlZmU3NGMzY2JkNjU0OSIsInVzZXJfaWQiOjF9.8Za6SQOmwn47mBR8i4vuUDRKO1o3XM6uw-YKq_AwOIg'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	\N	\N	{}	\N
801	\N	\N	2022-07-28 16:23:40.757864+08	2022-07-28 16:23:40.334582+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'tlqo', 'id': 425}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
714	\N	\N	2022-07-28 13:54:20.985781+08	2022-07-28 11:54:08.07017+08		/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
251	\N	\N	2022-07-15 17:17:30.40216+08	2022-07-15 17:16:00.536385+08	角色表	/system/role/dataScope	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-15 16:40:47', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'admin': False, 'key': 'common', 'name': '普通角色', 'sort': 2, 'status': '0', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'remark': None, 'creator': 1, 'dept': [], 'menu': [5, 23, 1, 24, 25, 26, 27, 28, 29], 'dataScope': '1'}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
341	\N	\N	2022-07-20 13:04:08.652652+08	2022-07-20 13:04:08.559355+08	用户表	/system/user/2/	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-20 12:10:17', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'roles': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-12 18:08:26', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'admin': True, 'data_scope': 0, 'remark': '超级管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'creator': 1, 'dept': [], 'menu': []}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 13:47:21', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [1, 5, 6, 31, 25]}], 'posts': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:27:44', 'update_time': '2022-07-11 14:28:06', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '董事长', 'code': 'ceo', 'sort': 1, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:10', 'update_time': '2022-07-11 14:29:10', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '项目经理', 'code': 'se', 'sort': 2, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 3, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:40', 'update_time': '2022-07-11 14:29:40', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '人力资源', 'code': 'hr', 'sort': 3, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:30:20', 'update_time': '2022-07-11 14:30:20', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通员工', 'code': 'user', 'sort': 4, 'status': '0', 'search': None, 'remark': None, 'creator': 1}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': '1', 'status': '0', 'remark': None, 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [1], 'role': [1]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
483	\N	\N	2022-07-26 15:47:48.793691+08	2022-07-26 15:47:48.602992+08	角色表	/system/role/2/	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-26 13:39:51', 'update_time': '2022-07-26 14:54:51', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '系统管理员', 'key': 'administrators', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 0, 'remark': '系统管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [1, 5, 6, 7, 8, 9, 11, 23, 30, 35, 36, 37, 39, 40, 41, 43, 53]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
546	\N	\N	2022-07-27 14:03:27.280566+08	2022-07-27 14:03:27.280566+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
608	\N	\N	2022-07-27 18:51:54.51965+08	2022-07-27 18:51:54.51965+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
652	\N	\N	2022-07-28 09:56:24.921576+08	2022-07-28 09:56:24.054583+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
715	\N	\N	2022-07-28 13:54:20.916964+08	2022-07-28 13:54:20.896015+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1OTA2Njg0OCwiaWF0IjoxNjU4OTgwNDQ4LCJqdGkiOiI3N2ZlZThlMGMwMjM0YmU5YjBmYzc4YWZlMTY1NjU4ZiIsInVzZXJfaWQiOjJ9.pxiFJu3v3zWOzpOBvfapg6dvJcCRov5hvqRpuJTVfbs'}	POST	\N	127.0.0.1	Edge 103.0.1264	\N	Windows 10	{'code': None, 'msg': None}	False	\N	\N	{}	\N
802	\N	\N	2022-07-28 17:05:29.803667+08	2022-07-28 17:05:29.383419+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ddph', 'id': 431}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
252	\N	\N	2022-07-15 17:18:33.5394+08	2022-07-15 17:17:40.939272+08	角色表	/system/role/dataScope	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-15 16:40:47', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'admin': False, 'key': 'common', 'name': '普通角色', 'sort': 2, 'status': '0', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'remark': None, 'creator': 1, 'dept': [1, 2, 4, 5], 'menu': [5, 23, 1, 24, 25, 26, 27, 28, 29], 'dataScope': '5'}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
342	\N	\N	2022-07-20 13:04:14.029681+08	2022-07-20 13:04:13.932637+08	用户表	/system/user/2/	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-20 13:04:08', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'roles': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-12 18:08:26', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'admin': True, 'data_scope': 0, 'remark': '超级管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'creator': 1, 'dept': [], 'menu': []}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 13:47:21', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [1, 5, 6, 31, 25]}], 'posts': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:27:44', 'update_time': '2022-07-11 14:28:06', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '董事长', 'code': 'ceo', 'sort': 1, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:10', 'update_time': '2022-07-11 14:29:10', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '项目经理', 'code': 'se', 'sort': 2, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 3, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:40', 'update_time': '2022-07-11 14:29:40', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '人力资源', 'code': 'hr', 'sort': 3, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:30:20', 'update_time': '2022-07-11 14:30:20', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通员工', 'code': 'user', 'sort': 4, 'status': '0', 'search': None, 'remark': None, 'creator': 1}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': '1', 'status': '0', 'remark': 'sss', 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [1], 'role': [1]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
653	\N	\N	2022-07-28 09:59:02.425237+08	2022-07-28 09:59:01.853138+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'vpvs', 'id': 312}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
405	\N	\N	2022-07-25 15:42:25.075301+08	2022-07-25 15:42:24.412957+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'uhih', 'id': 124}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
484	\N	\N	2022-07-26 17:15:25.10656+08	2022-07-26 16:11:21.21759+08	角色表	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
716	\N	\N	2022-07-28 14:01:52.141993+08	2022-07-28 13:54:21.376735+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
253	\N	\N	2022-07-15 17:30:36.642751+08	2022-07-15 17:18:58.565966+08	角色表	/system/role/dataScope	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-15 16:40:47', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'admin': False, 'key': 'common', 'name': '普通角色', 'sort': 2, 'status': '0', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'remark': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [5, 23, 1, 24, 25, 26, 27, 28, 29], 'dataScope': '5'}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
343	\N	\N	2022-07-20 13:05:31.91234+08	2022-07-20 13:05:31.765671+08	角色表	/system/role/2/	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 13:47:21', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': 'sfsf', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [1, 5, 6, 25, 31]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
406	\N	\N	2022-07-25 15:42:43.149225+08	2022-07-25 15:42:43.126911+08	角色表	/system/role/authUser/select_all	{'roleId': '2', 'userIds': '2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "'userIds'"}	False	1	\N	{}	\N
654	\N	\N	2022-07-28 10:01:09.301252+08	2022-07-28 10:01:09.30225+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
548	\N	\N	2022-07-27 14:10:39.804433+08	2022-07-27 14:10:05.599687+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	False	\N	\N	{}	\N
717	\N	\N	2022-07-28 14:01:52.024308+08	2022-07-28 14:01:52.003363+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1OTA2NjY1NCwiaWF0IjoxNjU4OTgwMjU0LCJqdGkiOiI1NjAxMmVjZWU5MWI0YzM3YTgxNjQ4ZjdlNzg2MzhhMyIsInVzZXJfaWQiOjF9.ePyWJ9f9QfnWa21bXRYUDDJ_p8-oVbTJyFFmDGXGTPA'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	\N	\N	{}	\N
610	\N	\N	2022-07-27 18:52:04.644722+08	2022-07-27 18:52:03.981451+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'nnaf', 'id': 286}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
804	\N	\N	2022-07-28 17:10:03.812294+08	2022-07-28 17:10:03.323851+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'uocu', 'id': 433}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
344	\N	\N	2022-07-20 13:20:51.935095+08	2022-07-20 13:20:51.894153+08	用户表	/system/user/2/changeStatus	{'data': 1}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "'int' object is not subscriptable"}	False	1	\N	{}	\N
486	\N	\N	2022-07-26 19:14:06.626901+08	2022-07-26 19:14:06.615905+08		/system/login	{'username': 'admin', 'password': '********'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '验证码不能为空'}	False	\N	\N	{}	\N
407	\N	\N	2022-07-25 15:44:12.813648+08	2022-07-25 15:44:12.789709+08	角色表	/system/role/authUser/select_all	{'roleId': '2', 'userIds': '2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "'userIds'"}	False	1	\N	{}	\N
549	\N	\N	2022-07-27 14:16:12.350424+08	2022-07-27 14:15:25.027217+08		/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	False	\N	\N	{}	\N
655	\N	\N	2022-07-28 10:06:25.38268+08	2022-07-28 10:01:22.028118+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
805	\N	\N	2022-07-28 17:23:36.301734+08	2022-07-28 17:16:35.716142+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	False	\N	\N	{}	\N
611	\N	\N	2022-07-27 18:59:32.448988+08	2022-07-27 18:58:37.113136+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
718	\N	\N	2022-07-28 14:01:55.727145+08	2022-07-28 14:01:52.720286+08		/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
255	\N	\N	2022-07-15 17:36:44.963792+08	2022-07-15 17:36:44.942847+08	角色表	/system/role/data_scope	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-15 16:40:47', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': '1', 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [], 'menu': [5, 23, 1, 24, 25, 26, 27, 28, 29]}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
345	\N	\N	2022-07-20 13:20:57.301133+08	2022-07-20 13:20:57.271268+08	用户表	/system/user/2/changeStatus	{'data': 1}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "'int' object is not subscriptable"}	False	1	\N	{}	\N
487	\N	\N	2022-07-26 19:19:46.6857+08	2022-07-26 19:14:34.557132+08		/system/login	{'username': 'admin', 'password': '********'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '验证码不能为空'}	False	\N	\N	{}	\N
408	\N	\N	2022-07-25 15:44:14.218925+08	2022-07-25 15:44:14.196317+08	角色表	/system/role/authUser/select_all	{'roleId': '2', 'userIds': '2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "'userIds'"}	False	1	\N	{}	\N
256	\N	\N	2022-07-15 17:37:39.328869+08	2022-07-15 17:37:39.306928+08	角色表	/system/role/data_scope	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-15 16:40:47', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': '5', 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 4], 'menu': [5, 23, 1, 24, 25, 26, 27, 28, 29]}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
488	\N	\N	2022-07-26 19:20:49.121925+08	2022-07-26 19:19:50.424216+08		/system/login	{'username': 'admin', 'password': '********'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '验证码不能为空'}	False	\N	\N	{}	\N
409	\N	\N	2022-07-25 15:44:15.607825+08	2022-07-25 15:44:15.586715+08	角色表	/system/role/authUser/select_all	{'roleId': '2', 'userIds': '2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "'userIds'"}	False	1	\N	{}	\N
551	\N	\N	2022-07-27 14:18:13.996924+08	2022-07-27 14:18:08.885595+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
657	\N	\N	2022-07-28 10:06:25.618051+08	2022-07-28 10:06:25.582148+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1OTA2MDA4MiwiaWF0IjoxNjU4OTczNjgyLCJqdGkiOiIyZDhmZTg0ZDA5MTE0NTI4ODFiMDhkNWJlMDllM2VlYSIsInVzZXJfaWQiOjJ9.3tU5YAvNGiK9fg37knCBbVnCy9tVUYHlXxafHRCSEbs'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	2	\N	{}	\N
613	\N	\N	2022-07-27 18:59:57.956179+08	2022-07-27 18:59:57.931807+08	角色表	/system/role/authRole/select_all	{'userId': '2', 'roleIds': '6,7'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '批量添加授权成功'}	True	1	\N	{}	\N
720	\N	\N	2022-07-28 14:01:56.265705+08	2022-07-28 14:01:56.246756+08		/token/refresh	{}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
807	\N	\N	2022-07-28 17:27:36.567664+08	2022-07-28 17:27:36.138462+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'vjuw', 'id': 435}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
257	\N	\N	2022-07-15 17:48:10.3567+08	2022-07-15 17:48:09.777249+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'kapv', 'id': 76}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
489	\N	\N	2022-07-26 19:21:02.105243+08	2022-07-26 19:21:02.095167+08		/system/login	{'username': 'admin', 'password': '********'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '验证码不能为空'}	False	\N	\N	{}	\N
410	\N	\N	2022-07-25 15:45:20.16041+08	2022-07-25 15:45:20.13644+08	角色表	/system/role/authUser/select_all	{'roleId': '2', 'userIds': '2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "'userIds'"}	False	1	\N	{}	\N
552	\N	\N	2022-07-27 14:19:24.996184+08	2022-07-27 14:19:16.248289+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
658	\N	\N	2022-07-28 10:13:42.454334+08	2022-07-28 10:13:42.438376+08		/token/refresh	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
614	\N	\N	2022-07-27 19:00:01.664948+08	2022-07-27 19:00:01.626053+08	角色表	/system/role/authRole/cancel	{'userId': '2', 'roleId': 7}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '取消授权成功'}	True	1	\N	{}	\N
721	\N	\N	2022-07-28 14:14:23.572952+08	2022-07-28 14:14:23.548019+08		/token/refresh	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
808	\N	\N	2022-07-28 18:02:00.901493+08	2022-07-28 18:02:00.901493+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	False	\N	\N	{}	\N
258	\N	\N	2022-07-15 18:00:13.438482+08	2022-07-15 18:00:13.405589+08	角色表	/system/role/dataScope	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-15 16:40:47', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': '4', 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5], 'menu': [5, 23, 1, 24, 25, 26, 27, 28, 29]}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
490	\N	\N	2022-07-26 19:21:11.399353+08	2022-07-26 19:21:11.387386+08		/system/login	{'username': 'admin', 'password': '********'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '验证码不能为空'}	False	\N	\N	{}	\N
411	\N	\N	2022-07-25 15:45:39.870505+08	2022-07-25 15:45:39.850206+08	角色表	/system/role/authUser/select_all	{'roleId': '2', 'userIds': '2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "'userIds'"}	False	1	\N	{}	\N
659	\N	\N	2022-07-28 10:13:42.528134+08	2022-07-28 10:13:42.528134+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
553	\N	\N	2022-07-27 14:24:26.060048+08	2022-07-27 14:24:25.59875+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'zmez', 'id': 192}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
722	\N	\N	2022-07-28 14:14:23.569962+08	2022-07-28 14:14:23.569962+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
615	\N	\N	2022-07-27 19:00:04.668184+08	2022-07-27 19:00:04.63128+08	角色表	/system/role/authRole/cancel	{'userId': '2', 'roleId': 6}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '取消授权成功'}	True	1	\N	{}	\N
809	\N	\N	2022-07-28 18:02:10.938917+08	2022-07-28 18:02:10.496489+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'wzod', 'id': 436}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
259	\N	\N	2022-07-15 18:04:24.736757+08	2022-07-15 18:03:37.221433+08	角色表	/system/role/dataScope	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-15 16:40:47', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': '4', 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5], 'menu': [5, 23, 1, 24, 25, 26, 27, 28, 29]}	PUT	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': "'dict' object has no attribute 'id'"}	False	1	\N	{}	\N
260	\N	\N	2022-07-15 18:05:29.439825+08	2022-07-15 18:04:44.793967+08	角色表	/system/role/dataScope	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-15 16:40:47', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': '4', 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5], 'menu': [5, 23, 1, 24, 25, 26, 27, 28, 29]}	PUT	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': "'dict' object has no attribute 'id'"}	False	1	\N	{}	\N
261	\N	\N	2022-07-15 18:06:59.133419+08	2022-07-15 18:06:25.820901+08	角色表	/system/role/dataScope	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-15 16:40:47', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': '4', 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5], 'menu': [5, 23, 1, 24, 25, 26, 27, 28, 29]}	PUT	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': "'dict' object has no attribute 'id'"}	False	1	\N	{}	\N
491	\N	\N	2022-07-26 19:22:49.460188+08	2022-07-26 19:22:49.450216+08		/system/login	{'username': 'admin', 'password': '********'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '验证码不能为空'}	False	\N	\N	{}	\N
262	\N	\N	2022-07-15 18:07:16.598021+08	2022-07-15 18:07:16.520462+08	角色表	/system/role/dataScope	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-15 16:40:47', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': '4', 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5], 'menu': [5, 23, 1, 24, 25, 26, 27, 28, 29]}	PUT	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': "Role has no field named 'modifier_name'"}	False	1	\N	{}	\N
412	\N	\N	2022-07-25 15:50:42.535096+08	2022-07-25 15:46:07.763897+08	角色表	/system/role/authUser/select_all	{'roleId': '2', 'userIds': '2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "'userIds'"}	False	1	\N	{}	\N
263	\N	\N	2022-07-15 18:07:22.775701+08	2022-07-15 18:07:22.730822+08	角色表	/system/role/dataScope	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-15 16:40:47', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': '4', 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5], 'menu': [5, 23, 1, 24, 25, 26, 27, 28, 29]}	PUT	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': "Role has no field named 'modifier_name'"}	False	1	\N	{}	\N
264	\N	\N	2022-07-15 18:16:18.188186+08	2022-07-15 18:07:44.448566+08	角色表	/system/role/dataScope	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-15 16:40:47', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': '4', 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5], 'menu': [5, 23, 1, 24, 25, 26, 27, 28, 29]}	PUT	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': "Role has no field named 'modifier_name'"}	False	1	\N	{}	\N
660	\N	\N	2022-07-28 10:13:42.702124+08	2022-07-28 10:13:42.687162+08		/token/refresh	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
554	\N	\N	2022-07-27 14:49:10.684801+08	2022-07-27 14:24:39.495034+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
723	\N	\N	2022-07-28 14:14:23.827272+08	2022-07-28 14:14:23.587912+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
266	\N	\N	2022-07-18 09:15:57.204927+08	2022-07-18 09:15:57.119759+08	角色表	/system/role/dataScope	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-15 16:40:47', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5], 'menu': [5, 23, 1, 24, 25, 26, 27, 28, 29]}	PUT	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': "Role has no field named 'modifier_name'"}	False	1	\N	{}	\N
350	\N	\N	2022-07-20 13:27:57.331568+08	2022-07-20 13:27:57.30961+08	用户表	/system/user/2/changeStatus	{'data': 0}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功'}	True	1	\N	{}	\N
267	\N	\N	2022-07-18 09:16:00.440848+08	2022-07-18 09:16:00.40578+08	角色表	/system/role/dataScope	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-15 16:40:47', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5], 'menu': [5, 23, 1, 24, 25, 26, 27, 28, 29]}	PUT	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': "Role has no field named 'modifier_name'"}	False	1	\N	{}	\N
268	\N	\N	2022-07-18 09:26:19.831406+08	2022-07-18 09:26:19.656773+08	角色表	/system/role/2/	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-15 16:40:47', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 6], 'menu': [5, 23, 1, 24, 25, 26, 27, 28, 29]}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
413	\N	\N	2022-07-25 15:53:34.54206+08	2022-07-25 15:50:42.85491+08	角色表	/system/role/authUser/select_all	{'roleId': '2', 'userIds': '2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "'userIds'"}	False	1	\N	{}	\N
269	\N	\N	2022-07-18 09:26:36.626603+08	2022-07-18 09:26:36.463356+08	角色表	/system/role/2/	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 09:26:19', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 6], 'menu': [5, 23, 1, 24, 25, 26, 27, 28, 29]}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
555	\N	\N	2022-07-27 14:49:26.114774+08	2022-07-27 14:49:26.115771+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
270	\N	\N	2022-07-18 09:39:45.272719+08	2022-07-18 09:39:45.096747+08	角色表	/system/role/2/	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 09:26:36', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 6], 'menu': [1, 6, 5, 23, 24, 25, 26, 27, 28, 29, 31]}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
271	\N	\N	2022-07-18 09:40:02.448484+08	2022-07-18 09:40:02.316836+08	角色表	/system/role/2/	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 09:39:45', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 6], 'menu': [1, 5, 25, 6, 31]}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
661	\N	\N	2022-07-28 10:16:11.795862+08	2022-07-28 10:16:11.261323+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ymth', 'id': 316}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
272	\N	\N	2022-07-18 09:40:15.439164+08	2022-07-18 09:40:15.31968+08	角色表	/system/role/2/	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 09:40:02', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 6], 'menu': [1, 5, 6, 25, 31]}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
724	\N	\N	2022-07-28 14:14:24.104532+08	2022-07-28 14:14:24.080596+08		/token/refresh	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
351	\N	\N	2022-07-20 13:29:15.228332+08	2022-07-20 13:29:15.203204+08	用户表	/system/user/2/changeStatus	{'data': 1}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功'}	True	1	\N	{}	\N
493	\N	\N	2022-07-26 19:34:32.742973+08	2022-07-26 19:34:32.732812+08		/system/login	{'username': 'admin', 'password': '********'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '验证码不能为空'}	False	\N	\N	{}	\N
414	\N	\N	2022-07-25 15:58:35.922223+08	2022-07-25 15:53:34.607883+08	角色表	/system/role/authUser/select_all	{'roleId': '2', 'userIds': '2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "'userIds'"}	False	1	\N	{}	\N
556	\N	\N	2022-07-27 14:50:59.696854+08	2022-07-27 14:50:59.696854+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
662	\N	\N	2022-07-28 10:19:07.487644+08	2022-07-28 10:19:07.487644+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
725	\N	\N	2022-07-28 14:17:13.245802+08	2022-07-28 14:14:24.262109+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
274	\N	\N	2022-07-18 09:47:54.361068+08	2022-07-18 09:47:42.732607+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'hurc', 'id': 79}	POST	\N	127.0.0.1	Chrome 103.0.5060	500	Windows 10	{'code': 500, 'msg': "HTTPSConnectionPool(host='ip.django-vue-admin.com', port=443): Max retries exceeded with url: /ip/analysis (Caused by NewConnectionError('<urllib3.connection.HTTPSConnection object at 0x000002046E310160>: Failed to establish a new connection: [Errno 11001] getaddrinfo failed'))"}	False	1	\N	{}	\N
494	\N	\N	2022-07-26 19:35:02.05797+08	2022-07-26 19:35:02.045998+08		/system/login	{'username': 'admin', 'password': '********'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '验证码不能为空'}	False	\N	\N	{}	\N
557	\N	\N	2022-07-27 14:51:01.298722+08	2022-07-27 14:51:01.298722+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
352	\N	\N	2022-07-20 14:38:49.537462+08	2022-07-20 13:29:18.16554+08	用户表	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
415	\N	\N	2022-07-25 15:58:57.352437+08	2022-07-25 15:58:57.320415+08	角色表	/system/role/authUser/select_all	{'roleId': '2', 'userIds': '2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "'QuerySet' object has no attribute 'role'"}	False	1	\N	{}	\N
663	\N	\N	2022-07-28 10:19:19.247482+08	2022-07-28 10:19:12.678243+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
726	\N	\N	2022-07-28 14:17:13.232582+08	2022-07-28 14:17:13.213522+08		/token/refresh	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
276	\N	\N	2022-07-18 10:10:20.342498+08	2022-07-18 10:10:20.184917+08	角色表	/system/role/2/	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 09:40:15', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 3, 10], 'menu': [1, 5, 6, 31, 25]}	PUT	\N	127.0.0.1	Chrome 103.0.5060	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
353	\N	\N	2022-07-20 14:39:05.654101+08	2022-07-20 14:39:05.199287+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'azyf', 'id': 101}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
277	\N	\N	2022-07-18 10:22:31.404317+08	2022-07-18 10:22:31.271106+08	角色表	/system/role/2/	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 10:10:20', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': '4', 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 8], 'menu': [1, 5, 6, 31, 25]}	PUT	\N	127.0.0.1	Chrome 103.0.5060	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
495	\N	\N	2022-07-26 19:36:59.349424+08	2022-07-26 19:36:58.767563+08		/system/login	{'username': 'admin', 'password': '********', 'captcha': 'vefe', 'id': 162}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': ErrorDetail(string='账号/密码不正确', code='no_active_account')}	False	\N	\N	{}	\N
278	\N	\N	2022-07-18 10:22:45.250989+08	2022-07-18 10:22:45.115516+08	角色表	/system/role/2/	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 10:22:31', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 4], 'menu': [1, 5, 6, 31, 25]}	PUT	\N	127.0.0.1	Chrome 103.0.5060	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
416	\N	\N	2022-07-25 16:10:37.431745+08	2022-07-25 16:10:37.39388+08	角色表	/system/role/authUser/select_all	{'roleId': '2', 'userIds': '2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "Users() got an unexpected keyword argument 'id__in'"}	False	1	\N	{}	\N
558	\N	\N	2022-07-27 14:51:06.677008+08	2022-07-27 14:51:06.677008+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
664	\N	6	2022-07-28 10:19:27.44279+08	2022-07-28 10:19:27.000941+08		/system/login	{'username': 'admin', 'password': '***********', 'captcha': 'yqsg', 'id': 318}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	2	\N	{}	\N
727	\N	\N	2022-07-28 14:18:28.965017+08	2022-07-28 14:17:13.885092+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
279	\N	\N	2022-07-18 13:33:23.157343+08	2022-07-18 13:33:23.137393+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'djuv', 'id': 82}	POST	\N	127.0.0.1	Chrome 103.0.5060	500	Windows 10	{'code': 500, 'msg': '图片验证码错误'}	False	\N	\N	{}	\N
565	\N	\N	2022-07-27 14:51:17.200632+08	2022-07-27 14:51:17.200632+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
423	\N	\N	2022-07-26 09:35:51.49499+08	2022-07-26 09:35:51.468064+08	角色表	/system/role/authUser/cancel	{'userId': 2, 'roleId': '2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '取消授权成功'}	True	1	\N	{}	\N
354	\N	\N	2022-07-20 14:40:33.994711+08	2022-07-20 14:40:33.969065+08	用户表	/system/user/2/resetPassword	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-20 13:29:18', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'roles': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-12 18:08:26', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'admin': True, 'data_scope': 0, 'remark': '超级管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'creator': 1, 'dept': [], 'menu': []}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-20 13:05:31', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': 'sfsf', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [1, 5, 6, 31, 25]}], 'posts': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:27:44', 'update_time': '2022-07-11 14:28:06', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '董事长', 'code': 'ceo', 'sort': 1, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:10', 'update_time': '2022-07-11 14:29:10', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '项目经理', 'code': 'se', 'sort': 2, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 3, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:40', 'update_time': '2022-07-11 14:29:40', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '人力资源', 'code': 'hr', 'sort': 3, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:30:20', 'update_time': '2022-07-11 14:30:20', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通员工', 'code': 'user', 'sort': 4, 'status': '0', 'search': None, 'remark': None, 'creator': 1}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': '1', 'status': '0', 'remark': 'sss', 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [1], 'role': [1], 'password': '*********'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功'}	True	1	\N	{}	\N
417	\N	\N	2022-07-25 16:10:39.888402+08	2022-07-25 16:10:39.860564+08	角色表	/system/role/authUser/select_all	{'roleId': '2', 'userIds': '2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': "Users() got an unexpected keyword argument 'id__in'"}	False	1	\N	{}	\N
496	\N	\N	2022-07-26 19:37:26.597806+08	2022-07-26 19:37:25.804333+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
559	\N	\N	2022-07-27 14:51:08.515362+08	2022-07-27 14:51:08.515362+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
665	\N	\N	2022-07-28 10:22:02.230442+08	2022-07-28 10:22:01.638938+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ahuj', 'id': 319}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
728	\N	\N	2022-07-28 14:18:28.961027+08	2022-07-28 14:18:28.938089+08		/token/refresh	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
280	\N	\N	2022-07-18 13:33:31.693164+08	2022-07-18 13:33:31.160826+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'zuly', 'id': 83}	POST	\N	127.0.0.1	Chrome 103.0.5060	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
355	\N	\N	2022-07-20 14:48:21.076315+08	2022-07-20 14:48:21.049869+08	用户表	/system/user/2/resetPassword	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-20 14:40:33', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'roles': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-12 18:08:26', 'update_time': '2022-07-12 18:08:26', 'desc': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '超级管理员', 'key': 'admin', 'sort': 1, 'status': '0', 'admin': True, 'data_scope': 0, 'remark': '超级管理员', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': '0', 'creator': 1, 'dept': [], 'menu': []}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-20 13:05:31', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': 'sfsf', 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [1, 5, 6, 31, 25]}], 'posts': [{'id': 1, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:27:44', 'update_time': '2022-07-11 14:28:06', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '董事长', 'code': 'ceo', 'sort': 1, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:10', 'update_time': '2022-07-11 14:29:10', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '项目经理', 'code': 'se', 'sort': 2, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 3, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:29:40', 'update_time': '2022-07-11 14:29:40', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '人力资源', 'code': 'hr', 'sort': 3, 'status': '0', 'search': None, 'remark': None, 'creator': 1}, {'id': 4, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 14:30:20', 'update_time': '2022-07-11 14:30:20', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通员工', 'code': 'user', 'sort': 4, 'status': '0', 'search': None, 'remark': None, 'creator': 1}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': '1', 'status': '0', 'remark': 'sss', 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [1], 'role': [1], 'password': '***********'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功'}	True	1	\N	{}	\N
418	\N	\N	2022-07-25 16:11:06.733214+08	2022-07-25 16:11:06.688608+08	角色表	/system/role/authUser/select_all	{'roleId': '2', 'userIds': '2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '用户授权成功'}	True	1	\N	{}	\N
560	\N	\N	2022-07-27 14:51:09.271341+08	2022-07-27 14:51:09.271341+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
666	\N	\N	2022-07-28 10:32:53.780373+08	2022-07-28 10:32:49.389626+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
729	\N	\N	2022-07-28 14:21:13.486629+08	2022-07-28 14:18:29.295992+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
282	\N	\N	2022-07-18 13:42:09.366175+08	2022-07-18 13:42:09.221325+08	角色表	/system/role/2/	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 10:22:45', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 6], 'menu': [1, 5, 6, 31, 25]}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
671	\N	6	2022-07-28 10:34:06.382306+08	2022-07-28 10:34:05.935887+08		/system/login	{'username': 'admin', 'password': '***********', 'captcha': 'sfvu', 'id': 325}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	2	\N	{}	\N
734	\N	\N	2022-07-28 14:21:26.342939+08	2022-07-28 14:21:26.323989+08		/token/refresh	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
288	\N	\N	2022-07-19 13:16:16.142433+08	2022-07-19 13:16:15.579596+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'wcfn', 'id': 89}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
356	\N	\N	2022-07-20 15:31:49.365083+08	2022-07-20 15:30:45.171724+08	用户表	/system/user/2/changeStatus	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-20 14:48:21', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': '1', 'status': '1', 'remark': 'sss', 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [1], 'role': [1]}	PUT	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  对于可变字符类型来说，值太长了(32)\\n'}	False	1	\N	{}	\N
283	\N	\N	2022-07-18 13:47:21.724431+08	2022-07-18 13:47:21.590618+08	角色表	/system/role/2/	{'id': 2, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-15 16:40:47', 'update_time': '2022-07-18 13:42:09', 'desc': None, 'modifier': '1', 'dept_belong_id': None, 'name': '普通角色', 'key': 'common', 'sort': 2, 'status': '0', 'admin': False, 'data_scope': 4, 'remark': None, 'dept_check_strictly': True, 'menu_check_strictly': True, 'search': None, 'del_flag': None, 'creator': 1, 'dept': [1, 2, 5, 6], 'menu': [1, 5, 6, 31, 25]}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	True	1	\N	{}	\N
498	\N	\N	2022-07-26 19:59:11.800718+08	2022-07-26 19:59:11.304739+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'uwry', 'id': 166}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
419	\N	\N	2022-07-25 16:11:14.90592+08	2022-07-25 16:11:14.884975+08	角色表	/system/role/authUser/select_all	{'roleId': '2', 'userIds': '2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '用户授权成功'}	True	1	\N	{}	\N
561	\N	\N	2022-07-27 14:51:10.486518+08	2022-07-27 14:51:10.486518+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
667	\N	\N	2022-07-28 10:33:09.941418+08	2022-07-28 10:32:58.556288+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
730	\N	\N	2022-07-28 14:21:13.468675+08	2022-07-28 14:21:13.449726+08		/token/refresh	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
499	\N	\N	2022-07-26 20:47:57.671274+08	2022-07-26 20:47:57.671274+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	{}	\N
357	\N	\N	2022-07-20 15:32:03.207712+08	2022-07-20 15:32:03.155678+08	用户表	/system/user/2/changeStatus	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-20 14:48:21', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': '1', 'status': '1', 'remark': 'sss', 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [1], 'role': [1]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功'}	True	1	\N	{}	\N
284	\N	\N	2022-07-18 15:52:27.712329+08	2022-07-18 14:32:44.191529+08		/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
562	\N	\N	2022-07-27 14:51:11.205798+08	2022-07-27 14:51:11.206795+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
420	\N	\N	2022-07-25 16:11:41.323593+08	2022-07-25 16:11:41.276718+08	角色表	/system/role/authUser/cancel	{'userId': 2, 'roleId': '2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '取消授权成功'}	True	1	\N	{}	\N
668	\N	6	2022-07-28 10:33:18.368687+08	2022-07-28 10:33:17.89044+08		/system/login	{'username': 'admin', 'password': '***********', 'captcha': 'wskm', 'id': 321}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	2	\N	{}	\N
731	\N	\N	2022-07-28 14:21:13.993273+08	2022-07-28 14:21:13.629248+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
285	\N	\N	2022-07-18 15:52:41.501571+08	2022-07-18 15:52:41.484617+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'UfWI', 'id': 86}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '图片验证码错误'}	False	\N	\N	{}	\N
358	\N	\N	2022-07-20 15:32:14.143113+08	2022-07-20 15:32:14.1102+08	用户表	/system/user/2/changeStatus	{'id': 2, 'modifier_name': None, 'creator_name': None, 'create_time': '2022-07-07 17:38:19', 'update_time': '2022-07-20 14:48:21', 'depts': [{'id': 6, 'modifier_name': None, 'creator_name': '', 'create_time': '2022-07-11 15:52:03', 'update_time': '2022-07-11 15:52:03', 'desc': None, 'modifier': '1', 'dept_belong_id': '6', 'name': '测试部门', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 2}], 'last_login': '2022-07-19 15:11:08', 'is_superuser': False, 'first_name': '', 'last_name': '', 'is_staff': True, 'is_active': True, 'date_joined': '2022-07-07 17:38:19', 'desc': None, 'modifier': None, 'dept_belong_id': '1', 'username': 'admin', 'email': 'superadmin@vip.com', 'mobile': '15191571082', 'avatar': None, 'name': '张三', 'gender': '1', 'status': '0', 'remark': 'sss', 'creator': None, 'dept': 6, 'groups': [], 'user_permissions': [], 'post': [1], 'role': [1]}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功'}	True	1	\N	{}	\N
669	\N	\N	2022-07-28 10:33:34.032869+08	2022-07-28 10:33:34.013994+08		/system/login	{'username': 'admin', 'password': '***********', 'captcha': 'wskm', 'id': 321}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '图片验证码错误'}	False	\N	\N	{}	\N
421	\N	\N	2022-07-25 16:12:11.214432+08	2022-07-25 16:12:11.192493+08	角色表	/system/role/authUser/select_all	{'roleId': '2', 'userIds': '2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '用户授权成功'}	True	1	\N	{}	\N
500	\N	\N	2022-07-26 21:00:13.725944+08	2022-07-26 20:59:26.696998+08	角色表	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
563	\N	\N	2022-07-27 14:51:12.662772+08	2022-07-27 14:51:12.663769+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
732	\N	\N	2022-07-28 14:21:13.979311+08	2022-07-28 14:21:13.961358+08		/token/refresh	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
286	\N	\N	2022-07-18 15:52:50.942051+08	2022-07-18 15:52:50.481461+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'gcyn', 'id': 87}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
359	\N	\N	2022-07-20 15:59:25.681899+08	2022-07-20 15:59:25.210205+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'fwuh', 'id': 102}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
422	\N	\N	2022-07-26 08:37:34.196771+08	2022-07-26 08:37:33.629771+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'xofp', 'id': 125}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
670	\N	6	2022-07-28 10:33:57.383069+08	2022-07-28 10:33:38.902186+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	2	\N	{}	\N
733	\N	\N	2022-07-28 14:21:26.457632+08	2022-07-28 14:21:14.135892+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
501	\N	\N	2022-07-27 10:23:36.854516+08	2022-07-26 21:01:11.19719+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
564	\N	\N	2022-07-27 14:51:14.309323+08	2022-07-27 14:51:14.309323+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
287	\N	\N	2022-07-19 13:14:03.547272+08	2022-07-19 13:14:02.483127+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'fsgd', 'id': 88}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
502	\N	\N	2022-07-27 10:29:29.139744+08	2022-07-27 10:29:29.139744+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
360	\N	\N	2022-07-20 16:08:51.087447+08	2022-07-20 16:08:50.611907+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ykwq', 'id': 104}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
366	\N	\N	2022-07-21 16:13:49.81398+08	2022-07-21 16:13:49.222184+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ijgh', 'id': 112}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
503	\N	\N	2022-07-27 10:41:56.939115+08	2022-07-27 10:41:56.939115+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
361	\N	\N	2022-07-20 17:34:06.866295+08	2022-07-20 17:34:05.368347+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'yeba', 'id': 105}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
566	\N	\N	2022-07-27 14:51:23.263997+08	2022-07-27 14:51:23.263997+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
424	\N	\N	2022-07-26 09:35:56.557118+08	2022-07-26 09:35:56.537378+08	角色表	/system/role/authUser/select_all	{'roleId': '2', 'userIds': '2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '用户授权成功'}	True	1	\N	{}	\N
672	\N	6	2022-07-28 10:36:51.686677+08	2022-07-28 10:36:47.606358+08		/system/login	{'username': 'admin', 'password': '***********', 'captcha': 'vetj', 'id': 327}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	2	\N	{}	\N
735	\N	\N	2022-07-28 14:21:26.421727+08	2022-07-28 14:21:26.401781+08		/token/refresh	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
290	\N	1	2022-07-19 15:11:31.319966+08	2022-07-19 15:11:07.928278+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	2	\N	{}	\N
504	\N	\N	2022-07-27 10:42:13.162388+08	2022-07-27 10:42:13.162388+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
362	\N	\N	2022-07-21 13:23:50.437382+08	2022-07-21 13:23:49.825634+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'kyif', 'id': 106}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
567	\N	\N	2022-07-27 14:51:25.958474+08	2022-07-27 14:51:25.958474+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
425	\N	\N	2022-07-26 09:35:59.860322+08	2022-07-26 09:35:59.832832+08	角色表	/system/role/authUser/cancel	{'userId': 2, 'roleId': '2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '取消授权成功'}	True	1	\N	{}	\N
673	\N	6	2022-07-28 10:38:01.15661+08	2022-07-28 10:38:00.698477+08		/system/login	{'username': 'admin', 'password': '***********', 'captcha': 'jojs', 'id': 328}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	2	\N	{}	\N
736	\N	\N	2022-07-28 14:21:26.641485+08	2022-07-28 14:21:26.622536+08		/token/refresh	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
291	\N	\N	2022-07-19 15:11:39.67724+08	2022-07-19 15:11:39.196153+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'vlem', 'id': 91}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
363	\N	\N	2022-07-21 15:28:30.145003+08	2022-07-21 15:28:30.145003+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
505	\N	\N	2022-07-27 10:42:16.956486+08	2022-07-27 10:42:16.957483+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
426	\N	\N	2022-07-26 09:43:10.713752+08	2022-07-26 09:43:10.693316+08	角色表	/system/role/authUser/select_all	{'roleId': '2', 'userIds': '2'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '用户授权成功'}	True	1	\N	{}	\N
568	\N	\N	2022-07-27 14:51:28.412247+08	2022-07-27 14:51:28.412247+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
674	\N	\N	2022-07-28 10:39:22.577407+08	2022-07-28 10:39:22.097699+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'yoch', 'id': 330}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
824	\N	\N	2022-07-30 10:26:36.501775+08	2022-07-30 10:26:36.501775+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	False	\N	\N	{}	\N
737	\N	\N	2022-07-28 14:21:44.702281+08	2022-07-28 14:21:26.663427+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
292	\N	\N	2022-07-19 15:35:40.604775+08	2022-07-19 15:35:40.1366+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ezsb', 'id': 92}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
506	\N	\N	2022-07-27 10:51:08.115608+08	2022-07-27 10:51:08.115608+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
364	\N	\N	2022-07-21 15:28:41.936157+08	2022-07-21 15:28:41.422779+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'ykoy', 'id': 107}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
569	\N	\N	2022-07-27 14:51:35.057659+08	2022-07-27 14:51:35.057659+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
427	\N	\N	2022-07-26 10:42:21.373921+08	2022-07-26 10:42:20.762069+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'vaob', 'id': 126}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
675	\N	\N	2022-07-28 10:40:49.516838+08	2022-07-28 10:40:49.048905+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'epav', 'id': 331}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
738	\N	\N	2022-07-28 14:21:44.690313+08	2022-07-28 14:21:44.671365+08		/token/refresh	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
293	\N	\N	2022-07-19 15:37:33.23435+08	2022-07-19 15:37:32.762498+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'qkhw', 'id': 93}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
365	\N	\N	2022-07-21 16:13:44.272563+08	2022-07-21 16:13:44.247971+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'myyl', 'id': 111}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '图片验证码错误'}	False	\N	\N	{}	\N
507	\N	\N	2022-07-27 10:51:33.438724+08	2022-07-27 10:51:33.438724+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
428	\N	\N	2022-07-26 10:53:49.207251+08	2022-07-26 10:53:49.170351+08	用户表	/system/user/authRole/cancel_all	{'userId': '2', 'roleIds': ','}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '取消授权成功'}	True	1	\N	{}	\N
570	\N	\N	2022-07-27 14:51:37.474756+08	2022-07-27 14:51:37.474756+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
676	\N	\N	2022-07-28 10:43:25.627941+08	2022-07-28 10:43:25.130243+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'woor', 'id': 332}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
739	\N	\N	2022-07-28 14:26:25.170671+08	2022-07-28 14:21:44.896762+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
294	\N	\N	2022-07-19 15:42:24.800029+08	2022-07-19 15:42:24.169657+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'hkfa', 'id': 94}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
508	\N	\N	2022-07-27 10:51:39.076467+08	2022-07-27 10:51:39.076467+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
571	\N	\N	2022-07-27 14:51:38.605936+08	2022-07-27 14:51:38.605936+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
429	\N	\N	2022-07-26 10:54:39.843884+08	2022-07-26 10:54:39.812966+08	用户表	/system/user/authRole/cancel	{'userId': '2', 'roleId': 1}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '取消授权成功'}	True	1	\N	{}	\N
677	\N	\N	2022-07-28 10:49:20.750336+08	2022-07-28 10:49:20.7264+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1OTA2MjYwNSwiaWF0IjoxNjU4OTc2MjA1LCJqdGkiOiIyYmEyZTY1MDUzMGU0NmM3OTc3ZTNlM2ViMDdkYjJlMyIsInVzZXJfaWQiOjF9.mEE5B4LOVwtQYw-o5VQlRp60TwubW6wpY16FnUS4La8'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	\N	\N	{}	\N
740	\N	\N	2022-07-28 14:26:25.149728+08	2022-07-28 14:26:25.13078+08		/token/refresh	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	{}	\N
295	\N	\N	2022-07-19 15:48:08.443698+08	2022-07-19 15:48:07.943038+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'nais', 'id': 96}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
509	\N	\N	2022-07-27 10:55:55.227113+08	2022-07-27 10:55:55.227113+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
296	\N	\N	2022-07-19 17:35:46.385977+08	2022-07-19 17:31:29.232217+08	用户表	/system/user/changeStatus	{'id': 2, 'status': '1'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '未获取到用户'}	True	1	\N	{}	\N
367	\N	\N	2022-07-21 18:23:54.109092+08	2022-07-21 18:23:53.625507+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'kipy', 'id': 113}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	{}	\N
297	\N	\N	2022-07-19 17:37:04.831806+08	2022-07-19 17:36:20.775444+08	用户表	/system/user/changeStatus	{'id': 2, 'status': '1'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '未获取到用户'}	True	1	\N	{}	\N
572	\N	\N	2022-07-27 14:51:39.612121+08	2022-07-27 14:51:39.612121+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
298	\N	\N	2022-07-19 17:41:05.349812+08	2022-07-19 17:41:05.30726+08	用户表	/system/user/changeStatus	{'id': 2, 'status': '1'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '未获取到用户'}	True	1	\N	{}	\N
430	\N	\N	2022-07-26 10:54:46.317965+08	2022-07-26 10:54:46.296027+08	用户表	/system/user/authRole/select_all	{'userId': '2', 'roleIds': '1'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '用户授权成功'}	True	1	\N	{}	\N
299	\N	\N	2022-07-19 17:42:49.67398+08	2022-07-19 17:41:51.402975+08	用户表	/system/user/changeStatus	{'id': 2, 'status': '0'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '未获取到用户'}	True	1	\N	{}	\N
678	\N	\N	2022-07-28 10:49:20.757317+08	2022-07-28 10:49:20.757317+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
301	\N	\N	2022-07-19 17:45:48.019854+08	2022-07-19 17:45:27.963202+08	用户表	/system/user/changeStatus	{'id': 2, 'status': '0'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功'}	True	1	\N	{}	\N
302	\N	\N	2022-07-19 17:45:52.867005+08	2022-07-19 17:45:52.842072+08	用户表	/system/user/changeStatus	{'id': 2, 'status': '0'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功'}	True	1	\N	{}	\N
303	\N	\N	2022-07-19 17:46:01.269875+08	2022-07-19 17:46:01.24786+08	用户表	/system/user/changeStatus	{'id': 2, 'status': '1'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功'}	True	1	\N	{}	\N
741	\N	\N	2022-07-28 14:26:27.588593+08	2022-07-28 14:26:25.404047+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	{}	\N
304	\N	\N	2022-07-19 17:46:03.617895+08	2022-07-19 17:46:03.596951+08	用户表	/system/user/changeStatus	{'id': 2, 'status': '0'}	PUT	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '修改成功'}	True	1	\N	{}	\N
828	\N	\N	2022-07-30 10:42:36.129938+08	2022-07-30 10:42:36.129938+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	False	\N	\N	\N	\N
830	\N	\N	2022-07-30 10:49:45.492403+08	2022-07-30 10:49:45.47844+08		/token/refresh	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'refresh': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	\N	\N	\N	\N
829	\N	\N	2022-07-30 10:49:45.511353+08	2022-07-30 10:42:44.423022+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	False	\N	\N	\N	\N
831	\N	\N	2022-07-30 10:50:33.33629+08	2022-07-30 10:50:32.800655+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'frgr', 'id': 453}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	\N	\N
832	\N	\N	2022-07-30 10:51:07.83577+08	2022-07-30 10:51:07.814828+08	监控在线用户表	/monitor/job	{'jobName': 'a', 'jobGroup': 'DEFAULT', 'invokeTarget': 'a', 'cronExpression': 'a', 'misfirePolicy': 1, 'concurrent': 1, 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'browser': [ErrorDetail(string='该字段是必填项。', code='required')], 'os': [ErrorDetail(string='该字段是必填项。', code='required')], 'ipaddr': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	1	\N	\N	\N
833	\N	\N	2022-07-30 10:57:35.933855+08	2022-07-30 10:51:21.752901+08	监控在线用户表	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	False	\N	\N	\N	\N
834	\N	\N	2022-07-30 11:00:56.056709+08	2022-07-30 11:00:55.543436+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'auqw', 'id': 456}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	\N	\N
835	\N	\N	2022-07-30 11:02:51.048852+08	2022-07-30 11:02:51.02981+08	监控在线用户表	/monitor/job	{'jobName': 'a', 'jobGroup': 'DEFAULT', 'invokeTarget': 'a', 'cronExpression': 'a', 'misfirePolicy': 1, 'concurrent': 1, 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'browser': [ErrorDetail(string='该字段是必填项。', code='required')], 'os': [ErrorDetail(string='该字段是必填项。', code='required')], 'ipaddr': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	1	\N	\N	\N
836	\N	\N	2022-07-30 11:02:56.902783+08	2022-07-30 11:02:56.86688+08	监控在线用户表	/monitor/job	{'jobName': 'a', 'jobGroup': 'DEFAULT', 'invokeTarget': 'a', 'cronExpression': 'a', 'misfirePolicy': 1, 'concurrent': 1, 'status': '0'}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': {'browser': [ErrorDetail(string='该字段是必填项。', code='required')], 'os': [ErrorDetail(string='该字段是必填项。', code='required')], 'ipaddr': [ErrorDetail(string='该字段是必填项。', code='required')]}}	False	1	\N	\N	\N
837	\N	\N	2022-07-30 11:35:31.029496+08	2022-07-30 11:35:30.994592+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1OTIzNjQ1NSwiaWF0IjoxNjU5MTUwMDU1LCJqdGkiOiIyZDFkMjU1ZDZiMTM0NGZmYmZkZWI0NWRmNTYxODUzMyIsInVzZXJfaWQiOjF9.SZi8cvCAbTcHktbPPX6n9xKoO3i_88r3Brdm7Eshqr0'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	\N	\N	\N	\N
838	\N	\N	2022-07-30 11:35:31.045455+08	2022-07-30 11:35:31.045455+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	\N	\N
839	\N	\N	2022-07-30 11:35:35.165064+08	2022-07-30 11:35:35.130159+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	\N	\N
840	\N	\N	2022-07-30 11:36:14.353636+08	2022-07-30 11:36:13.780948+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'yrlm', 'id': 457}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	\N	\N
842	\N	\N	2022-07-30 11:42:30.536733+08	2022-07-30 11:42:30.517784+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1OTIzODU3NCwiaWF0IjoxNjU5MTUyMTc0LCJqdGkiOiI0YTA1YThlZmE3YWU0Nzk3YTAyNWYxMjcyNjYyZTJkZSIsInVzZXJfaWQiOjF9.HsTLKTAnbVCliu9icmFq5Tye7oncDOC5X8XHK-MygE8'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	\N	\N	\N	\N
841	\N	\N	2022-07-30 11:42:30.55668+08	2022-07-30 11:37:45.194347+08	监控定时任务表	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	\N	\N
843	\N	\N	2022-07-30 11:42:32.322477+08	2022-07-30 11:42:32.286576+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	\N	\N
844	\N	\N	2022-07-30 11:48:36.913515+08	2022-07-30 11:42:38.393389+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	False	\N	\N	\N	\N
845	\N	\N	2022-07-30 11:48:59.561452+08	2022-07-30 11:48:59.068572+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'xpyu', 'id': 459}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	\N	\N
846	\N	\N	2022-07-30 14:44:21.030352+08	2022-07-30 14:44:21.029354+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	False	\N	\N	\N	\N
847	\N	\N	2022-07-30 14:44:40.014971+08	2022-07-30 14:44:39.534329+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'qamw', 'id': 460}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	\N	\N
848	\N	\N	2022-07-30 14:46:46.996554+08	2022-07-30 14:46:46.959651+08	监控定时任务表	/monitor/job/	{'id': 1, 'modifier_name': None, 'creator_name': '', 'createTime': '2022-07-30 11:37:45', 'updateTime': '2022-07-30 11:37:45', 'updateBy': '1', 'dept_belong_id': None, 'status': '0', 'searchValue': None, 'params': None, 'remark': None, 'concurrent': '1', 'cronExpression': 'a', 'invokeTarget': 'a', 'jobName': 'a', 'jobGroup': 'DEFAULT', 'misfirePolicy': '1', 'nextValidTime': '2022-07-30 11:37:45', 'createBy': 1}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	\N	\N
849	\N	\N	2022-07-30 14:46:55.067625+08	2022-07-30 14:46:55.034628+08	监控定时任务表	/monitor/job/	{'id': 2, 'modifier_name': None, 'creator_name': '', 'createTime': '2022-07-30 14:46:46', 'updateTime': '2022-07-30 14:46:46', 'updateBy': '1', 'dept_belong_id': None, 'status': '0', 'searchValue': None, 'params': None, 'remark': None, 'concurrent': '1', 'cronExpression': 'a', 'invokeTarget': 'a', 'jobName': 'a', 'jobGroup': 'DEFAULT', 'misfirePolicy': '1', 'nextValidTime': '2022-07-30 14:46:46', 'createBy': 1}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '新增成功'}	True	1	\N	\N	\N
851	\N	\N	2022-07-30 14:50:05.069044+08	2022-07-30 14:50:05.049099+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1OTI0OTg3OSwiaWF0IjoxNjU5MTYzNDc5LCJqdGkiOiIwYzQxMWRmN2M3N2U0M2FjOWZkNGQ5MzA1ZTk0MmRjMCIsInVzZXJfaWQiOjF9.oUHU_wmlLp4H95yX1-e5Kc--KqjWafQ7J6jrJU5TGqg'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	\N	\N	\N	\N
850	\N	\N	2022-07-30 14:50:05.094976+08	2022-07-30 14:49:17.404351+08	监控定时任务表	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	\N	\N
852	\N	\N	2022-07-30 14:50:08.147351+08	2022-07-30 14:50:08.102473+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '注销成功'}	True	1	\N	\N	\N
853	\N	\N	2022-07-30 14:50:14.749283+08	2022-07-30 14:50:14.266815+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'vvym', 'id': 461}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	\N	\N
854	\N	\N	2022-07-30 17:13:40.688568+08	2022-07-30 17:13:40.653661+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'pdzo', 'id': 467}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '图片验证码错误'}	False	\N	\N	\N	\N
855	\N	\N	2022-07-30 17:13:46.410214+08	2022-07-30 17:13:45.922902+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'dvxa', 'id': 468}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	\N	\N
856	\N	\N	2022-07-30 17:23:04.505211+08	2022-07-30 17:23:04.485264+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1OTI1ODgyNiwiaWF0IjoxNjU5MTcyNDI2LCJqdGkiOiI0YWNkYmY2ODA3N2I0NWZmOGUzNmM3ZmZkYzEwMjJjYSIsInVzZXJfaWQiOjF9.OyS08P8RDSY2PiirdlvHe5Fq3kd3cEpshCbf6z62as4'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	\N	\N	\N	\N
857	\N	\N	2022-07-30 17:23:04.518176+08	2022-07-30 17:23:04.518176+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	\N	\N
858	\N	\N	2022-07-30 17:23:05.58128+08	2022-07-30 17:23:05.550639+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1OTI1ODgyNiwiaWF0IjoxNjU5MTcyNDI2LCJqdGkiOiI0YWNkYmY2ODA3N2I0NWZmOGUzNmM3ZmZkYzEwMjJjYSIsInVzZXJfaWQiOjF9.OyS08P8RDSY2PiirdlvHe5Fq3kd3cEpshCbf6z62as4'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	1	\N	\N	\N
860	\N	\N	2022-07-30 17:31:52.252251+08	2022-07-30 17:31:52.252251+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	\N	\N
863	\N	\N	2022-07-30 17:31:56.849507+08	2022-07-30 17:31:55.896918+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	\N	\N
859	\N	\N	2022-07-30 17:31:54.022875+08	2022-07-30 17:31:52.223326+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	\N	\N
861	\N	\N	2022-07-30 17:31:55.111364+08	2022-07-30 17:31:53.983977+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	\N	\N
862	\N	\N	2022-07-30 17:31:56.037716+08	2022-07-30 17:31:55.088426+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	\N	\N
872	\N	\N	2022-07-30 17:44:37.526077+08	2022-07-30 17:44:37.503136+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1OTI2MDAxMCwiaWF0IjoxNjU5MTczNjEwLCJqdGkiOiIzNmNhMTM0MzE2NTQ0NGE2YmM3NTI5NzI2NTQxYjc4ZiIsInVzZXJfaWQiOjF9.atOiW7xPCnKpYrAxLg3Od9cAHGkKCgcvxUxjZFp7fSY'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	\N	\N	\N	\N
873	\N	\N	2022-07-30 17:44:37.531064+08	2022-07-30 17:44:37.531064+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	\N	\N
864	\N	\N	2022-07-30 17:31:57.608421+08	2022-07-30 17:31:56.817592+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	\N	\N
865	\N	\N	2022-07-30 17:31:58.303594+08	2022-07-30 17:31:57.585482+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	\N	\N
866	\N	\N	2022-07-30 17:31:58.915756+08	2022-07-30 17:31:58.298608+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	\N	\N
874	\N	\N	2022-07-30 17:45:01.516949+08	2022-07-30 17:45:01.486421+08		/token/refresh	{'refresh': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTY1OTI2MDAxMCwiaWF0IjoxNjU5MTczNjEwLCJqdGkiOiIzNmNhMTM0MzE2NTQ0NGE2YmM3NTI5NzI2NTQxYjc4ZiIsInVzZXJfaWQiOjF9.atOiW7xPCnKpYrAxLg3Od9cAHGkKCgcvxUxjZFp7fSY'}	POST	\N	127.0.0.1	Chrome 103.0.0	\N	Windows 10	{'code': None, 'msg': None}	False	1	\N	\N	\N
867	\N	\N	2022-07-30 17:31:59.546267+08	2022-07-30 17:31:58.877858+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	\N	\N
868	\N	\N	2022-07-30 17:32:00.214651+08	2022-07-30 17:31:59.510365+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	\N	\N
869	\N	\N	2022-07-30 17:32:09.684636+08	2022-07-30 17:32:00.194705+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	False	\N	\N	\N	\N
870	\N	\N	2022-07-30 17:33:30.421209+08	2022-07-30 17:33:29.913062+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'gmth', 'id': 469}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	\N	\N
871	\N	\N	2022-07-30 17:33:58.65537+08	2022-07-30 17:33:58.610525+08	监控定时任务表	/monitor/job/3/	{}	DELETE	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '删除成功'}	True	1	\N	\N	\N
875	\N	\N	2022-07-30 17:47:03.834887+08	2022-07-30 17:47:02.871996+08		/monitor/job/2/	{}	DELETE	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': '错误:  字段 api_monitor_job.name 不存在\\nLINE 1: ...onitor_job"."params", "api_monitor_job"."remark", "api_monit...\\n                                                             ^\\n'}	False	1	\N	\N	\N
877	\N	\N	2022-07-30 17:56:25.90024+08	2022-07-30 17:56:25.90024+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	\N	\N
883	\N	\N	2022-07-30 17:56:44.957015+08	2022-07-30 17:56:38.759298+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	False	\N	\N	\N	\N
876	\N	\N	2022-07-30 17:56:26.86125+08	2022-07-30 17:56:25.872315+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	\N	\N
878	\N	\N	2022-07-30 17:56:28.805222+08	2022-07-30 17:56:26.838309+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	\N	\N
884	\N	\N	2022-07-30 17:56:54.413677+08	2022-07-30 17:56:53.929871+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'extl', 'id': 470}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	\N	\N
879	\N	\N	2022-07-30 17:56:29.853995+08	2022-07-30 17:56:28.748371+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	\N	\N
880	\N	\N	2022-07-30 17:56:30.602842+08	2022-07-30 17:56:29.821084+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	\N	\N
881	\N	\N	2022-07-30 17:56:36.30819+08	2022-07-30 17:56:30.57392+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	\N	\N
887	\N	\N	2022-07-30 18:05:50.460299+08	2022-07-30 18:05:50.019769+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'lzzg', 'id': 472}	POST	\N	127.0.0.1	Chrome 103.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	1	\N	\N	\N
882	\N	\N	2022-07-30 17:56:38.808511+08	2022-07-30 17:56:36.266303+08		/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}, {'token_class': ErrorDetail(string='SlidingToken', code='token_not_valid'), 'token_type': ErrorDetail(string='sliding', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	False	\N	\N	\N	\N
885	\N	\N	2022-07-30 18:02:52.601217+08	2022-07-30 17:57:16.223554+08	监控定时任务表	/system/logout	{}	POST	\N	127.0.0.1	Chrome 103.0.0	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='身份认证信息未提供。', code='not_authenticated')}	False	\N	\N	\N	\N
886	\N	6	2022-07-30 18:03:10.485633+08	2022-07-30 18:03:09.973122+08		/system/login	{'username': 'admin', 'password': '***********', 'captcha': 'ebql', 'id': 471}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	True	2	\N	\N	\N
\.


--
-- Data for Name: api_system_post; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_post (id, "updateBy", dept_belong_id, "updateTime", "createTime", name, code, sort, status, remark, "createBy_id", params, "searchValue") FROM stdin;
1	1	\N	2022-07-11 14:28:06.737893+08	2022-07-11 14:27:44.88928+08	董事长	ceo	1	0	\N	1	{}	\N
2	1	\N	2022-07-11 14:29:10.950963+08	2022-07-11 14:29:10.950963+08	项目经理	se	2	0	\N	1	{}	\N
3	1	\N	2022-07-11 14:29:40.714668+08	2022-07-11 14:29:40.714668+08	人力资源	hr	3	0	\N	1	{}	\N
4	1	\N	2022-07-11 14:30:20.648531+08	2022-07-11 14:30:20.648531+08	普通员工	user	4	0	\N	1	{}	\N
\.


--
-- Data for Name: api_system_role; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_role (id, "updateBy", dept_belong_id, "updateTime", "createTime", name, key, sort, status, admin, remark, "createBy_id", del_flag, dept_check_strictly, menu_check_strictly, "searchValue", data_scope, params) FROM stdin;
1	1	\N	2022-07-26 13:37:55.878381+08	2022-07-26 13:37:55.878381+08	超级管理员	superadmin	1	0	t	超级管理员角色	1	\N	t	t	\N	0	{}
5	1	\N	2022-07-26 13:45:08.073487+08	2022-07-26 13:45:08.073487+08	开发人员	developers	3	0	f	开发人员	1	\N	t	t	\N	0	{}
6	1	\N	2022-07-26 13:46:20.552839+08	2022-07-26 13:46:20.552839+08	测试人员	testers	4	0	f	测试人员	1	\N	t	t	\N	0	{}
7	1	\N	2022-07-26 13:46:53.516559+08	2022-07-26 13:46:53.516559+08	普通用户	users	5	0	f	普通用户	1	\N	t	t	\N	0	{}
2	1	\N	2022-07-28 11:25:54.138135+08	2022-07-26 13:39:51.712028+08	系统管理员	admin	2	0	f	系统管理员	1	\N	t	t	\N	0	{}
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
90	3	1
91	3	2
92	3	3
93	3	4
94	3	5
95	3	6
96	3	7
97	3	8
98	3	9
99	3	10
100	3	11
101	3	12
102	3	13
103	3	14
104	3	15
105	3	16
106	3	17
107	3	18
108	3	19
109	3	20
110	3	21
111	3	22
112	3	23
113	3	24
114	3	25
115	3	26
116	3	27
117	3	28
118	3	29
119	3	30
120	3	31
121	3	32
122	3	33
123	3	34
124	3	35
125	3	36
126	3	37
127	3	38
128	3	39
129	3	40
130	3	41
131	3	42
132	3	43
133	3	44
134	3	45
135	3	46
136	3	47
137	3	48
138	3	49
139	3	50
140	3	51
141	3	52
142	3	53
143	3	54
144	3	55
145	3	56
146	3	57
147	3	58
148	3	59
149	3	60
150	3	61
151	3	62
152	3	63
153	3	64
154	3	65
155	3	66
156	3	67
157	3	68
158	3	69
159	3	70
160	3	71
161	3	72
162	3	73
163	3	74
164	3	75
165	3	76
166	3	77
167	3	78
168	3	79
169	3	80
170	3	81
171	3	82
172	3	83
173	3	84
174	4	1
175	4	11
176	4	53
177	4	57
178	4	8
179	4	9
180	4	10
181	4	12
182	4	39
183	4	40
184	4	41
185	4	42
186	4	43
187	4	44
188	4	45
189	4	46
190	4	47
191	4	48
192	4	49
193	4	50
194	4	51
195	4	52
196	4	58
197	4	59
198	4	60
199	4	61
200	5	1
201	5	35
202	5	5
203	5	6
204	5	7
205	5	10
206	5	48
207	5	23
208	5	30
209	6	1
210	6	3
211	6	38
212	6	7
213	6	8
214	6	40
215	6	22
216	7	1
217	7	66
218	7	5
219	7	13
220	7	23
221	7	62
222	2	1
223	2	5
224	2	23
245	2	24
246	2	25
247	2	3
248	2	20
249	2	79
\.


--
-- Data for Name: api_system_users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_users (password, last_login, is_superuser, first_name, last_name, is_staff, is_active, date_joined, id, "updateBy", dept_belong_id, "updateTime", "createTime", username, email, mobile, avatar, name, gender, remark, "createBy_id", dept_id, status, params, "searchValue") FROM stdin;
pbkdf2_sha256$320000$t095UUZG5VFQLdMs1EXnzJ$q/wKCkgODSEJykqOLjVJjui1z3vhqqhAo4Cea/Bpy4E=	2022-07-30 18:03:10.282755+08	f			t	t	2022-07-07 17:38:19+08	2	\N	1	2022-07-30 18:03:10.282755+08	2022-07-07 17:38:19.508867+08	admin	superadmin@vip.com	15191571082	\N	张三	1	sss	\N	6	0	{}	\N
pbkdf2_sha256$320000$t095UUZG5VFQLdMs1EXnzJ$q/wKCkgODSEJykqOLjVJjui1z3vhqqhAo4Cea/Bpy4E=	2022-07-30 18:05:50.295943+08	t			t	t	2022-07-07 17:38:19.252722+08	1	\N	\N	2022-07-30 18:05:50.296941+08	2022-07-07 17:38:19.508867+08	superadmin	superadmin@vip.com	\N	\N		1	\N	\N	\N	0	{}	\N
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
\.


--
-- Data for Name: api_system_users_role; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_users_role (id, users_id, role_id) FROM stdin;
10	2	2
\.


--
-- Data for Name: api_system_users_user_permissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_users_user_permissions (id, users_id, permission_id) FROM stdin;
\.


--
-- Data for Name: api_system_white_list; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_white_list (id, "updateBy", dept_belong_id, "updateTime", "createTime", url, method, enable_datasource, "createBy_id", remark, status, params, "searchValue") FROM stdin;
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
17	Can add 用户表	5	add_users
18	Can change 用户表	5	change_users
19	Can delete 用户表	5	delete_users
20	Can view 用户表	5	view_users
21	Can add 部门表	6	add_dept
22	Can change 部门表	6	change_dept
23	Can delete 部门表	6	delete_dept
24	Can view 部门表	6	view_dept
25	Can add 菜单表	7	add_menu
26	Can change 菜单表	7	change_menu
27	Can delete 菜单表	7	delete_menu
28	Can view 菜单表	7	view_menu
29	Can add 接口白名单	8	add_whitelist
30	Can change 接口白名单	8	change_whitelist
31	Can delete 接口白名单	8	delete_whitelist
32	Can view 接口白名单	8	view_whitelist
33	Can add 角色表	9	add_role
34	Can change 角色表	9	change_role
35	Can delete 角色表	9	delete_role
36	Can view 角色表	9	view_role
37	Can add 岗位表	10	add_post
38	Can change 岗位表	10	change_post
39	Can delete 岗位表	10	delete_post
40	Can view 岗位表	10	view_post
41	Can add 操作日志	11	add_operationlog
42	Can change 操作日志	11	change_operationlog
43	Can delete 操作日志	11	delete_operationlog
44	Can view 操作日志	11	view_operationlog
45	Can add 登录日志	12	add_loginlog
46	Can change 登录日志	12	change_loginlog
47	Can delete 登录日志	12	delete_loginlog
48	Can view 登录日志	12	view_loginlog
49	Can add 文件管理	13	add_filelist
50	Can change 文件管理	13	change_filelist
51	Can delete 文件管理	13	delete_filelist
52	Can view 文件管理	13	view_filelist
53	Can add 字典类型表	14	add_dicttype
54	Can change 字典类型表	14	change_dicttype
55	Can delete 字典类型表	14	delete_dicttype
56	Can view 字典类型表	14	view_dicttype
57	Can add 字典表	15	add_dictdata
58	Can change 字典表	15	change_dictdata
59	Can delete 字典表	15	delete_dictdata
60	Can view 字典表	15	view_dictdata
61	Can add 系统配置表	16	add_config
62	Can change 系统配置表	16	change_config
63	Can delete 系统配置表	16	delete_config
64	Can view 系统配置表	16	view_config
65	Can add captcha store	17	add_captchastore
66	Can change captcha store	17	change_captchastore
67	Can delete captcha store	17	delete_captchastore
68	Can view captcha store	17	view_captchastore
69	Can add 用户表	18	add_user
70	Can change 用户表	18	change_user
71	Can delete 用户表	18	delete_user
72	Can view 用户表	18	view_user
73	Can add 系统公告表	19	add_notice
74	Can change 系统公告表	19	change_notice
75	Can delete 系统公告表	19	delete_notice
76	Can view 系统公告表	19	view_notice
77	Can add 监控在线用户表	20	add_online
78	Can change 监控在线用户表	20	change_online
79	Can delete 监控在线用户表	20	delete_online
80	Can view 监控在线用户表	20	view_online
81	Can add 监控定时任务表	21	add_job
82	Can change 监控定时任务表	21	change_job
83	Can delete 监控定时任务表	21	delete_job
84	Can view 监控定时任务表	21	view_job
85	Can add 监控定时任务表	22	add_joblog
86	Can change 监控定时任务表	22	change_joblog
87	Can delete 监控定时任务表	22	delete_joblog
88	Can view 监控定时任务表	22	view_joblog
\.


--
-- Data for Name: captcha_captchastore; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.captcha_captchastore (id, challenge, response, hashkey, expiration) FROM stdin;
184	FWWT	fwwt	3faf4426cb047e4a99af696001194367f1a83843	2022-07-27 14:18:40.896164+08
2	7-3=	4	0cb0cdfe7b039a4ba6db919fd6f029722974420f	2022-07-08 09:41:56.65241+08
3	1+10=	11	edbb5157389752b40581c5a763a1f92603276f27	2022-07-08 09:41:56.775081+08
186	BDYX	bdyx	74fa429e7e14a68dc1b06b77246b8570c747345e	2022-07-27 14:19:15.130448+08
6	9-8=	1	8f74efe495f5bdd6fba51b28f528d97f77b19f8c	2022-07-08 13:51:16.568079+08
187	ZVQO	zvqo	0cbdcc74f70c0544f0ff03e1190a6c16415fbc8a	2022-07-27 14:19:57.571253+08
188	FKGY	fkgy	fbf36c24c461a320c540ad0b2ad15501d505246c	2022-07-27 14:20:00.831453+08
189	HIFI	hifi	8735fb26f536cc1b054ded88d673e6a671dad139	2022-07-27 14:20:09.533512+08
191	SPGU	spgu	705f64d8223ffb427c62a99300304eef06e683a4	2022-07-27 14:20:26.178529+08
12	AWTT	awtt	50c414174503512667f203b04b9fb9e12f6094b4	2022-07-11 09:05:08.899737+08
14	TVCR	tvcr	1152fab23c7380a3d1d52b204412572f0aa9ab61	2022-07-11 09:06:08.235753+08
95	GDEH	gdeh	fdb639484edceab6af4744db4fa049f9d73d9e5f	2022-07-19 15:48:51.058395+08
194	NADA	nada	057bfe34057c12892b61bd13f9e79b4bc35987b2	2022-07-27 15:02:23.756396+08
195	TMUQ	tmuq	287650fa0726a380d1946c52223bf585e9e1400a	2022-07-27 15:02:24.000743+08
19	VBCT	vbct	59595c4eb4e96750e11a788c687c1be061accc73	2022-07-11 09:09:03.549971+08
20	ICKW	ickw	45b20384c6b3348bc7b452262c42c717537a2430	2022-07-11 09:12:12.051019+08
98	RSZF	rszf	cd71ee13cc2ba22beac8130dc998fb399b46e358	2022-07-20 09:21:16.466395+08
22	HDAN	hdan	475967208f86c0a350f98b3221b70d84c3a268e8	2022-07-11 09:13:06.689183+08
99	PATC	patc	c3c21902d52748951d42a0ff372915d9bfdf29ed	2022-07-20 09:21:17.950755+08
24	NJEV	njev	ddf0e4719e291a32e1daffb981c52fb594b0850f	2022-07-11 09:16:05.830682+08
196	WUQI	wuqi	0b710ce6201b55cd7e46e11e23e09f1438e9f9da	2022-07-27 15:06:11.50413+08
26	IQST	iqst	b561732b37831e1caa29facafbf64b0d0d4e05e9	2022-07-11 09:17:44.048349+08
197	VWLT	vwlt	b991cae7e36daa3d46373bda20cba79c3c2bdce0	2022-07-27 15:06:13.361093+08
198	ZLUT	zlut	17b35048c795115098de3a9e013753e16dbf074a	2022-07-27 15:17:01.506721+08
103	KIOW	kiow	c236b156db1972ce7251c0ed138b6a7c2387b13d	2022-07-20 16:09:36.320963+08
30	HONH	honh	50efca798dd752004cc41024643cb3a849a29a25	2022-07-11 09:19:53.990594+08
199	TRGU	trgu	ea4a88aa577ddab2fc2569b4e8c8a916fbf6cefe	2022-07-27 15:17:16.603104+08
32	GYWV	gywv	c4f20374451cb2c12fd3033349e64cffd2479101	2022-07-11 09:30:17.505193+08
33	BNIG	bnig	0efe128cf034dc55480e9ebcd7eb4bbf7e20c4a2	2022-07-11 09:31:05.811836+08
200	CWMR	cwmr	2f57948dc1b789b730c915b7973bc443d9c7ed5d	2022-07-27 15:17:17.283287+08
201	NRDF	nrdf	9f3691afc4f3a849aec34260a55dc51df5d1bd2c	2022-07-27 15:20:06.627931+08
36	CKDS	ckds	61cd6db0d8ec43dc25834387a0ea16d56f890b8a	2022-07-11 13:56:36.572975+08
202	XJDC	xjdc	8f35d9d5ac21f72e4971a59d15a6cb7affe3eca7	2022-07-27 15:20:07.25928+08
108	JHJE	jhje	977169819d4c7c7bf555302be2a7968fd8d28f91	2022-07-21 16:13:25.917021+08
109	ZZXS	zzxs	39c952b7a9f655de638a2a54b6a48988c2790338	2022-07-21 16:13:35.137334+08
40	BSTW	bstw	5b87cf6a121fc39e510df4bb1e25c8c273052ef1	2022-07-12 09:25:12.867582+08
110	HCFI	hcfi	1161e32d2d7824a3fe07153c9383c7726196fe00	2022-07-21 16:13:40.88936+08
203	UAGZ	uagz	bdc7acf8a71a48d1cce9440468fe0d9958858f4a	2022-07-27 15:20:13.416255+08
43	TNUL	tnul	de11ac911cfd6db9418f519171f1b50ef0e59ec3	2022-07-12 16:43:23.183793+08
204	WIBM	wibm	eb35b600d26a8cc8c6b91ddc925872d4fc20a32d	2022-07-27 15:33:16.073418+08
45	LFAI	lfai	583b25c9db81dec60961cb160b4f76bf7d8471f1	2022-07-12 18:14:57.075169+08
205	LXLJ	lxlj	acbdf73d0b677620e5ead01f940149c1ec680696	2022-07-27 15:33:16.809451+08
47	CTIO	ctio	1977d1ad58e9dbf5bafbeb389283bf041da05249	2022-07-13 09:39:26.210848+08
114	UYZK	uyzk	f1d31cf673e00f33fa9eeb4b2ccae00824803f52	2022-07-22 09:42:34.475529+08
206	KDOV	kdov	8196b966b4d3136310f8a96124ed4683b11f0e1d	2022-07-27 15:33:31.536423+08
207	NGXU	ngxu	c99cab116324eb256537216312d9af1eca2c4a15	2022-07-27 15:33:32.093755+08
208	CQNZ	cqnz	80971a9a2a60a6120256efab1890e8be726b4be0	2022-07-27 15:33:51.119844+08
209	PRYY	pryy	6266a04fdff8d8be103e73e692bac0351819726b	2022-07-27 15:33:51.858612+08
54	RKRP	rkrp	912a7c6d175e3d2425370bcdd16cc85b96eb25ff	2022-07-14 09:38:57.08512+08
56	EZQT	ezqt	144666fed478bebd2afa259ddf284118e721525d	2022-07-14 11:11:01.252529+08
122	KULW	kulw	271a15c1f8f14c01185aba8148c2863014b145c1	2022-07-25 10:10:57.653956+08
62	EZWR	ezwr	ce83b137e385ff00dfe049d3beb20db69d085a32	2022-07-14 17:35:59.048076+08
64	UJMJ	ujmj	f57c103c026c7f4e4cbc217c6ada2ee3f3d0f4aa	2022-07-14 17:42:07.707325+08
66	JNVM	jnvm	07559bdf4f1cb76c09a3b9ebf00d39884d612263	2022-07-15 09:14:56.17681+08
67	YQXL	yqxl	a410d6723bf31dc3148ad05ad4e5e8ff9af6568a	2022-07-15 09:15:04.836423+08
68	YPSV	ypsv	4c790d64a1744e54d09e0cc76a908e60d3774be4	2022-07-15 14:20:23.604574+08
129	PTCF	ptcf	f838b88ca744c6b9510277c3f88e5092091e524a	2022-07-26 14:18:58.168572+08
72	OHXC	ohxc	d8e9e526334bd53117efb2e612916d8469a16db3	2022-07-15 17:31:38.2322+08
74	PQZC	pqzc	b1ca8773ba6a8347d4379a438c150a475b7e4f75	2022-07-15 17:45:01.073357+08
75	QETG	qetg	3281bf36ddd07d097b83b05adf80ff2fcd4ff057	2022-07-15 17:48:11.283488+08
134	XXLY	xxly	bc0c0b9d8bea89e67508dceb95d414845cedb3a8	2022-07-26 14:20:05.120813+08
136	ESLD	esld	93e5b8765283f0eec5ede6a7d6ebf01be0fe2d56	2022-07-26 14:20:35.387455+08
81	JYDX	jydx	cc19f5e175d77a7d8d2fb3c0fd035c631cabd8ae	2022-07-18 13:33:58.752407+08
141	KXGQ	kxgq	6d972b67d1007099e997ae98901cbd74056c84aa	2022-07-26 19:14:44.823283+08
142	IDGX	idgx	602b3f3e6c310212f37bb701c31652fedcd5e17c	2022-07-26 19:14:58.52393+08
143	VIDS	vids	f6ad843d683a6aea27055f289f267a63e0725f17	2022-07-26 19:15:06.651409+08
144	CCAE	ccae	85abc7fa7e832445b22baffb2b39d49c997ffb1d	2022-07-26 19:20:46.705644+08
145	YHBT	yhbt	6c8d7839cbfc4f45dbac524eb16384b722048318	2022-07-26 19:21:49.134888+08
146	YZXR	yzxr	d2d93fab540b1c294313fe7e681f66450b9e7a4f	2022-07-26 19:21:49.173786+08
147	IJSK	ijsk	27e7231b5440efe2cb420c40f1ef8adafdb4c0e1	2022-07-26 19:21:49.268531+08
148	KSGG	ksgg	a0ae587b903b577d71af744ca0eafe7b3dbba698	2022-07-26 19:22:02.137756+08
149	BUKT	bukt	3cd1d3861cdb13aa5d85dfbb21db5beb5ff5a698	2022-07-26 19:22:11.422293+08
150	LUJU	luju	976833dee5af2e2a25e8e4c9c76cf4e859d234b8	2022-07-26 19:22:53.093949+08
151	PAIH	paih	b321494b06ba124dd0a4a4c342f1f95de165109c	2022-07-26 19:23:49.484091+08
152	OYXX	oyxx	4057c3bfe06126bebaf7a77edf82556b915cbee1	2022-07-26 19:33:58.848725+08
153	UQPY	uqpy	a99f0e5788f58067ec55b4d92354c3dfc7adc1f4	2022-07-26 19:35:07.192378+08
154	UURC	uurc	bf81cab8482907297b92d896ed4d5c9acea31cf8	2022-07-26 19:35:15.99992+08
155	QQJB	qqjb	b094c7c015ee59c21aab3ce4e78734ce2ceb5598	2022-07-26 19:35:21.802282+08
156	ZRCU	zrcu	31ef2cf171e91a468a038a9711620d2390679976	2022-07-26 19:35:26.077368+08
157	SCSI	scsi	fdf509d1ccda839e29448ded3fba3a4f953b4733	2022-07-26 19:35:32.764915+08
158	PVZG	pvzg	ad4e4c807b9c8735b87fd0ad9d58fdccfbfa1e91	2022-07-26 19:35:53.119941+08
159	SQJV	sqjv	15d41b9997c1e454359fc640bbd1bcfb5de87e23	2022-07-26 19:36:02.081926+08
160	LETI	leti	9f279ae6b33c7595e2c74f13ce70c960fd27e1d1	2022-07-26 19:37:19.553542+08
161	STSS	stss	ffd34cd422b60f3315e7ad2afb1e646915a6979e	2022-07-26 19:37:36.022078+08
164	DOJY	dojy	1e9edf7c46278a1eb2e65dc34a116a61d10a7e25	2022-07-26 19:38:43.618523+08
168	ZIWC	ziwc	fb8b60a4067a31d889a36ca6646df408d785bc57	2022-07-27 10:56:19.140111+08
173	CDTP	cdtp	7257d89537c65ef3afae1259d360735d7bb6e892	2022-07-27 11:30:46.316973+08
210	CEVT	cevt	7adaaa7f9d079e4ec05c5daec63593394be5ca0f	2022-07-27 15:34:05.117078+08
211	FIUW	fiuw	66fd236877ae5024d2d9e2ff32b4f0800b205d01	2022-07-27 15:34:10.551948+08
212	IYHG	iyhg	103064330323049eefcb93a99c73e3d83ce00104	2022-07-27 15:34:11.584419+08
213	FGAV	fgav	675e61724e01406bba2740a17058a3de8404ede0	2022-07-27 15:37:02.990278+08
214	BBAP	bbap	b38f1968c08077f77251069cefca2b3c07bfeffe	2022-07-27 15:41:29.411376+08
215	HFWP	hfwp	9c2fb825fa952c1e96c54e70bc29d3151ed2a686	2022-07-27 15:41:30.20791+08
216	TCME	tcme	b498aa63686658b574fdf9dbf8653afb6a6f51e3	2022-07-27 15:41:36.747196+08
217	VNUF	vnuf	6c49ac609b23a0487db6180adfb248996d53e13a	2022-07-27 15:41:37.684756+08
218	SCXI	scxi	9200d7189ab51fa01b1752aef95f9ebfb1dd8497	2022-07-27 15:43:56.227806+08
219	SIZT	sizt	a1c52759a9373f3dd4d5eae3a2a153f1cc7ce061	2022-07-27 15:45:21.784257+08
220	VKBP	vkbp	487331b7a6d8c8edcfb8b043daa7a0a912a9ada8	2022-07-27 15:45:22.39163+08
221	ASRG	asrg	2092a106701c9a7a65bfa0f557d85a2a63085a42	2022-07-27 15:46:01.424296+08
222	IDHP	idhp	83242b83125489597c2ce80e09ab97da02a42a7c	2022-07-27 15:46:01.663654+08
223	RXDJ	rxdj	49e8c467b91612027f5b82855555fa7a443b5c5e	2022-07-27 15:46:21.478762+08
224	XTLV	xtlv	b85a36064ab286fa5e94fe25e99b8999ecc0232e	2022-07-27 15:46:22.960747+08
225	HFTO	hfto	03fc731fb7c7b898514a6fd32aab373fdc4da648	2022-07-27 15:47:06.322148+08
226	XNSY	xnsy	eb38f03744c115d68885aa46cc1c0e59aa935b9f	2022-07-27 15:47:18.391887+08
227	ICMP	icmp	f4301718bf9141af4d7bf6df0222d38e6b867d06	2022-07-27 15:47:19.281141+08
228	TEHY	tehy	918a9f612b3927701dffc89ddcc637d53d074548	2022-07-27 15:49:09.023508+08
229	PDAR	pdar	49cd69800884bc653d3532b79a1f99266a17d774	2022-07-27 15:49:22.994084+08
230	RRSN	rrsn	9e875b6d9af300ebcd0400ec0277e6600b4716a7	2022-07-27 15:49:23.497806+08
231	GXTM	gxtm	ebb65f6780d2f040b2a45d4913c275dae2252d5f	2022-07-27 15:50:17.753319+08
232	MTPQ	mtpq	df754794f7c13e7b4aa474dec1cc8b306a6bebee	2022-07-27 15:50:19.033169+08
233	BQPG	bqpg	8a217ddea727f737cb8b54ab076cb77b5a7c0fd3	2022-07-27 15:51:46.806839+08
234	SKNN	sknn	df6f1010ca629fc7b68c9514e1463901b7aedf08	2022-07-27 15:51:47.832329+08
235	HQWD	hqwd	729694d07fb156f93abfd9db162679f1a90b1379	2022-07-27 15:51:55.213226+08
236	OYQM	oyqm	107aca46e5a279986511cb18e1d630e66be6b333	2022-07-27 15:51:55.99314+08
237	IOXN	ioxn	0f0b4203f5c080f55c06df807cc0277166508798	2022-07-27 15:52:06.641915+08
238	ENQU	enqu	8fec771fbbec38884ea8cd22b8bd3a46d1428565	2022-07-27 15:52:07.775715+08
239	FIRF	firf	48c1a892569a4bcb3e78fbedfc221786296f73f1	2022-07-27 15:52:20.679323+08
240	BSCN	bscn	362bcd66a8f95cb0048b56a5d2289c0fd0143a16	2022-07-27 15:52:21.584703+08
241	SEDR	sedr	b6c53276a72c5d446ef4608b4c5b2b7643664f67	2022-07-27 15:52:34.614988+08
242	WAKO	wako	914c9a537c22cbdf73234ec5dea5857335259b30	2022-07-27 15:52:34.990982+08
243	NKIE	nkie	c77a025dec652daeb4e71969fe97188037f5d802	2022-07-27 15:52:48.007718+08
244	WPVW	wpvw	22d01def0aaa0fbd460be2f379048a444f75b96e	2022-07-27 15:52:48.473473+08
245	VXVK	vxvk	30f8c5f63ffda7030ce95a27af94ce53d05b2c01	2022-07-27 15:54:31.576211+08
246	WWVE	wwve	8bfd376a80623a3958347c78b8c53da905643590	2022-07-27 15:54:32.48688+08
247	JCXJ	jcxj	9d54be1af603bb7cfede14fd4298ce8e883a3adf	2022-07-27 15:56:11.961446+08
248	AKDO	akdo	1994ab31aabb4ec596d3a8a2ad5c03e9c51d55f9	2022-07-27 15:56:12.513967+08
249	HKIJ	hkij	4e38a18aec651ce85db4d7249705543cef57088f	2022-07-27 15:58:11.628541+08
250	VJBR	vjbr	e30f06bf7c9a5d563f622927e939b45100736af5	2022-07-27 16:03:44.883687+08
251	LYFJ	lyfj	ada0a50c77484213117e33e5e8237aa39224f592	2022-07-27 16:04:31.642616+08
252	JGKS	jgks	b2e397fedc89f65186ea7e704cf9d6054723b8ca	2022-07-27 16:04:32.806491+08
253	GLNU	glnu	cbac7b2bc87efe1dbf25df859dd805fed2d51017	2022-07-27 16:05:08.744688+08
254	KUOT	kuot	193abd92f39eda492617bbcf9165b10f71a8d1e7	2022-07-27 16:05:09.231385+08
256	DWOS	dwos	84562936e0cb573faa7790d42033509ec08e5ef6	2022-07-27 16:05:20.499129+08
259	OMYU	omyu	daf2ac61a0ddada2875de4b5205892c46b2aabf8	2022-07-27 16:06:18.632009+08
260	HKUV	hkuv	1e6cc983c15d12d28d7258bddc1f92cd6eec1461	2022-07-27 16:07:51.633865+08
263	XWNS	xwns	d3fae0920542a8ffa3f4129a85b40ae95b0c35a4	2022-07-27 16:08:30.727593+08
265	ETAB	etab	9483bc508e2ba417a9b43e7568ce85c5c2386c8f	2022-07-27 16:08:38.365611+08
266	JGHK	jghk	840d2f41a3e2cecc4faea7b5b7533c7cad17f071	2022-07-27 16:08:56.461614+08
267	RLQN	rlqn	60cde425dff7f0962e2f99557e8a2ac17f347826	2022-07-27 16:09:15.245292+08
268	PWLS	pwls	e500dab43ec18ff63d50e5b1b68f0d0ab97c237a	2022-07-27 16:09:16.026189+08
270	PTSX	ptsx	6d9757a1380d497eeeb6e200acc993c286b339e7	2022-07-27 16:09:33.230119+08
455	NXXG	nxxg	9ed3ceaac88bb287774b656d9c32ac8225ab5c92	2022-07-30 11:01:23.526034+08
272	TJHX	tjhx	36fbda07284649aca38b1f2076524a57c078f921	2022-07-27 16:13:50.212237+08
273	QECF	qecf	9801a0863a4d4499372e7b6ec5462c7f365dbb80	2022-07-27 16:14:41.533813+08
274	VGWH	vgwh	c07105ca3c5fa041b9e19e170c7bc2e1b2029401	2022-07-27 16:16:38.492772+08
275	ZYUR	zyur	238d6a0c06de676d34d52c3688e3728fb0d1a4ff	2022-07-27 16:16:48.271308+08
276	AWKU	awku	fe7c14701f47f36b19a1b4356f2ebf07a2c76b2e	2022-07-27 16:17:21.238263+08
277	FSRL	fsrl	68c81071de08ae9e2cd14a9d30209adb9f507b98	2022-07-27 16:17:33.989346+08
279	BIRT	birt	cd8640dd5d9d72f7690f79f071944f062456bdff	2022-07-27 16:18:41.775889+08
280	TVNE	tvne	49a8d5fa7877e1d4341b1af7382e58c43fc0519e	2022-07-27 16:18:51.537854+08
283	KOAU	koau	5bc5220a5de68d232161bedbd82b4ca994e71681	2022-07-27 18:47:10.408782+08
284	LQPX	lqpx	03fd69360dc1552212d3ddd371804251356485a7	2022-07-27 18:47:34.819284+08
288	HHBN	hhbn	65b5368256ab5061dda87b25c7d229a622102ee5	2022-07-27 19:08:11.545801+08
289	YSDT	ysdt	50e32510c86a5b21c516ca161540cabe7e354569	2022-07-27 19:15:50.818389+08
291	JXCB	jxcb	0688cdc99b9a489c10f59f6f82a28a1fb88fb04d	2022-07-27 20:12:07.825689+08
292	ZYDI	zydi	ab2b4714411872d258e82efa820c098f78ff6675	2022-07-27 20:12:22.400558+08
297	NHRI	nhri	e8efa021033f89006acd75c4e9ec3e12784c3839	2022-07-28 09:26:19.642325+08
303	XXOC	xxoc	599c6fdc0dcbdcb2d0f4b5d6c75853e8fba9aff4	2022-07-28 09:44:22.363051+08
304	HBOO	hboo	48706b656a19dc0fef062aba1417d3e878d6ea92	2022-07-28 09:44:30.995575+08
305	PUEC	puec	d5048572da1e842a3b9bb25eea3131e76ad09f62	2022-07-28 09:45:00.655369+08
307	FDGJ	fdgj	493de4d84e5c1ab3604bc487d21e3c3faf3ee45e	2022-07-28 09:51:31.631082+08
308	UZRB	uzrb	cbee0cab15f56393ca74168c79a71df29619f457	2022-07-28 09:54:06.336736+08
314	KGPN	kgpn	bb2b1af398c2e8a7b44d7e998b56f8250399debc	2022-07-28 10:07:25.575165+08
315	LEXZ	lexz	e654da1e0d0731dfc716223a538ccc5e62f94ce7	2022-07-28 10:14:42.790883+08
322	RPVZ	rpvz	cdb0a1411545103e4c367ef640752eaebfed0a7b	2022-07-28 10:34:34.056709+08
323	XZYD	xzyd	59cfac837b05e673e8b8b368a5f253a1dbd9dfc2	2022-07-28 10:34:34.237851+08
326	IDBY	idby	344583a3fdefae73057a0c2a09d6dff7bfc37f69	2022-07-28 10:37:14.248201+08
329	PWGV	pwgv	2bfe5e4788c77ba7b2078abe25cc800622c43856	2022-07-28 10:40:11.983684+08
333	DPZB	dpzb	b0286e12148ae9cca321ea31a213f4e10e5c48ce	2022-07-28 10:50:20.990693+08
336	ZWAQ	zwaq	aca965b1d23bb3054c886d291acae78e14866e8e	2022-07-28 11:15:10.291795+08
343	ATYQ	atyq	982006b1aa4ce333a00980292d1a8515c18b72ee	2022-07-28 11:42:49.762147+08
344	INCP	incp	b67f5a38a11161b3002282876578e38a52a18cf6	2022-07-28 11:42:50.144125+08
345	MHSV	mhsv	611d9e2ebd474ce03f2f2dc18467ca85cdb40968	2022-07-28 11:42:51.856283+08
347	MAXG	maxg	e739502264921ef97216dcd7e84f7cc6ce76eb42	2022-07-28 11:51:31.881282+08
442	MTOE	mtoe	6abf77a9c3d807917c0d85741bf83376fae51977	2022-07-29 08:55:58.318108+08
444	NNED	nned	5c95daba77dee05ca6d88ee5ca3d2b171e5aef50	2022-07-30 09:43:23.192607+08
350	TVDK	tvdk	75aa900a329e147a16430dedab6fd6f49239967f	2022-07-28 13:55:21.373743+08
351	DPXA	dpxa	3077e3ff165db7674bee09a3fae3c4ef2c32f558	2022-07-28 14:02:53.398752+08
352	FLAQ	flaq	1f9af5fc689301922e7e78597aecad990f8c0d5a	2022-07-28 14:02:54.121818+08
353	AXLV	axlv	8856967ef2326bbe09450fa71f0de37e9a48d857	2022-07-28 14:02:56.86439+08
354	NUHE	nuhe	2eeba95119528733ef36499e58c18e23cf64ae06	2022-07-28 14:06:23.838815+08
355	BCFB	bcfb	87aa2180272dd19dc697e705a9e1932dfb7e1e21	2022-07-28 14:22:14.718122+08
356	ILND	ilnd	54f3a2d0d6462276882d172527058531fc08e240	2022-07-28 14:22:26.97958+08
357	HLZE	hlze	ae621d482c43cbd956149ef6fe4413e27c96f34a	2022-07-28 14:27:28.396144+08
358	UGYD	ugyd	8e525f6f66e8cad4ec0cf744c4ca9d28b8c2051c	2022-07-28 14:29:16.082801+08
359	YXNA	yxna	dcc8b6f707f50622492ef9affec5d865adf5aff4	2022-07-28 14:29:50.429091+08
360	ENWZ	enwz	daf065ff9743cbea3f9e898468781193b4e058d4	2022-07-28 14:29:54.491962+08
361	HEGV	hegv	e303d08da03a70faf95273231bd254a18a52e4bc	2022-07-28 14:30:01.448239+08
362	AULF	aulf	1397b646be75c3e05ea935f8899182b1be6c0e98	2022-07-28 14:31:27.989558+08
363	ULUC	uluc	756766b0489dd13a81511d8366be885a11d071bf	2022-07-28 14:32:32.007759+08
364	HHII	hhii	6ad568b6f6f1799c5741a55f94056f146c18e3c4	2022-07-28 14:32:36.110979+08
365	MEKW	mekw	6ecf866c6d11968253578c702b0665313ad005e1	2022-07-28 14:33:33.890642+08
366	YMIR	ymir	8f0d6c3ef820af539661c3de2634fc2a92824242	2022-07-28 14:34:08.243151+08
367	HZOE	hzoe	16ce75ed7de7d8c6d0116f73da9386b0fef8bf53	2022-07-28 14:34:12.28992+08
368	CRFY	crfy	d7f8bcaee7ce6ff4a5d8d6f35e2b6b411ede4c80	2022-07-28 14:35:33.360302+08
369	YHTT	yhtt	0a903e0c83ab003a49902349e8eac8f16e09fb25	2022-07-28 14:35:35.681803+08
370	GVZV	gvzv	3822702affec259890f97a5039cc12d7d8cb90b2	2022-07-28 14:36:23.150391+08
371	AYUZ	ayuz	0a2d593ec733be362806f40adad9045903388be3	2022-07-28 14:36:23.728844+08
372	QYSV	qysv	12beeaa8685cf51cf0fb65f4e5e61510bf879eea	2022-07-28 14:36:25.497514+08
446	VJFI	vjfi	cf478ddb20ec3626cc2b4e8f482f68265e3e2623	2022-07-30 09:59:04.29335+08
454	BEEV	beev	f24eaee3b0c326ff26f3298ebfceeeecd7df4e2b	2022-07-30 11:00:57.317977+08
381	EDLF	edlf	094e1af39de87c64e5293c10493cad2e9911532f	2022-07-28 15:35:36.644295+08
382	KJTP	kjtp	ea3aae61c293b346f978f322d5a4b73c99bcf261	2022-07-28 15:35:39.326175+08
383	YNVH	ynvh	e910d1464d6c95547e4a1e124b32b35bfdb881fd	2022-07-28 15:37:37.917873+08
384	KAGQ	kagq	30dbfd67257db7b7ade43fff865ef1f463c675b6	2022-07-28 15:37:38.317695+08
385	JNFL	jnfl	1f301c931aac387db959fb5b438a0610e570ad10	2022-07-28 15:39:35.141245+08
386	CFIL	cfil	b62ea39ff587baec883e0a362e3bf99a48745079	2022-07-28 15:39:37.416985+08
387	RNFI	rnfi	bcbccad762bd0633a596c533f04094cfb561aa14	2022-07-28 15:42:55.835176+08
388	YEAC	yeac	6688cc722832d6a0393a8adefb1e1cd270f572bd	2022-07-28 15:42:58.391606+08
389	GOYL	goyl	fb083769016c559be36eb2db83451b3a18ef3db4	2022-07-28 15:42:58.631863+08
390	TMBZ	tmbz	2038bf77458ebf0b502492568488a128dbc8e1e8	2022-07-28 15:43:21.287043+08
391	AMAA	amaa	d891b41f455c9caf24ba56634573dc29371204f0	2022-07-28 15:43:22.113232+08
392	TTXW	ttxw	f67a261f020b87653612ca4976faccd85436ff74	2022-07-28 15:45:08.24458+08
393	WXFT	wxft	73c57178b953551e64392e51f33791f23899628e	2022-07-28 15:45:11.47832+08
394	XOYI	xoyi	9ad8893b4b3600c0fb31761e2acf7c8dcc963db9	2022-07-28 15:46:34.125906+08
397	PTXA	ptxa	b01e5454c459a43fce39cc43854abf11822330f8	2022-07-28 15:46:38.681797+08
399	WDBP	wdbp	3eb933816c5b7939f381eb96c3e6e272d43614e2	2022-07-28 15:49:15.677359+08
400	QQGE	qqge	daa65b3e80773090405b182f40a9d163660ac9e5	2022-07-28 15:50:37.025217+08
401	WQBF	wqbf	f03444acb7901b9cc0edaaa25726d4956d44540c	2022-07-28 15:50:41.956805+08
402	YMBK	ymbk	00c0435e7034f1b25b9bad2879e8e77faeba2770	2022-07-28 15:50:45.744699+08
403	HNBC	hnbc	6685b918de46fbd5305d1403338eecb4981c1306	2022-07-28 15:50:46.501475+08
404	PYLT	pylt	a6bc696d64f126c954f12644c3b6e258a1ed5e7f	2022-07-28 15:50:59.461475+08
405	TTZM	ttzm	0f79c9b73e7d08c8162eb03a8fdac75569cf8ace	2022-07-28 15:51:02.539034+08
406	XDVF	xdvf	ece0e38c38d2c8d552d09b115b57718c78ff7a51	2022-07-28 15:51:02.800286+08
462	TVOD	tvod	4c4c67ae7cce4d9f485eec46df2a0cca415443f7	2022-07-30 15:53:22.500764+08
463	AUBJ	aubj	0fce137f353c9cbb63624275b65cb47381c371c5	2022-07-30 15:53:46.17243+08
464	ISEY	isey	297531382bc79a5a5c252a94365b17e18cfd2bb1	2022-07-30 16:06:54.699195+08
465	BEWK	bewk	3df88bbec9155bade9a42f1eede03dc80ad801d4	2022-07-30 16:09:33.455993+08
466	HCNE	hcne	68f9d7e8b2248b2624a798d2d5a2084360737865	2022-07-30 16:11:09.616073+08
413	IZOE	izoe	3e7a15875fe3cc756834496bf4193fcdc100521c	2022-07-28 16:00:34.226381+08
415	VCDM	vcdm	82c0715e4f5a03a148b63588827bc2c55ad3f698	2022-07-28 16:02:16.86529+08
420	EJFY	ejfy	00907c42223416922bcb32e3e62479530383e432	2022-07-28 16:19:10.923974+08
421	GQQP	gqqp	1838485a923f287a500b24fc91c8f83f51409c90	2022-07-28 16:19:11.24312+08
426	VVGS	vvgs	ef8f1ced4931783019156448bb3df4e61d66fc3c	2022-07-28 16:24:30.308436+08
427	BSJJ	bsjj	7c3a8257774eda6232ec0aaea0040c33697b5307	2022-07-28 16:25:39.027267+08
428	WYYT	wyyt	603975ede1f0c7e40aa2a5ffd04201f4e05caf29	2022-07-28 17:02:16.646998+08
429	QNQB	qnqb	40df37faaa26f2ab6e440035225780b177dba29e	2022-07-28 17:02:17.411409+08
430	VFCQ	vfcq	646f1ef48b6364ae5d10b999de30f901b30aaa7c	2022-07-28 17:04:57.061145+08
438	HJTW	hjtw	b2492d491bee680fb3464a33707e8e22c297fa68	2022-07-28 20:26:21.558574+08
\.


--
-- Data for Name: django_content_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.django_content_type (id, app_label, model) FROM stdin;
1	auth	permission
2	auth	group
3	contenttypes	contenttype
4	sessions	session
5	system	users
6	system	dept
7	system	menu
8	system	whitelist
9	system	role
10	system	post
11	system	operationlog
12	system	loginlog
13	system	filelist
14	system	dicttype
15	system	dictdata
16	system	config
17	captcha	captchastore
18	system	user
19	system	notice
20	monitor	online
21	monitor	job
22	monitor	joblog
\.


--
-- Data for Name: django_migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.django_migrations (id, app, name, applied) FROM stdin;
1	contenttypes	0001_initial	2022-07-07 16:26:15.654975+08
2	contenttypes	0002_remove_content_type_name	2022-07-07 16:26:15.67293+08
3	auth	0001_initial	2022-07-07 16:26:15.730773+08
4	auth	0002_alter_permission_name_max_length	2022-07-07 16:26:15.737753+08
5	auth	0003_alter_user_email_max_length	2022-07-07 16:26:15.745735+08
6	auth	0004_alter_user_username_opts	2022-07-07 16:26:15.75371+08
7	auth	0005_alter_user_last_login_null	2022-07-07 16:26:15.762686+08
8	auth	0006_require_contenttypes_0002	2022-07-07 16:26:15.766676+08
9	auth	0007_alter_validators_add_error_messages	2022-07-07 16:26:15.77665+08
10	auth	0008_alter_user_username_max_length	2022-07-07 16:26:15.785233+08
11	auth	0009_alter_user_last_name_max_length	2022-07-07 16:26:15.794217+08
12	auth	0010_alter_group_name_max_length	2022-07-07 16:26:15.805322+08
13	auth	0011_update_proxy_permissions	2022-07-07 16:26:15.81306+08
14	auth	0012_alter_user_first_name_max_length	2022-07-07 16:26:15.819077+08
15	captcha	0001_initial	2022-07-07 16:26:15.834279+08
16	captcha	0002_alter_captchastore_id	2022-07-07 16:26:15.840189+08
17	sessions	0001_initial	2022-07-07 16:26:15.857547+08
18	system	0001_initial	2022-07-07 16:26:16.410438+08
19	system	0002_alter_menu_nest	2022-07-08 10:55:13.897807+08
20	system	0003_rename_visible_menu_hidden_rename_nest_menu_nesting	2022-07-08 11:14:12.779041+08
21	system	0004_alter_dicttype_status	2022-07-08 17:58:11.292088+08
22	system	0005_alter_dicttype_status	2022-07-08 18:07:13.942411+08
23	system	0006_alter_dictdata_options_alter_dicttype_options_and_more	2022-07-11 10:44:19.757598+08
24	system	0007_alter_dicttype_status	2022-07-11 11:12:28.094452+08
25	system	0008_alter_dictdata_options_alter_dicttype_options_and_more	2022-07-11 14:37:11.445773+08
26	system	0009_alter_config_options_remove_config_data_options_and_more	2022-07-11 15:16:08.714401+08
27	system	0010_alter_menu_status	2022-07-12 10:51:41.284741+08
28	system	0011_remove_menu_hidden_menu_visible_alter_menu_link	2022-07-12 11:01:02.365495+08
29	system	0012_remove_role_data_range_role_del_flag_and_more	2022-07-12 16:39:42.293005+08
30	system	0013_alter_dept_status_alter_dictdata_status_and_more	2022-07-12 16:39:42.473078+08
31	system	0014_alter_role_dept_alter_role_menu	2022-07-12 17:35:59.589193+08
32	system	0015_alter_menu_cache_alter_role_dept_alter_role_menu	2022-07-13 15:47:30.665458+08
33	system	0016_rename_dept_role_depts_rename_menu_role_menus_and_more	2022-07-13 17:57:31.986066+08
34	system	0017_rename_menus_role_menu_remove_role_depts_role_dept	2022-07-13 18:02:32.554555+08
35	system	0018_remove_role_menu_role_menus	2022-07-13 18:02:32.659597+08
36	system	0019_rename_menus_role_menu	2022-07-13 18:02:32.70436+08
37	system	0020_role_data_scope	2022-07-15 17:32:26.371293+08
38	system	0021_rename_name_users_nickname_alter_role_data_scope	2022-07-19 15:33:44.957909+08
39	system	0022_rename_nickname_users_name	2022-07-19 15:47:59.542383+08
40	system	0023_rename_dept_users_dept_id	2022-07-19 16:01:43.593097+08
41	system	0024_rename_dept_id_users_dept	2022-07-19 16:03:48.677213+08
42	system	0025_users_status	2022-07-19 18:15:03.845587+08
43	system	0026_alter_users_gender	2022-07-20 12:09:27.019747+08
44	system	0002_alter_filelist_options_alter_loginlog_options_and_more	2022-07-20 17:33:53.431065+08
45	system	0003_alter_filelist_options_alter_loginlog_options_and_more	2022-07-21 16:13:33.624113+08
46	system	0004_notice	2022-07-28 18:01:09.46471+08
47	system	0005_alter_filelist_options_alter_loginlog_options_and_more	2022-07-28 20:26:10.700216+08
48	monitor	0001_initial	2022-07-29 20:56:47.066025+08
49	monitor	0002_initial	2022-07-29 20:56:47.155785+08
50	monitor	0003_rename_creator_job_createby_and_more	2022-07-29 20:58:35.329293+08
51	system	0002_rename_creator_config_createby_and_more	2022-07-29 20:58:35.730223+08
52	monitor	0004_rename_modifier_job_updateby_and_more	2022-07-29 21:00:29.137026+08
53	system	0003_rename_modifier_config_updateby_and_more	2022-07-29 21:00:29.538957+08
54	monitor	0005_rename_updateby_job_modifier_and_more	2022-07-29 21:03:57.481761+08
55	system	0004_rename_updateby_config_modifier_and_more	2022-07-29 21:03:58.383352+08
56	monitor	0006_rename_modifier_job_updateby_and_more	2022-07-29 21:05:07.771941+08
57	system	0005_rename_modifier_config_updateby_and_more	2022-07-29 21:05:08.168876+08
58	monitor	0007_remove_job_desc_remove_online_desc	2022-07-30 09:20:14.445357+08
59	system	0006_remove_config_desc_remove_dept_desc_and_more	2022-07-30 09:20:14.819357+08
60	monitor	0008_online_status_alter_job_status	2022-07-30 09:23:54.814954+08
61	system	0007_config_status_filelist_status_loginlog_status_and_more	2022-07-30 09:23:54.960239+08
62	monitor	0009_job_params_job_searchvalue_online_params_and_more	2022-07-30 09:28:31.327081+08
63	system	0008_rename_search_config_searchvalue_and_more	2022-07-30 09:28:32.092943+08
64	monitor	0010_alter_job_createby_alter_online_createby	2022-07-30 10:11:43.221871+08
65	system	0009_alter_config_createby_alter_dept_createby_and_more	2022-07-30 10:11:43.548869+08
66	monitor	0011_alter_job_params_alter_online_params	2022-07-30 10:26:00.766513+08
67	monitor	0012_alter_job_params_alter_online_params	2022-07-30 10:26:00.821968+08
68	system	0010_alter_config_params_alter_dept_params_and_more	2022-07-30 10:26:01.291293+08
69	system	0011_alter_config_params_alter_dept_params_and_more	2022-07-30 10:26:01.615157+08
70	monitor	0013_alter_job_params_alter_online_params	2022-07-30 10:31:42.477842+08
71	system	0012_alter_config_params_alter_dept_params_and_more	2022-07-30 10:31:42.816202+08
72	monitor	0014_alter_job_params_alter_job_updateby_and_more	2022-07-30 10:41:36.365234+08
73	system	0013_alter_config_params_alter_config_updateby_and_more	2022-07-30 10:41:37.274306+08
74	monitor	0015_alter_job_options_rename_id_job_jobid_and_more	2022-07-30 15:02:54.660401+08
75	system	0014_alter_config_searchvalue_alter_dept_searchvalue_and_more	2022-07-30 15:02:55.115019+08
76	system	0002_rename_name_dept_deptname	2022-07-30 15:49:06.800028+08
77	monitor	0003_rename_loginlocation_online_location	2022-07-30 17:22:54.107901+08
78	monitor	0004_rename_jobname_job_name	2022-07-30 17:25:26.811269+08
79	monitor	0005_rename_jobgroup_job_group	2022-07-30 17:31:47.93182+08
80	monitor	0006_remove_job_name_joblog	2022-07-30 17:43:34.479226+08
81	monitor	0007_job_name	2022-07-30 17:48:24.300519+08
\.


--
-- Data for Name: django_session; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.django_session (session_key, session_data, expire_date) FROM stdin;
zi87zroc31xvnlmd8oatnoqgxz5smry1	.eJxVjDsOwyAQRO9CHSFYL7-UyUHQgtcC5SsDVZS7J5ZcJJruzZt5iUijlzgar7HO4ii0OPyyRPnC962gZ5Wj12uTO2vyPFp_3E678rcr1Mr2Zj1BoADOJA0cVMpM0zwxcUb0enEJvlGODVIwFhDYT2oJ1qGxjOL9AbnSNCU:1o9d4g:9wPc6F1jjszurEtmD1bqCKPkg4tpZnqo6JKxZyWVTV8	2022-07-22 09:46:30.916898+08
i29bcw6z3pfospztotmxqwdovrh3h2ql	.eJxVjDsOwyAQRO9CHSFYL7-UyUHQgtcC5SsDVZS7J5ZcJJruzZt5iUijlzgar7HO4ii0OPyyRPnC962gZ5Wj12uTO2vyPFp_3E678rcr1Mr2Zj1BoADOJA0cVMpM0zwxcUb0enEJvlGODVIwFhDYT2oJ1qGxjOL9AbnSNCU:1oAhsR:zpVsX4KBpn6f8HlAopDy7xiYOvSxitqDcI-dr4iXvRE	2022-07-25 09:06:19.728214+08
b86izrq7qoihmm4xj6ot64b27ndpsm69	.eJxVizsOwyAQBe9CHSFYL7-UyUHQgtcC5SsDVZS7x5FcJHrdvJmXiDR6iaPxGussjgLE4Zclyhe-fw96Vjl6vTa5sybPo_XH7bQrf12hVrZIW08QKIAzSQMHlTLTNE9MnBG9XlyCbcqxQQrGAgL7SS3BOjSWUbw_umI0Jg:1oGfuA:KmnbJ1uV89eEp7Ci4T0HZ6ZE2Xj4FZoR-bULc4Xl_S0	2022-08-10 20:12:46.664805+08
\.


--
-- Name: api_monitor_job_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_monitor_job_id_seq', 4, true);


--
-- Name: api_monitor_job_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_monitor_job_log_id_seq', 1, false);


--
-- Name: api_monitor_online_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_monitor_online_id_seq', 1, false);


--
-- Name: api_system_config_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_config_id_seq', 5, true);


--
-- Name: api_system_dept_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_dept_id_seq', 10, true);


--
-- Name: api_system_dict_data_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_dict_data_id_seq', 26, true);


--
-- Name: api_system_dict_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_dict_type_id_seq', 1, false);


--
-- Name: api_system_file_list_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_file_list_id_seq', 1, false);


--
-- Name: api_system_login_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_login_log_id_seq', 190, true);


--
-- Name: api_system_menu_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_menu_id_seq', 84, true);


--
-- Name: api_system_notice_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_notice_id_seq', 1, false);


--
-- Name: api_system_operation_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_operation_log_id_seq', 887, true);


--
-- Name: api_system_post_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_post_id_seq', 4, true);


--
-- Name: api_system_role_dept_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_role_dept_id_seq', 10, true);


--
-- Name: api_system_role_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_role_id_seq', 7, true);


--
-- Name: api_system_role_menus_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_role_menus_id_seq', 249, true);


--
-- Name: api_system_users_groups_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_users_groups_id_seq', 1, false);


--
-- Name: api_system_users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_users_id_seq', 1, true);


--
-- Name: api_system_users_post_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_users_post_id_seq', 1, true);


--
-- Name: api_system_users_role_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_users_role_id_seq', 15, true);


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

SELECT pg_catalog.setval('public.auth_permission_id_seq', 88, true);


--
-- Name: captcha_captchastore_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.captcha_captchastore_id_seq', 472, true);


--
-- Name: django_content_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.django_content_type_id_seq', 22, true);


--
-- Name: django_migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.django_migrations_id_seq', 81, true);


--
-- Name: api_monitor_job_log api_monitor_job_log_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_monitor_job_log
    ADD CONSTRAINT api_monitor_job_log_pkey PRIMARY KEY (id);


--
-- Name: api_monitor_job api_monitor_job_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_monitor_job
    ADD CONSTRAINT api_monitor_job_pkey PRIMARY KEY (id);


--
-- Name: api_monitor_online api_monitor_online_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_monitor_online
    ADD CONSTRAINT api_monitor_online_pkey PRIMARY KEY (id);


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
-- Name: api_system_role_menu api_system_role_menus_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_role_menu
    ADD CONSTRAINT api_system_role_menus_pkey PRIMARY KEY (id);


--
-- Name: api_system_role_menu api_system_role_menus_role_id_menu_id_3f34480e_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_role_menu
    ADD CONSTRAINT api_system_role_menus_role_id_menu_id_3f34480e_uniq UNIQUE (role_id, menu_id);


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
-- Name: api_monitor_job_creator_id_1a881ef2; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_monitor_job_creator_id_1a881ef2 ON public.api_monitor_job USING btree ("createBy_id");


--
-- Name: api_monitor_job_log_createBy_id_2739bf40; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "api_monitor_job_log_createBy_id_2739bf40" ON public.api_monitor_job_log USING btree ("createBy_id");


--
-- Name: api_monitor_job_log_job_id_46dab185; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_monitor_job_log_job_id_46dab185 ON public.api_monitor_job_log USING btree (job_id);


--
-- Name: api_monitor_online_creator_id_9354951f; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_monitor_online_creator_id_9354951f ON public.api_monitor_online USING btree ("createBy_id");


--
-- Name: api_system_config_creator_id_3c7e0b14; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_config_creator_id_3c7e0b14 ON public.api_system_config USING btree ("createBy_id");


--
-- Name: api_system_dept_creator_id_3c364b2b; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_dept_creator_id_3c364b2b ON public.api_system_dept USING btree ("createBy_id");


--
-- Name: api_system_dept_parent_id_481d8b21; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_dept_parent_id_481d8b21 ON public.api_system_dept USING btree (parent_id);


--
-- Name: api_system_dict_data_creator_id_972a87fc; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_dict_data_creator_id_972a87fc ON public.api_system_dict_data USING btree ("createBy_id");


--
-- Name: api_system_dict_type_creator_id_b5c3cded; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_dict_type_creator_id_b5c3cded ON public.api_system_dict_type USING btree ("createBy_id");


--
-- Name: api_system_file_list_creator_id_50196154; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_file_list_creator_id_50196154 ON public.api_system_file_list USING btree ("createBy_id");


--
-- Name: api_system_login_log_creator_id_1bebc108; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_login_log_creator_id_1bebc108 ON public.api_system_login_log USING btree ("createBy_id");


--
-- Name: api_system_menu_creator_id_99ad1ed1; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_menu_creator_id_99ad1ed1 ON public.api_system_menu USING btree ("createBy_id");


--
-- Name: api_system_menu_parent_id_5ac2b1cb; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_menu_parent_id_5ac2b1cb ON public.api_system_menu USING btree (parent_id);


--
-- Name: api_system_notice_creator_id_f2ee1acd; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_notice_creator_id_f2ee1acd ON public.api_system_notice USING btree ("createBy_id");


--
-- Name: api_system_operation_log_creator_id_6f90e27f; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_operation_log_creator_id_6f90e27f ON public.api_system_operation_log USING btree ("createBy_id");


--
-- Name: api_system_post_creator_id_8ec48242; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_post_creator_id_8ec48242 ON public.api_system_post USING btree ("createBy_id");


--
-- Name: api_system_role_creator_id_f437a604; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_role_creator_id_f437a604 ON public.api_system_role USING btree ("createBy_id");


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
-- Name: api_system_role_menus_menu_id_514ee249; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_role_menus_menu_id_514ee249 ON public.api_system_role_menu USING btree (menu_id);


--
-- Name: api_system_role_menus_role_id_52ed7a3b; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_role_menus_role_id_52ed7a3b ON public.api_system_role_menu USING btree (role_id);


--
-- Name: api_system_users_creator_id_0ac0e370; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_users_creator_id_0ac0e370 ON public.api_system_users USING btree ("createBy_id");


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

CREATE INDEX api_system_white_list_creator_id_a6f22bd8 ON public.api_system_white_list USING btree ("createBy_id");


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

