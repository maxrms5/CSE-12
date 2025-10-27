.text

.macro exit #macro to exit program
	li a7, 10   ### exit macro
	ecall  ### end_macro
.end_macro	

.macro print_char(%char_reg)  # macro to print any character stored in a reg
	mv a0, %char_reg  ### print_char macro
	li a7, 11
	ecall  ### end_macro
.end_macro

.macro print_char_immed(%char_immed)  # macro to print any character as an immed
	li a0, %char_immed  ### print_char_immed macro
	print_char(a0)  ### end_macro
.end_macro

.macro print_str(%string1) # macro to print any string stored in memory
	li a7,4  ### print_str macro
	la a0, %string1
	ecall  ### end_macro
.end_macro
		
.macro read_n(%x) #macro to input integer n into register x
	li a7, 5   ### read_n macro
	ecall 		
	# a0 now contains user input
	addi %x, a0, 0   ### end_macro
.end_macro
	
.macro print_n(%x)#macro to input integer n into register x
	addi a0,%x, 0  ### print_n macro
	li a7, 1
	ecall  ### end_macro
.end_macro

.macro 	file_open_for_write(%str)
    # Hmmm, doing the same thing as write_append
	la a0, %str  # address of the string
	li a1, 1     # flag for write only, creates a file if it does not exist.
	li a7, 1024
	ecall
.end_macro

.macro 	file_open_for_read(%str)
	la a0, %str
	li a1, 0
	li a7, 1024
	ecall
.end_macro

.macro 	file_open_for_write_append(%str)
	la a0, %str  ### file_open_for_write macro
	li a1, 1    # This is marked as Write-Only but it also appends
	li a7, 1024
	ecall   ### end_macro
.end_macro
	
.macro  initialise_buffer_counter
	#buffer begins at location 0x10040000
	#location 0x10040000 to keep track of which address we store each character byte to 
	#actual buffer to store the characters begins at 0x10040008
	
	#initialize mem[0x10040000] to 0x10040008
	addi sp, sp, -16  ### initialize_buffer_counter macro
	sw t0, 0(sp)
	sw t1, 8(sp)
	
	li t0, 0x10040000
	li t1, 0x10040008
	sw t1, 0(t0)
	
	lw t0, 0(sp)
	lw t1, 8(sp)
	addi sp, sp, 16  ### end_macro
.end_macro

.macro write_char_to_buffer(%char_reg)
	#NOTE:this macro can add ONLY 1 character byte at a time to the file buffer!
	# The parameter requires a register as an argument, any register.
	mv t1,%char_reg  ### write_char_to_buffer macro
	
	addi sp, sp, -16
	sw t0, 0(sp)
	sw t4, 8(sp)
	
	li t0, 0x10040000
	lw t4, 0(t0) # t4 is starting address
	#t4 now points to location where we store the current %char byte
	
	#store character to file buffer
	# li t0, %char  OLD STYLE PARAMETER WAS AN IMMEDIATE
	# sb t0, 0(t4)
	sb t1, 0(t4)
	#update address location for next character to be stored in file buffer
	li t0, 0x10040000
	addi t4, t4, 1
	sw t4, 0(t0)
	
	lw t0, 0(sp)
	lw t4, 8(sp)
	addi sp, sp, 16  ### end_macro
.end_macro
	
.macro write_char_to_buffer_immed(%char)
	li a0, %char  ### write_char_to_buffer_immed macro
	write_char_to_buffer(a0)
	nop ### end_macro
.end_macro	

.macro fileRead(%file_descriptor_register, %file_buffer_address)
#macro reads upto first 10,000 characters from file
	addi a0, %file_descriptor_register, 0  ### fileRead macro
	mv a1, %file_buffer_address
	li a2, 10000
	li a7, 63
	ecall  ### end_macro
.end_macro 

.macro fileWrite(%file_descriptor_register, %file_buffer_address,%file_buffer_address_pointer)
#macro writes contents of file buffer to file
	addi a0, %file_descriptor_register, 0  ### fileWrite macro
	mv a1, %file_buffer_address
	li a7, 64
	
	#a2 needs to contains number of bytes sent to file
	mv a2, %file_buffer_address_pointer
	lw a2, 0(a2)
	sub a2, a2, a1
	
	ecall  ### end_macro
.end_macro 

.macro print_file_contents(%ptr_register)
	li a7, 4  ### print_file_contesnts macro
	addi a0, %ptr_register, 0
	ecall  ### end_macro
	#entire file content is essentially stored as a string
.end_macro

.macro close_file(%file_descriptor_register)
	li a7, 57  ### close_file macro
	addi a0, %file_descriptor_register, 0
	ecall  ### end_macro
.end_macro

