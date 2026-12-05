;; Fast handler contains a call_indirect through a final type, and the callee
;; has a different type. The exact signature check in the compiled code traps
;; FUNC_SIG_MISMATCH, and the trace must show main's frame and the fast
;; handler's frame.
;;
;; Func index layout: 0=widen (non-fast), 1=fast:wrap (fast handler), 2=main
;; table[0] = $widen
(module
  (type $t_i_i (func (param i32) (result i32)))
  (type $t_l_i (func (param i64) (result i32)))

  ;; non-fast callee with a different signature
  (func $widen (type $t_l_i) (param i64) (result i32)
    local.get 0
    i32.wrap_i64)

  ;; fast handler: dispatches indirectly through $t_i_i
  (func $wrap (export "fast:wrap") (param i32) (result i32)
    local.get 0
    i32.const 0           ;; table index
    call_indirect (type $t_i_i))

  (table 1 funcref)
  (elem (i32.const 0) $widen)

  (func (export "main") (result i32)
    i32.const 7
    call $wrap)
)
