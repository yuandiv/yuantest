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
-- Name: api_system_area; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_area (
    id bigint NOT NULL,
    description character varying(255),
    modifier character varying(255),
    dept_belong_id character varying(255),
    update_datetime timestamp with time zone,
    create_datetime timestamp with time zone,
    name character varying(100) NOT NULL,
    code character varying(20) NOT NULL,
    level bigint NOT NULL,
    pinyin character varying(255) NOT NULL,
    initials character varying(20) NOT NULL,
    enable boolean NOT NULL,
    creator_id bigint,
    pcode_id character varying(20)
);


ALTER TABLE public.api_system_area OWNER TO postgres;

--
-- Name: api_system_area_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_system_area_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_system_area_id_seq OWNER TO postgres;

--
-- Name: api_system_area_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_system_area_id_seq OWNED BY public.api_system_area.id;


--
-- Name: api_system_button; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_button (
    id bigint NOT NULL,
    description character varying(255),
    modifier character varying(255),
    dept_belong_id character varying(255),
    update_datetime timestamp with time zone,
    create_datetime timestamp with time zone,
    name character varying(64) NOT NULL,
    value character varying(64) NOT NULL,
    creator_id bigint
);


ALTER TABLE public.api_system_button OWNER TO postgres;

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
    update_datetime timestamp with time zone,
    create_datetime timestamp with time zone,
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
    update_datetime timestamp with time zone,
    create_datetime timestamp with time zone,
    name character varying(64) NOT NULL,
    sort integer NOT NULL,
    owner character varying(32),
    phone character varying(32),
    email character varying(32),
    status boolean,
    creator_id bigint,
    parent_id bigint
);


ALTER TABLE public.api_system_dept OWNER TO postgres;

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
    update_datetime timestamp with time zone,
    create_datetime timestamp with time zone,
    "cssClass" character varying(100),
    "default" boolean,
    "dictCode" integer,
    "dictLabel" character varying(100),
    "dictSort" character varying(100),
    "dictValue" character varying(100),
    "isDefault" character varying(100),
    "listClass" character varying(100),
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
-- Name: COLUMN api_system_dict_data.update_datetime; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data.update_datetime IS '修改时间';


--
-- Name: COLUMN api_system_dict_data.create_datetime; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data.create_datetime IS '创建时间';


--
-- Name: COLUMN api_system_dict_data."cssClass"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data."cssClass" IS 'CSS';


--
-- Name: COLUMN api_system_dict_data."default"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data."default" IS '默认状态';


--
-- Name: COLUMN api_system_dict_data."dictCode"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data."dictCode" IS '代码';


--
-- Name: COLUMN api_system_dict_data."dictLabel"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data."dictLabel" IS '描述';


--
-- Name: COLUMN api_system_dict_data."dictSort"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data."dictSort" IS '排序';


--
-- Name: COLUMN api_system_dict_data."dictValue"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data."dictValue" IS '值';


--
-- Name: COLUMN api_system_dict_data."isDefault"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data."isDefault" IS '是否默认';


--
-- Name: COLUMN api_system_dict_data."listClass"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_data."listClass" IS '类列表';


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
    update_datetime timestamp with time zone,
    create_datetime timestamp with time zone,
    "dictName" character varying(100),
    type character varying(100) NOT NULL,
    params character varying(100),
    remark character varying(2000),
    "searchValue" character varying(100),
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
-- Name: COLUMN api_system_dict_type.update_datetime; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type.update_datetime IS '修改时间';


--
-- Name: COLUMN api_system_dict_type.create_datetime; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type.create_datetime IS '创建时间';


--
-- Name: COLUMN api_system_dict_type."dictName"; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.api_system_dict_type."dictName" IS '名称';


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
    update_datetime timestamp with time zone,
    create_datetime timestamp with time zone,
    name character varying(50),
    url character varying(100) NOT NULL,
    md5sum character varying(36) NOT NULL,
    creator_id bigint
);


ALTER TABLE public.api_system_file_list OWNER TO postgres;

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
    update_datetime timestamp with time zone,
    create_datetime timestamp with time zone,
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
    update_datetime timestamp with time zone,
    create_datetime timestamp with time zone,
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
-- Name: api_system_menu_button; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_menu_button (
    id bigint NOT NULL,
    description character varying(255),
    modifier character varying(255),
    dept_belong_id character varying(255),
    update_datetime timestamp with time zone,
    create_datetime timestamp with time zone,
    name character varying(64) NOT NULL,
    value character varying(64) NOT NULL,
    api character varying(200) NOT NULL,
    method integer,
    creator_id bigint,
    menu_id bigint NOT NULL
);


ALTER TABLE public.api_system_menu_button OWNER TO postgres;

--
-- Name: api_system_menu_button_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_system_menu_button_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_system_menu_button_id_seq OWNER TO postgres;

--
-- Name: api_system_menu_button_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_system_menu_button_id_seq OWNED BY public.api_system_menu_button.id;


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
    update_datetime timestamp with time zone,
    create_datetime timestamp with time zone,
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
    update_datetime timestamp with time zone,
    create_datetime timestamp with time zone,
    name character varying(64) NOT NULL,
    code character varying(32) NOT NULL,
    sort integer NOT NULL,
    status integer NOT NULL,
    creator_id bigint
);


ALTER TABLE public.api_system_post OWNER TO postgres;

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
    update_datetime timestamp with time zone,
    create_datetime timestamp with time zone,
    name character varying(64) NOT NULL,
    key character varying(64) NOT NULL,
    sort integer NOT NULL,
    status boolean NOT NULL,
    admin boolean NOT NULL,
    data_range integer NOT NULL,
    remark text,
    creator_id bigint
);


ALTER TABLE public.api_system_role OWNER TO postgres;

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
-- Name: api_system_role_permission; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.api_system_role_permission (
    id integer NOT NULL,
    role_id bigint NOT NULL,
    menubutton_id bigint NOT NULL
);


ALTER TABLE public.api_system_role_permission OWNER TO postgres;

--
-- Name: api_system_role_permission_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.api_system_role_permission_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.api_system_role_permission_id_seq OWNER TO postgres;

--
-- Name: api_system_role_permission_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.api_system_role_permission_id_seq OWNED BY public.api_system_role_permission.id;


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
    dept_belong_id character varying(255),
    update_datetime timestamp with time zone,
    create_datetime timestamp with time zone,
    username character varying(150) NOT NULL,
    email character varying(255),
    mobile character varying(255),
    avatar character varying(255),
    name character varying(40) NOT NULL,
    gender integer,
    user_type integer,
    creator_id bigint,
    dept_id bigint
);


ALTER TABLE public.api_system_users OWNER TO postgres;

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
    update_datetime timestamp with time zone,
    create_datetime timestamp with time zone,
    url character varying(200) NOT NULL,
    method integer,
    enable_datasource boolean NOT NULL,
    creator_id bigint
);


ALTER TABLE public.api_system_white_list OWNER TO postgres;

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
-- Name: api_system_area id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_area ALTER COLUMN id SET DEFAULT nextval('public.api_system_area_id_seq'::regclass);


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
-- Name: api_system_menu_button id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_menu_button ALTER COLUMN id SET DEFAULT nextval('public.api_system_menu_button_id_seq'::regclass);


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
-- Name: api_system_role_permission id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_role_permission ALTER COLUMN id SET DEFAULT nextval('public.api_system_role_permission_id_seq'::regclass);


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
-- Data for Name: api_system_area; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_area (id, description, modifier, dept_belong_id, update_datetime, create_datetime, name, code, level, pinyin, initials, enable, creator_id, pcode_id) FROM stdin;
\.


--
-- Data for Name: api_system_button; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_button (id, description, modifier, dept_belong_id, update_datetime, create_datetime, name, value, creator_id) FROM stdin;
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

COPY public.api_system_config (id, description, modifier, dept_belong_id, update_datetime, create_datetime, title, key, value, sort, status, data_options, form_item_type, rule, placeholder, setting, creator_id, parent_id) FROM stdin;
\.


--
-- Data for Name: api_system_dept; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_dept (id, description, modifier, dept_belong_id, update_datetime, create_datetime, name, sort, owner, phone, email, status, creator_id, parent_id) FROM stdin;
1		1	1	2022-06-10 15:08:45.286096+08	2022-06-10 15:08:45.286096+08	api团队	1				t	1	\N
2	\N	1	2	2022-06-10 15:08:45.290831+08	2022-06-10 15:08:45.290831+08	技术部	1	\N	\N	\N	t	1	1
3		1	3	2022-06-10 15:08:45.293485+08	2022-06-10 15:08:45.293485+08	运营部	2				t	1	1
\.


--
-- Data for Name: api_system_dict_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_dict_data (id, description, modifier, dept_belong_id, update_datetime, create_datetime, "cssClass", "default", "dictCode", "dictLabel", "dictSort", "dictValue", "isDefault", "listClass", remark, creator_id, type, status) FROM stdin;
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

COPY public.api_system_dict_type (id, description, modifier, dept_belong_id, update_datetime, create_datetime, "dictName", type, params, remark, "searchValue", status, sort, creator_id) FROM stdin;
1	\N	\N	\N	\N	\N	用户性别	sys_user_sex	\N	用户性别列表	\N	0	\N	1
2	\N	\N	\N	\N	\N	菜单状态	sys_show_hide	\N	菜单状态列表	\N	0	\N	1
3	\N	\N	\N	\N	\N	系统开关	sys_normal_disable	\N	系统开关列表	\N	0	\N	1
4	\N	\N	\N	\N	\N	任务状态	sys_job_status	\N	任务状态列表	\N	0	\N	1
5	\N	\N	\N	\N	\N	任务分组	sys_job_group	\N	任务分组列表	\N	0	\N	1
6	\N	\N	\N	\N	\N	系统是否	sys_yes_no	\N	系统是否列表	\N	0	\N	1
7	\N	\N	\N	\N	\N	通知类型	sys_notice_type	\N	通知类型列表	\N	0	\N	1
8	\N	\N	\N	\N	\N	通知状态	sys_notice_status	\N	通知状态列表	\N	0	\N	1
9	\N	\N	\N	\N	\N	操作类型	sys_oper_type	\N	操作类型列表	\N	0	\N	1
\.


--
-- Data for Name: api_system_file_list; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_file_list (id, description, modifier, dept_belong_id, update_datetime, create_datetime, name, url, md5sum, creator_id) FROM stdin;
\.


--
-- Data for Name: api_system_login_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_login_log (id, description, modifier, dept_belong_id, update_datetime, create_datetime, username, ip, agent, browser, os, continent, country, province, city, district, isp, area_code, country_english, country_code, longitude, latitude, login_type, creator_id) FROM stdin;
\.


--
-- Data for Name: api_system_menu; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_menu (id, description, modifier, dept_belong_id, update_datetime, create_datetime, icon, name, sort, is_link, is_catalog, web_path, component, component_name, status, cache, visible, creator_id, parent_id) FROM stdin;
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
-- Data for Name: api_system_menu_button; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_menu_button (id, description, modifier, dept_belong_id, update_datetime, create_datetime, name, value, api, method, creator_id, menu_id) FROM stdin;
1	\N	1	1	2022-06-10 15:08:45.376488+08	2022-06-10 15:08:45.376488+08	查询	Search	/api/system/menu/	0	1	1
2	\N	1	1	2022-06-10 15:08:45.379806+08	2022-06-10 15:08:45.379806+08	编辑	Update	/api/system/menu/{id}/	2	1	1
3	\N	1	1	2022-06-10 15:08:45.381795+08	2022-06-10 15:08:45.381795+08	新增	Create	/api/system/menu/	1	1	1
4	\N	1	1	2022-06-10 15:08:45.385784+08	2022-06-10 15:08:45.385784+08	详情	Retrieve	/api/system/menu/{id}/	0	1	1
5	\N	1	1	2022-06-10 15:08:45.388246+08	2022-06-10 15:08:45.388246+08	删除	Delete	/api/system/menu/{id}/	3	1	1
6	\N	1	1	2022-06-10 15:08:45.39059+08	2022-06-10 15:08:45.39059+08	编辑	Update	/api/system/user/{id}/	2	1	3
7	\N	1	1	2022-06-10 15:08:45.392885+08	2022-06-10 15:08:45.392885+08	查询	Search	/api/system/user/	0	1	3
8	\N	1	1	2022-06-10 15:08:45.395179+08	2022-06-10 15:08:45.395179+08	详情	Retrieve	/api/system/user/{id}/	0	1	3
9	\N	1	1	2022-06-10 15:08:45.397569+08	2022-06-10 15:08:45.397569+08	新增	Create	/api/system/user/	1	1	3
10	\N	1	1	2022-06-10 15:08:45.399776+08	2022-06-10 15:08:45.399776+08	删除	Delete	/api/system/user/{id}/	3	1	3
11	\N	1	1	2022-06-10 15:08:45.402161+08	2022-06-10 15:08:45.402161+08	编辑	Update	/api/system/role/{id}/	2	1	4
12	\N	1	1	2022-06-10 15:08:45.404479+08	2022-06-10 15:08:45.404479+08	查询	Search	/api/system/role/	0	1	4
13	\N	1	1	2022-06-10 15:08:45.406751+08	2022-06-10 15:08:45.406751+08	详情	Retrieve	/api/system/role/{id}/	0	1	4
14	\N	1	1	2022-06-10 15:08:45.409043+08	2022-06-10 15:08:45.409043+08	新增	Create	/api/system/role/	1	1	4
15	\N	1	1	2022-06-10 15:08:45.411345+08	2022-06-10 15:08:45.411345+08	删除	Delete	/api/system/role/{id}/	3	1	4
16	\N	1	1	2022-06-10 15:08:45.413673+08	2022-06-10 15:08:45.413673+08	编辑	Update	/api/system/dept/{id}/	2	1	5
17	\N	1	1	2022-06-10 15:08:45.41669+08	2022-06-10 15:08:45.41669+08	查询	Search	/api/system/dept/	0	1	5
18	\N	1	1	2022-06-10 15:08:45.419352+08	2022-06-10 15:08:45.419352+08	详情	Retrieve	/api/system/dept/{id}/	0	1	5
19	\N	1	1	2022-06-10 15:08:45.42168+08	2022-06-10 15:08:45.42168+08	新增	Create	/api/system/dept/	1	1	5
20	\N	1	1	2022-06-10 15:08:45.423979+08	2022-06-10 15:08:45.423979+08	删除	Delete	/api/system/dept/{id}/	3	1	5
21	\N	1	1	2022-06-10 15:08:45.426265+08	2022-06-10 15:08:45.426265+08	编辑	Update	/api/system/menu_button/{id}/	2	1	7
22	\N	1	1	2022-06-10 15:08:45.42872+08	2022-06-10 15:08:45.42872+08	查询	Search	/api/system/menu_button/	0	1	7
23	\N	1	1	2022-06-10 15:08:45.431717+08	2022-06-10 15:08:45.431717+08	新增	Create	/api/system/menu_button/	1	1	7
24	\N	1	1	2022-06-10 15:08:45.433823+08	2022-06-10 15:08:45.433823+08	删除	Delete	/api/system/menu_button/{id}/	3	1	7
25	\N	1	1	2022-06-10 15:08:45.436133+08	2022-06-10 15:08:45.436133+08	新增	Create	/api/system/button/	1	1	8
26	\N	1	1	2022-06-10 15:08:45.438509+08	2022-06-10 15:08:45.438509+08	编辑	Update	/api/system/button/{id}/	2	1	8
27	\N	1	1	2022-06-10 15:08:45.44083+08	2022-06-10 15:08:45.44083+08	查询	Search	/api/system/button/	0	1	8
28	\N	1	1	2022-06-10 15:08:45.443119+08	2022-06-10 15:08:45.443119+08	删除	Delete	/api/system/button/{id}/	3	1	8
29	\N	1	1	2022-06-10 15:08:45.445552+08	2022-06-10 15:08:45.445552+08	保存	Save	/api/system/role/{id}/	2	1	6
30	\N	1	1	2022-06-10 15:08:45.447794+08	2022-06-10 15:08:45.447794+08	编辑	Update	/api/system/white_list/{id}/	2	1	9
31	\N	1	1	2022-06-10 15:08:45.450104+08	2022-06-10 15:08:45.450104+08	查询	Search	/api/system/white_list/	0	1	9
32	\N	1	1	2022-06-10 15:08:45.452443+08	2022-06-10 15:08:45.452443+08	详情	Retrieve	/api/system/white_list/{id}/	0	1	9
33	\N	1	1	2022-06-10 15:08:45.454741+08	2022-06-10 15:08:45.454741+08	新增	Create	/api/system/white_list/	1	1	9
34	\N	1	1	2022-06-10 15:08:45.457046+08	2022-06-10 15:08:45.457046+08	删除	Delete	/api/system/white_list/{id}/	3	1	9
35	\N	1	1	2022-06-10 15:08:45.459337+08	2022-06-10 15:08:45.459337+08	编辑	Update	/api/system/dictionary/{id}/	2	1	10
36	\N	1	1	2022-06-10 15:08:45.461651+08	2022-06-10 15:08:45.461651+08	查询	Search	/api/system/dictionary/	0	1	10
37	\N	1	1	2022-06-10 15:08:45.46402+08	2022-06-10 15:08:45.46402+08	详情	Retrieve	/api/system/dictionary/{id}/	0	1	10
38	\N	1	1	2022-06-10 15:08:45.466334+08	2022-06-10 15:08:45.466334+08	新增	Create	/api/system/dictionary/	1	1	10
39	\N	1	1	2022-06-10 15:08:45.468635+08	2022-06-10 15:08:45.468635+08	删除	Delete	/api/system/dictionary/{id}/	3	1	10
40	\N	1	1	2022-06-10 15:08:45.470793+08	2022-06-10 15:08:45.470793+08	编辑	Update	/api/system/area/{id}/	2	1	11
41	\N	1	1	2022-06-10 15:08:45.472847+08	2022-06-10 15:08:45.472847+08	查询	Search	/api/system/area/	0	1	11
42	\N	1	1	2022-06-10 15:08:45.474859+08	2022-06-10 15:08:45.474859+08	详情	Retrieve	/api/system/area/{id}/	0	1	11
43	\N	1	1	2022-06-10 15:08:45.476952+08	2022-06-10 15:08:45.476952+08	新增	Create	/api/system/area/	1	1	11
44	\N	1	1	2022-06-10 15:08:45.478947+08	2022-06-10 15:08:45.478947+08	删除	Delete	/api/system/area/{id}/	3	1	11
45	\N	1	1	2022-06-10 15:08:45.480977+08	2022-06-10 15:08:45.480977+08	详情	Retrieve	/api/system/operation_log/{id}/	0	1	16
46	\N	1	1	2022-06-10 15:08:45.483354+08	2022-06-10 15:08:45.483354+08	查询	Search	/api/system/operation_log/	0	1	16
47	\N	1	1	2022-06-10 15:08:45.485398+08	2022-06-10 15:08:45.485398+08	导出	Export	/api/system/user/export/	1	1	3
48	\N	1	1	2022-06-10 15:08:45.487451+08	2022-06-10 15:08:45.487451+08	导入	Import	/api/system/user/import/	1	1	3
49	\N	1	1	2022-06-10 15:08:45.48954+08	2022-06-10 15:08:45.48954+08	详情	Retrieve	/api/system/file/{id}/	0	1	13
50	\N	1	1	2022-06-10 15:08:45.491586+08	2022-06-10 15:08:45.491586+08	查询	Search	/api/system/file/	0	1	13
51	\N	1	1	2022-06-10 15:08:45.493581+08	2022-06-10 15:08:45.493581+08	删除	Delete	/api/system/file/{id}/	3	1	13
52	\N	1	1	2022-06-10 15:08:45.495733+08	2022-06-10 15:08:45.495733+08	编辑	Update	/api/system/file/{id}/	1	1	13
53	\N	1	1	2022-06-10 15:08:45.49781+08	2022-06-10 15:08:45.49781+08	重置密码	ResetPwd	/api/system/user/reset_password/{id}/	2	1	3
54	\N	1	1	2022-06-10 15:08:45.499804+08	2022-06-10 15:08:45.499804+08	查询	Search	/api/system/login_log/	0	1	20
55	\N	1	1	2022-06-10 15:08:45.501848+08	2022-06-10 15:08:45.501848+08	详情	Retrieve	/api/system/login_log/{id}/	0	1	20
\.


--
-- Data for Name: api_system_operation_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_operation_log (id, description, modifier, dept_belong_id, update_datetime, create_datetime, request_modular, request_path, request_body, request_method, request_msg, request_ip, request_browser, response_code, request_os, json_result, status, creator_id) FROM stdin;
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
\.


--
-- Data for Name: api_system_post; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_post (id, description, modifier, dept_belong_id, update_datetime, create_datetime, name, code, sort, status, creator_id) FROM stdin;
\.


--
-- Data for Name: api_system_role; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_role (id, description, modifier, dept_belong_id, update_datetime, create_datetime, name, key, sort, status, admin, data_range, remark, creator_id) FROM stdin;
1	\N	1	1	2022-06-10 15:08:45.507856+08	2022-06-10 15:08:45.507856+08	管理员	admin	1	t	t	3	\N	1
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
-- Data for Name: api_system_role_permission; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_system_role_permission (id, role_id, menubutton_id) FROM stdin;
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
52	1	52
53	1	53
54	1	54
55	1	55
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

COPY public.api_system_users (password, last_login, is_superuser, first_name, last_name, is_staff, is_active, date_joined, id, description, modifier, dept_belong_id, update_datetime, create_datetime, username, email, mobile, avatar, name, gender, user_type, creator_id, dept_id) FROM stdin;
pbkdf2_sha256$320000$uj5E52PGdwl2jFDFItfRdE$L5WpVnmlNeTCygKOnjC2jn/ztZpAXJ0dr3ReT1tYfUI=	\N	f			t	t	2022-06-10 15:08:45.565399+08	2		1		2022-06-10 15:08:45.565399+08	2022-06-10 15:08:45.565399+08	admin	api@django-vue-admin.com	13333333333		管理员	1	0	\N	1
pbkdf2_sha256$320000$fCadwBIAzUdH5Azo73H3dQ$m3JZgCZ884ruVEZuhTWy/Tzpe0npFah2htHqkadD8Io=	2022-06-22 17:54:49.22921+08	t			t	t	2022-06-10 15:08:45.561408+08	1	\N	1	1	2022-06-22 17:54:49.230208+08	2022-06-10 15:08:45.562407+08	superadmin	api@django-vue-admin.com	13333333333	\N	超级管理员	1	0	\N	1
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

COPY public.api_system_white_list (id, description, modifier, dept_belong_id, update_datetime, create_datetime, url, method, enable_datasource, creator_id) FROM stdin;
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
2	8+2=	10	eb77a2b2047fc4629a67e180f0afcd1835ca5ff2	2022-06-13 09:09:53.884886+08
5	7+2=	9	d81fc28ff0aa4895584ab03047a486bab55292dc	2022-06-13 13:46:11.456211+08
10	6-1=	5	5f1648101ddb7d3d853a1ed5f38b64d9469b741b	2022-06-14 10:19:45.052203+08
12	9-4=	5	9b72b54cc4a3f78fbc3dd69fccacf72d452b4809	2022-06-16 11:15:29.178374+08
14	4*5=	20	3354041804d8f8c75765edc79cc40be40da7933b	2022-06-16 16:18:55.515531+08
16	4+3=	7	37a03b69f1e707ac48908b111d831c05248145be	2022-06-16 17:27:58.203522+08
21	4*10=	40	040f1a5a4cfda72e477a6acb8626f97ad036c027	2022-06-16 17:49:40.701088+08
26	10-6=	4	8a1dcc93b5e41c95e1cb5e1ef4da4617b8e5c252	2022-06-17 16:35:07.052492+08
29	7*8=	56	d21028717ff004b973442525f3d04a6978a782ee	2022-06-20 07:56:17.450617+08
32	6*2=	12	1bb78cfb932778de03962dae093ff5dce4288bd5	2022-06-20 08:52:49.150487+08
33	9-3=	6	5c563b65e7599c9a9261ce37fa5bc19ba9aa3575	2022-06-20 08:59:03.113979+08
36	8+4=	12	b42f0d7db735fadb4c8ceaf44084e10a59ac9472	2022-06-20 09:16:25.796572+08
38	10+3=	13	5d78a66d2abfc7d13377ba9e4183bb592973c219	2022-06-20 09:17:49.970207+08
40	2*4=	8	418653c96b566702d047438cc5e9d39aefde4b4f	2022-06-20 09:18:38.086479+08
42	6-3=	3	72840bc63315e6cb30b9b8347a118fe32a1379e6	2022-06-20 09:24:35.792876+08
44	9+2=	11	65cb27ae0350c15232231a05bcb245ee138ce0e0	2022-06-20 09:38:50.012764+08
46	5+10=	15	34ab3edfbbe7612be415885a233085ecf3271e39	2022-06-20 09:39:58.801034+08
49	9-7=	2	8e2ba520289bda226f443d63b2a496e8a7ef5784	2022-06-20 09:45:16.091765+08
51	2*2=	4	a2397f18c2f0f0aea255dfdf8ed31f13b958327e	2022-06-20 09:47:21.511088+08
53	6-5=	1	b9ad52d9a6a6d063429487eb389cf7cb254a4799	2022-06-20 09:51:35.146664+08
55	5*6=	30	681e2924e38d3d2aba624b82a0bb99b369f4a9ef	2022-06-20 09:53:13.191453+08
58	9-4=	5	45a56636d9ea7b64828df4eb488e274395378355	2022-06-20 17:14:21.561862+08
59	10+1=	11	f8c5596907e62c48ade43f4e0868eb1a81100cbd	2022-06-20 17:14:25.270162+08
61	5-1=	4	4449fa3a6aa178926519ef1f7cb334d7ce1ed405	2022-06-21 09:25:55.309801+08
62	9*7=	63	4c2dabde8c9f49c9459a727f8b16b5886483ce73	2022-06-21 09:26:00.464584+08
64	10*4=	40	aa19e6a4ba0c5eb8917b76412ca3e24c38b32f31	2022-06-21 14:00:46.170146+08
68	4*2=	8	27ae7bc9192de2afbdae6a78c3674b7aeaed035e	2022-06-22 09:18:55.285952+08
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
\.


--
-- Data for Name: django_session; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.django_session (session_key, session_data, expire_date) FROM stdin;
siiehoe114tmk8if7e89orb84znu4lwz	.eJxVizsOAiEQQO9CbTbDwCxgqQchwy8QvxGojHdXky20fZ-n8DxH9bPnh29J7IUUu18WOJ7y9Sv43pY52rkvG-vLcfZxuxy25O-r3OtnApM5AjmllAVgYoeISYMqGpOxBcmq4FbOpEhrkMDFlDVQLggRnRSvN5BqM38:1o0w9J:PF8hq13wbt1uz6DE6NsDwbe0paPJCa-jUhLSxvVlSXQ	2022-06-28 10:19:21.54194+08
q5691y7ly8xm3lxvtpaplg76ogo3p0ah	.eJxVizsOAiEQQO9CbTbDwCxgqQchwy8QvxGojHdXky20fZ-n8DxH9bPnh29J7IUUu18WOJ7y9Sv43pY52rkvG-vLcfZxuxy25O-r3OtnApM5AjmllAVgYoeISYMqGpOxBcmq4FbOpEhrkMDFlDVQLggRnRSvN5BqM38:1o1mSO:WzihAHC47AxxSxaAQXyAafjbZOHwVMcvuBP1gj8kSck	2022-06-30 18:10:32.394397+08
\.


--
-- Name: api_system_area_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_area_id_seq', 1, false);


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

SELECT pg_catalog.setval('public.api_system_dept_id_seq', 1, false);


--
-- Name: api_system_dict_data_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_dict_data_id_seq', 1, false);


--
-- Name: api_system_dict_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_dict_type_id_seq', 3, true);


--
-- Name: api_system_file_list_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_file_list_id_seq', 1, false);


--
-- Name: api_system_login_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_login_log_id_seq', 1, false);


--
-- Name: api_system_menu_button_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_menu_button_id_seq', 1, false);


--
-- Name: api_system_menu_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_menu_id_seq', 1, false);


--
-- Name: api_system_operation_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_operation_log_id_seq', 59, true);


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

SELECT pg_catalog.setval('public.api_system_role_menu_id_seq', 17, true);


--
-- Name: api_system_role_permission_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.api_system_role_permission_id_seq', 55, true);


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

SELECT pg_catalog.setval('public.captcha_captchastore_id_seq', 84, true);


--
-- Name: django_content_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.django_content_type_id_seq', 23, true);


--
-- Name: django_migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.django_migrations_id_seq', 36, true);


--
-- Name: api_system_area api_system_area_code_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_area
    ADD CONSTRAINT api_system_area_code_key UNIQUE (code);


--
-- Name: api_system_area api_system_area_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_area
    ADD CONSTRAINT api_system_area_pkey PRIMARY KEY (id);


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
-- Name: api_system_menu_button api_system_menu_button_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_menu_button
    ADD CONSTRAINT api_system_menu_button_pkey PRIMARY KEY (id);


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
-- Name: api_system_role_permission api_system_role_permission_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_role_permission
    ADD CONSTRAINT api_system_role_permission_pkey PRIMARY KEY (id);


--
-- Name: api_system_role_permission api_system_role_permission_role_id_menubutton_id_fefe77dc_uniq; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_system_role_permission
    ADD CONSTRAINT api_system_role_permission_role_id_menubutton_id_fefe77dc_uniq UNIQUE (role_id, menubutton_id);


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
-- Name: api_system_area_code_5c099dfd_like; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_area_code_5c099dfd_like ON public.api_system_area USING btree (code varchar_pattern_ops);


--
-- Name: api_system_area_creator_id_19cae572; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_area_creator_id_19cae572 ON public.api_system_area USING btree (creator_id);


--
-- Name: api_system_area_pcode_id_9e7d3d45; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_area_pcode_id_9e7d3d45 ON public.api_system_area USING btree (pcode_id);


--
-- Name: api_system_area_pcode_id_9e7d3d45_like; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_area_pcode_id_9e7d3d45_like ON public.api_system_area USING btree (pcode_id varchar_pattern_ops);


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
-- Name: api_system_menu_button_creator_id_6daaee64; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_menu_button_creator_id_6daaee64 ON public.api_system_menu_button USING btree (creator_id);


--
-- Name: api_system_menu_button_menu_id_6bf6d242; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_menu_button_menu_id_6bf6d242 ON public.api_system_menu_button USING btree (menu_id);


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
-- Name: api_system_role_permission_menubutton_id_446a431f; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_role_permission_menubutton_id_446a431f ON public.api_system_role_permission USING btree (menubutton_id);


--
-- Name: api_system_role_permission_role_id_c1f9a3b6; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX api_system_role_permission_role_id_c1f9a3b6 ON public.api_system_role_permission USING btree (role_id);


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

