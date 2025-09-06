.data
array: .word 3,31,32,15,16,3,31,32,15,16,3,31,32,15,16,3,31,32,15,16,3,31,32,15,16,3,31,32,15,16
prompt1: .string "Hotday number is: "
prompt2: .string "\ncoldday number is: "
prompt3: .string "\ncomfortday number is: "
size: .word 30

.text
main:
    #t0: address of the array
    lui t0, 0x10000
    addi t0, t0, 0x000
    
    #s0: size of the array
    lw s0 size
    
    #a1 to a3: number of hot, cold, comfort
    addi a1, zero, 0
    addi a2, zero, 0
    addi a3, zero, 0
    
    #t5 to t6: thrshold of hot, cold, comfort
    addi t5, zero, 30
    addi t6, zero, 5
    
counthot:
    addi s0, s0, -1
    bge s0, zero, ishot
    #recover size and head address
    lw s0 size
    lui t0, 0x10000
    addi t0, t0, 0x000
    jal ra, countcold
    
countcold:    
    addi s0, s0, -1
    bge s0, zero, iscold
    #recover size and head address
    lw s0 size
    lui t0, 0x10000
    addi t0, t0, 0x000
    jal ra, countcomfort
    
countcomfort:
    addi s0, s0, -1
    bge s0, zero, iscomfort
    jal ra, output

ishot:
    lw t1, 0(t0)
    addi, t0, t0, 4
    bge t1, t5, true1
    jal ra, counthot
    
iscold:
    lw t1, 0(t0)
    addi, t0, t0, 4
    bge t6, t1, true2
    jal ra, countcold
    
iscomfort:
    lw t1, 0(t0)
    addi, t0, t0, 4
    blt t1, t5, true3half
    jal ra, countcomfort
    
true1:
    addi a1, a1, 1
    jal ra, counthot
    
true2:
    addi a2, a2, 1
    jal ra, countcold
    
true3half:
    blt t6, t1, true3
    jal ra, countcomfort
    
true3:
    addi a3, a3, 1
    jal ra, countcomfort
    
output:    
    la a0, prompt1
    li a7, 4
    ecall
    
    add a0, a1, zero
    li a7, 1
    ecall
    
    la a0, prompt2
    li a7, 4
    ecall
    
    add a0, a2, zero
    li a7, 1
    ecall
    
    la a0, prompt3
    li a7, 4
    ecall
    
    add a0, a3, zero
    li a7, 1
    ecall
