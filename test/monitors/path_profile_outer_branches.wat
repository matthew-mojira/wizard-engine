;; Branches to outer labels and the dead code they leave behind: br_if to the outermost and middle of three blocks,
;; a br out of two blocks with dead code after it, a block that is only reached by falling out of a block that always
;; branches away, a return in the middle of a function, and an if/else where both arms return, followed by dead code.
(module
  (func $outer (export "outer") (param $x i32) (result i32)
    (local $r i32)
    (block $out
      (block $mid
        (block $in
          (br_if $out (i32.eqz (local.get $x)))
          (br_if $mid (i32.eq (local.get $x) (i32.const 1)))
          (local.set $r (i32.const 100)))
        (local.set $r (i32.add (local.get $r) (i32.const 10))))
      (local.set $r (i32.add (local.get $r) (i32.const 1))))
    (local.get $r))
  (func $br_dead (export "br_dead") (param $x i32) (result i32)
    (local $r i32)
    (block $a
      (block $b
        (block $c
          (br_if $b (local.get $x))
          (br $a)
          (local.set $r (i32.const 9)))
        (local.set $r (i32.const 8)))
      (local.set $r (i32.const 5)))
    (local.get $r))
  (func $mid_return (export "mid_return") (param $x i32) (result i32)
    (if (local.get $x) (then (return (i32.const 1))))
    (i32.const 2))
  (func $both_return (export "both_return") (param $x i32) (result i32)
    (if (local.get $x)
      (then (return (i32.const 1)))
      (else (return (i32.const 2))))
    (i32.const 3))
  (func (export "main")
    (drop (call $outer (i32.const 0)))
    (drop (call $outer (i32.const 1)))
    (drop (call $outer (i32.const 1)))
    (drop (call $outer (i32.const 2)))
    (drop (call $outer (i32.const 2)))
    (drop (call $outer (i32.const 2)))
    (drop (call $br_dead (i32.const 0)))
    (drop (call $br_dead (i32.const 1)))
    (drop (call $br_dead (i32.const 1)))
    (drop (call $mid_return (i32.const 0)))
    (drop (call $mid_return (i32.const 1)))
    (drop (call $mid_return (i32.const 1)))
    (drop (call $both_return (i32.const 0)))
    (drop (call $both_return (i32.const 1)))
    (drop (call $both_return (i32.const 1))))
)
