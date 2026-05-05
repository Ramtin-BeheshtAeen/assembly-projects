li t0, 0
li a0, 26

phi:
    # Assume input n is in a0
    # 1. Handle special case n=1
    li a1, 1
    li t2, 1
    beq a0, t2, Else  # If n == 1, jump to Else (where result is a1=1)
    #a1 = 0                # Result counter
    #if n == 1:
    #a1 = 1            # Special case for phi(1)
    #return
    
    # 2. Reset counter for n > 1
    li a1, 0            # Result counter starts at 0
    li s3, 1            # x = 1 (initializer)
        
    Loop:
        bge s3, a0, Exit   #if x >= n, we are done
        
        mv t0, a0 #t0 is temp 0
        mv t1, s3 #t1 is x
        # --- LOOP BODY ---
        
        # Program continues here after the loop finishes
        #if temp_x > temp_n:
            #temp_x = temp_x - temp_n
        #else:
            #temp_n = temp_n - temp_x
            
        gcd_body:
        beq t1, t0, end_gcd
        bgt t1, t0, then_block    # If t1 > t0, jump to then_block
        sub t0, t0, t1            # else: temp_n = temp_n - temp_x
        j gcd_body
        then_block:
            sub t1, t1, t0        # temp_x = temp_x - temp_n
            j gcd_body

        end_gcd:
        # If GCD is 1, increment result
        li t2, 1
        #beq t1, t2, skip_inc
        bne t1, t2, skip_inc  # If GCD != 1, skip the increment (a1 stays same)
        addi a1, a1, 1 #a1 = a1 + 1
        #
        #In assembly, the CPU doesn't skip target_label just because it's a label.
        #It executes line by line. So, even if the GCD is 10, it will still run
        #addi a1, a1, 1. You need a way to skip the increment if the GCD is not 1.
        #
        #
        skip_inc:
            # --- INCREMENT ---
            addi s3, s3, 1     # i = i + 1
            j Loop             # Jump back to check the condition again

    Exit:

Else:
    nop
        
    