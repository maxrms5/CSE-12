.include "macros_rv32_rev1.asm"

.data
	.eqv LF,     10    # "\n"    # NEWLINE
	.eqv ZERO,   48    # "0" 
	.eqv DOLLAR, 36    # "$" 
	.eqv BLANK,  32    # ASCII value for a space 
	
	prompt:      .asciz "Enter the height of the pattern (must be greater than 0):"
	invalidMsg:  .asciz "Invalid Entry!"
	newLine:     .asciz "\n"
	dollar:      .asciz "$"
	blankspace:  .asciz " "
	star: .asciz "*"
	star_dollar: .asciz  "*$"
	outputMsg:   .asciz " display pattern saved to lab3_output.txt "
	filename:    .asciz "lab3_output.txt"
	Zero:        .asciz "0"
	
.text
	file_open_for_write_append(filename)
	#a0 now contaimns the file descriptor (i.e. ID no.)
	#save to t6 register
	addi t6, a0, 0
	
	initialise_buffer_counter
	
	#for utilsing macro write_char_to_buffer_immed here are tips:
	#0x2a is the ASCI code input for star(*)
	#0x24 is the ASCI code input for dollar($)
	#0x30  is the ASCI code input for  the character '0'
	#0x0a  is the ASCI code input for  newLine (/n)
	
	# ONLY USE registers s0-s11. Only Use register a0 to a7 to pass 
    #    or receive parameters from macros.
    #
	# START WRITING YOUR CODE FROM THIS LINE ONWARDS
    # Replace the example code below with yours.
    #t2, t3, t5
	#................ your code starts here..........................................................#
	
	main:
		li s1, 0 # num_of_lines
		li s2, 0 # drawn_line_count
		li s3, 0 # num_of_chars
		li s4, 0 # drawn_char_count
		li s5, 0 # upper_bound
		li s6, 0 # active_line
		la s7, invalidMsg # error_msg
		la s8, prompt # user_prompt
		li s9, 0 # prompt_letter
		
	program_input: # asks for number > 0
		
		prompt_msg:
			lbu s9, (s8) # sets prompt_letter to first byte (8 bits) of user_prompt. aka first letter of user_prompt
			beq s9, zero, user_input # branches to input if prompt_letter == 0, aka last letter is written
			mv a0, s9 # sets a0 to prompt_letter (for print arg)
				write_char_to_buffer(s9) # writes prompt_letter to buffer
				li a7, 11 # prints ascii char using sys call
				ecall
			addi s8, s8, 1 # increments pointer user_prompt
			j prompt_msg
		
		user_input:
			read_n(s1) # reads int from user input
			bgt s1, zero, end_program_input # branch to line_loop_body if user_input is valid
			print_n(s1)
		 	write_char_to_buffer(s1) # writes user_input to buffer
		 	print_str(newLine)
			write_char_to_buffer_immed(LF) # new line between messages
		
		invalid_msg:
			lbu s9, (s7) # sets prompt_letter to first letter of error_msg
			beq s9, zero, reset_vals # branches to program_input if error_msg is fully printed
			mv a0, s9 # sets a0 to prompt_letter (for print arg)
				write_char_to_buffer(s9) # writes prompt_letter to buffer
				li a7, 11 # prints ascii char using sys call
				ecall
			addi s7, s7, 1 # increments pointer error_msg
			j invalid_msg
	
		reset_vals:
			la s7, invalidMsg # error_msg
			la s8, prompt # user_prompt
			mv s9, zero # resets prompt_letter
			print_str(newLine)
			write_char_to_buffer_immed(LF) # new line between messages
			b program_input
		
		 end_program_input:
		 	print_n(s1)
		 	write_char_to_buffer(s1) # writes user_input to buffer
		 	print_str(newLine)
			write_char_to_buffer_immed(LF) # new line between messages
	
	line_loop_body: # main loop to draw image
		bge s2, s1, Exit # exit loop if line_count >= num_of_lines
		add s3, s2, zero # sets num_of_chars to current value of line_count
		addi s5, s3, -0 # sets upper_bound to num_of_chars minus one
		addi s6, s2, 1 # sets active_line to drawn_line_count plus one
		
		char_loop_body:
			bgt s4, s3, char_loop_end # exit loop if drawn_char_count > num_of_chars
			beq s6, s1, print_dollar # branch to print_dollar if line_count == num_of_lines
			bgtz s4, print_zero # branch to check_print if drawn_char_count > zero (current char > first char)
			
			print_dollar: # prints a dollar sign
				print_str(dollar) # debug print to console
				write_char_to_buffer_immed(DOLLAR)
				b continue_print
			
			print_zero: # prints a zero
				bge s4, s5, print_dollar # branch to print_dollar if drawn_char_count >= upper_bound (aka 1 less than last char)
				print_str(Zero) # debug print to console
				write_char_to_buffer_immed(ZERO)
				b continue_print
			
			continue_print:
			addi s4, s4, 1 # increments drawn_char_count
			b char_loop_body
		
		char_loop_end:
			print_str(newLine) # debug print to console
			write_char_to_buffer_immed(LF)
			addi s2, s2, 1 # increments drawn_line_count
			li s3, 0 # resets num_of_char value
			li s4, 0 # resets drawn_char_count value
			li s5, 0 # resets upper_bound value
			b line_loop_body
	
	#................ your code ends here............................................................#
	
	#END YOUR CODE ABOVE THIS COMMENT
	#Don't change anything below this comment!
Exit:	
	#write null character to end of file
	write_char_to_buffer_immed(0x00)
	
	#write file buffer to file
	li t0, 0x10040008
	li t2, 0x10040000
	fileWrite(t6, t0, t2)
	addi t5, a0, 0
	
	print_str(newLine)
	print_str(outputMsg)
	
	exit
	
	
