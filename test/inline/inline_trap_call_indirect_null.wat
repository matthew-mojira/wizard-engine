;; Test: call_indirect inside an inlined function traps on a null table entry.
;; $wrap is inlined into main. The trace must list each frame once:
;;   main -> $wrap -> !trap[FUNC_INVALID]
(module
  (type $t (func))

  ;; This function gets inlined into main.
  (func $wrap
    i32.const 0
    call_indirect (type $t))

  (table 1 funcref)

  (func (export "main")
    call $wrap)
)
