;; Fast handler contains a call_indirect with a table index past the end of
;; the table. The bounds check in the compiled code traps, and the trace must
;; show main's frame and the fast handler's frame.
;;
;; Func index layout: 0=double (non-fast), 1=fast:wrap (fast handler), 2=main
;; table[0] = $double, table size 1
(module
  (type $t_i_i (func (param i32) (result i32)))

  (func $double (param i32) (result i32)
    local.get 0
    local.get 0
    i32.add)

  ;; fast handler: dispatches indirectly through table slot 5, which is out of bounds
  (func $wrap (export "fast:wrap") (param i32) (result i32)
    local.get 0
    i32.const 5           ;; table index
    call_indirect (type $t_i_i))

  (table 1 funcref)
  (elem (i32.const 0) $double)

  (func (export "main") (result i32)
    i32.const 7
    call $wrap)
)
