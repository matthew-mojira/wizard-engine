;; Fast handler contains a call_indirect through a non-final type, and the
;; callee's type is not a subtype of it. The exact signature check fails, the
;; runtime subtype check returns null, and the call traps FUNC_SIG_MISMATCH.
;; The trace must show main's frame and the fast handler's frame.
;;
;; Func index layout: 0=double (non-fast), 1=fast:wrap (fast handler), 2=main
;; table[0] = $double
(module
  (type $super (sub (func (param i32) (result i32))))
  (type $other (sub (func (param i64) (result i32))))

  ;; non-fast callee declared with an unrelated type
  (func $double (type $other) (param i64) (result i32)
    local.get 0
    i32.wrap_i64)

  ;; fast handler: dispatches indirectly through $super
  (func $wrap (export "fast:wrap") (param i32) (result i32)
    local.get 0
    i32.const 0           ;; table index
    call_indirect (type $super))

  (table 1 funcref)
  (elem (i32.const 0) $double)

  (func (export "main") (result i32)
    i32.const 7
    call $wrap)
)
