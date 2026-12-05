;; Fast handler contains a call_indirect through a non-final type, and the
;; callee is declared with a subtype. The exact signature check fails, so the
;; compiled code calls the runtime subtype check, which succeeds, and then
;; makes the call. main keeps a local live across the fast call, so the
;; caller's frame and the fast handler's value stack base differ.
;;
;; Func index layout: 0=double (non-fast), 1=fast:wrap (fast handler), 2=main
;; table[0] = $double
;;
;; fast:wrap(x): calls table[0](x) via call_indirect with type $super
;; main: acc=5; acc + fast:wrap(7) must be 19
(module
  (type $super (sub (func (param i32) (result i32))))
  (type $sub (sub $super (func (param i32) (result i32))))

  ;; non-fast callee declared with the subtype
  (func $double (type $sub) (param i32) (result i32)
    local.get 0
    local.get 0
    i32.add)

  ;; fast handler: dispatches indirectly through the supertype
  (func $wrap (export "fast:wrap") (param i32) (result i32)
    local.get 0
    i32.const 0           ;; table index
    call_indirect (type $super))

  (table 1 funcref)
  (elem (i32.const 0) $double)

  (func (export "main") (result i32)
    (local $acc i32)
    i32.const 5
    local.set $acc
    local.get $acc
    i32.const 7
    call $wrap
    i32.add
    i32.const 19
    i32.ne)
)
