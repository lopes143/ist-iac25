.data
# Sample input arrays
# You can change this array to test other values (remember to modify the dimensions in the main)

arr0: .word 1, 2, 3, 4
arr1: .word 10, 20, 30, 40

.text

main:	
    # Set up arguments for dotproduct(arr0, arr1, 4)
    la a0, arr0         # a0 = &arr0
    la a1, arr1         # a1 = &arr1
    li a2, 4            # a2 = number of elements

    jal ra, dotproduct  # Call dotproduct function

    # The result of the dot product is now in a0
    
exit:
    li a7, 10     # Exit syscall code
    ecall         # Terminate the program


# =======================================================
# FUNCTION: Dot product of 2 int arrays
# Arguments:
#   a0 (int*) - Pointer to the start of arr0
#   a1 (int*) - Pointer to the start of arr1
#   a2 (int)  - Number of elements to use	
# Returns:
#   a0 (int)  - The dot product of arr0 and arr1
# Exceptions:
#   - If a2 < 1, exit with error code 36
# =======================================================
dotproduct:
    li s1, 1              # Load 1 to s1
    blt a2, s1, error     # If a2<1, it is an error
    li s0, 0              # Load 0 to s0 in order to initiate j=0
    li x6, 0              # Load 0 to x6 in order to initiate sum=0
    add x30, a0, x0       # Create a copy of pointer to array a0 to x30
    add x31, a1, x0       # Create a copy of pointer to array a1 to x31
loop:
    bge s0, a2, end       # If i<a2 execute the loop, if not end the loop
    add x7, s0, x0        # Create a copy of i to x7
    slli x7, x7, 2        # x7= i*4
    lw x28, 0(x30)        # x28= arr0[i]
    lw x29, 0(x31)        # x29= arr1[i]
    addi x30, x30, 4      # Advance the pointer on array 0(4 bytes)
    addi x31, x31, 4      # Advance the pointer on array 1(4 bytes)
    mul x5, x28, x29      # Multiply arr0[i] to arr1[i]
    add x6, x6, x5        # Add arr0[i]*arr1[i] to sum
    addi s0, s0, 1        # Add 1 to s0 or j
    j loop                # Call the lopp again
end:
    mv a0, x6             # Load the dot product in x6 to a0
    j exit                # Go to exit function
error:
    li a0, 38             # Load error code 38
    j exit_with_error     # Go to exit_with_error function


# Exits the program with an error 
# Arguments: 
# a0 (int) is the error code 
# You need to load a0 the error to a0 before to jump here
exit_with_error:
  li a7, 93            # Exit system call
  ecall                # Terminate program

