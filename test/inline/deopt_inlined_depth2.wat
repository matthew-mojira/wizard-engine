;; Deoptimize inside a callee inlined two levels deep, with operands live below
;; the call's arguments at both levels.
(module
  (import "wizeng" "puti" (func $puti (param i32)))
  (import "wizeng" "putc" (func $putc (param i32)))

  ;; Returns 7a + 1.
  (func $leaf (param i32) (result i32)
    local.get 0
    i32.const 7
    i32.mul
    nop                 ;; deopt point
    i32.const 1
    i32.add
  )

  ;; Returns 100 + 7(a + 1) + 1.
  (func $mid (param i32) (result i32)
    i32.const 100
    local.get 0
    i32.const 1
    i32.add
    call $leaf
    i32.add
  )

  (func (export "main")
    i32.const 5000
    i32.const 20
    call $mid
    i32.add
    call $puti          ;; 5248
    i32.const 10
    call $putc
    i32.const 5000
    i32.const 3
    call $mid
    i32.add
    call $puti          ;; 5129
    i32.const 10
    call $putc
  )
)
