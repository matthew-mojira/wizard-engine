;; Deoptimize inside a callee inlined into main, with operands of main live
;; below the call's arguments and the callee's result used after the call.
(module
  (import "wizeng" "puti" (func $puti (param i32)))
  (import "wizeng" "putc" (func $putc (param i32)))

  ;; Returns ab + a + 1.
  (func $callee (param i32 i32) (result i32)
    (local $t i32)
    local.get 0
    local.get 1
    i32.mul
    local.set $t
    local.get 0
    i32.const 1
    i32.add
    nop                 ;; deopt point
    local.get $t
    i32.add
  )

  (func (export "main")
    i32.const 1000
    i32.const 5
    i32.const 2
    i32.mul             ;; [1000, 10]
    i32.const 5
    i32.const 3
    call $callee        ;; [1000, 10, 21]
    i32.add
    i32.add
    call $puti          ;; 1031
    i32.const 10
    call $putc
    i32.const 2000
    i32.const 7
    i32.const 4
    call $callee        ;; [2000, 36]
    i32.add
    call $puti          ;; 2036
    i32.const 10
    call $putc
  )
)
