li t0, 0


phi:
    # Assume input n is in a0
    li a1, 1
    beq a0, a1, Else
    
    li  s0, 0          # sum = 0 (initializer)
    li  s3, 1          # i = 0 (initializer)
    li  s4, 10         # n = 10
    Loop:
    bge s3, s4, Exit   # if i >= n, jump to Exit
    
    # --- LOOP BODY ---
    add s0, s0, s3     # sum = sum + i
    
    # --- INCREMENT ---
    addi s3, s3, 1     # i = i + 1
    
    j Loop             # Jump back to check the condition again

Exit:
    # Program continues here after the loop finishes
    
    Else:
        Exit
    