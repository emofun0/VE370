.data
myString: .string "blablabla"

 
.text
main:
    la a1, myString
    lui a0, 0x10000
    addi a0, a0, 0x100

Loop:
    lb t0, 0(a1)
    sb t0, 0(a0)
    beq t0, zero, Exit
    addi a0, a0, 1
    addi a1, a1, 1
    jal ra, Loop
    
Exit:
    addi zero, zero, 1