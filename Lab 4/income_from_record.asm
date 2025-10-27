    # The income_from_record function must return the numerical 
    # (binary value) of corresponding to the income from a 
    # specific record e.g. for record 
    # "Microsoft,34\r\n",it should return an integer value
    # of 34 in a0
    #
    # argument: a0 passed to income_from_record contains 
    # the address that points to the second pointers in 
    # the array of pointer pairs.  
    # e.g. for above example above it will point at the "3"
    # byte address.
    #
    # For more details look at how this gets invoked look
    # at the test bench call.
    #
    # Also look at the file: income_from_record_ideas_asm
    # for ideas about how to code this.
    # ...	
    # Note if you do not edit this code it just returns 0 :(

#------------- Modify this with your code! --------------
income_from_record:
	
	# a0's value is an address to a location in the heap (t4)
	# ascii 30-39 -> decimal 0-9 S0, ascii - 30 = decimal (for ints 0-9)
	
	.eqv CR 13
     .eqv TEN 10
	
	li t1, CR    	# Carriage Return
    	li t2, TEN   	# Value of 10
    	li t3, 0     	# running total
    	li t5, 0		# the start of the ascii string (word) that has the data value.
    	
     lw t4, (a0)	# sets t4 to MMIO address at a0's heap address

     word_loop: # checks each char in string to see if is a num. If so: turn to int and add to total; else: return total

     	lbu t5, 0(t4) # sets t5 to first ascii char (byte) in string (word) at address stored in t4
     	beq t5, t1, income_from_record_end # if char == CR, break loop
     	mul t3, t3, t2 # pushes running total up a place value (mul by 10)
     	addi t5, t5, -0x0030 # sets t5 to decimal value of ascii char (byte)
     	add t3, t3, t5 # add decimal value of ascii char (byte in t5) to running total t3
     	
     	lbu t5, 1(t4) # sets t5 to second ascii char (byte) in string (word) at address stored in t4
     	beq t5, t1, income_from_record_end # if char == CR, break loop
     	mul t3, t3, t2 # pushes running total up a place value (mul by 10)
     	addi t5, t5, -0x0030 # sets t5 to decimal value of ascii char (byte)
     	add t3, t3, t5 # add decimal value of ascii char (byte in t5) to running total t3
     	
     	lbu t5, 2(t4) # sets t5 to third ascii char (byte) in string (word) at address stored in t4
     	beq t5, t1, income_from_record_end # if char == CR, break loop
     	mul t3, t3, t2 # pushes running total up a place value (mul by 10)
     	addi t5, t5, -0x0030 # sets t5 to decimal value of ascii char (byte)
     	add t3, t3, t5 # add decimal value of ascii char (byte in t5) to running total t3
     
     	lbu t5, 3(t4) # sets t5 to fourth ascii char (byte) in string (word) at address stored in t4
     	beq t5, t1, income_from_record_end # if char == CR, break loop
     	mul t3, t3, t2 # pushes running total up a place value (mul by 10)
     	addi t5, t5, -0x0030 # sets t5 to decimal value of ascii char (byte)
     	add t3, t3, t5 # add decimal value of ascii char (byte in t5) to running total t3
     	
     	addi t4, t4, 4 # loads next word if current word did not end
     	b word_loop
     
     income_from_record_end:
     	mv a0, t3 # sets a0 (return value) to running total (t3)

#------------- End your  coding  here! -------------------
	ret
############## end of income_from_record #################
