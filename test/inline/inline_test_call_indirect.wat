;; Test: successful call_indirect from an inlined function.
;; $wrap is inlined into main and calls table[0] via call_indirect.
;; main returns 42 if the call succeeds.
(module
  (type $t (func (result i32)))

  (func $k (result i32)
    i32.const 42)

  ;; This function gets inlined into main.
  (func $wrap (result i32)
    i32.const 0
    call_indirect (type $t))

  (table 1 funcref)
  (elem (i32.const 0) $k)

  (func (export "main") (result i32)
    call $wrap)
)
