;; Deoptimize at a loop header in a function that is not inlined, with a value
;; on the operand stack below the loop.
(module
  (import "wizeng" "puti" (func $puti (param i32)))
  (import "wizeng" "putc" (func $putc (param i32)))

  ;; Returns 100 + n(n - 1) / 2.
  (func $sum (param i32) (result i32)
    (local $i i32) (local $acc i32)
    i32.const 100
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

  (func (export "main")
    i32.const 5
    call $sum
    call $puti
    i32.const 10
    call $putc
    i32.const 10
    call $sum
    call $puti
    i32.const 10
    call $putc
  )
)
