(module
  (func $diamond (export "diamond") (param $x i32) (result i32)
    (if (result i32) (local.get $x)
      (then (i32.const 1))
      (else (i32.const 2))
    )
  )
  (func (export "main")
    (local i32)
		(local.set 0 (i32.const 5))
		loop
		  (call $diamond (i32.sub (local.get 0) (i32.const 1)))
			drop

			local.get 0
			i32.const 1
			i32.sub
      local.tee 0
			br_if 0
		end
    (drop (call $diamond (i32.const 1))))
)
