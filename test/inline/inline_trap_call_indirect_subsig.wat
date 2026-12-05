;; Test: call_indirect inside an inlined function traps on a non-final signature mismatch.
;; The runtime subtype check returns null. $wrap is inlined into main.
;; The trace must list each frame once:
;;   main -> $wrap -> !trap[FUNC_SIG_MISMATCH]
(module
  (type $t (sub (func)))

  (func $k (param i32))

  ;; This function gets inlined into main.
  (func $wrap
    i32.const 0
    call_indirect (type $t))

  (table 1 funcref)
  (elem (i32.const 0) $k)

  (func (export "main")
    call $wrap)
)
