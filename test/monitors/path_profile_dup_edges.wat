;; Functions where two edges reach the same block, so both edges count as one path: an if with an empty then arm,
;; a br_if to the end of its own block, and a br_table that lists the same labels more than once, including as the default.
;; Also nested empty blocks, which are skipped.
(module
  (func $empty_then (export "empty_then") (param $x i32) (result i32)
    (if (local.get $x) (then))
    (i32.const 1))
  (func $br_if_to_end (export "br_if_to_end") (param $x i32) (result i32)
    (block $L (br_if $L (local.get $x)))
    (i32.const 2))
  (func $table_dups (export "table_dups") (param $x i32) (result i32)
    (block $L1
      (block $L0
        (br_table $L0 $L1 $L0 $L1 (local.get $x)))
      (return (i32.const 10)))
    (i32.const 20))
  (func $nested_empty (export "nested_empty") (result i32)
    (block (block (block)))
    (i32.const 3))
  (func (export "main")
    (drop (call $empty_then (i32.const 0)))
    (drop (call $empty_then (i32.const 1)))
    (drop (call $br_if_to_end (i32.const 0)))
    (drop (call $br_if_to_end (i32.const 1)))
    (drop (call $table_dups (i32.const 0)))
    (drop (call $table_dups (i32.const 1)))
    (drop (call $table_dups (i32.const 2)))
    (drop (call $table_dups (i32.const 3)))
    (drop (call $table_dups (i32.const 9)))
    (drop (call $nested_empty)))
)
