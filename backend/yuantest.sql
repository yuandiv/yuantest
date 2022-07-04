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
-- Name: api_system_button; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_button (
    id bigint NOT NULL,
    description character varying(255),
    modifier character varying(255),
    dept_belong_id character varying(255),
    update_time timestamp with time zone,
    create_time timestamp with time zone,
    name character varying(64) NOT NULL,
    value character varying(64) NOT NULL,
    creator_id bigint
);


ALTER TABLE public.api_system_button OWNER TO postgres;

--
-- Name: TABLE api_system_button; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_system_button IS '权限标识表';


--
-- Name: COLUMN api_system_button.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_button.id IS 'Id';


--
-- Name: COLUMN api_system_button.description; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_button.description IS '描述';


--
-- Name: COLUMN api_system_button.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_button.modifier IS '修改人';


--
-- Name: COLUMN api_system_button.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_button.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_button.update_time; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_button.update_time IS '修改时间';


--
-- Name: COLUMN api_system_button.create_time; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_button.create_time IS '创建时间';


--
-- Name: COLUMN api_system_button.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_button.name IS '权限名称';


--
-- Name: COLUMN api_system_button.value; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_button.value IS '权限值';


--
-- Name: COLUMN api_system_button.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_button.creator_id IS '创建人';


--
-- Name: api_system_button_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_system_button_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_system_button_id_seq OWNER TO postgres;

--
-- Name: api_system_button_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_system_button_id_seq OWNED BY public.api_system_button.id;


--
-- Name: api_system_config; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_config (
    id bigint NOT NULL,
    description character varying(255),
    modifier character varying(255),
    dept_belong_id character varying(255),
    update_time timestamp with time zone,
    create_time timestamp with time zone,
    title character varying(50) NOT NULL,
    key character varying(20) NOT NULL,
    value jsonb,
    sort integer NOT NULL,
    status boolean NOT NULL,
    data_options jsonb,
    form_item_type integer NOT NULL,
    rule jsonb,
    placeholder character varying(50),
    setting jsonb,
    creator_id bigint,
    parent_id bigint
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
-- Name: COLUMN api_system_config.description; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.description IS '描述';


--
-- Name: COLUMN api_system_config.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.modifier IS '修改人';


--
-- Name: COLUMN api_system_config.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_config.update_time; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.update_time IS '修改时间';


--
-- Name: COLUMN api_system_config.create_time; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.create_time IS '创建时间';


--
-- Name: COLUMN api_system_config.title; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.title IS '标题';


--
-- Name: COLUMN api_system_config.key; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.key IS '键';


--
-- Name: COLUMN api_system_config.value; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.value IS '值';


--
-- Name: COLUMN api_system_config.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.sort IS '排序';


--
-- Name: COLUMN api_system_config.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.status IS '启用状态';


--
-- Name: COLUMN api_system_config.data_options; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.data_options IS '数据options';


--
-- Name: COLUMN api_system_config.form_item_type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.form_item_type IS '表单类型';


--
-- Name: COLUMN api_system_config.rule; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.rule IS '校验规则';


--
-- Name: COLUMN api_system_config.placeholder; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.placeholder IS '提示信息';


--
-- Name: COLUMN api_system_config.setting; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.setting IS '配置';


--
-- Name: COLUMN api_system_config.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.creator_id IS '创建人';


--
-- Name: COLUMN api_system_config.parent_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config.parent_id IS '父级';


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
    description character varying(255),
    modifier character varying(255),
    dept_belong_id character varying(255),
    update_time timestamp with time zone,
    create_time timestamp with time zone,
    name character varying(64) NOT NULL,
    sort integer NOT NULL,
    owner character varying(32),
    phone character varying(32),
    email character varying(32),
    status character varying(32),
    creator_id bigint,
    parent_id bigint,
    ancestors character varying(100),
    params character varying(100),
    remark text,
    search character varying(100)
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
-- Name: COLUMN api_system_dept.description; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept.description IS '描述';


--
-- Name: COLUMN api_system_dept.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept.modifier IS '修改人';


--
-- Name: COLUMN api_system_dept.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_dept.update_time; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept.update_time IS '修改时间';


--
-- Name: COLUMN api_system_dept.create_time; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept.create_time IS '创建时间';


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

COMMENT ON COLUMN public.api_system_dept.status IS '部门状态';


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
    description character varying(255),
    modifier character varying(255),
    dept_belong_id character varying(255),
    update_time timestamp with time zone,
    create_time timestamp with time zone,
    css character varying(100),
    "default" boolean,
    code integer,
    label character varying(100),
    sort character varying(100),
    value character varying(100),
    "isDefault" character varying(100),
    classes character varying(100),
    remark character varying(2000),
    creator_id bigint,
    type character varying(100) NOT NULL,
    status character varying(100)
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
-- Name: COLUMN api_system_dict_data.description; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data.description IS '描述';


--
-- Name: COLUMN api_system_dict_data.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data.modifier IS '修改人';


--
-- Name: COLUMN api_system_dict_data.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_dict_data.update_time; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data.update_time IS '修改时间';


--
-- Name: COLUMN api_system_dict_data.create_time; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data.create_time IS '创建时间';


--
-- Name: COLUMN api_system_dict_data.css; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data.css IS 'CSS';


--
-- Name: COLUMN api_system_dict_data."default"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data."default" IS '默认状态';


--
-- Name: COLUMN api_system_dict_data.code; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data.code IS '代码';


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

COMMENT ON COLUMN public.api_system_dict_data.remark IS '备注';


--
-- Name: COLUMN api_system_dict_data.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data.creator_id IS '创建人';


--
-- Name: COLUMN api_system_dict_data.type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data.type IS '类型';


--
-- Name: COLUMN api_system_dict_data.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data.status IS '状态';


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
    description character varying(255),
    modifier character varying(255),
    dept_belong_id character varying(255),
    update_time timestamp with time zone,
    create_time timestamp with time zone,
    name character varying(100),
    type character varying(100) NOT NULL,
    params character varying(100),
    remark character varying(2000),
    search character varying(100),
    status character varying(100),
    sort integer,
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
-- Name: COLUMN api_system_dict_type.description; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type.description IS '描述';


--
-- Name: COLUMN api_system_dict_type.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type.modifier IS '修改人';


--
-- Name: COLUMN api_system_dict_type.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_dict_type.update_time; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type.update_time IS '修改时间';


--
-- Name: COLUMN api_system_dict_type.create_time; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type.create_time IS '创建时间';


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

COMMENT ON COLUMN public.api_system_dict_type.remark IS '备注';


--
-- Name: COLUMN api_system_dict_type.search; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type.search IS '查询';


--
-- Name: COLUMN api_system_dict_type.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type.status IS '状态';


--
-- Name: COLUMN api_system_dict_type.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type.sort IS '排序';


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
    description character varying(255),
    modifier character varying(255),
    dept_belong_id character varying(255),
    update_time timestamp with time zone,
    create_time timestamp with time zone,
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
-- Name: COLUMN api_system_file_list.description; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_file_list.description IS '描述';


--
-- Name: COLUMN api_system_file_list.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_file_list.modifier IS '修改人';


--
-- Name: COLUMN api_system_file_list.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_file_list.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_file_list.update_time; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_file_list.update_time IS '修改时间';


--
-- Name: COLUMN api_system_file_list.create_time; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_file_list.create_time IS '创建时间';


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
    description character varying(255),
    modifier character varying(255),
    dept_belong_id character varying(255),
    update_time timestamp with time zone,
    create_time timestamp with time zone,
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
-- Name: COLUMN api_system_login_log.description; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log.description IS '描述';


--
-- Name: COLUMN api_system_login_log.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log.modifier IS '修改人';


--
-- Name: COLUMN api_system_login_log.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_login_log.update_time; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log.update_time IS '修改时间';


--
-- Name: COLUMN api_system_login_log.create_time; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log.create_time IS '创建时间';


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
    description character varying(255),
    modifier character varying(255),
    dept_belong_id character varying(255),
    update_time timestamp with time zone,
    create_time timestamp with time zone,
    icon character varying(64),
    name character varying(64) NOT NULL,
    sort integer,
    is_link boolean NOT NULL,
    is_catalog boolean NOT NULL,
    web_path character varying(128),
    component character varying(128),
    component_name character varying(50),
    status boolean NOT NULL,
    cache boolean NOT NULL,
    visible boolean NOT NULL,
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
-- Name: COLUMN api_system_menu.description; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.description IS '描述';


--
-- Name: COLUMN api_system_menu.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.modifier IS '修改人';


--
-- Name: COLUMN api_system_menu.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_menu.update_time; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.update_time IS '修改时间';


--
-- Name: COLUMN api_system_menu.create_time; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.create_time IS '创建时间';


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
-- Name: COLUMN api_system_menu.is_link; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.is_link IS '是否外链';


--
-- Name: COLUMN api_system_menu.is_catalog; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.is_catalog IS '是否目录';


--
-- Name: COLUMN api_system_menu.web_path; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.web_path IS '路由地址';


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

COMMENT ON COLUMN public.api_system_menu.status IS '菜单状态';


--
-- Name: COLUMN api_system_menu.cache; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.cache IS '是否页面缓存';


--
-- Name: COLUMN api_system_menu.visible; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.visible IS '侧边栏中是否显示';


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
-- Name: api_system_operation_log; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_operation_log (
    id bigint NOT NULL,
    description character varying(255),
    modifier character varying(255),
    dept_belong_id character varying(255),
    update_time timestamp with time zone,
    create_time timestamp with time zone,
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
    status boolean NOT NULL,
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
-- Name: COLUMN api_system_operation_log.description; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log.description IS '描述';


--
-- Name: COLUMN api_system_operation_log.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log.modifier IS '修改人';


--
-- Name: COLUMN api_system_operation_log.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_operation_log.update_time; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log.update_time IS '修改时间';


--
-- Name: COLUMN api_system_operation_log.create_time; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log.create_time IS '创建时间';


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

COMMENT ON COLUMN public.api_system_operation_log.status IS '响应状态';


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
    description character varying(255),
    modifier character varying(255),
    dept_belong_id character varying(255),
    update_time timestamp with time zone,
    create_time timestamp with time zone,
    name character varying(64) NOT NULL,
    code character varying(32) NOT NULL,
    sort integer NOT NULL,
    status integer NOT NULL,
    creator_id bigint,
    remark text,
    search character varying(32)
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
-- Name: COLUMN api_system_post.description; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post.description IS '描述';


--
-- Name: COLUMN api_system_post.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post.modifier IS '修改人';


--
-- Name: COLUMN api_system_post.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_post.update_time; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post.update_time IS '修改时间';


--
-- Name: COLUMN api_system_post.create_time; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post.create_time IS '创建时间';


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

COMMENT ON COLUMN public.api_system_post.status IS '岗位状态';


--
-- Name: COLUMN api_system_post.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post.creator_id IS '创建人';


--
-- Name: COLUMN api_system_post.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post.remark IS '备注';


--
-- Name: COLUMN api_system_post.search; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post.search IS '查询';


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
    description character varying(255),
    modifier character varying(255),
    dept_belong_id character varying(255),
    update_time timestamp with time zone,
    create_time timestamp with time zone,
    name character varying(64) NOT NULL,
    key character varying(64) NOT NULL,
    sort integer NOT NULL,
    status character varying(64) NOT NULL,
    admin boolean NOT NULL,
    data_range integer NOT NULL,
    remark text,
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
-- Name: COLUMN api_system_role.description; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.description IS '描述';


--
-- Name: COLUMN api_system_role.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.modifier IS '修改人';


--
-- Name: COLUMN api_system_role.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_role.update_time; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.update_time IS '修改时间';


--
-- Name: COLUMN api_system_role.create_time; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.create_time IS '创建时间';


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

COMMENT ON COLUMN public.api_system_role.status IS '角色状态';


--
-- Name: COLUMN api_system_role.admin; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.admin IS '是否为admin';


--
-- Name: COLUMN api_system_role.data_range; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.data_range IS '数据权限范围';


--
-- Name: COLUMN api_system_role.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role.remark IS '备注';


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
-- Name: api_system_router; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_router (
    id bigint NOT NULL,
    "alwaysShow" boolean,
    hidden boolean NOT NULL,
    component character varying(64) NOT NULL,
    name character varying(64) NOT NULL,
    path character varying(64) NOT NULL,
    redirect character varying(64),
    parent integer,
    icon character varying(64) NOT NULL,
    link character varying(64),
    "noCache" boolean NOT NULL,
    title character varying(64) NOT NULL,
    sort integer
);


ALTER TABLE public.api_system_router OWNER TO postgres;

--
-- Name: TABLE api_system_router; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.api_system_router IS '路由表';


--
-- Name: COLUMN api_system_router.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_router.id IS 'Id';


--
-- Name: COLUMN api_system_router."alwaysShow"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_router."alwaysShow" IS '是否一直展示';


--
-- Name: COLUMN api_system_router.hidden; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_router.hidden IS '是否隐藏';


--
-- Name: COLUMN api_system_router.component; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_router.component IS '组件信息';


--
-- Name: COLUMN api_system_router.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_router.name IS '路由名称';


--
-- Name: COLUMN api_system_router.path; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_router.path IS '路由地址';


--
-- Name: COLUMN api_system_router.redirect; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_router.redirect IS '重定向信息';


--
-- Name: COLUMN api_system_router.parent; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_router.parent IS '上级菜单';


--
-- Name: COLUMN api_system_router.icon; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_router.icon IS '菜单图标';


--
-- Name: COLUMN api_system_router.link; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_router.link IS '菜单链接';


--
-- Name: COLUMN api_system_router."noCache"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_router."noCache" IS '缓存设置';


--
-- Name: COLUMN api_system_router.title; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_router.title IS '菜单名称';


--
-- Name: COLUMN api_system_router.sort; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_router.sort IS '显示排序';


--
-- Name: api_system_router_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_system_router_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_system_router_id_seq OWNER TO postgres;

--
-- Name: api_system_router_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_system_router_id_seq OWNED BY public.api_system_router.id;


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
    description character varying(255),
    modifier character varying(255),
    update_time timestamp with time zone,
    create_time timestamp with time zone,
    username character varying(150) NOT NULL,
    email character varying(255),
    mobile character varying(255),
    avatar character varying(255),
    name character varying(40) NOT NULL,
    creator_id bigint,
    dept_id bigint,
    dept_belong_id character varying(255),
    remark text,
    sex integer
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
-- Name: COLUMN api_system_users.description; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.description IS '描述';


--
-- Name: COLUMN api_system_users.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.modifier IS '修改人';


--
-- Name: COLUMN api_system_users.update_time; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.update_time IS '修改时间';


--
-- Name: COLUMN api_system_users.create_time; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.create_time IS '创建时间';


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
-- Name: COLUMN api_system_users.creator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.creator_id IS '创建人';


--
-- Name: COLUMN api_system_users.dept_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.dept_id IS '关联部门';


--
-- Name: COLUMN api_system_users.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_users.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.remark IS '备注';


--
-- Name: COLUMN api_system_users.sex; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.sex IS '性别';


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
    description character varying(255),
    modifier character varying(255),
    dept_belong_id character varying(255),
    update_time timestamp with time zone,
    create_time timestamp with time zone,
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
-- Name: COLUMN api_system_white_list.description; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_white_list.description IS '描述';


--
-- Name: COLUMN api_system_white_list.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_white_list.modifier IS '修改人';


--
-- Name: COLUMN api_system_white_list.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_white_list.dept_belong_id IS '数据归属部门';


--
-- Name: COLUMN api_system_white_list.update_time; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_white_list.update_time IS '修改时间';


--
-- Name: COLUMN api_system_white_list.create_time; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_white_list.create_time IS '创建时间';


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
-- Name: api_system_button id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_button ALTER COLUMN id SET DEFAULT nextval('public.api_system_button_id_seq'::regclass);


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
-- Name: api_system_router id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_router ALTER COLUMN id SET DEFAULT nextval('public.api_system_router_id_seq'::regclass);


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
-- Data for Name: api_system_button; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_button (id, description, modifier, dept_belong_id, update_time, create_time, name, value, creator_id) FROM stdin;
1	\N	1	1	2022-06-10 15:08:45.300499+08	2022-06-10 15:08:45.300499+08	新增	Create	1
2	\N	1	1	2022-06-10 15:08:45.304623+08	2022-06-10 15:08:45.304623+08	编辑	Update	1
3	\N	1	1	2022-06-10 15:08:45.307423+08	2022-06-10 15:08:45.307423+08	删除	Delete	1
4		1	1	2022-06-10 15:08:45.309759+08	2022-06-10 15:08:45.309759+08	详情	Retrieve	1
5	\N	1	1	2022-06-10 15:08:45.312021+08	2022-06-10 15:08:45.312021+08	查询	Search	1
6	\N	1	1	2022-06-10 15:08:45.314239+08	2022-06-10 15:08:45.314239+08	保存	Save	1
7	\N	1	1	2022-06-10 15:08:45.316191+08	2022-06-10 15:08:45.316191+08	导入	Import	1
8	\N	1	1	2022-06-10 15:08:45.318454+08	2022-06-10 15:08:45.318454+08	导出	Export	1
9	\N	1	1	2022-06-10 15:08:45.321449+08	2022-06-10 15:08:45.321449+08	重置密码	ResetPwd	1
\.


--
-- Data for Name: api_system_config; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_config (id, description, modifier, dept_belong_id, update_time, create_time, title, key, value, sort, status, data_options, form_item_type, rule, placeholder, setting, creator_id, parent_id) FROM stdin;
\.


--
-- Data for Name: api_system_dept; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_dept (id, description, modifier, dept_belong_id, update_time, create_time, name, sort, owner, phone, email, status, creator_id, parent_id, ancestors, params, remark, search) FROM stdin;
1	\N	\N	\N	\N	\N	若依科技	1	\N	15888888888	ry@qq.com	0	1	0	0	\N	\N	\N
2	\N	\N	\N	\N	\N	深圳总公司	2	\N	15888888888	ry@qq.com	0	1	1	0,100	\N	\N	\N
4	\N	\N	\N	\N	\N	研发部门	4	\N	15888888888	ry@qq.com	0	1	2	0,100,101	\N	\N	\N
5	\N	1	5	2022-07-04 18:39:27.267012+08	2022-06-27 15:47:00.256944+08	测试部	0	\N	\N	\N	0	1	1	\N	\N	\N	\N
\.


--
-- Data for Name: api_system_dict_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_dict_data (id, description, modifier, dept_belong_id, update_time, create_time, css, "default", code, label, sort, value, "isDefault", classes, remark, creator_id, type, status) FROM stdin;
3	\N	\N	\N	\N	\N	\N	f	3	未知	3	2	N	\N	性别未知	1	sys_user_sex	0
4	\N	\N	\N	\N	\N	\N	t	4	显示	1	0	Y	primary	显示菜单	1	sys_show_hide	0
5	\N	\N	\N	\N	\N	\N	f	5	隐藏	2	1	N	danger	隐藏菜单	1	sys_show_hide	0
6	\N	\N	\N	\N	\N	\N	\N	6	正常	1	0	Y	primary	正常状态	1	sys_normal_disable	0
7	\N	\N	\N	\N	\N	\N	\N	7	停用	2	1	N	danger	停用状态	1	sys_normal_disable	0
1	\N	\N	\N	\N	\N	\N	t	1	男	1	0	Y	\N	性别男	1	sys_user_sex	0
2	\N	\N	\N	\N	\N	\N	f	2	女	2	1	N	\N	性别女	1	sys_user_sex	0
\.


--
-- Data for Name: api_system_dict_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_dict_type (id, description, modifier, dept_belong_id, update_time, create_time, name, type, params, remark, search, status, sort, creator_id) FROM stdin;
1	\N	\N	\N	\N	\N	用户性别	sys_user_sex	\N	用户性别列表	\N	0	\N	1
2	\N	\N	\N	\N	\N	菜单状态	sys_show_hide	\N	菜单状态列表	\N	0	\N	1
3	\N	\N	\N	\N	\N	系统开关	sys_normal_disable	\N	系统开关列表	\N	0	\N	1
4	\N	\N	\N	\N	\N	任务状态	sys_job_status	\N	任务状态列表	\N	0	\N	1
5	\N	\N	\N	\N	\N	任务分组	sys_job_group	\N	任务分组列表	\N	0	\N	1
6	\N	\N	\N	\N	\N	系统是否	sys_yes_no	\N	系统是否列表	\N	0	\N	1
7	\N	\N	\N	\N	\N	通知类型	sys_notice_type	\N	通知类型列表	\N	0	\N	1
8	\N	\N	\N	\N	\N	通知状态	sys_notice_status	\N	通知状态列表	\N	0	\N	1
9	\N	\N	\N	\N	\N	操作类型	sys_oper_type	\N	操作类型列表	\N	0	\N	1
10	\N	1	1	2022-06-24 15:26:41.754662+08	2022-06-23 10:31:51.150555+08	操作类型	sys_oper_type	\N	操作类型列表	\N	0	1	1
13	\N	1	1	2022-07-04 17:20:06.996703+08	2022-06-24 15:29:48.22627+08	ab	a	\N	asssssfdsfs	\N	0	1	1
\.


--
-- Data for Name: api_system_file_list; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_file_list (id, description, modifier, dept_belong_id, update_time, create_time, name, url, md5sum, creator_id) FROM stdin;
\.


--
-- Data for Name: api_system_login_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_login_log (id, description, modifier, dept_belong_id, update_time, create_time, username, ip, agent, browser, os, continent, country, province, city, district, isp, area_code, country_english, country_code, longitude, latitude, login_type, creator_id) FROM stdin;
\.


--
-- Data for Name: api_system_menu; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_menu (id, description, modifier, dept_belong_id, update_time, create_time, icon, name, sort, is_link, is_catalog, web_path, component, component_name, status, cache, visible, creator_id, parent_id) FROM stdin;
1		1		2022-06-10 15:08:45.327333+08	2022-06-10 15:08:45.327333+08	navicon	菜单管理	1	f	f	/menu	system/menu	menu	t	f	t	1	2
2		1	1	2022-06-10 15:08:45.331021+08	2022-06-10 15:08:45.331021+08	cog	系统管理	1	f	t				t	f	t	1	\N
3		1		2022-06-10 15:08:45.333481+08	2022-06-10 15:08:45.333481+08	users	用户管理	6	f	f	/user	system/user/index	user	t	f	t	1	2
4		1		2022-06-10 15:08:45.335512+08	2022-06-10 15:08:45.335512+08	address-book	角色管理	4	f	f	/role	system/role/index	role	t	f	t	1	2
5		1	1	2022-06-10 15:08:45.339501+08	2022-06-10 15:08:45.339501+08	bank	部门管理	3	f	f	/dept	system/dept/index	dept	t	f	t	1	2
7		1		2022-06-10 15:08:45.342342+08	2022-06-10 15:08:45.342342+08	dot-circle-o	菜单按钮	2	f	f	/menuButton	system/menuButton/index	menuButton	t	f	f	1	2
8		1		2022-06-10 15:08:45.34482+08	2022-06-10 15:08:45.34482+08	bullseye	按钮管理	2	f	f	/button	system/button/index	button	t	f	f	1	2
9		1		2022-06-10 15:08:45.347424+08	2022-06-10 15:08:45.347424+08	compass	接口白名单	7	f	f	/WhiteList	system/white_list/index	white_list	t	f	t	1	2
10		1		2022-06-10 15:08:45.349909+08	2022-06-10 15:08:45.349909+08	book	字典管理	1	f	f	/dictionary	system/dictionary/index	dictionary	t	f	t	1	17
11		1		2022-06-10 15:08:45.352474+08	2022-06-10 15:08:45.352474+08	map	地区管理	2	f	f	/areas	system/areas/index	areas	t	f	t	1	17
13		1		2022-06-10 15:08:45.354987+08	2022-06-10 15:08:45.354987+08	file-text-o	附件管理	3	f	f	/file	system/fileList/index	file	t	f	t	1	17
15		1	1	2022-06-10 15:08:45.357461+08	2022-06-10 15:08:45.357461+08	book	日志管理	3	f	t				t	f	t	1	\N
16		1		2022-06-10 15:08:45.3599+08	2022-06-10 15:08:45.3599+08	file-code-o	操作日志	2	f	f	/operationLog	system/log/operationLog/index	operationLog	t	f	t	1	15
17		1	1	2022-06-10 15:08:45.362418+08	2022-06-10 15:08:45.362418+08	cogs	常规配置	2	f	t				t	f	t	1	\N
18		1	1	2022-06-10 15:08:45.364848+08	2022-06-10 15:08:45.364848+08	external-link	api官网	4	t	f	https://django-vue-admin.com			t	f	t	1	\N
19		1	1	2022-06-10 15:08:45.368873+08	2022-06-10 15:08:45.368873+08	bug	前端错误日志	4	f	f	/frontendLog	system/log/frontendLog/index	frontendLog	t	f	t	1	15
20		1	1	2022-06-10 15:08:45.371012+08	2022-06-10 15:08:45.371012+08	file-text	登录日志	1	f	f	/loginLog	system/log/loginLog/index	loginLog	t	f	t	1	15
\.


--
-- Data for Name: api_system_operation_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_operation_log (id, description, modifier, dept_belong_id, update_time, create_time, request_modular, request_path, request_body, request_method, request_msg, request_ip, request_browser, response_code, request_os, json_result, status, creator_id) FROM stdin;
1	\N	\N	\N	2022-06-10 15:11:38.613002+08	2022-06-10 15:11:37.994335+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '10', 'id': 1}	POST	\N	127.0.0.1	Edge 101.0.1210	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
2	\N	\N	\N	2022-06-13 09:27:33.145086+08	2022-06-13 09:27:31.996114+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '14', 'id': 3}	POST	\N	127.0.0.1	Edge 101.0.1210	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
3	\N	\N	\N	2022-06-13 09:55:10.707151+08	2022-06-13 09:55:10.051646+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '10', 'id': 4}	POST	\N	127.0.0.1	Edge 101.0.1210	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
4	\N	\N	\N	2022-06-13 13:50:52.278174+08	2022-06-13 13:50:52.260854+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '7', 'id': 6}	POST	\N	127.0.0.1	Edge 101.0.1210	500	Windows 10	{'code': 500, 'msg': '图片验证码错误'}	f	\N
5	\N	\N	\N	2022-06-13 13:50:58.18739+08	2022-06-13 13:50:57.623175+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '4', 'id': 7}	POST	\N	127.0.0.1	Edge 101.0.1210	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
6	\N	\N	\N	2022-06-13 18:20:07.262161+08	2022-06-13 18:20:06.542762+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '9', 'id': 8}	POST	\N	127.0.0.1	Edge 101.0.1210	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
7	\N	\N	\N	2022-06-14 09:30:56.219306+08	2022-06-14 09:30:55.5435+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '4', 'id': 9}	POST	\N	127.0.0.1	Edge 101.0.1210	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
8	\N	\N	1	2022-06-14 10:18:44.105086+08	2022-06-14 10:18:44.105086+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 101.0.1210	200	Windows 10	{'code': 200, 'msg': '注销成功'}	f	1
9	\N	\N	1	2022-06-14 10:19:21.538125+08	2022-06-14 10:19:21.539123+08	\N	/system/api_login	{'next': '/', 'csrfmiddlewaretoken': 'pEkB7B1iZHIVVHe1euLmH6qZq5SNCk9dl7us9cy0Y4hf3oiV1QPtq6tBHOZoeLzE', 'username': 'superadmin', 'password': '***********'}	POST	\N	127.0.0.1	Edge 101.0.1210	\N	Windows 10	{'code': None, 'msg': None}	f	1
10	\N	\N	\N	2022-06-14 10:23:58.554659+08	2022-06-14 10:23:57.994502+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '1', 'id': 11}	POST	\N	127.0.0.1	Edge 101.0.1210	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
11	\N	\N	\N	2022-06-16 15:50:07.288381+08	2022-06-16 15:50:06.666877+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '30', 'id': 13}	POST	\N	127.0.0.1	Edge 101.0.1210	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
12	\N	\N	\N	2022-06-16 16:21:57.348577+08	2022-06-16 16:21:56.768252+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '0', 'id': 15}	POST	\N	127.0.0.1	Edge 101.0.1210	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
13	\N	\N	\N	2022-06-16 17:40:44.347707+08	2022-06-16 17:40:43.706148+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '0', 'id': 17}	POST	\N	127.0.0.1	Edge 101.0.1210	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
14	\N	\N	\N	2022-06-16 17:41:55.355774+08	2022-06-16 17:41:54.764634+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '2', 'id': 18}	POST	\N	127.0.0.1	Edge 101.0.1210	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
15	\N	\N	\N	2022-06-16 17:44:55.706461+08	2022-06-16 17:44:55.134727+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '8', 'id': 19}	POST	\N	127.0.0.1	Edge 101.0.1210	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
16	\N	\N	\N	2022-06-16 17:45:26.317134+08	2022-06-16 17:45:25.747232+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '1', 'id': 20}	POST	\N	127.0.0.1	Edge 101.0.1210	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
17	\N	\N	\N	2022-06-16 17:48:54.277868+08	2022-06-16 17:48:53.631926+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '21', 'id': 22}	POST	\N	127.0.0.1	Edge 101.0.1210	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
18	\N	\N	\N	2022-06-16 17:53:45.641448+08	2022-06-16 17:53:45.047402+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '6', 'id': 23}	POST	\N	127.0.0.1	Chrome 102.0.0	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
19	\N	\N	1	2022-06-16 18:10:32.391295+08	2022-06-16 18:03:27.282723+08	字典类型表	/api-auth/login/	{'csrfmiddlewaretoken': 'frHRk8hSQorGPSv2MJlAvNcrSH3YsiUoSzKyAnJ26ZKiW5cKEyLacFw8Aee8VKWs', 'next': '/system/dict/type/', 'username': 'superadmin', 'password': '***********', 'submit': 'Log in'}	POST	\N	127.0.0.1	Edge 101.0.1210	\N	Windows 10	{'code': None, 'msg': None}	f	1
20	\N	\N	\N	2022-06-17 16:17:18.982981+08	2022-06-17 16:17:18.383755+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '8', 'id': 24}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
21	\N	\N	\N	2022-06-17 16:34:15.965661+08	2022-06-17 16:34:15.392871+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '2', 'id': 25}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
22	\N	\N	\N	2022-06-17 16:42:38.421997+08	2022-06-17 16:42:37.788305+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '35', 'id': 27}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
23	\N	\N	1	2022-06-17 17:00:11.647636+08	2022-06-17 17:00:11.647636+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '注销成功'}	f	1
24	\N	\N	\N	2022-06-17 17:00:23.142837+08	2022-06-17 17:00:22.478124+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '3', 'id': 28}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
25	\N	\N	\N	2022-06-20 08:14:23.086105+08	2022-06-20 08:14:22.457632+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '16', 'id': 30}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
26	\N	\N	\N	2022-06-20 08:22:44.953949+08	2022-06-20 08:22:44.369013+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '6', 'id': 31}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
27	\N	\N	1	2022-06-20 08:51:47.28419+08	2022-06-20 08:51:47.28419+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '注销成功'}	f	1
28	\N	\N	\N	2022-06-20 08:59:16.98811+08	2022-06-20 08:59:16.40962+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '8', 'id': 34}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
29	\N	\N	\N	2022-06-20 09:15:24.857886+08	2022-06-20 09:15:24.857886+08		\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
30	\N	\N	\N	2022-06-20 09:16:39.98617+08	2022-06-20 09:16:39.98617+08		\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
31	\N	\N	\N	2022-06-20 09:17:30.733324+08	2022-06-20 09:17:30.733324+08		\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
32	\N	\N	\N	2022-06-20 09:23:34.972958+08	2022-06-20 09:23:34.972958+08		\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
33	\N	\N	\N	2022-06-20 09:37:49.710832+08	2022-06-20 09:37:49.710832+08		\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
34	\N	\N	\N	2022-06-20 09:38:58.546088+08	2022-06-20 09:38:58.546088+08		\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
35	\N	\N	\N	2022-06-20 09:40:02.963088+08	2022-06-20 09:40:02.385553+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '48', 'id': 47}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': None}	f	\N
36	\N	\N	1	2022-06-20 09:44:08.242367+08	2022-06-20 09:44:08.242367+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '注销成功'}	f	1
37	\N	\N	\N	2022-06-20 09:44:15.104937+08	2022-06-20 09:44:15.104937+08		\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
38	\N	\N	\N	2022-06-20 09:46:20.46974+08	2022-06-20 09:46:20.46974+08		\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
39	\N	\N	\N	2022-06-20 09:50:35.101784+08	2022-06-20 09:50:34.477014+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '4', 'id': 52}	POST	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': '.validate() should return the validated data'}	f	\N
40	\N	\N	\N	2022-06-20 09:52:12.273698+08	2022-06-20 09:52:12.273698+08		\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
41	\N	\N	\N	2022-06-20 09:53:06.319702+08	2022-06-20 09:53:05.723526+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '5', 'id': 56}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
42	\N	\N	\N	2022-06-20 11:55:39.391549+08	2022-06-20 11:55:38.753557+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '9', 'id': 57}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
43	\N	\N	\N	2022-06-20 17:14:49.627691+08	2022-06-20 17:14:49.056108+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '14', 'id': 60}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
44	\N	\N	\N	2022-06-21 09:32:47.794295+08	2022-06-21 09:32:47.220355+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '1', 'id': 63}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
45	\N	\N	\N	2022-06-21 14:01:23.394632+08	2022-06-21 14:01:22.797459+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '18', 'id': 65}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
178	\N	\N	1	2022-07-04 18:40:02.713268+08	2022-07-04 18:40:02.63348+08	部门表	/system/dept/3/	{}	DELETE	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '删除成功'}	f	1
46	\N	\N	1	2022-06-21 14:35:50.062496+08	2022-06-21 14:35:49.923819+08	字典类型表	/system/dict/type/	{'csrfmiddlewaretoken': 'UCb2XItYDIbd8sCBBZkrNX9uhw2bfiahBbohqHFBnZsgezuw9vI2YuEh55qd0KXz', 'update_datetime': '', 'description': '', 'modifier': '', 'dept_belong_id': '', 'dictName': '', 'dictType': '', 'params': '', 'remark': '', 'searchValue': '', 'status': '', 'sort': '', 'creator': ''}	POST	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': {'dictType': [ErrorDetail(string='该字段不能为空。', code='blank')]}}	f	1
47	\N	\N	1	2022-06-21 14:36:19.874453+08	2022-06-21 14:36:19.584241+08	字典类型表	/system/dict/type/	{'csrfmiddlewaretoken': 'KjdFc5RpdUm1KFEYOAUPRT02FJh5MiW1rSqUF432XbD4QMwTm6iq2qvPtiF7xKJj', 'update_datetime': '', 'description': '', 'modifier': '', 'dept_belong_id': '', 'dictName': '', 'dictType': '测试', 'params': '', 'remark': '', 'searchValue': '', 'status': '', 'sort': '', 'creator': ''}	POST	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dict_type_pkey"\\nDETAIL:  键值"(id)=(1)" 已经存在\\n'}	f	1
48	\N	\N	\N	2022-06-21 16:07:26.431408+08	2022-06-21 16:07:25.846626+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '3', 'id': 66}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
49	\N	\N	\N	2022-06-21 18:32:45.60649+08	2022-06-21 18:32:44.914341+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '1', 'id': 67}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
50	\N	\N	\N	2022-06-22 09:18:45.829559+08	2022-06-22 09:18:45.057074+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '2', 'id': 69}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
51	\N	\N	\N	2022-06-22 11:45:13.905835+08	2022-06-22 11:45:13.281427+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '3', 'id': 70}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
52	\N	\N	1	2022-06-22 11:46:02.770937+08	2022-06-22 11:46:02.75148+08	字典类型表	/system/dict/type/	{'id': 1, 'modifier_name': None, 'creator_name': '超级管理员', 'create_datetime': None, 'update_datetime': None, 'description': None, 'modifier': None, 'dept_belong_id': None, 'dictName': '用户性别', 'dictType': 'sys_user_sex', 'params': None, 'remark': '用户性别列表s', 'searchValue': None, 'status': '0', 'sort': None, 'creator': 1}	PUT	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “PUT” 不被允许。', code='method_not_allowed')}	f	1
53	\N	\N	1	2022-06-22 11:46:47.13336+08	2022-06-22 11:46:47.085737+08	字典类型表	/system/dict/type/10/	{}	DELETE	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '删除成功'}	f	1
54	\N	\N	\N	2022-06-22 15:05:40.061426+08	2022-06-22 15:05:39.373784+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '16', 'id': 71}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
55	\N	\N	\N	2022-06-22 17:21:14.006157+08	2022-06-22 17:21:14.007155+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 102.0.1245	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	f	\N
56	\N	\N	\N	2022-06-22 17:21:15.430196+08	2022-06-22 17:21:15.430196+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 102.0.1245	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	f	\N
57	\N	\N	\N	2022-06-22 17:21:21.193398+08	2022-06-22 17:21:21.193398+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 102.0.1245	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	f	\N
58	\N	\N	\N	2022-06-22 17:21:37.877354+08	2022-06-22 17:21:37.260859+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '13', 'id': 72}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
59	\N	\N	\N	2022-06-22 17:54:49.287056+08	2022-06-22 17:54:48.372533+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '13', 'id': 84}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
60	\N	\N	\N	2022-06-23 10:09:34.33006+08	2022-06-23 10:09:33.597215+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '0', 'id': 86}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
61	\N	\N	\N	2022-06-23 10:11:50.102532+08	2022-06-23 10:11:49.450068+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '28', 'id': 87}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
62	\N	\N	1	2022-06-23 10:30:05.04744+08	2022-06-23 10:30:04.926214+08	字典类型表	/system/dict/type/	{'dictName': '工作模式', 'type': 'sys_work_mode', 'status': '0', 'remark': '工作模式列表'}	POST	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dict_type_pkey"\\nDETAIL:  键值"(id)=(4)" 已经存在\\n'}	f	1
63	\N	\N	1	2022-06-23 10:30:09.864491+08	2022-06-23 10:30:09.818602+08	字典类型表	/system/dict/type/	{'dictName': '工作模式', 'type': 'sys_work_mode', 'status': '0', 'remark': '工作模式列表'}	POST	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dict_type_pkey"\\nDETAIL:  键值"(id)=(5)" 已经存在\\n'}	f	1
64	\N	\N	1	2022-06-23 10:30:13.801904+08	2022-06-23 10:30:13.76086+08	字典类型表	/system/dict/type/	{'dictName': '工作模式', 'type': 'sys_work_mode', 'status': '0', 'remark': '工作模式列表'}	POST	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dict_type_pkey"\\nDETAIL:  键值"(id)=(6)" 已经存在\\n'}	f	1
65	\N	\N	1	2022-06-23 10:30:17.47143+08	2022-06-23 10:30:17.42877+08	字典类型表	/system/dict/type/	{'dictName': '工作模式', 'type': 'sys_work_mode', 'status': '0', 'remark': '工作模式列表'}	POST	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dict_type_pkey"\\nDETAIL:  键值"(id)=(7)" 已经存在\\n'}	f	1
66	\N	\N	1	2022-06-23 10:30:21.286407+08	2022-06-23 10:30:21.24474+08	字典类型表	/system/dict/type/	{'dictName': '工作模式', 'type': 'sys_work_mode', 'status': '0', 'remark': '工作模式列表'}	POST	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dict_type_pkey"\\nDETAIL:  键值"(id)=(8)" 已经存在\\n'}	f	1
67	\N	\N	1	2022-06-23 10:30:25.34747+08	2022-06-23 10:30:25.310484+08	字典类型表	/system/dict/type/	{'dictName': '工作模式', 'type': 'sys_work_mode', 'status': '0', 'remark': '工作模式列表'}	POST	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dict_type_pkey"\\nDETAIL:  键值"(id)=(9)" 已经存在\\n'}	f	1
68	\N	\N	1	2022-06-23 10:30:29.339178+08	2022-06-23 10:30:29.314383+08	字典类型表	/system/dict/type/	{'dictName': '工作模式', 'type': 'sys_work_mode', 'status': '0', 'remark': '工作模式列表'}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '新增成功'}	f	1
69	\N	\N	1	2022-06-23 10:30:56.404261+08	2022-06-23 10:30:56.368357+08	字典类型表	/system/dict/type/10/	{}	DELETE	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '删除成功'}	f	1
70	\N	\N	1	2022-06-23 10:31:51.160303+08	2022-06-23 10:31:51.135453+08	字典类型表	/system/dict/type/	{'dictName': '操作类型', 'type': 'sys_oper_type', 'status': '0', 'remark': '操作类型列表'}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '新增成功'}	f	1
71	\N	\N	\N	2022-06-23 11:06:51.773962+08	2022-06-23 11:06:51.164503+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '6', 'id': 88}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
72	\N	\N	\N	2022-06-23 12:11:08.294615+08	2022-06-23 12:11:07.67464+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '28', 'id': 89}	POST	\N	127.0.0.1	Chrome 64.0.3282	200	Windows 8	{'code': 200, 'msg': '操作成功'}	f	\N
73	\N	\N	\N	2022-06-23 15:53:19.945032+08	2022-06-23 15:53:19.242712+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '2', 'id': 95}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
74	\N	\N	\N	2022-06-23 15:59:53.705682+08	2022-06-23 15:59:53.127402+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '6', 'id': 96}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
75	\N	\N	1	2022-06-23 16:05:16.302848+08	2022-06-23 16:05:16.282901+08	字典类型表	/system/dict/type/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': None, 'update_time': None, 'description': None, 'modifier': None, 'dept_id': None, 'name': '系统开关', 'type': 'sys_normal_disable', 'params': None, 'remark': '系统开关列表', 'search': None, 'status': '1', 'sort': None, 'creator': 1}	PUT	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “PUT” 不被允许。', code='method_not_allowed')}	f	1
76	\N	\N	\N	2022-06-23 16:11:27.876241+08	2022-06-23 16:11:27.188652+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '1', 'id': 97}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
77	\N	\N	1	2022-06-23 16:12:30.328575+08	2022-06-23 16:12:30.310623+08	字典类型表	/system/dict/type/	{'id': 10, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': '2022-06-23 10:31:51', 'update_time': '2022-06-23 10:31:51', 'description': None, 'modifier': '1', 'dept_id': '1', 'name': '操作类型', 'type': 'sys_oper_type', 'params': None, 'remark': '操作类型列表', 'search': None, 'status': '0', 'sort': 1, 'creator': 1}	PUT	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “PUT” 不被允许。', code='method_not_allowed')}	f	1
78	\N	\N	1	2022-06-23 16:26:57.409606+08	2022-06-23 16:26:57.388645+08	字典类型表	/system/dict/type/	{'id': 10, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': '2022-06-23 10:31:51', 'update_time': '2022-06-23 10:31:51', 'description': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '操作类型', 'type': 'sys_oper_type', 'params': None, 'remark': '操作类型列表', 'search': None, 'status': '0', 'sort': 1, 'creator': 1}	PUT	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “PUT” 不被允许。', code='method_not_allowed')}	f	1
79	\N	\N	1	2022-06-23 16:27:57.754331+08	2022-06-23 16:27:22.255574+08	字典类型表	/api-auth/login/	{'csrfmiddlewaretoken': 'jrFN6p489MMHLqxzEwzOdllo2pVS02j6Zuh4pExegT7K4GM3dPAzrcCmYVg3f35q', 'next': '/system/dict/type/10/', 'username': 'superadmin', 'password': '***********', 'submit': 'Log in'}	POST	\N	127.0.0.1	Edge 102.0.1245	\N	Windows 10	{'code': None, 'msg': None}	f	1
80	\N	\N	1	2022-06-23 16:33:53.163922+08	2022-06-23 16:33:53.135449+08	字典类型表	/system/dict/type/	{'id': 10, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': '2022-06-23 10:31:51', 'update_time': '2022-06-23 10:31:51', 'description': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '操作类型', 'type': 'sys_oper_type', 'params': None, 'remark': '操作类型列表', 'search': None, 'status': '0', 'sort': 1, 'creator': 1}	PUT	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “PUT” 不被允许。', code='method_not_allowed')}	f	1
81	\N	\N	1	2022-06-23 16:33:58.344293+08	2022-06-23 16:33:58.322988+08	字典类型表	/system/dict/type/	{'id': 10, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': '2022-06-23 10:31:51', 'update_time': '2022-06-23 10:31:51', 'description': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '操作类型', 'type': 'sys_oper_type', 'params': None, 'remark': '操作类型列表', 'search': None, 'status': '0', 'sort': 1, 'creator': 1}	PUT	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “PUT” 不被允许。', code='method_not_allowed')}	f	1
122	\N	\N	1	2022-06-27 15:43:13.429842+08	2022-06-27 15:43:13.409212+08	部门表	/system/dept/undefined/	{'parent': 1, 'name': '测试版', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “POST” 不被允许。', code='method_not_allowed')}	f	1
151	\N	\N	\N	2022-07-04 16:38:54.664285+08	2022-07-04 16:38:54.101908+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '4', 'id': 144}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
82	\N	\N	1	2022-06-23 16:35:48.106248+08	2022-06-23 16:35:48.08463+08	字典类型表	/system/dict/type/	{'id': 10, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': '2022-06-23 10:31:51', 'update_time': '2022-06-23 10:31:51', 'description': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '操作类型', 'type': 'sys_oper_type', 'params': None, 'remark': '操作类型列表', 'search': None, 'status': '0', 'sort': 1, 'creator': 1}	PUT	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “PUT” 不被允许。', code='method_not_allowed')}	f	1
83	\N	\N	1	2022-06-23 16:35:50.55909+08	2022-06-23 16:35:50.53749+08	字典类型表	/system/dict/type/	{'id': 10, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': '2022-06-23 10:31:51', 'update_time': '2022-06-23 10:31:51', 'description': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '操作类型', 'type': 'sys_oper_type', 'params': None, 'remark': '操作类型列表', 'search': None, 'status': '0', 'sort': 1, 'creator': 1}	PUT	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “PUT” 不被允许。', code='method_not_allowed')}	f	1
84	\N	\N	\N	2022-06-23 17:07:19.79399+08	2022-06-23 17:07:19.743271+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '1', 'id': 98}	POST	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': '验证码过期'}	f	\N
85	\N	\N	\N	2022-06-23 17:07:24.330013+08	2022-06-23 17:07:23.740253+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '14', 'id': 99}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
86	\N	\N	\N	2022-06-23 17:46:24.628317+08	2022-06-23 17:46:23.966338+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '12', 'id': 100}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
87	\N	\N	1	2022-06-23 17:47:13.45991+08	2022-06-23 17:47:13.43687+08	字典类型表	/system/dict/type/	{'id': 10, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': '2022-06-23 10:31:51', 'update_time': '2022-06-23 10:31:51', 'description': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '操作类型', 'type': 'sys_oper_type', 'params': None, 'remark': '操作类型列表', 'search': None, 'status': '0', 'sort': 1, 'creator': 1}	PUT	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “PUT” 不被允许。', code='method_not_allowed')}	f	1
88	\N	\N	1	2022-06-23 17:47:17.455611+08	2022-06-23 17:47:17.434906+08	字典类型表	/system/dict/type/	{'id': 10, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': '2022-06-23 10:31:51', 'update_time': '2022-06-23 10:31:51', 'description': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '操作类型', 'type': 'sys_oper_type', 'params': None, 'remark': '操作类型列表4', 'search': None, 'status': '0', 'sort': 1, 'creator': 1}	PUT	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “PUT” 不被允许。', code='method_not_allowed')}	f	1
89	\N	\N	1	2022-06-23 17:47:23.083914+08	2022-06-23 17:47:23.061642+08	字典类型表	/system/dict/type/	{'id': 10, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': '2022-06-23 10:31:51', 'update_time': '2022-06-23 10:31:51', 'description': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '操作类型', 'type': 'sys_oper_type', 'params': None, 'remark': '操作类型列表455', 'search': None, 'status': '0', 'sort': 1, 'creator': 1}	PUT	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “PUT” 不被允许。', code='method_not_allowed')}	f	1
90	\N	\N	\N	2022-06-23 17:47:37.705583+08	2022-06-23 17:47:37.705583+08	字典类型表	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N
91	\N	\N	1	2022-06-23 18:01:58.222096+08	2022-06-23 18:01:58.186531+08	字典类型表	/system/dict/type/	{'name': 's', 'type': 's', 'status': '0', 'remark': 's'}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '新增成功'}	f	1
92	\N	\N	1	2022-06-23 18:02:12.816503+08	2022-06-23 18:02:12.793484+08	字典类型表	/system/dict/type/	{'id': 12, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': '2022-06-23 18:01:58', 'update_time': '2022-06-23 18:01:58', 'description': None, 'modifier': '1', 'dept_belong_id': None, 'name': 's', 'type': 's', 'params': None, 'remark': 'sfss', 'search': None, 'status': '0', 'sort': 1, 'creator': 1}	PUT	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “PUT” 不被允许。', code='method_not_allowed')}	f	1
93	\N	\N	1	2022-06-23 18:02:22.69362+08	2022-06-23 18:02:17.753681+08	字典类型表	/system/dict/type/12/	{}	DELETE	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '删除成功'}	f	1
94	\N	\N	\N	2022-06-24 14:25:47.878825+08	2022-06-24 14:25:47.286193+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '12', 'id': 103}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
95	\N	\N	1	2022-06-24 15:21:38.025636+08	2022-06-24 15:21:38.00366+08	字典类型表	/system/dict/type/	{'id': 10, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': '2022-06-23 10:31:51', 'update_time': '2022-06-23 10:31:51', 'description': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '操作类型', 'type': 'sys_oper_type', 'params': None, 'remark': '操作类型列表', 'search': None, 'status': '0', 'sort': 1, 'creator': 1}	PUT	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “PUT” 不被允许。', code='method_not_allowed')}	f	1
96	\N	\N	1	2022-06-24 15:26:34.121805+08	2022-06-24 15:26:27.164511+08	字典类型表	/system/dict/type/10/	{'id': 10, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': '2022-06-23 10:31:51', 'update_time': '2022-06-23 10:31:51', 'description': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '操作类型', 'type': 'sys_oper_type', 'params': None, 'remark': '操作类型列表s', 'search': None, 'status': '0', 'sort': 1, 'creator': 1}	PUT	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '更新成功'}	f	1
97	\N	\N	1	2022-06-24 15:26:41.768625+08	2022-06-24 15:26:41.723745+08	字典类型表	/system/dict/type/10/	{'id': 10, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': '2022-06-23 10:31:51', 'update_time': '2022-06-24 15:26:34', 'description': None, 'modifier': '1', 'dept_belong_id': '1', 'name': '操作类型', 'type': 'sys_oper_type', 'params': None, 'remark': '操作类型列表', 'search': None, 'status': '0', 'sort': 1, 'creator': 1}	PUT	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '更新成功'}	f	1
98	\N	\N	1	2022-06-24 15:26:48.646951+08	2022-06-24 15:26:48.610308+08	字典类型表	/system/dict/type/2/	{'id': 2, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': None, 'update_time': None, 'description': None, 'modifier': None, 'dept_belong_id': None, 'name': '菜单状态', 'type': 'sys_show_hide', 'params': None, 'remark': '菜单状态列表', 'search': None, 'status': '0', 'sort': None, 'creator': 1}	PUT	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': {'update_time': [ErrorDetail(string='该字段不能为 null。', code='null')]}}	f	1
123	\N	\N	1	2022-06-27 15:43:30.0271+08	2022-06-27 15:43:30.005076+08	部门表	/system/dept/undefined/	{'parent': 4, 'name': '测试部', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “POST” 不被允许。', code='method_not_allowed')}	f	1
99	\N	\N	1	2022-06-24 15:26:57.497306+08	2022-06-24 15:26:57.458411+08	字典类型表	/system/dict/type/2/	{'id': 2, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': None, 'update_time': None, 'description': None, 'modifier': None, 'dept_belong_id': None, 'name': '菜单状态', 'type': 'sys_show_hide', 'params': None, 'remark': '菜单状态列表', 'search': None, 'status': '0', 'sort': None, 'creator': 1}	PUT	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': {'update_time': [ErrorDetail(string='该字段不能为 null。', code='null')]}}	f	1
100	\N	\N	1	2022-06-24 15:27:07.68619+08	2022-06-24 15:27:07.647601+08	字典类型表	/system/dict/type/2/	{'id': 2, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': None, 'update_time': None, 'description': None, 'modifier': None, 'dept_belong_id': None, 'name': '菜单状态', 'type': 'sys_show_hide', 'params': None, 'remark': '菜单状态列表', 'search': None, 'status': '0', 'sort': None, 'creator': 1}	PUT	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': {'update_time': [ErrorDetail(string='该字段不能为 null。', code='null')]}}	f	1
101	\N	\N	1	2022-06-24 15:27:11.267894+08	2022-06-24 15:27:11.226004+08	字典类型表	/system/dict/type/2/	{'id': 2, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': None, 'update_time': None, 'description': None, 'modifier': None, 'dept_belong_id': None, 'name': '菜单状态', 'type': 'sys_show_hide', 'params': None, 'remark': '菜单状态列表s', 'search': None, 'status': '0', 'sort': None, 'creator': 1}	PUT	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': {'update_time': [ErrorDetail(string='该字段不能为 null。', code='null')]}}	f	1
102	\N	\N	1	2022-06-24 15:29:48.240571+08	2022-06-24 15:29:48.209397+08	字典类型表	/system/dict/type/	{'name': 'a', 'type': 'a', 'status': '0', 'remark': 'a'}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '新增成功'}	f	1
103	\N	\N	1	2022-06-24 15:31:46.565027+08	2022-06-24 15:31:46.522626+08	字典类型表	/system/dict/type/13/	{'id': 13, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': '2022-06-24 15:29:48', 'update_time': '2022-06-24 15:29:48', 'description': None, 'modifier': '1', 'dept_belong_id': '1', 'name': 'ab', 'type': 'a', 'params': None, 'remark': 'a', 'search': None, 'status': '0', 'sort': 1, 'creator': 1}	PUT	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '更新成功'}	f	1
104	\N	\N	1	2022-06-24 15:32:17.363429+08	2022-06-24 15:32:17.325052+08	字典类型表	/system/dict/type/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': None, 'update_time': None, 'description': None, 'modifier': None, 'dept_belong_id': None, 'name': '系统开关', 'type': 'sys_normal_disable', 'params': None, 'remark': '系统开关列表s', 'search': None, 'status': '0', 'sort': None, 'creator': 1}	PUT	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': {'update_time': [ErrorDetail(string='该字段不能为 null。', code='null')]}}	f	1
105	\N	\N	1	2022-06-24 15:32:21.469699+08	2022-06-24 15:32:21.431793+08	字典类型表	/system/dict/type/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': None, 'update_time': None, 'description': None, 'modifier': None, 'dept_belong_id': None, 'name': '系统开关', 'type': 'sys_normal_disable', 'params': None, 'remark': '系统开关列表s', 'search': None, 'status': '0', 'sort': None, 'creator': 1}	PUT	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': {'update_time': [ErrorDetail(string='该字段不能为 null。', code='null')]}}	f	1
106	\N	\N	\N	2022-06-24 17:59:07.572925+08	2022-06-24 17:59:06.981812+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '36', 'id': 104}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
107	\N	\N	1	2022-06-24 18:10:00.702413+08	2022-06-24 18:10:00.702413+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '注销成功'}	f	1
108	\N	\N	\N	2022-06-24 18:10:07.645689+08	2022-06-24 18:10:06.97052+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '13', 'id': 105}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
109	\N	\N	\N	2022-06-27 08:56:23.25646+08	2022-06-27 08:56:22.598793+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '24', 'id': 107}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
110	\N	\N	\N	2022-06-27 08:58:10.587843+08	2022-06-27 08:58:10.01002+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '3', 'id': 108}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
111	\N	\N	\N	2022-06-27 09:19:42.348061+08	2022-06-27 09:19:42.316618+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '9', 'id': 109}	POST	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': '图片验证码错误'}	f	\N
114	\N	\N	\N	2022-06-27 13:47:45.060507+08	2022-06-27 13:47:44.474412+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '1', 'id': 112}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
112	\N	\N	1	2022-06-27 09:20:49.197331+08	2022-06-27 09:19:51.005588+08		/system/api_login	{'next': '/', 'csrfmiddlewaretoken': 'kYVVrbAUyONeDsvu8srANHUlecgVNTjg42MF5SIqYc65xkPuSPI6d7g5aWA8VpDo', 'username': 'superadmin', 'password': '***********'}	POST	\N	127.0.0.1	Edge 102.0.1245	\N	Windows 10	{'code': None, 'msg': None}	f	1
113	\N	\N	\N	2022-06-27 10:46:09.862279+08	2022-06-27 10:46:09.245952+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '15', 'id': 111}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
115	\N	\N	\N	2022-06-27 14:35:34.513373+08	2022-06-27 14:35:33.72832+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '6', 'id': 114}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
116	\N	\N	\N	2022-06-27 14:37:39.76787+08	2022-06-27 14:37:39.182359+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '7', 'id': 115}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
117	\N	\N	\N	2022-06-27 14:39:22.340325+08	2022-06-27 14:39:21.736903+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '6', 'id': 116}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
118	\N	\N	\N	2022-06-27 15:01:38.478883+08	2022-06-27 15:01:37.607005+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '2', 'id': 118}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
119	\N	\N	\N	2022-06-27 15:16:50.825237+08	2022-06-27 15:16:50.197297+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '4', 'id': 120}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
120	\N	\N	1	2022-06-27 15:39:44.021676+08	2022-06-27 15:39:43.991132+08	部门表	/system/dept/undefined/	{'parent': 4, 'name': '测试部', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “POST” 不被允许。', code='method_not_allowed')}	f	1
121	\N	\N	1	2022-06-27 15:41:21.215325+08	2022-06-27 15:41:21.194353+08	部门表	/system/dept/undefined/	{'parent': 1, 'name': '测试版', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “POST” 不被允许。', code='method_not_allowed')}	f	1
124	\N	\N	1	2022-06-27 15:43:31.753701+08	2022-06-27 15:43:31.73176+08	部门表	/system/dept/undefined/	{'parent': 4, 'name': '测试部', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “POST” 不被允许。', code='method_not_allowed')}	f	1
125	\N	\N	1	2022-06-27 15:43:48.98079+08	2022-06-27 15:43:48.957094+08	部门表	/system/dept/undefined/	{'parent': 4, 'name': '测试部', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “POST” 不被允许。', code='method_not_allowed')}	f	1
126	\N	\N	1	2022-06-27 15:44:14.117956+08	2022-06-27 15:44:14.093023+08	部门表	/system/dept/undefined/	{'parent': 4, 'name': '测试部', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “POST” 不被允许。', code='method_not_allowed')}	f	1
127	\N	\N	1	2022-06-27 15:44:33.815795+08	2022-06-27 15:44:33.795607+08	部门表	/system/dept/undefined/	{'parent': 2, 'name': '测试部', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “POST” 不被允许。', code='method_not_allowed')}	f	1
128	\N	\N	1	2022-06-27 15:46:52.81372+08	2022-06-27 15:46:52.689055+08	部门表	/system/dept/	{'parent': 1, 'name': '测试部', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dept_pkey"\\nDETAIL:  键值"(id)=(2)" 已经存在\\n'}	f	1
129	\N	\N	1	2022-06-27 15:46:56.445811+08	2022-06-27 15:46:56.386005+08	部门表	/system/dept/	{'parent': 1, 'name': '测试部', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dept_pkey"\\nDETAIL:  键值"(id)=(3)" 已经存在\\n'}	f	1
130	\N	\N	1	2022-06-27 15:46:57.960306+08	2022-06-27 15:46:57.895476+08	部门表	/system/dept/	{'parent': 1, 'name': '测试部', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dept_pkey"\\nDETAIL:  键值"(id)=(4)" 已经存在\\n'}	f	1
131	\N	\N	1	2022-06-27 15:47:00.273548+08	2022-06-27 15:47:00.214027+08	部门表	/system/dept/	{'parent': 1, 'name': '测试部', 'sort': 0, 'status': '0'}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '新增成功'}	f	1
132	\N	\N	1	2022-06-27 16:30:19.684384+08	2022-06-27 15:48:31.004014+08	部门表	/	{}	DELETE	\N	127.0.0.1	Edge 102.0.1245	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “DELETE” 不被允许。', code='method_not_allowed')}	f	1
133	\N	\N	1	2022-06-27 16:38:31.926868+08	2022-06-27 16:38:31.838106+08	部门表	/system/dept/6/	{}	DELETE	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '删除成功'}	f	1
134	\N	\N	\N	2022-06-27 17:17:35.939763+08	2022-06-27 17:17:35.939763+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 102.0.1245	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	f	\N
135	\N	\N	\N	2022-06-27 17:17:37.079908+08	2022-06-27 17:17:37.079908+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 102.0.1245	401	Windows 10	{'code': 401, 'msg': {'detail': ErrorDetail(string='Given token not valid for any token type', code='token_not_valid'), 'code': ErrorDetail(string='token_not_valid', code='token_not_valid'), 'messages': [{'token_class': ErrorDetail(string='AccessToken', code='token_not_valid'), 'token_type': ErrorDetail(string='access', code='token_not_valid'), 'message': ErrorDetail(string='Token is invalid or expired', code='token_not_valid')}]}}	f	\N
136	\N	\N	\N	2022-06-27 17:18:02.76134+08	2022-06-27 17:18:02.064202+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '3', 'id': 121}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
137	\N	\N	\N	2022-06-28 09:38:02.782286+08	2022-06-28 09:38:02.165785+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '72', 'id': 123}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
138	\N	\N	\N	2022-06-28 18:20:29.270933+08	2022-06-28 18:20:28.643977+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '0', 'id': 124}	POST	\N	127.0.0.1	Edge 102.0.1245	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
139	\N	\N	\N	2022-06-30 16:34:18.214355+08	2022-06-30 16:34:17.282757+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '40', 'id': 133}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
140	\N	\N	1	2022-06-30 17:23:52.287197+08	2022-06-30 17:23:52.287197+08	\N	/system/api_login	{'next': '/', 'csrfmiddlewaretoken': '7x7a3L7uzd2zz26IEuVqMoPZjzToqdY9Z49xh4HDoaZhdvSaFJhKB1tZ55UIBKFI', 'username': 'superadmin', 'password': '***********'}	POST	\N	127.0.0.1	Edge 103.0.1264	\N	Windows 10	{'code': None, 'msg': None}	f	1
141	\N	\N	\N	2022-06-30 17:38:08.38279+08	2022-06-30 17:38:07.803838+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '1', 'id': 134}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
142	\N	\N	\N	2022-06-30 17:48:03.432314+08	2022-06-30 17:48:03.41034+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '9', 'id': 135}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '图片验证码错误'}	f	\N
143	\N	\N	\N	2022-06-30 17:48:08.808753+08	2022-06-30 17:48:08.142233+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '48', 'id': 136}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
144	\N	\N	1	2022-06-30 18:33:19.515128+08	2022-06-30 18:33:19.515128+08	\N	/system/api_login	{'next': '/', 'csrfmiddlewaretoken': 'ACGcGech02O9x1irTkhffdrbW9oEA8Ff6gBaieySal66jbJBP80YYi2LUxDL1Myo', 'username': 'superadmin', 'password': '***********'}	POST	\N	192.168.18.172	Edge 103.0.1264	\N	Windows 10	{'code': None, 'msg': None}	f	1
145	\N	\N	\N	2022-07-01 17:48:23.832596+08	2022-07-01 17:48:23.101792+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '4', 'id': 137}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
146	\N	\N	\N	2022-07-01 17:50:37.675544+08	2022-07-01 17:50:37.652606+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '15', 'id': 138}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '图片验证码错误'}	f	\N
147	\N	\N	\N	2022-07-01 17:50:45.405937+08	2022-07-01 17:50:44.85575+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '48', 'id': 139}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
148	\N	\N	\N	2022-07-01 18:06:29.253248+08	2022-07-01 18:06:28.668621+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '80', 'id': 141}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
149	\N	\N	\N	2022-07-04 13:53:14.418267+08	2022-07-04 13:53:13.793395+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '42', 'id': 142}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
150	\N	\N	\N	2022-07-04 13:54:30.596967+08	2022-07-04 13:54:30.043447+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '24', 'id': 143}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
152	\N	\N	1	2022-07-04 16:47:21.329571+08	2022-07-04 16:47:21.295585+08	岗位表	/system/post/	{'code': 'a', 'name': 'a', 'sort': 0, 'status': '0', 'remark': 'a'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	f	1
180	\N	\N	1	2022-07-04 19:55:16.260466+08	2022-07-04 19:55:16.260466+08	\N	/system/logout	{}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '注销成功'}	f	1
153	\N	\N	1	2022-07-04 16:48:57.699221+08	2022-07-04 16:48:57.667448+08	岗位表	/system/post/	{'code': 's', 'name': 's', 'sort': 0, 'status': '0', 'remark': 's'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	f	1
154	\N	\N	1	2022-07-04 17:15:00.979035+08	2022-07-04 17:15:00.887138+08	岗位表	/system/post/1/	{'id': 1, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': '2022-07-04 16:47:21', 'update_time': '2022-07-04 16:47:21', 'description': None, 'modifier': '1', 'dept_belong_id': '1', 'name': 'a', 'code': 'a', 'sort': 0, 'status': '0', 'remark': 'a', 'search': None, 'creator': 1}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	f	1
155	\N	\N	1	2022-07-04 17:15:05.659965+08	2022-07-04 17:15:05.614638+08	岗位表	/system/post/2/	{'id': 2, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': '2022-07-04 16:48:57', 'update_time': '2022-07-04 16:48:57', 'description': None, 'modifier': '1', 'dept_belong_id': '1', 'name': 's', 'code': 's', 'sort': 0, 'status': '1', 'remark': 's', 'search': None, 'creator': 1}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	f	1
156	\N	\N	1	2022-07-04 17:19:47.793056+08	2022-07-04 17:19:47.747814+08	字典类型表	/system/dict/type/13/	{'id': 13, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': '2022-06-24 15:29:48', 'update_time': '2022-06-24 15:31:46', 'description': None, 'modifier': '1', 'dept_belong_id': '1', 'name': 'ab', 'type': 'a', 'params': None, 'remark': 'assss', 'search': None, 'status': '0', 'sort': 1, 'creator': 1}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	f	1
157	\N	\N	1	2022-07-04 17:20:07.012013+08	2022-07-04 17:20:06.964788+08	字典类型表	/system/dict/type/13/	{'id': 13, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': '2022-06-24 15:29:48', 'update_time': '2022-07-04 17:19:47', 'description': None, 'modifier': '1', 'dept_belong_id': '1', 'name': 'ab', 'type': 'a', 'params': None, 'remark': 'asssssfdsfs', 'search': None, 'status': '0', 'sort': 1, 'creator': 1}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	f	1
158	\N	\N	1	2022-07-04 17:58:05.783666+08	2022-07-04 17:58:05.676701+08	字典表	/system/dict/data/	{'dictLabel': '1', 'dictValue': '1', 'listClass': 'default', 'sort': 4, 'status': '0', 'type': 'sys_user_sex'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dict_data_pkey"\\nDETAIL:  键值"(id)=(1)" 已经存在\\n'}	f	1
159	\N	\N	1	2022-07-04 17:58:10.335129+08	2022-07-04 17:58:10.281275+08	字典表	/system/dict/data/	{'dictLabel': '1', 'dictValue': '1', 'listClass': 'default', 'sort': 4, 'status': '0', 'type': 'sys_user_sex'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dict_data_pkey"\\nDETAIL:  键值"(id)=(2)" 已经存在\\n'}	f	1
160	\N	\N	1	2022-07-04 17:58:12.133469+08	2022-07-04 17:58:12.081515+08	字典表	/system/dict/data/	{'dictLabel': '1', 'dictValue': '1', 'listClass': 'default', 'sort': 4, 'status': '0', 'type': 'sys_user_sex'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dict_data_pkey"\\nDETAIL:  键值"(id)=(3)" 已经存在\\n'}	f	1
161	\N	\N	1	2022-07-04 17:58:13.576684+08	2022-07-04 17:58:13.508986+08	字典表	/system/dict/data/	{'dictLabel': '1', 'dictValue': '1', 'listClass': 'default', 'sort': 4, 'status': '0', 'type': 'sys_user_sex'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dict_data_pkey"\\nDETAIL:  键值"(id)=(4)" 已经存在\\n'}	f	1
162	\N	\N	1	2022-07-04 17:58:15.22686+08	2022-07-04 17:58:15.162335+08	字典表	/system/dict/data/	{'dictLabel': '1', 'dictValue': '1', 'listClass': 'default', 'sort': 4, 'status': '0', 'type': 'sys_user_sex'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dict_data_pkey"\\nDETAIL:  键值"(id)=(5)" 已经存在\\n'}	f	1
163	\N	\N	1	2022-07-04 17:58:16.560276+08	2022-07-04 17:58:16.499538+08	字典表	/system/dict/data/	{'dictLabel': '1', 'dictValue': '1', 'listClass': 'default', 'sort': 4, 'status': '0', 'type': 'sys_user_sex'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dict_data_pkey"\\nDETAIL:  键值"(id)=(6)" 已经存在\\n'}	f	1
164	\N	\N	1	2022-07-04 17:59:25.980463+08	2022-07-04 17:59:25.929219+08	字典表	/system/dict/data/	{'dictLabel': '1', 'dictValue': '1', 'cssClass': '', 'listClass': 'default', 'sort': 4, 'status': '0', 'type': 'sys_user_sex'}	POST	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': '错误:  重复键违反唯一约束"api_system_dict_data_pkey"\\nDETAIL:  键值"(id)=(7)" 已经存在\\n'}	f	1
165	\N	\N	1	2022-07-04 17:59:27.273763+08	2022-07-04 17:59:27.238439+08	字典表	/system/dict/data/	{'dictLabel': '1', 'dictValue': '1', 'cssClass': '', 'listClass': 'default', 'sort': 4, 'status': '0', 'type': 'sys_user_sex'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	f	1
166	\N	\N	1	2022-07-04 18:00:32.360197+08	2022-07-04 18:00:32.338225+08	字典表	/system/dict/data/	{}	DELETE	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “DELETE” 不被允许。', code='method_not_allowed')}	f	1
167	\N	\N	1	2022-07-04 18:05:49.923353+08	2022-07-04 18:05:49.872489+08	字典表	/system/dict/data/8/	{}	DELETE	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '删除成功'}	f	1
168	\N	\N	\N	2022-07-04 18:15:07.484774+08	2022-07-04 18:15:06.864161+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '2', 'id': 146}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
169	\N	\N	1	2022-07-04 18:18:13.9001+08	2022-07-04 18:18:13.865033+08	字典表	/system/dict/data/	{'label': '1', 'value': '10', 'css': '11', 'classes': 'danger', 'sort': 5, 'status': '0', 'remark': 'ces ', 'type': 'sys_user_sex'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	f	1
170	\N	\N	1	2022-07-04 18:30:58.046667+08	2022-07-04 18:30:58.025572+08	字典表	/system/dict/data/	{'/': ''}	DELETE	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “DELETE” 不被允许。', code='method_not_allowed')}	f	1
171	\N	\N	1	2022-07-04 18:33:30.477314+08	2022-07-04 18:33:30.442975+08	字典表	/system/dict/data/	{'label': '1', 'value': '12', 'css': '1', 'classes': 'danger', 'sort': 7, 'status': '0', 'remark': 'ssdsd', 'type': 'sys_user_sex'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	f	1
172	\N	\N	1	2022-07-04 18:33:47.318928+08	2022-07-04 18:33:47.285018+08	字典表	/system/dict/data/	{}	DELETE	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': ErrorDetail(string='方法 “DELETE” 不被允许。', code='method_not_allowed')}	f	1
173	\N	\N	1	2022-07-04 18:34:33.755257+08	2022-07-04 18:34:33.712921+08	字典表	/system/dict/data/10/	{}	DELETE	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '删除成功'}	f	1
174	\N	\N	1	2022-07-04 18:39:27.287166+08	2022-07-04 18:39:27.227824+08	部门表	/system/dept/5/	{'id': 5, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': '2022-06-27 15:47:00', 'update_time': '2022-06-27 15:47:00', 'parent_name': '若依科技', 'children': None, 'description': None, 'modifier': '1', 'dept_belong_id': '5', 'name': '测试部', 'sort': 0, 'owner': None, 'phone': None, 'email': None, 'status': '0', 'params': None, 'ancestors': None, 'search': None, 'remark': None, 'creator': 1, 'parent': 1, 'leader': '张三'}	PUT	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '更新成功'}	f	1
179	\N	\N	\N	2022-07-04 19:07:29.828212+08	2022-07-04 19:07:29.231948+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '4', 'id': 147}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
175	\N	\N	1	2022-07-04 18:39:37.274704+08	2022-07-04 18:39:37.22041+08	部门表	/system/dept/4/	{'id': 4, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': None, 'update_time': None, 'parent_name': '深圳总公司', 'children': None, 'description': None, 'modifier': None, 'dept_belong_id': None, 'name': '研发部门', 'sort': 4, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': '0,100,101', 'search': None, 'remark': None, 'creator': 1, 'parent': 2, 'leader': '张三'}	PUT	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': {'update_time': [ErrorDetail(string='该字段不能为 null。', code='null')]}}	f	1
176	\N	\N	1	2022-07-04 18:39:43.875041+08	2022-07-04 18:39:43.83335+08	部门表	/system/dept/4/	{'id': 4, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': None, 'update_time': None, 'parent_name': '深圳总公司', 'children': None, 'description': None, 'modifier': None, 'dept_belong_id': None, 'name': '研发部门', 'sort': 4, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': '0,100,101', 'search': None, 'remark': None, 'creator': 1, 'parent': 2, 'leader': '张三'}	PUT	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': {'update_time': [ErrorDetail(string='该字段不能为 null。', code='null')]}}	f	1
181	\N	\N	\N	2022-07-04 19:55:24.487138+08	2022-07-04 19:55:23.930221+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '6', 'id': 148}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	f	\N
177	\N	\N	1	2022-07-04 18:39:55.426027+08	2022-07-04 18:39:55.382395+08	部门表	/system/dept/3/	{'id': 3, 'modifier_name': None, 'creator_name': '超级管理员', 'create_time': None, 'update_time': None, 'parent_name': '若依科技', 'children': None, 'description': None, 'modifier': None, 'dept_belong_id': None, 'name': '长沙分公司', 'sort': 3, 'owner': None, 'phone': '15888888888', 'email': 'ry@qq.com', 'status': '0', 'params': None, 'ancestors': '0,100', 'search': None, 'remark': None, 'creator': 1, 'parent': 1, 'leader': '张三'}	PUT	\N	127.0.0.1	Edge 103.0.1264	500	Windows 10	{'code': 500, 'msg': {'update_time': [ErrorDetail(string='该字段不能为 null。', code='null')]}}	f	1
\.


--
-- Data for Name: api_system_post; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_post (id, description, modifier, dept_belong_id, update_time, create_time, name, code, sort, status, creator_id, remark, search) FROM stdin;
1	\N	1	1	2022-07-04 17:15:00.9172+08	2022-07-04 16:47:21.311222+08	a	a	0	0	1	a	\N
2	\N	1	1	2022-07-04 17:15:05.64618+08	2022-07-04 16:48:57.683538+08	s	s	0	1	1	s	\N
\.


--
-- Data for Name: api_system_role; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_role (id, description, modifier, dept_belong_id, update_time, create_time, name, key, sort, status, admin, data_range, remark, creator_id) FROM stdin;
1	\N	1	1	2022-06-10 15:08:45.507856+08	2022-06-10 15:08:45.507856+08	管理员	admin	1	true	t	3	\N	1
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
6	1	7
7	1	8
8	1	9
9	1	10
10	1	11
11	1	13
12	1	15
13	1	16
14	1	17
15	1	18
16	1	19
17	1	20
\.


--
-- Data for Name: api_system_router; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_router (id, "alwaysShow", hidden, component, name, path, redirect, parent, icon, link, "noCache", title, sort) FROM stdin;
1	t	f	Layout	System	/system	noRedirect	\N	system	\N	f	系统管理	1
2	\N	f	system/user/index	User	user	\N	1	user	\N	f	用户管理	1
3	\N	f	system/role/index	Role	role	\N	1	peoples	\N	f	角色管理	1
4	\N	f	system/menu/index	Menu	menu	\N	1	tree-table	\N	f	菜单管理	1
5	\N	f	system/dept/index	Dept	dept	\N	1	tree	\N	f	部门管理	1
6	\N	f	system/post/index	Post	post	\N	1	post	\N	f	岗位管理	1
7	\N	f	system/dict/index	Dict	dict	\N	1	dict	\N	f	字典管理	1
8	\N	f	system/config/index	Config	config	\N	1	edit	\N	f	参数设置	1
9	\N	f	system/notice/index	Notice	notice	\N	1	message	\N	f	通知公告	1
10	t	f	ParentView	Log	Log	noRedirect	1	log	\N	f	日志管理	1
11	\N	f	monitor/operlog/index	Operlog	operlog	\N	10	form	\N	f	操作日志	1
12	\N	f	monitor/logininfor/index	Logininfor	logininfor	\N	10	logininfor	\N	f	登录日志	1
13	t	f	Layout	Monitor	/monitor	noRedirect	\N	monitor	\N	f	系统监控	\N
14	\N	f	monitor/online/index	Online	online	\N	13	online	\N	f	在线用户	\N
15	\N	f	monitor/job/index	Job	job	\N	13	job	\N	f	定时任务	\N
16	\N	f	monitor/druid/index	Druid	druid	\N	13	druid	\N	f	数据监控	\N
17	\N	f	monitor/server/index	Server	server	\N	13	server	\N	f	服务监控	\N
18	\N	f	monitor/cache/index	Cache	cache	\N	13	redis	\N	f	缓存监控	\N
19	t	f	Layout	Tool	/tool	\N	\N	tool	\N	f	系统工具	\N
20	\N	f	tool/build/index	Build	build	\N	19	build	\N	f	表单构建	\N
21	\N	f	tool/gen/index	Gen	gen	\N	19	code	\N	f	代码生成	\N
22	\N	f	tool/swagger/index	Swagger	swagger	\N	19	swagger	\N	f	系统接口	\N
\.


--
-- Data for Name: api_system_users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_users (password, last_login, is_superuser, first_name, last_name, is_staff, is_active, date_joined, id, description, modifier, update_time, create_time, username, email, mobile, avatar, name, creator_id, dept_id, dept_belong_id, remark, sex) FROM stdin;
pbkdf2_sha256$320000$uj5E52PGdwl2jFDFItfRdE$L5WpVnmlNeTCygKOnjC2jn/ztZpAXJ0dr3ReT1tYfUI=	\N	f			t	t	2022-06-10 15:08:45.565399+08	2		1	2022-06-10 15:08:45.565399+08	2022-06-10 15:08:45.565399+08	admin	api@django-vue-admin.com	13333333333		管理员	\N	1	\N	\N	1
pbkdf2_sha256$320000$fCadwBIAzUdH5Azo73H3dQ$m3JZgCZ884ruVEZuhTWy/Tzpe0npFah2htHqkadD8Io=	2022-07-04 19:55:24.473586+08	t			t	t	2022-06-10 15:08:45.561408+08	1	\N	1	2022-07-04 19:55:24.473586+08	2022-06-10 15:08:45.562407+08	superadmin	api@django-vue-admin.com	13333333333	\N	超级管理员	\N	1	\N	\N	1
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
-- Data for Name: api_system_white_list; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_white_list (id, description, modifier, dept_belong_id, update_time, create_time, url, method, enable_datasource, creator_id) FROM stdin;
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
29	Can add 菜单权限表	8	add_menubutton
30	Can change 菜单权限表	8	change_menubutton
31	Can delete 菜单权限表	8	delete_menubutton
32	Can view 菜单权限表	8	view_menubutton
33	Can add 路由表	9	add_router
34	Can change 路由表	9	change_router
35	Can delete 路由表	9	delete_router
36	Can view 路由表	9	view_router
37	Can add 接口白名单	10	add_whitelist
38	Can change 接口白名单	10	change_whitelist
39	Can delete 接口白名单	10	delete_whitelist
40	Can view 接口白名单	10	view_whitelist
41	Can add 系统配置表	11	add_systemconfig
42	Can change 系统配置表	11	change_systemconfig
43	Can delete 系统配置表	11	delete_systemconfig
44	Can view 系统配置表	11	view_systemconfig
45	Can add 角色表	12	add_role
46	Can change 角色表	12	change_role
47	Can delete 角色表	12	delete_role
48	Can view 角色表	12	view_role
49	Can add 岗位表	13	add_post
50	Can change 岗位表	13	change_post
51	Can delete 岗位表	13	delete_post
52	Can view 岗位表	13	view_post
53	Can add 操作日志	14	add_operationlog
54	Can change 操作日志	14	change_operationlog
55	Can delete 操作日志	14	delete_operationlog
56	Can view 操作日志	14	view_operationlog
57	Can add 登录日志	15	add_loginlog
58	Can change 登录日志	15	change_loginlog
59	Can delete 登录日志	15	delete_loginlog
60	Can view 登录日志	15	view_loginlog
61	Can add 文件管理	16	add_filelist
62	Can change 文件管理	16	change_filelist
63	Can delete 文件管理	16	delete_filelist
64	Can view 文件管理	16	view_filelist
65	Can add 字典表	17	add_dictionary
66	Can change 字典表	17	change_dictionary
67	Can delete 字典表	17	delete_dictionary
68	Can view 字典表	17	view_dictionary
69	Can add 权限标识表	18	add_button
70	Can change 权限标识表	18	change_button
71	Can delete 权限标识表	18	delete_button
72	Can view 权限标识表	18	view_button
73	Can add 地区表	19	add_area
74	Can change 地区表	19	change_area
75	Can delete 地区表	19	delete_area
76	Can view 地区表	19	view_area
77	Can add captcha store	20	add_captchastore
78	Can change captcha store	20	change_captchastore
79	Can delete captcha store	20	delete_captchastore
80	Can view captcha store	20	view_captchastore
81	Can add 字典表	21	add_dict
82	Can change 字典表	21	change_dict
83	Can delete 字典表	21	delete_dict
84	Can view 字典表	21	view_dict
85	Can add 字典表	22	add_dictdata
86	Can change 字典表	22	change_dictdata
87	Can delete 字典表	22	delete_dictdata
88	Can view 字典表	22	view_dictdata
89	Can add 字典类型表	23	add_dicttype
90	Can change 字典类型表	23	change_dicttype
91	Can delete 字典类型表	23	delete_dicttype
92	Can view 字典类型表	23	view_dicttype
\.


--
-- Data for Name: captcha_captchastore; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.captcha_captchastore (id, challenge, response, hashkey, expiration) FROM stdin;
101	6-2=	4	894c3f3de304e7c0dddfbc5905ba3cee922c0dc7	2022-06-24 09:46:21.023002+08
2	8+2=	10	eb77a2b2047fc4629a67e180f0afcd1835ca5ff2	2022-06-13 09:09:53.884886+08
102	2*8=	16	56e490b6b19149ec283b673bfa39042c469d85b4	2022-06-24 14:04:36.927676+08
5	7+2=	9	d81fc28ff0aa4895584ab03047a486bab55292dc	2022-06-13 13:46:11.456211+08
106	9-4=	5	e014441ac2fb36d47752bc0e37964e35821b445f	2022-06-27 08:39:48.886182+08
10	6-1=	5	5f1648101ddb7d3d853a1ed5f38b64d9469b741b	2022-06-14 10:19:45.052203+08
12	9-4=	5	9b72b54cc4a3f78fbc3dd69fccacf72d452b4809	2022-06-16 11:15:29.178374+08
14	4*5=	20	3354041804d8f8c75765edc79cc40be40da7933b	2022-06-16 16:18:55.515531+08
16	4+3=	7	37a03b69f1e707ac48908b111d831c05248145be	2022-06-16 17:27:58.203522+08
113	2*6=	12	a47188b57066a0e3b82a0504b912870eb7b6f469	2022-06-27 14:36:15.685141+08
21	4*10=	40	040f1a5a4cfda72e477a6acb8626f97ad036c027	2022-06-16 17:49:40.701088+08
117	6*1=	6	f85f35cf61063b1b1c58e0969a2662a93847228f	2022-06-27 15:02:24.743246+08
26	10-6=	4	8a1dcc93b5e41c95e1cb5e1ef4da4617b8e5c252	2022-06-17 16:35:07.052492+08
119	1-1=	0	b8afa87803a3141ce39a9a2b0ee27e988b3f2b12	2022-06-27 15:17:42.312847+08
29	7*8=	56	d21028717ff004b973442525f3d04a6978a782ee	2022-06-20 07:56:17.450617+08
122	8+5=	13	9844bad302ba79c77dcced33fa380213f2cdfbbb	2022-06-28 09:34:29.396756+08
32	6*2=	12	1bb78cfb932778de03962dae093ff5dce4288bd5	2022-06-20 08:52:49.150487+08
33	9-3=	6	5c563b65e7599c9a9261ce37fa5bc19ba9aa3575	2022-06-20 08:59:03.113979+08
36	8+4=	12	b42f0d7db735fadb4c8ceaf44084e10a59ac9472	2022-06-20 09:16:25.796572+08
125	2*6=	12	34408c92a78cf883df573308b4ef5627cf03efd3	2022-06-29 09:18:48.546729+08
38	10+3=	13	5d78a66d2abfc7d13377ba9e4183bb592973c219	2022-06-20 09:17:49.970207+08
126	9-4=	5	cc1d04d61ba73f4e8c0c2cc9766eb6dcf7a3a0d2	2022-06-29 09:18:49.155928+08
40	2*4=	8	418653c96b566702d047438cc5e9d39aefde4b4f	2022-06-20 09:18:38.086479+08
127	10-3=	7	3c2e976f22c0491077ad8a3d1f506666b6ca99be	2022-06-29 14:32:51.387664+08
42	6-3=	3	72840bc63315e6cb30b9b8347a118fe32a1379e6	2022-06-20 09:24:35.792876+08
128	8-5=	3	7252304f748caab5ee2b795e71bec82b0b1510bd	2022-06-29 14:32:54.986289+08
44	9+2=	11	65cb27ae0350c15232231a05bcb245ee138ce0e0	2022-06-20 09:38:50.012764+08
129	6-2=	4	bea439c41dcd99c7506d788012335c2aa3992834	2022-06-29 16:18:54.994656+08
46	5+10=	15	34ab3edfbbe7612be415885a233085ecf3271e39	2022-06-20 09:39:58.801034+08
130	7-7=	0	df673d51e8ea843ef5fa3b16b57779a899fe3961	2022-06-29 16:18:55.89277+08
131	5*6=	30	26f99a1ebde32ab331252bff4a5dceb90a330981	2022-06-30 09:22:55.386294+08
49	9-7=	2	8e2ba520289bda226f443d63b2a496e8a7ef5784	2022-06-20 09:45:16.091765+08
132	4*2=	8	9b122b6a4a135ebb8b160f6d8d2141e0bbbfb593	2022-06-30 09:22:59.477074+08
51	2*2=	4	a2397f18c2f0f0aea255dfdf8ed31f13b958327e	2022-06-20 09:47:21.511088+08
53	6-5=	1	b9ad52d9a6a6d063429487eb389cf7cb254a4799	2022-06-20 09:51:35.146664+08
55	5*6=	30	681e2924e38d3d2aba624b82a0bb99b369f4a9ef	2022-06-20 09:53:13.191453+08
58	9-4=	5	45a56636d9ea7b64828df4eb488e274395378355	2022-06-20 17:14:21.561862+08
59	10+1=	11	f8c5596907e62c48ade43f4e0868eb1a81100cbd	2022-06-20 17:14:25.270162+08
61	5-1=	4	4449fa3a6aa178926519ef1f7cb334d7ce1ed405	2022-06-21 09:25:55.309801+08
62	9*7=	63	4c2dabde8c9f49c9459a727f8b16b5886483ce73	2022-06-21 09:26:00.464584+08
64	10*4=	40	aa19e6a4ba0c5eb8917b76412ca3e24c38b32f31	2022-06-21 14:00:46.170146+08
140	8*2=	16	8645b2af12ee2a2fb0e834bca3ea9407de9822d4	2022-07-01 18:07:17.437886+08
68	4*2=	8	27ae7bc9192de2afbdae6a78c3674b7aeaed035e	2022-06-22 09:18:55.285952+08
145	10-5=	5	160c742c0b731abccd12b777e941adda497487ed	2022-07-04 18:12:37.285145+08
73	4*6=	24	03dc0841c0f15ec321a29166d15f82feadb03260	2022-06-22 17:51:22.287125+08
74	2+3=	5	77bd5fb7613f10f39ea7ae3ceaeac3a7ea69d8ec	2022-06-22 17:51:56.318167+08
75	3*4=	12	65f9c941c9a69bf24985a673e7a5f28192f457a9	2022-06-22 17:52:08.163568+08
76	10+3=	13	d56b8f9ea162e520814af7c2ad0e8ab8e139e668	2022-06-22 17:53:03.704143+08
77	5-4=	1	35213607c08e787f9d392976fcfa5f1d84aa83f7	2022-06-22 17:53:20.70897+08
78	10-5=	5	8dd8e3ac101dd53a98cba3ab0692538f713fb236	2022-06-22 17:54:07.469851+08
79	6+6=	12	780b88e771bfb5910dc25dc8328f1d71ecfbb15a	2022-06-22 17:54:15.52475+08
80	5-2=	3	9ee4bd98334adc0f8debad34497824d470036148	2022-06-22 17:54:22.643687+08
81	4*10=	40	a03425da682e4ce290c9c4e5c4edb3037845ebf6	2022-06-22 17:55:08.703492+08
82	2*3=	6	fb9970aa64b3c6e7a7d0d5aada8cb07d1bde517f	2022-06-22 17:55:09.126163+08
83	8+7=	15	0c7386d85a25c202957cee88b4e6d841b6fbdb2a	2022-06-22 17:55:32.949997+08
85	7*3=	21	5d5c2375744312348acd25f6b8711bd6e04daa67	2022-06-23 09:45:37.784466+08
90	6+2=	8	1a603d4c13ff004b0929750aefd4524524e03168	2022-06-23 15:51:30.594787+08
91	7-3=	4	e6c0efa093948f6a63a4aa43f7b371b1fe32bc7c	2022-06-23 15:51:31.474435+08
92	9*5=	45	f06ace847c10524163e49573c2664910a93d01bc	2022-06-23 15:53:02.230088+08
93	6-4=	2	8a2187d1898a97153a74a5aae4240d81b6bcf86e	2022-06-23 15:53:57.715119+08
94	8-2=	6	8645f4434aee687cb9044bbfc6f2fcc3e7855fbf	2022-06-23 15:53:58.028567+08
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
8	system	menubutton
9	system	router
10	system	whitelist
11	system	systemconfig
12	system	role
13	system	post
14	system	operationlog
15	system	loginlog
16	system	filelist
17	system	dictionary
18	system	button
19	system	area
20	captcha	captchastore
21	system	dict
22	system	dictdata
23	system	dicttype
\.


--
-- Data for Name: django_migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.django_migrations (id, app, name, applied) FROM stdin;
1	contenttypes	0001_initial	2022-06-10 14:53:19.851272+08
2	contenttypes	0002_remove_content_type_name	2022-06-10 14:53:19.870222+08
3	auth	0001_initial	2022-06-10 14:53:19.938041+08
4	auth	0002_alter_permission_name_max_length	2022-06-10 14:53:19.948014+08
5	auth	0003_alter_user_email_max_length	2022-06-10 14:53:19.955993+08
6	auth	0004_alter_user_username_opts	2022-06-10 14:53:19.962975+08
7	auth	0005_alter_user_last_login_null	2022-06-10 14:53:19.971953+08
8	auth	0006_require_contenttypes_0002	2022-06-10 14:53:19.973946+08
9	auth	0007_alter_validators_add_error_messages	2022-06-10 14:53:19.98489+08
10	auth	0008_alter_user_username_max_length	2022-06-10 14:53:19.992333+08
11	auth	0009_alter_user_last_name_max_length	2022-06-10 14:53:19.999277+08
12	auth	0010_alter_group_name_max_length	2022-06-10 14:53:20.014196+08
13	auth	0011_update_proxy_permissions	2022-06-10 14:53:20.021081+08
14	auth	0012_alter_user_first_name_max_length	2022-06-10 14:53:20.03109+08
15	captcha	0001_initial	2022-06-10 14:53:20.044222+08
16	captcha	0002_alter_captchastore_id	2022-06-10 14:53:20.048256+08
17	sessions	0001_initial	2022-06-10 14:53:20.065399+08
18	system	0001_initial	2022-06-10 14:53:20.739732+08
19	system	0002_alter_menuinfo_link	2022-06-10 14:53:20.770686+08
20	system	0003_router_parent_delete_subrouter	2022-06-10 14:53:20.814284+08
21	system	0004_alter_router_redirect	2022-06-10 14:53:20.84663+08
22	system	0005_alter_router_parent	2022-06-10 14:53:20.971236+08
23	system	0006_remove_router_create_datetime_remove_router_creator_and_more	2022-06-10 14:53:21.095094+08
24	system	0002_alter_router_alwaysshow	2022-06-10 15:15:38.644267+08
25	system	0003_router_create_datetime_router_creator_and_more	2022-06-13 09:34:17.780089+08
26	system	0004_remove_router_create_datetime_remove_router_creator_and_more	2022-06-13 09:41:19.355731+08
27	system	0005_alter_router_options_router_sort	2022-06-13 09:55:03.89574+08
28	system	0006_dict	2022-06-14 09:29:09.139683+08
29	system	0007_delete_dict_alter_dictionary_options_and_more	2022-06-16 11:49:59.048493+08
30	system	0008_rename_dictionary_dict_alter_dict_table	2022-06-16 11:55:33.756185+08
31	system	0009_dict_dictname_alter_dict_dictvalue_and_more	2022-06-16 14:07:31.73823+08
32	system	0010_alter_dict_default_alter_dict_dictcode	2022-06-16 14:18:20.108808+08
33	system	0011_dictdata_dicttype_delete_dict_dictdata_dicttype	2022-06-16 15:38:19.233224+08
34	system	0012_dictdata_type_alter_dicttype_params_and_more	2022-06-22 15:03:58.808642+08
35	system	0013_rename_dicttype_dicttype_type_and_more	2022-06-22 15:18:14.801939+08
36	system	0014_dictdata_status	2022-06-22 15:39:04.035433+08
37	system	0015_alter_filelist_options_alter_loginlog_options_and_more	2022-06-23 11:06:04.361219+08
38	system	0016_rename_dictname_dicttype_name_and_more	2022-06-23 11:50:53.365265+08
39	system	0017_rename_dept_id_area_dept_belong_id_and_more	2022-06-23 16:18:58.851527+08
40	system	0018_alter_dictdata_options_rename_dictsort_dictdata_sort	2022-06-23 16:26:43.992874+08
41	system	0002_users_remark	2022-06-27 11:29:09.964194+08
42	system	0003_remove_users_gender_remove_users_user_type_users_sex	2022-06-27 11:40:41.047438+08
43	system	0004_dept_ancestors_dept_params_dept_remark_dept_search_and_more	2022-06-27 14:27:23.714955+08
44	system	0005_post_remark_post_search	2022-07-04 16:12:45.939342+08
45	system	0006_rename_dictcode_dictdata_code	2022-07-04 17:42:14.991809+08
46	system	0007_rename_listclass_dictdata_classes_and_more	2022-07-04 18:14:58.645321+08
47	system	0008_remove_role_permission_alter_role_status_and_more	2022-07-04 19:57:15.67033+08
\.


--
-- Data for Name: django_session; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.django_session (session_key, session_data, expire_date) FROM stdin;
siiehoe114tmk8if7e89orb84znu4lwz	.eJxVizsOAiEQQO9CbTbDwCxgqQchwy8QvxGojHdXky20fZ-n8DxH9bPnh29J7IUUu18WOJ7y9Sv43pY52rkvG-vLcfZxuxy25O-r3OtnApM5AjmllAVgYoeISYMqGpOxBcmq4FbOpEhrkMDFlDVQLggRnRSvN5BqM38:1o0w9J:PF8hq13wbt1uz6DE6NsDwbe0paPJCa-jUhLSxvVlSXQ	2022-06-28 10:19:21.54194+08
q5691y7ly8xm3lxvtpaplg76ogo3p0ah	.eJxVizsOAiEQQO9CbTbDwCxgqQchwy8QvxGojHdXky20fZ-n8DxH9bPnh29J7IUUu18WOJ7y9Sv43pY52rkvG-vLcfZxuxy25O-r3OtnApM5AjmllAVgYoeISYMqGpOxBcmq4FbOpEhrkMDFlDVQLggRnRSvN5BqM38:1o1mSO:WzihAHC47AxxSxaAQXyAafjbZOHwVMcvuBP1gj8kSck	2022-06-30 18:10:32.394397+08
qraglljmfxlp31jcg2wtnx1tn1gjsjiq	.eJxVizsOAiEQQO9CbTbDwCxgqQchwy8QvxGojHdXky20fZ-n8DxH9bPnh29J7IUUu18WOJ7y9Sv43pY52rkvG-vLcfZxuxy25O-r3OtnApM5AjmllAVgYoeISYMqGpOxBcmq4FbOpEhrkMDFlDVQLggRnRSvN5BqM38:1o4IBx:WhL_t0hSoZXbXz55Z8vl-EpUU-JwnUCQSEm60p7e50s	2022-07-07 16:27:57.757344+08
fgjldss16zzxqqqdhj2cic2zz56lggkz	.eJxVizsOAiEQQO9CbTbDwCxgqQchwy8QvxGojHdXky20fZ-n8DxH9bPnh29J7IUUu18WOJ7y9Sv43pY52rkvG-vLcfZxuxy25O-r3OtnApM5AjmllAVgYoeISYMqGpOxBcmq4FbOpEhrkMDFlDVQLggRnRSvN5BqM38:1o5dQn:d2S4xRtzMvQ3pXHLG4ak2nl5VyqZUy8lhD46CfB_73s	2022-07-11 09:20:49.200323+08
ax0n5cnk9np19izhkju2vuy5asugya50	.eJxVizsOAiEQQO9CbTbDwCxgqQchwy8QvxGojHdXky20fZ-n8DxH9bPnh29J7IUUu18WOJ7y9Sv43pY52rkvG-vLcfZxuxy25O-r3OtnApM5AjmllAVgYoeISYMqGpOxBcmq4FbOpEhrkMDFlDVQLggRnRSvN5BqM38:1o6qOu:KbquWX-P4cxSBNR27qO24G2W17eW5Xv8n8NjzWCGw1A	2022-07-14 17:23:52.292517+08
viqdt42qt2o8lfil0a0iiri5kncx177l	.eJxVizsOAiEQQO9CbTbDwCxgqQchwy8QvxGojHdXky20fZ-n8DxH9bPnh29J7IUUu18WOJ7y9Sv43pY52rkvG-vLcfZxuxy25O-r3OtnApM5AjmllAVgYoeISYMqGpOxBcmq4FbOpEhrkMDFlDVQLggRnRSvN5BqM38:1o6rU7:ZYck9W6GBiUX6csbIJ6p-cYdz_C5KWmg2OBwvR-tY0k	2022-07-14 18:33:19.518937+08
\.


--
-- Name: api_system_button_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_button_id_seq', 1, false);


--
-- Name: api_system_config_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_config_id_seq', 1, false);


--
-- Name: api_system_dept_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_dept_id_seq', 6, true);


--
-- Name: api_system_dict_data_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_dict_data_id_seq', 10, true);


--
-- Name: api_system_dict_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_dict_type_id_seq', 13, true);


--
-- Name: api_system_file_list_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_file_list_id_seq', 1, false);


--
-- Name: api_system_login_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_login_log_id_seq', 1, false);


--
-- Name: api_system_menu_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_menu_id_seq', 1, false);


--
-- Name: api_system_operation_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_operation_log_id_seq', 181, true);


--
-- Name: api_system_post_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_post_id_seq', 2, true);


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

SELECT pg_catalog.setval('public.api_system_role_menu_id_seq', 17, true);


--
-- Name: api_system_router_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_router_id_seq', 1, true);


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

SELECT pg_catalog.setval('public.auth_permission_id_seq', 92, true);


--
-- Name: captcha_captchastore_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.captcha_captchastore_id_seq', 148, true);


--
-- Name: django_content_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.django_content_type_id_seq', 23, true);


--
-- Name: django_migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.django_migrations_id_seq', 47, true);


--
-- Name: api_system_button api_system_button_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_button
    ADD CONSTRAINT api_system_button_name_key UNIQUE (name);


--
-- Name: api_system_button api_system_button_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_button
    ADD CONSTRAINT api_system_button_pkey PRIMARY KEY (id);


--
-- Name: api_system_button api_system_button_value_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_button
    ADD CONSTRAINT api_system_button_value_key UNIQUE (value);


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
-- Name: api_system_router api_system_router_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_router
    ADD CONSTRAINT api_system_router_pkey PRIMARY KEY (id);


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
-- Name: api_system_button_creator_id_d3fcaae1; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_button_creator_id_d3fcaae1 ON public.api_system_button USING btree (creator_id);


--
-- Name: api_system_button_name_2d917c39_like; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_button_name_2d917c39_like ON public.api_system_button USING btree (name varchar_pattern_ops);


--
-- Name: api_system_button_value_0fe0e9c9_like; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_button_value_0fe0e9c9_like ON public.api_system_button USING btree (value varchar_pattern_ops);


--
-- Name: api_system_config_creator_id_3c7e0b14; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_config_creator_id_3c7e0b14 ON public.api_system_config USING btree (creator_id);


--
-- Name: api_system_config_parent_id_71f7c28d; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_config_parent_id_71f7c28d ON public.api_system_config USING btree (parent_id);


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

