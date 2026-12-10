drop extension if exists datasketches cascade;
create extension datasketches;

-- binary send and receive, used by COPY (FORMAT binary) and by tools such as
-- Citus (#72): copy one sketch of each type out and back in
drop table if exists binary_io_test;
create table binary_io_test as select
  cpc_sketch_build(1) as cpc,
  theta_sketch_build(1) as theta,
  hll_sketch_build(1) as hll,
  kll_float_sketch_build(1) as kll_float,
  kll_double_sketch_build(1) as kll_double,
  frequent_strings_sketch_build(8, 'a') as fi,
  aod_sketch_build(1, array[1]) as aod,
  req_float_sketch_build(1) as req,
  quantiles_double_sketch_build(1) as quantiles;

\copy binary_io_test to 'test/results/binary_io_test.bin' with (format binary)
create table binary_io_copy (like binary_io_test);
\copy binary_io_copy from 'test/results/binary_io_test.bin' with (format binary)

select a.cpc::bytea = b.cpc::bytea as cpc,
       a.theta::bytea = b.theta::bytea as theta,
       a.hll::bytea = b.hll::bytea as hll,
       a.kll_float::bytea = b.kll_float::bytea as kll_float,
       a.kll_double::bytea = b.kll_double::bytea as kll_double,
       a.fi::bytea = b.fi::bytea as fi,
       a.aod::bytea = b.aod::bytea as aod,
       a.req::bytea = b.req::bytea as req,
       a.quantiles::bytea = b.quantiles::bytea as quantiles
from binary_io_test a, binary_io_copy b;

drop table binary_io_copy;
drop table binary_io_test;
drop extension datasketches;
