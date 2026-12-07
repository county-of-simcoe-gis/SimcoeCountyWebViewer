-- Table: public.tbl_search

-- DROP TABLE IF EXISTS public.tbl_search;

CREATE TABLE IF NOT EXISTS public.tbl_search
(
    id integer NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 2147483647 CACHE 1 ),
    name text COLLATE pg_catalog."default" NOT NULL,
    alias text COLLATE pg_catalog."default",
    type text COLLATE pg_catalog."default",
    municipality text COLLATE pg_catalog."default",
    type_id character varying COLLATE pg_catalog."default" NOT NULL,
    geojson text COLLATE pg_catalog."default",
    geojson_extent character varying COLLATE pg_catalog."default",
    location_id text COLLATE pg_catalog."default",
    priority integer,
    geojson_point character varying COLLATE pg_catalog."default",
    is_open_data boolean,
    wkt text COLLATE pg_catalog."default",
    wkt_extent character varying COLLATE pg_catalog."default",
    wkt_point character varying COLLATE pg_catalog."default",
    CONSTRAINT tbl_search_pk PRIMARY KEY (id)
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public.tbl_search
    OWNER to postgres;
-- Index: tbl_search_idx_alias

-- DROP INDEX IF EXISTS public.tbl_search_idx_alias;

CREATE INDEX IF NOT EXISTS tbl_search_idx_alias
    ON public.tbl_search USING gin
    (alias COLLATE pg_catalog."default" gin_trgm_ops)
;
-- Index: tbl_search_idx_name

-- DROP INDEX IF EXISTS public.tbl_search_idx_name;

CREATE INDEX IF NOT EXISTS tbl_search_idx_name
    ON public.tbl_search USING gin
    (name COLLATE pg_catalog."default" gin_trgm_ops)
;
-- Index: tbl_search_idx_priority

-- DROP INDEX IF EXISTS public.tbl_search_idx_priority;

CREATE INDEX IF NOT EXISTS tbl_search_idx_priority
    ON public.tbl_search USING btree
    (priority ASC NULLS LAST)
;
-- Index: tbl_search_idx_type

-- DROP INDEX IF EXISTS public.tbl_search_idx_type;

CREATE INDEX IF NOT EXISTS tbl_search_idx_type
    ON public.tbl_search USING btree
    (type COLLATE pg_catalog."default" ASC NULLS LAST)
;
-- Index: tbl_search_trgm_idx_alias

-- DROP INDEX IF EXISTS public.tbl_search_trgm_idx_alias;

CREATE INDEX IF NOT EXISTS tbl_search_trgm_idx_alias
    ON public.tbl_search USING gin
    (alias COLLATE pg_catalog."default" gin_trgm_ops)
;
-- Index: tbl_search_trgm_idx_name

-- DROP INDEX IF EXISTS public.tbl_search_trgm_idx_name;

CREATE INDEX IF NOT EXISTS tbl_search_trgm_idx_name
    ON public.tbl_search USING gin
    (name COLLATE pg_catalog."default" gin_trgm_ops)
;
-- Index: tbl_search_trgm_idx_priority

-- DROP INDEX IF EXISTS public.tbl_search_trgm_idx_priority;

CREATE INDEX IF NOT EXISTS tbl_search_trgm_idx_priority
    ON public.tbl_search USING btree
    (priority ASC NULLS LAST)
;