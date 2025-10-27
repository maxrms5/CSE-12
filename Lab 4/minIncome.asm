# minIncome finds the record with the minimum income from the file
# Parameters:	
#   a0 contains address of pointer pair array 
#      this is (0x10040000 in our example) 
#      But your code MUST handle any address value
#   a1:the number of records in the file
# Return value: 
#   a0: pointer to actual location of record stock name in file buffer
#
# Consider whether this is a leaf or nested function
# Consider what registers you may have to save and restore
# What type of register is best to use and why.
# This function must make calls to the input_from_record function.

minIncome:
	#if empty file, return 0 for both a0, a1
	bnez a1, minIncome_fileNotEmpty ###F### minIncome Function
	li a0, 0
	ret

minIncome_fileNotEmpty:	
# ----------Begining of student code for minIncome---------

	addi sp, sp, -12 # move stack pointer down 3 words (8 bytes)
	sw ra, -8(sp) # saves ra register (return address for testbench)
	sw s2, -4(sp) # save value of s2 (s2 = address of min record name total)
	sw s3, 0(sp) # save value of s3 (s3 = monetary value of min record)
	li s2, 0 # clears value of s2
	li s3, 9999999999 # sets s3 to an obscenely high number so any other 32-bit number encountered will be lower 
	
	min_income_loop: # Loop over income records and and add them together
	
		beqz a1, min_income_end # checks if num of records remaining (a1) == 0. if so: break, else: pass
		addi sp, sp, -4 # moves stack pointer down 8 bytes
		addi a0, a0, 4 # increments pointer address by 4 bytes (a0)
		sw a0, 0(sp) # saves a0 register (pointer address on heap)
		jal income_from_record # load income record for nth entry (a0; now is int value of income)
    		ble a0, s3, replace_min_record_address # if new value < current value: replce record; else: pass
    		lw a0, 0(sp) # loads saved a0 value (pointer address on heap)
    		addi a0, a0, 4 # increments pointer address by 4 bytes (a0)
    		addi sp, sp, 4 # moves stack pointer up 8 bytes
    		addi a1, a1, -1 # subtracts 1 from num of remaining records (a1)
    		b min_income_loop 
    		
    	replace_min_record_address: # replaces old income value address with new address, resets loop
    		mv s3, a0 # sets s3 to value of income record (a0)
    		lw a0, 0(sp) # loads saved a0 value (pointer address on heap)
    		mv s2, a0 # sets s2 to address of name of min income value (a0)
    		addi a0, a0, 4 # increments pointer address by 4 bytes (a0)
    		addi sp, sp, 4 # moves stack pointer up 8 bytes
    		addi a1, a1, -1 # subtracts 1 from num of remaining records (a1)
    		b min_income_loop 
    	
	min_income_end:
		mv a0, s2 # sets address of name of min income value (s2) to a0
		addi a0, a0, -4 # shifts address to word rather than value
		lw ra, -8(sp) # loads saved ra value (return address for testbench)
		lw s2, -4(sp) # loads previous value of s2
		lw s3, 0(sp) # loads previous value of s3
		addi sp, sp, 12 # moves stack pointer up 3 words
		
#---------- End student code here for minIncome!------------
	ret

