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
-- Name: api_system_config; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_config (
    id bigint NOT NULL,
    "desc" character varying(255),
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
-- Name: COLUMN api_system_config."desc"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_config."desc" IS '描述';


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
    "desc" character varying(255),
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
    params character varying(100),
    ancestors character varying(100),
    search character varying(100),
    remark text,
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
-- Name: COLUMN api_system_dept."desc"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept."desc" IS '描述';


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
-- Name: COLUMN api_system_dept.params; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept.params IS '参数';


--
-- Name: COLUMN api_system_dept.ancestors; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept.ancestors IS '参数';


--
-- Name: COLUMN api_system_dept.search; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept.search IS '查询';


--
-- Name: COLUMN api_system_dept.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dept.remark IS '备注';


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
    "desc" character varying(255),
    modifier character varying(255),
    dept_belong_id character varying(255),
    update_time timestamp with time zone,
    create_time timestamp with time zone,
    type character varying(100) NOT NULL,
    css character varying(100),
    "default" boolean,
    code integer,
    label character varying(100),
    sort character varying(100),
    value character varying(100),
    "isDefault" character varying(100),
    classes character varying(100),
    remark character varying(2000),
    status character varying(100),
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
-- Name: COLUMN api_system_dict_data."desc"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data."desc" IS '描述';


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
-- Name: COLUMN api_system_dict_data.status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data.status IS '状态';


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
    "desc" character varying(255),
    modifier character varying(255),
    dept_belong_id character varying(255),
    update_time timestamp with time zone,
    create_time timestamp with time zone,
    name character varying(100),
    type character varying(100) NOT NULL,
    params character varying(100),
    remark character varying(2000),
    search character varying(100),
    status character varying(100) NOT NULL,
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
-- Name: COLUMN api_system_dict_type."desc"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type."desc" IS '描述';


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
    "desc" character varying(255),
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
-- Name: COLUMN api_system_file_list."desc"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_file_list."desc" IS '描述';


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
    "desc" character varying(255),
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
-- Name: COLUMN api_system_login_log."desc"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_login_log."desc" IS '描述';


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
    "desc" character varying(255),
    modifier character varying(255),
    dept_belong_id character varying(255),
    update_time timestamp with time zone,
    create_time timestamp with time zone,
    icon character varying(64),
    name character varying(64) NOT NULL,
    sort integer,
    type character varying(64) NOT NULL,
    link boolean NOT NULL,
    path character varying(128),
    component character varying(128),
    component_name character varying(50),
    status boolean NOT NULL,
    cache boolean NOT NULL,
    hidden boolean NOT NULL,
    query character varying(64),
    perms character varying(128),
    params character varying(128),
    search character varying(128),
    nesting boolean,
    redirect character varying(128),
    remark text,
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
-- Name: COLUMN api_system_menu."desc"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu."desc" IS '描述';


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

COMMENT ON COLUMN public.api_system_menu.status IS '菜单状态';


--
-- Name: COLUMN api_system_menu.cache; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.cache IS '是否缓存';


--
-- Name: COLUMN api_system_menu.hidden; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.hidden IS '侧边栏中是否显示';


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

COMMENT ON COLUMN public.api_system_menu.params IS '路由参数';


--
-- Name: COLUMN api_system_menu.search; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_menu.search IS '查询结果';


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

COMMENT ON COLUMN public.api_system_menu.remark IS '备注';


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
    "desc" character varying(255),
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
-- Name: COLUMN api_system_operation_log."desc"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_operation_log."desc" IS '描述';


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
    "desc" character varying(255),
    modifier character varying(255),
    dept_belong_id character varying(255),
    update_time timestamp with time zone,
    create_time timestamp with time zone,
    name character varying(64) NOT NULL,
    code character varying(32) NOT NULL,
    sort integer NOT NULL,
    status integer NOT NULL,
    search character varying(32),
    remark text,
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
-- Name: COLUMN api_system_post."desc"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post."desc" IS '描述';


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
-- Name: COLUMN api_system_post.search; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post.search IS '查询';


--
-- Name: COLUMN api_system_post.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_post.remark IS '备注';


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
    "desc" character varying(255),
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
-- Name: COLUMN api_system_role."desc"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_role."desc" IS '描述';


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
    "desc" character varying(255),
    modifier character varying(255),
    dept_belong_id character varying(255),
    update_time timestamp with time zone,
    create_time timestamp with time zone,
    username character varying(150) NOT NULL,
    email character varying(255),
    mobile character varying(255),
    avatar character varying(255),
    name character varying(40) NOT NULL,
    gender integer,
    remark text,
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
-- Name: COLUMN api_system_users."desc"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users."desc" IS '描述';


--
-- Name: COLUMN api_system_users.modifier; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.modifier IS '修改人';


--
-- Name: COLUMN api_system_users.dept_belong_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.dept_belong_id IS '数据归属部门';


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
-- Name: COLUMN api_system_users.gender; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.gender IS '性别';


--
-- Name: COLUMN api_system_users.remark; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_users.remark IS '备注';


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
    "desc" character varying(255),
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
-- Name: COLUMN api_system_white_list."desc"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_white_list."desc" IS '描述';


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
-- Data for Name: api_system_config; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_config (id, "desc", modifier, dept_belong_id, update_time, create_time, title, key, value, sort, status, data_options, form_item_type, rule, placeholder, setting, creator_id, parent_id) FROM stdin;
\.


--
-- Data for Name: api_system_dept; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_dept (id, "desc", modifier, dept_belong_id, update_time, create_time, name, sort, owner, phone, email, status, params, ancestors, search, remark, creator_id, parent_id) FROM stdin;
\.


--
-- Data for Name: api_system_dict_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_dict_data (id, "desc", modifier, dept_belong_id, update_time, create_time, type, css, "default", code, label, sort, value, "isDefault", classes, remark, status, creator_id) FROM stdin;
1	\N	1	\N	2022-07-08 18:09:49.358111+08	2022-07-08 18:09:49.358111+08	sys_common_status	\N	t	0	成功	1	0	\N	primary	正常状态	0	1
2	\N	1	\N	2022-07-08 18:10:33.99477+08	2022-07-08 18:10:33.99477+08	sys_common_status	\N	t	0	失败	2	1	\N	danger	停用状态	0	1
\.


--
-- Data for Name: api_system_dict_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_dict_type (id, "desc", modifier, dept_belong_id, update_time, create_time, name, type, params, remark, search, status, sort, creator_id) FROM stdin;
9	\N	\N	1	\N	2022-06-25 10:10:07+08	系统状态	sys_common_status	\N	系统状态列表	\N	false	10	1
0	\N	\N	1	\N	2022-06-25 10:10:07+08	用户性别	sys_user_sex	\N	用户性别列表	\N	true	1	1
1	\N	\N	1	\N	2022-06-25 10:10:07+08	菜单状态	sys_show_hide	\N	菜单状态列表	\N	true	2	1
2	\N	\N	1	\N	2022-06-25 10:10:07+08	系统开关	sys_normal_disable	\N	系统开关列表	\N	true	3	1
3	\N	\N	1	\N	2022-06-25 10:10:07+08	任务状态	sys_job_status	\N	任务状态列表	\N	true	4	1
4	\N	\N	1	\N	2022-06-25 10:10:07+08	任务分组	sys_job_group	\N	任务分组列表	\N	true	5	1
5	\N	\N	1	\N	2022-06-25 10:10:07+08	系统是否	sys_yes_no	\N	系统是否列表	\N	true	6	1
6	\N	\N	1	\N	2022-06-25 10:10:07+08	通知类型	sys_notice_type	\N	通知类型列表	\N	true	7	1
7	\N	\N	1	\N	2022-06-25 10:10:07+08	通知状态	sys_notice_status	\N	通知状态列表	\N	true	8	1
8	\N	\N	1	\N	2022-06-25 10:10:07+08	操作类型	sys_oper_type	\N	操作类型列表	\N	true	9	1
\.


--
-- Data for Name: api_system_file_list; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_file_list (id, "desc", modifier, dept_belong_id, update_time, create_time, name, url, md5sum, creator_id) FROM stdin;
\.


--
-- Data for Name: api_system_login_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_login_log (id, "desc", modifier, dept_belong_id, update_time, create_time, username, ip, agent, browser, os, continent, country, province, city, district, isp, area_code, country_english, country_code, longitude, latitude, login_type, creator_id) FROM stdin;
1	\N	\N	\N	2022-07-08 13:51:30.907048+08	2022-07-08 13:51:30.907048+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1
2	\N	\N	\N	2022-07-08 17:52:58.732493+08	2022-07-08 17:52:58.733489+08	superadmin	127.0.0.1	PC / Windows 10 / Edge 103.0.1264	Edge 103.0.1264	Windows 10		保留										1	1
\.


--
-- Data for Name: api_system_menu; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_menu (id, "desc", modifier, dept_belong_id, update_time, create_time, icon, name, sort, type, link, path, component, component_name, status, cache, hidden, query, perms, params, search, nesting, redirect, remark, creator_id, parent_id) FROM stdin;
0	\N	\N	1	\N	2022-06-25 10:08:50+08	system	系统管理	1	M	f	/system	Layout	\N	t	t	f	\N	\N	\N	\N	t	noRedirect	\N	1	\N
1	\N	\N	1	\N	2022-06-25 10:08:50+08	monitor	系统监控	2	M	f	/monitor	Layout	\N	t	t	f	\N	\N	\N	\N	t	noRedirect	\N	1	\N
2	\N	\N	1	\N	2022-06-25 10:08:50+08	tool	系统工具	3	M	f	/tool	Layout	\N	t	t	f	\N	\N	\N	\N	t	noRedirect	\N	1	\N
3	\N	\N	1	\N	2022-06-25 10:08:50+08	guide	若依官网	4	M	f	http://ruoyi.vip	Layout	\N	t	t	f	\N	\N	\N	\N	t	noRedirect	\N	1	\N
4	\N	\N	1	\N	2022-06-25 10:08:50+08	user	用户管理	1	C	f	user	system/user/index	\N	t	t	f	\N	system:user:list	\N	\N	\N	\N	\N	1	0
5	\N	\N	1	\N	2022-06-25 10:08:50+08	peoples	角色管理	2	C	f	role	system/role/index	\N	t	t	f	\N	system:role:list	\N	\N	\N	\N	\N	1	0
6	\N	\N	1	\N	2022-06-25 10:08:50+08	tree-table	菜单管理	3	C	f	menu	system/menu/index	\N	t	t	f	\N	system:menu:list	\N	\N	\N	\N	\N	1	0
7	\N	\N	1	\N	2022-06-25 10:08:50+08	tree	部门管理	4	C	f	dept	system/dept/index	\N	t	t	f	\N	system:dept:list	\N	\N	\N	\N	\N	1	0
8	\N	\N	1	\N	2022-06-25 10:08:50+08	post	岗位管理	5	C	f	post	system/post/index	\N	t	t	f	\N	system:post:list	\N	\N	\N	\N	\N	1	0
9	\N	\N	1	\N	2022-06-25 10:08:50+08	dict	字典管理	6	C	f	dict	system/dict/index	\N	t	t	f	\N	system:dict:list	\N	\N	\N	\N	\N	1	0
10	\N	\N	1	\N	2022-06-25 10:08:50+08	edit	参数设置	7	C	f	config	system/config/index	\N	t	t	f	\N	system:config:list	\N	\N	\N	\N	\N	1	0
\.


--
-- Data for Name: api_system_operation_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_operation_log (id, "desc", modifier, dept_belong_id, update_time, create_time, request_modular, request_path, request_body, request_method, request_msg, request_ip, request_browser, response_code, request_os, json_result, status, creator_id) FROM stdin;
1	\N	\N	\N	2022-07-07 17:36:51.234542+08	2022-07-07 17:36:51.234542+08	\N	/system/api_login	{'next': '/', 'csrfmiddlewaretoken': 'T6UGj7sSMARQ2T6FkklPiruuOnfriiB21sX0tLrvsXLpkxUUmkx2RrirIEgk79WF', 'username': 'superadmin', 'password': '***********'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '账号/密码错误'}	t	\N
2	\N	\N	\N	2022-07-07 17:37:05.644355+08	2022-07-07 17:37:05.644355+08	\N	/system/api_login	{'next': '/', 'csrfmiddlewaretoken': 'jGc3tBjY2gbkwGGQxxUvo8vKmDdEgqAlr2fnDfiBID5TOku5zx6IX8jHgUex5hVY', 'username': 'superadmin', 'password': '***********'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '账号/密码错误'}	t	\N
3	\N	\N	\N	2022-07-07 17:37:33.510353+08	2022-07-07 17:37:33.510353+08	\N	/system/api_login	{'next': '/', 'csrfmiddlewaretoken': 'Ra4HTVomAj5bouEGWPEwPtpU2D023b8TZw713znZgGZKG8sVYPQJotdRWU1VS2tw', 'username': 'superadmin', 'password': '***********'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '账号/密码错误'}	t	\N
4	\N	\N	\N	2022-07-07 17:38:39.458783+08	2022-07-07 17:38:39.458783+08	\N	/system/api_login	{'next': '/', 'csrfmiddlewaretoken': 'KKfQKQFP465xCTjHPaNCfLeympElbtfqS6iaUuEsKtZ6Ux7WRaZPOL2vgGFe0kA3', 'username': 'superadmin', 'password': '***********'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '账号/密码错误'}	t	\N
5	\N	\N	\N	2022-07-07 17:38:56.951661+08	2022-07-07 17:38:56.951661+08	\N	/system/api_login	{'next': '/', 'csrfmiddlewaretoken': 'ZQnQZ9t7sGFJ6Lf2SwBkvAS5IuHoz87w7cqa9NsK83ziop3hUwNx4AG2CLIhoZs9', 'username': 'superadmin', 'password': '***********'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '账号/密码错误'}	t	\N
6	\N	\N	\N	2022-07-07 17:39:08.2164+08	2022-07-07 17:39:08.2164+08	\N	/api-auth/login/	{'csrfmiddlewaretoken': 'qGgxBtoz4nDwkxoGmOQqWQ58JGFD3RH1y2jRL7ncKKx5CbcVoO2DvQT5DXGwSI2E', 'next': '/system/api_login', 'username': 'superadmin', 'password': '***********', 'submit': 'Log in'}	POST	\N	127.0.0.1	Edge 103.0.1264	\N	Windows 10	{'code': None, 'msg': None}	f	1
7	\N	\N	\N	2022-07-07 17:44:20.247982+08	2022-07-07 17:44:20.247982+08	\N	/system/api_login	{'csrfmiddlewaretoken': 'NvNU5zYb2itTY9x7xt0cLvtPb1HTEZvYjsTuh8dLmECCBRRyFZaFvZ51dx2G6ov7', 'username': 'superadmin', 'password': '***********'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '账号/密码错误'}	t	\N
8	\N	\N	\N	2022-07-07 17:50:38.470254+08	2022-07-07 17:50:38.470254+08	\N	/system/api_login	{'csrfmiddlewaretoken': 'prPNTmRuxUvFvE9ZvaDd3YVNLseKbemjVoVn5V64RgEo8mtqDGNGNsxZNYzxDDms', 'username': 'superadmin', 'password': '***********'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '账号/密码错误'}	t	\N
9	\N	\N	\N	2022-07-07 17:51:08.34491+08	2022-07-07 17:51:08.34491+08	\N	/system/api_login	{'csrfmiddlewaretoken': 'prPNTmRuxUvFvE9ZvaDd3YVNLseKbemjVoVn5V64RgEo8mtqDGNGNsxZNYzxDDms', 'username': 'superadmin', 'password': '***********'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '账号/密码错误'}	t	\N
10	\N	\N	\N	2022-07-07 17:52:06.498612+08	2022-07-07 17:52:06.498612+08	\N	/system/api_login	{'next': '/', 'csrfmiddlewaretoken': 'em9snwsJVoGHpqGtpUvXqgp8AOVaR8LkKjf2z5HjfKPq280UxqFqaK1kCkgXjxLt', 'username': 'superadmin', 'password': '***********'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '账号/密码错误'}	t	\N
11	\N	\N	\N	2022-07-07 17:54:26.346312+08	2022-07-07 17:54:26.058179+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '6', 'id': 1}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	t	\N
12	\N	\N	\N	2022-07-07 18:06:28.306345+08	2022-07-07 18:06:28.306345+08	\N	/system/api_login	{'next': '/', 'csrfmiddlewaretoken': 'eocGZzceGufFiRx8q5h9aWSjmzLVpuImKligb8rO0QooVzRzyBrCUquvo56IRTIv', 'username': 'superadmin', 'password': '***********'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '账号/密码错误'}	t	\N
13	\N	\N	\N	2022-07-07 18:20:37.481122+08	2022-07-07 18:20:37.482127+08	\N	/system/api_login	{'next': '/', 'csrfmiddlewaretoken': 'U2qFUJLTsHHpWBvN1Ju1Ro4B3IUZgPYBqZwf6i0tM3Q8zjPe9fEuBSGN5efMIeYK', 'username': 'superadmin', 'password': '***********'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '账号/密码错误'}	t	\N
14	\N	\N	\N	2022-07-08 09:41:09.113754+08	2022-07-08 09:41:09.113754+08	\N	/system/api_login	{'next': '/', 'csrfmiddlewaretoken': 'F1BR88Vn1YwqFAQv8tccE6P8oAVAKDaVbYHrkHaXlkF9iiaWgZmFoArkq6gnc2a4', 'username': 'superadmin', 'password': '***********'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '账号/密码错误'}	t	\N
15	\N	\N	\N	2022-07-08 09:42:16.110817+08	2022-07-08 09:42:16.110817+08	\N	/api-auth/login/	{'csrfmiddlewaretoken': '1Bmeus4LnjsoyKVJzyRZS72NFANMDO7ixysOG1jlHFB7bsfaH41sCBEZH68z5d7r', 'next': '/', 'username': 'superadmin', 'password': '***********', 'submit': 'Log in'}	POST	\N	127.0.0.1	Edge 103.0.1264	\N	Windows 10	{'code': None, 'msg': None}	f	1
16	\N	\N	\N	2022-07-08 09:43:30.513282+08	2022-07-08 09:43:30.201928+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': '12', 'id': 4}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	t	\N
21	\N	\N	\N	2022-07-08 18:10:34.010729+08	2022-07-08 18:10:33.973862+08	字典表	/system/dict/data/	{'label': '失败', 'value': '1', 'classes': 'danger', 'sort': 2, 'status': '0', 'remark': '停用状态', 'type': 'sys_common_status'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	t	1
17	\N	\N	\N	2022-07-08 09:46:30.914351+08	2022-07-08 09:44:40.072739+08		/api-auth/login/	{'csrfmiddlewaretoken': 'SOCLo3Cgf98CcV3Gf313RdD2HJInkpIF8zoQaGU5k2SzzJS4OPyjfDlYRE1Kk52N', 'next': '', 'username': 'superadmin', 'password': '***********', 'submit': 'Log in'}	POST	\N	127.0.0.1	Edge 103.0.1264	\N	Windows 10	{'code': None, 'msg': None}	f	1
18	\N	\N	\N	2022-07-08 13:51:30.926399+08	2022-07-08 13:51:30.069824+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'wfxa', 'id': 7}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	t	1
19	\N	\N	\N	2022-07-08 17:52:58.749055+08	2022-07-08 17:52:58.143995+08		/system/login	{'username': 'superadmin', 'password': '***********', 'captcha': 'srby', 'id': 8}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '操作成功'}	t	1
20	\N	\N	\N	2022-07-08 18:09:49.377062+08	2022-07-08 18:09:49.336173+08	字典表	/system/dict/data/	{'label': '成功', 'value': '0', 'classes': 'primary', 'sort': 1, 'status': '0', 'remark': '正常状态', 'type': 'sys_common_status'}	POST	\N	127.0.0.1	Edge 103.0.1264	200	Windows 10	{'code': 200, 'msg': '新增成功'}	t	1
\.


--
-- Data for Name: api_system_post; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_post (id, "desc", modifier, dept_belong_id, update_time, create_time, name, code, sort, status, search, remark, creator_id) FROM stdin;
\.


--
-- Data for Name: api_system_role; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_role (id, "desc", modifier, dept_belong_id, update_time, create_time, name, key, sort, status, admin, data_range, remark, creator_id) FROM stdin;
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
\.


--
-- Data for Name: api_system_users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_users (password, last_login, is_superuser, first_name, last_name, is_staff, is_active, date_joined, id, "desc", modifier, dept_belong_id, update_time, create_time, username, email, mobile, avatar, name, gender, remark, creator_id, dept_id) FROM stdin;
pbkdf2_sha256$320000$t095UUZG5VFQLdMs1EXnzJ$q/wKCkgODSEJykqOLjVJjui1z3vhqqhAo4Cea/Bpy4E=	2022-07-08 17:52:58.443235+08	t			t	t	2022-07-07 17:38:19.252722+08	1	\N	\N	\N	2022-07-08 17:52:58.444224+08	2022-07-07 17:38:19.508867+08	superadmin	superadmin@vip.com	\N	\N		1	\N	\N	\N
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
\.


--
-- Data for Name: api_system_users_user_permissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_users_user_permissions (id, users_id, permission_id) FROM stdin;
\.


--
-- Data for Name: api_system_white_list; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_white_list (id, "desc", modifier, dept_belong_id, update_time, create_time, url, method, enable_datasource, creator_id) FROM stdin;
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
\.


--
-- Data for Name: captcha_captchastore; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.captcha_captchastore (id, challenge, response, hashkey, expiration) FROM stdin;
2	7-3=	4	0cb0cdfe7b039a4ba6db919fd6f029722974420f	2022-07-08 09:41:56.65241+08
3	1+10=	11	edbb5157389752b40581c5a763a1f92603276f27	2022-07-08 09:41:56.775081+08
6	9-8=	1	8f74efe495f5bdd6fba51b28f528d97f77b19f8c	2022-07-08 13:51:16.568079+08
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
\.


--
-- Data for Name: django_session; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.django_session (session_key, session_data, expire_date) FROM stdin;
zi87zroc31xvnlmd8oatnoqgxz5smry1	.eJxVjDsOwyAQRO9CHSFYL7-UyUHQgtcC5SsDVZS7J5ZcJJruzZt5iUijlzgar7HO4ii0OPyyRPnC962gZ5Wj12uTO2vyPFp_3E678rcr1Mr2Zj1BoADOJA0cVMpM0zwxcUb0enEJvlGODVIwFhDYT2oJ1qGxjOL9AbnSNCU:1o9d4g:9wPc6F1jjszurEtmD1bqCKPkg4tpZnqo6JKxZyWVTV8	2022-07-22 09:46:30.916898+08
\.


--
-- Name: api_system_config_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_config_id_seq', 1, false);


--
-- Name: api_system_dept_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_dept_id_seq', 1, false);


--
-- Name: api_system_dict_data_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_dict_data_id_seq', 2, true);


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

SELECT pg_catalog.setval('public.api_system_login_log_id_seq', 2, true);


--
-- Name: api_system_menu_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_menu_id_seq', 1, false);


--
-- Name: api_system_operation_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_operation_log_id_seq', 21, true);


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

SELECT pg_catalog.setval('public.api_system_role_menu_id_seq', 1, false);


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

SELECT pg_catalog.setval('public.api_system_users_post_id_seq', 1, false);


--
-- Name: api_system_users_role_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_users_role_id_seq', 1, false);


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

SELECT pg_catalog.setval('public.auth_permission_id_seq', 68, true);


--
-- Name: captcha_captchastore_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.captcha_captchastore_id_seq', 8, true);


--
-- Name: django_content_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.django_content_type_id_seq', 17, true);


--
-- Name: django_migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.django_migrations_id_seq', 22, true);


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

