# totalIncome finds the total income from the file
# arguments:
#	a0 contains a pointer to the array of record pointer pairs 
#      location (0x10040000 in our example) 
#      Note your code MUST handle any address value
#	a1: the number of records in the file
# return value:
#    a0: will return the total income 
#        by adding up all the record incomes.
#
# Consider whether this is a leaf or nested function
# Consider what registers you may have to save and restore
# What type of register is best to use and why.
# This function must make calls to the input_from_record function.

# You must make function calls to income_from_record 
# in a loop to obtain the various incomes from your code. 
# This assembly program along with: income_from_record.asm,
#   maxIncome.asm and minIncome.asm all gets
# gets included from lab4_testbench_rev#.asm so 
# reference to label income_from_record is available 
# for your code to use from this file.
# All labels used across all these files should be made unique
# since all the files are included into one file.

# A question for you: Is this a nested or a leaf function?
# Optimize register spills accordingly.

totalIncome:
	bnez a1, totalIncome_fileNotEmpty ###F### totalIncome function
	li a0, 0 # if a1 is 0 return 0 for the total income 
	ret

totalIncome_fileNotEmpty:
#------ Edit this section, starting your code here ---------
	
	###### CALLER - CALLEE PROTOCAL #######
	
	# Caller save/restore: a0-a7, t0-t6, ra (THIS FILE IS CALLER)
	# Callee save/restore: s0/fp, s1-s11 (INCOME_FROM_RECORD IS CALLEE)
	
    	# SO, use s# registers since this is not a leaf function.
	# AND, save a0 before calling, load after call end
	# push to stack
	# use sw/sb to save data to stack and lw/lb to load data from stack
	# sp = stack pointer (data on the stack can be accessed relative to the stack pointer)
	
	##### CODE #####
	
	addi sp, sp, -8 # move stack pointer down 2 words (8 bytes)
	sw s2, -4(sp) # save value of s2 (s2 = running total)
	sw ra, 0(sp) # saves ra register (return address for testbench)
	li s2, 0 # clears value of s2
	
	income_loop: # Loop over income records and and add them together
	
		beqz a1, total_income_end # checks if num of records remaining (a1) == 0. if so: break, else: pass
		addi sp, sp, -8 # moves stack pointer down 8 bytes
		addi a0, a0, 4 # increments pointer address by 4 bytes (a0)
		sw a0, -4(sp) # saves a0 register (pointer address on heap)
		jal income_from_record # load income record for nth entry (a0; now is int value of income)
    		add s2, s2, a0 # adds income to running total (s2)
    		lw a0, -4(sp) # loads saved a0 value (pointer address on heap)
    		addi a0, a0, 4 # increments pointer address by 4 bytes (a0)
    		addi sp, sp, 8 # moves stack pointer up 8 bytes
    		addi a1, a1, -1 # subtracts 1 from num of remaining records (a1)
    		b income_loop 
    		
	total_income_end:
	mv a0, s2 # sets running total (s2) to a0
	lw s2, -4(sp) # loads value of s2
	lw ra, 0(sp) # loads saved ra value (return address for testbench)
	addi sp, sp, 8 # moves stack pointer up 2 words
	
#------ End your  coding  here! ----------------------------
    ret   # PC = ra

