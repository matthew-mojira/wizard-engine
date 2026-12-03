;; One function for each instruction that ends a path at EXIT: reaching the end of the function, return, return_call,
;; return_call_indirect and return_call_ref. In each function, that instruction is the only way out.
;; A function reached by a tail call is credited to the call in main that led to it.
(module
  (type $v (func (result i32)))
  (table funcref (elem $leaf))
  (func $leaf (export "leaf") (result i32)
    (i32.const 1))
  (func $by_return (export "by_return") (result i32)
    (return (i32.const 2)))
  (func $by_tail (export "by_tail") (result i32)
    (return_call $leaf))
  (func $by_tail_indirect (export "by_tail_indirect") (result i32)
    (return_call_indirect (type $v) (i32.const 0)))
  (func $by_tail_ref (export "by_tail_ref") (result i32)
    (return_call_ref $v (ref.func $leaf)))
  (func (export "main")
    (drop (call $leaf))
    (drop (call $by_return))
    (drop (call $by_tail))
    (drop (call $by_tail_indirect))
    (drop (call $by_tail_ref)))
)
