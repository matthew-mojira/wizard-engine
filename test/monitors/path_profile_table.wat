;; A br_table with only a default, and a br_table with three labels and a default.
;; The second is called with the index of each label, the first index past the end, and -1.
(module
  (func $only_default (export "only_default") (param $x i32) (result i32)
    (block $L0 (br_table $L0 (local.get $x)))
    (i32.const 1))
  (func $table (export "table") (param $x i32) (result i32)
    (block $D
      (block $L2
        (block $L1
          (block $L0
            (br_table $L0 $L1 $L2 $D (local.get $x)))
          (return (i32.const 10)))
        (return (i32.const 11)))
      (return (i32.const 12)))
    (i32.const 13))
  (func (export "main")
    (drop (call $only_default (i32.const 0)))
    (drop (call $only_default (i32.const 5)))
    (drop (call $table (i32.const 0)))
    (drop (call $table (i32.const 1)))
    (drop (call $table (i32.const 1)))
    (drop (call $table (i32.const 2)))
    (drop (call $table (i32.const 2)))
    (drop (call $table (i32.const 2)))
    (drop (call $table (i32.const 3)))
    (drop (call $table (i32.const 3)))
    (drop (call $table (i32.const -1)))
    (drop (call $table (i32.const -1))))
)
