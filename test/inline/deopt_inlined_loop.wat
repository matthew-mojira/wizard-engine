;; Deoptimize at a loop header inside a callee inlined two levels deep, with a
;; value on the operand stack below the loop.
(module
  (import "wizeng" "puti" (func $puti (param i32)))
  (import "wizeng" "putc" (func $putc (param i32)))

  ;; Returns 3 + n(n - 1) / 2.
  (func $leaf (param i32) (result i32)
    (local $i i32) (local $acc i32)
    i32.const 3
    loop $l             ;; deopt point
      local.get $acc
      local.get $i
      i32.add
      local.set $acc
      local.get $i
      i32.const 1
      i32.add
      local.tee $i
      local.get 0
      i32.lt_s
      br_if $l
    end
    local.get $acc
    i32.add
  )

  ;; Returns 100 + leaf(n).
  (func $mid (param i32) (result i32)
    i32.const 100
    local.get 0
    call $leaf
    i32.add
  )

  (func (export "main")
    i32.const 5000
    i32.const 6
    call $mid
    i32.add
    call $puti          ;; 5118
    i32.const 10
    call $putc
    i32.const 5000
    i32.const 4
    call $mid
    i32.add
    call $puti          ;; 5109
    i32.const 10
    call $putc
  )
)
