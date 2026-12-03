;; Branches inside other branches: three if/else nested inside each other, an if/else inside a br_table arm,
;; a br_table inside an if arm, and br_table arms that all go to one block, which then continues.
(module
  (func $deep (export "deep") (param $x i32) (param $y i32) (param $z i32) (result i32)
    (if (result i32) (local.get $x)
      (then
        (if (result i32) (local.get $y)
          (then
            (if (result i32) (local.get $z)
              (then (i32.const 1))
              (else (i32.const 2))))
          (else (i32.const 3))))
      (else (i32.const 4))))
  (func $if_in_table (export "if_in_table") (param $x i32) (param $y i32) (result i32)
    (block $L1
      (block $L0
        (br_table $L0 $L1 (local.get $x)))
      (return (if (result i32) (local.get $y) (then (i32.const 1)) (else (i32.const 2)))))
    (i32.const 3))
  (func $table_in_if (export "table_in_if") (param $x i32) (param $y i32) (result i32)
    (if (local.get $x)
      (then
        (block $M1
          (block $M0
            (br_table $M0 $M1 (local.get $y)))
          (return (i32.const 10)))
        (return (i32.const 20))))
    (i32.const 30))
  (func $join (export "join") (param $x i32) (result i32)
    (local $r i32)
    (block $done
      (block $L2
        (block $L1
          (block $L0
            (br_table $L0 $L1 $L2 (local.get $x)))
          (local.set $r (i32.const 10))
          (br $done))
        (local.set $r (i32.const 20))
        (br $done))
      (local.set $r (i32.const 30)))
    (i32.add (local.get $r) (i32.const 1)))
  (func (export "main")
    (drop (call $deep (i32.const 1) (i32.const 1) (i32.const 1)))
    (drop (call $deep (i32.const 1) (i32.const 1) (i32.const 0)))
    (drop (call $deep (i32.const 1) (i32.const 1) (i32.const 0)))
    (drop (call $deep (i32.const 1) (i32.const 0) (i32.const 0)))
    (drop (call $deep (i32.const 1) (i32.const 0) (i32.const 0)))
    (drop (call $deep (i32.const 1) (i32.const 0) (i32.const 0)))
    (drop (call $deep (i32.const 0) (i32.const 0) (i32.const 0)))
    (drop (call $deep (i32.const 0) (i32.const 0) (i32.const 0)))
    (drop (call $deep (i32.const 0) (i32.const 0) (i32.const 0)))
    (drop (call $deep (i32.const 0) (i32.const 0) (i32.const 0)))
    (drop (call $if_in_table (i32.const 0) (i32.const 1)))
    (drop (call $if_in_table (i32.const 0) (i32.const 0)))
    (drop (call $if_in_table (i32.const 0) (i32.const 0)))
    (drop (call $if_in_table (i32.const 1) (i32.const 0)))
    (drop (call $if_in_table (i32.const 1) (i32.const 0)))
    (drop (call $if_in_table (i32.const 1) (i32.const 0)))
    (drop (call $table_in_if (i32.const 1) (i32.const 0)))
    (drop (call $table_in_if (i32.const 1) (i32.const 1)))
    (drop (call $table_in_if (i32.const 1) (i32.const 1)))
    (drop (call $table_in_if (i32.const 0) (i32.const 0)))
    (drop (call $table_in_if (i32.const 0) (i32.const 0)))
    (drop (call $table_in_if (i32.const 0) (i32.const 0)))
    (drop (call $join (i32.const 0)))
    (drop (call $join (i32.const 1)))
    (drop (call $join (i32.const 1)))
    (drop (call $join (i32.const 2)))
    (drop (call $join (i32.const 2)))
    (drop (call $join (i32.const 2))))
)
