-- Licensed to the Apache Software Foundation (ASF) under one
-- or more contributor license agreements.  See the NOTICE file
-- distributed with this work for additional information
-- regarding copyright ownership.  The ASF licenses this file
-- to you under the Apache License, Version 2.0 (the
-- "License"); you may not use this file except in compliance
-- with the License.  You may obtain a copy of the License at
--
--   http://www.apache.org/licenses/LICENSE-2.0
--
-- Unless required by applicable law or agreed to in writing,
-- software distributed under the License is distributed on an
-- "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
-- KIND, either express or implied.  See the License for the
-- specific language governing permissions and limitations
-- under the License.

-- binary send and receive functions for every sketch type, so that
-- COPY (FORMAT binary) and the binary protocol work with sketches

CREATE OR REPLACE FUNCTION aod_sketch_recv(internal) RETURNS aod_sketch
    AS 'bytearecv'
    LANGUAGE internal STRICT IMMUTABLE PARALLEL SAFE;

CREATE OR REPLACE FUNCTION aod_sketch_send(aod_sketch) RETURNS bytea
    AS 'byteasend'
    LANGUAGE internal STRICT IMMUTABLE PARALLEL SAFE;

ALTER TYPE aod_sketch SET (RECEIVE = aod_sketch_recv, SEND = aod_sketch_send);

CREATE OR REPLACE FUNCTION cpc_sketch_recv(internal) RETURNS cpc_sketch
    AS 'bytearecv'
    LANGUAGE internal STRICT IMMUTABLE PARALLEL SAFE;

CREATE OR REPLACE FUNCTION cpc_sketch_send(cpc_sketch) RETURNS bytea
    AS 'byteasend'
    LANGUAGE internal STRICT IMMUTABLE PARALLEL SAFE;

ALTER TYPE cpc_sketch SET (RECEIVE = cpc_sketch_recv, SEND = cpc_sketch_send);

CREATE OR REPLACE FUNCTION frequent_strings_sketch_recv(internal) RETURNS frequent_strings_sketch
    AS 'bytearecv'
    LANGUAGE internal STRICT IMMUTABLE PARALLEL SAFE;

CREATE OR REPLACE FUNCTION frequent_strings_sketch_send(frequent_strings_sketch) RETURNS bytea
    AS 'byteasend'
    LANGUAGE internal STRICT IMMUTABLE PARALLEL SAFE;

ALTER TYPE frequent_strings_sketch SET (RECEIVE = frequent_strings_sketch_recv, SEND = frequent_strings_sketch_send);

CREATE OR REPLACE FUNCTION hll_sketch_recv(internal) RETURNS hll_sketch
    AS 'bytearecv'
    LANGUAGE internal STRICT IMMUTABLE PARALLEL SAFE;

CREATE OR REPLACE FUNCTION hll_sketch_send(hll_sketch) RETURNS bytea
    AS 'byteasend'
    LANGUAGE internal STRICT IMMUTABLE PARALLEL SAFE;

ALTER TYPE hll_sketch SET (RECEIVE = hll_sketch_recv, SEND = hll_sketch_send);

CREATE OR REPLACE FUNCTION kll_double_sketch_recv(internal) RETURNS kll_double_sketch
    AS 'bytearecv'
    LANGUAGE internal STRICT IMMUTABLE PARALLEL SAFE;

CREATE OR REPLACE FUNCTION kll_double_sketch_send(kll_double_sketch) RETURNS bytea
    AS 'byteasend'
    LANGUAGE internal STRICT IMMUTABLE PARALLEL SAFE;

ALTER TYPE kll_double_sketch SET (RECEIVE = kll_double_sketch_recv, SEND = kll_double_sketch_send);

CREATE OR REPLACE FUNCTION kll_float_sketch_recv(internal) RETURNS kll_float_sketch
    AS 'bytearecv'
    LANGUAGE internal STRICT IMMUTABLE PARALLEL SAFE;

CREATE OR REPLACE FUNCTION kll_float_sketch_send(kll_float_sketch) RETURNS bytea
    AS 'byteasend'
    LANGUAGE internal STRICT IMMUTABLE PARALLEL SAFE;

ALTER TYPE kll_float_sketch SET (RECEIVE = kll_float_sketch_recv, SEND = kll_float_sketch_send);

CREATE OR REPLACE FUNCTION quantiles_double_sketch_recv(internal) RETURNS quantiles_double_sketch
    AS 'bytearecv'
    LANGUAGE internal STRICT IMMUTABLE PARALLEL SAFE;

CREATE OR REPLACE FUNCTION quantiles_double_sketch_send(quantiles_double_sketch) RETURNS bytea
    AS 'byteasend'
    LANGUAGE internal STRICT IMMUTABLE PARALLEL SAFE;

ALTER TYPE quantiles_double_sketch SET (RECEIVE = quantiles_double_sketch_recv, SEND = quantiles_double_sketch_send);

CREATE OR REPLACE FUNCTION req_float_sketch_recv(internal) RETURNS req_float_sketch
    AS 'bytearecv'
    LANGUAGE internal STRICT IMMUTABLE PARALLEL SAFE;

CREATE OR REPLACE FUNCTION req_float_sketch_send(req_float_sketch) RETURNS bytea
    AS 'byteasend'
    LANGUAGE internal STRICT IMMUTABLE PARALLEL SAFE;

ALTER TYPE req_float_sketch SET (RECEIVE = req_float_sketch_recv, SEND = req_float_sketch_send);

CREATE OR REPLACE FUNCTION theta_sketch_recv(internal) RETURNS theta_sketch
    AS 'bytearecv'
    LANGUAGE internal STRICT IMMUTABLE PARALLEL SAFE;

CREATE OR REPLACE FUNCTION theta_sketch_send(theta_sketch) RETURNS bytea
    AS 'byteasend'
    LANGUAGE internal STRICT IMMUTABLE PARALLEL SAFE;

ALTER TYPE theta_sketch SET (RECEIVE = theta_sketch_recv, SEND = theta_sketch_send);

-- Kolmogorov-Smirnov test for the KLL and classic quantiles sketches

CREATE OR REPLACE FUNCTION kll_float_sketch_ks_delta(kll_float_sketch, kll_float_sketch) RETURNS double precision
    AS '$libdir/datasketches', 'pg_kll_float_sketch_ks_delta'
    LANGUAGE C STRICT IMMUTABLE PARALLEL SAFE;

CREATE OR REPLACE FUNCTION kll_float_sketch_ks_threshold(kll_float_sketch, kll_float_sketch, double precision) RETURNS double precision
    AS '$libdir/datasketches', 'pg_kll_float_sketch_ks_threshold'
    LANGUAGE C STRICT IMMUTABLE PARALLEL SAFE;

CREATE OR REPLACE FUNCTION kll_float_sketch_ks_test(kll_float_sketch, kll_float_sketch, double precision) RETURNS boolean
    AS '$libdir/datasketches', 'pg_kll_float_sketch_ks_test'
    LANGUAGE C STRICT IMMUTABLE PARALLEL SAFE;

CREATE OR REPLACE FUNCTION kll_double_sketch_ks_delta(kll_double_sketch, kll_double_sketch) RETURNS double precision
    AS '$libdir/datasketches', 'pg_kll_double_sketch_ks_delta'
    LANGUAGE C STRICT IMMUTABLE PARALLEL SAFE;

CREATE OR REPLACE FUNCTION kll_double_sketch_ks_threshold(kll_double_sketch, kll_double_sketch, double precision) RETURNS double precision
    AS '$libdir/datasketches', 'pg_kll_double_sketch_ks_threshold'
    LANGUAGE C STRICT IMMUTABLE PARALLEL SAFE;

CREATE OR REPLACE FUNCTION kll_double_sketch_ks_test(kll_double_sketch, kll_double_sketch, double precision) RETURNS boolean
    AS '$libdir/datasketches', 'pg_kll_double_sketch_ks_test'
    LANGUAGE C STRICT IMMUTABLE PARALLEL SAFE;

CREATE OR REPLACE FUNCTION quantiles_double_sketch_ks_delta(quantiles_double_sketch, quantiles_double_sketch) RETURNS double precision
    AS '$libdir/datasketches', 'pg_quantiles_double_sketch_ks_delta'
    LANGUAGE C STRICT IMMUTABLE PARALLEL SAFE;

CREATE OR REPLACE FUNCTION quantiles_double_sketch_ks_threshold(quantiles_double_sketch, quantiles_double_sketch, double precision) RETURNS double precision
    AS '$libdir/datasketches', 'pg_quantiles_double_sketch_ks_threshold'
    LANGUAGE C STRICT IMMUTABLE PARALLEL SAFE;

CREATE OR REPLACE FUNCTION quantiles_double_sketch_ks_test(quantiles_double_sketch, quantiles_double_sketch, double precision) RETURNS boolean
    AS '$libdir/datasketches', 'pg_quantiles_double_sketch_ks_test'
    LANGUAGE C STRICT IMMUTABLE PARALLEL SAFE;
