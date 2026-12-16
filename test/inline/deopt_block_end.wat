;; Deoptimize at a block end that is reached both by a branch and by falling
;; through, with a value carried out of the block and a value below it.
(module
  (import "wizeng" "puti" (func $puti (param i32)))
  (import "wizeng" "putc" (func $putc (param i32)))

  ;; Returns 52 if p is 0, otherwise 51 + 10p.
  (func $pick (param i32) (result i32)
    i32.const 50
    block (result i32)
      i32.const 1
      local.get 0
      br_if 0
      drop
      i32.const 2
    end                 ;; deopt point
    i32.add
    local.get 0
    i32.const 10
    i32.mul
    i32.add
  )

  (func (export "main")
    i32.const 0
    call $pick
    call $puti
    i32.const 10
    call $putc
    i32.const 3
    call $pick
    call $puti
    i32.const 10
    call $putc
  )
)
