;; Deoptimize at a plain instruction in a function that is not inlined, with
;; constants, i32, i64 and f64 values on the operand stack and a local that is
;; never written.
(module
  (import "wizeng" "puti" (func $puti (param i32)))
  (import "wizeng" "putc" (func $putc (param i32)))

  ;; Returns 6p + 1009.
  (func $f (param i32) (result i32)
    (local $a i64) (local $d f64) (local $z i32) (local $t i32) (local $x i64)
    local.get 0
    i64.extend_i32_s
    i64.const 0x100000000
    i64.add
    local.set $a        ;; a = p + 2^32
    local.get 0
    f64.convert_i32_s
    f64.const 0.5
    f64.add
    local.set $d        ;; d = p + 0.5
    i32.const 7         ;; [7]
    local.get 0
    i32.const 3
    i32.mul             ;; [7, 3p]
    local.get $a
    i64.const 1
    i64.add             ;; [7, 3p, p + 2^32 + 1]
    local.get $d
    f64.const 2.0
    f64.mul             ;; [7, 3p, p + 2^32 + 1, 2p + 1.0]
    nop                 ;; deopt point
    i32.trunc_f64_s
    local.set $t        ;; t = 2p + 1
    local.set $x        ;; x = p + 2^32 + 1
    i32.add             ;; 3p + 7
    local.get $x
    i32.wrap_i64
    i32.add             ;; 4p + 8
    local.get $x
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32.const 1000
    i32.mul
    i32.add             ;; 4p + 1008
    local.get $t
    i32.add             ;; 6p + 1009
    local.get $z
    i32.add
  )

  (func (export "main")
    (local $i i32)
    loop $l
      local.get $i
      call $f
      call $puti
      i32.const 10
      call $putc
      local.get $i
      i32.const 1
      i32.add
      local.tee $i
      i32.const 4
      i32.lt_s
      br_if $l
    end
  )
)
