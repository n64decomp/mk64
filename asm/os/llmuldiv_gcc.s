# assembler directives
.set noat      # allow manual use of $at
.set noreorder # don't insert nops after branches
.set gp=64

.include "macros.inc"

.section .text, "ax"

/* -------------------------------------------------------------------------------------- */
/* need to asm these functions because lib32gcc-7-dev-mips-cross does not exist so we     */
/* cannot naturally link a libgcc variant for this target given this architecture and     */
/* compiler. Until we have a good workaround with a gcc target that doesn't involve       */
/* assuming a 32-bit to 64-bit change, we have to encode these functions as raw assembly  */
/* for it to compile.                                                                     */
/* -------------------------------------------------------------------------------------- */

/* TODO: Is there a non-insane way to fix this hack that doesn't involve the user compiling */
/* a library themselves?                                                                    */
glabel __umoddi3
    sw    $a0, ($sp)
    sw    $a1, 4($sp)
    sw    $a2, 8($sp)
    sw    $a3, 0xc($sp)
    ld    $t7, 8($sp)
    ld    $t6, ($sp)
    ddivu $zero, $t6, $t7
    bnez  $t7, .L80324144
     nop
    break 7
.L80324144:
    mfhi  $v0
    dsll32 $v1, $v0, 0
    dsra32 $v1, $v1, 0
    jr    $ra
     dsra32 $v0, $v0, 0

glabel __udivdi3
    sw    $a0, ($sp)
    sw    $a1, 4($sp)
    sw    $a2, 8($sp)
    sw    $a3, 0xc($sp)
    ld    $t7, 8($sp)
    ld    $t6, ($sp)
    ddivu $zero, $t6, $t7
    bnez  $t7, .L80324180
     nop
    break 7
.L80324180:
    mflo  $v0
    dsll32 $v1, $v0, 0
    dsra32 $v1, $v1, 0
    jr    $ra
     dsra32 $v0, $v0, 0

glabel __moddi3
    sw    $a0, ($sp)
    sw    $a1, 4($sp)
    sw    $a2, 8($sp)
    sw    $a3, 0xc($sp)
    ld    $t7, 8($sp)
    ld    $t6, ($sp)
    ddivu $zero, $t6, $t7
    bnez  $t7, .L803241E8
     nop
    break 7
.L803241E8:
    mfhi  $v0
    dsll32 $v1, $v0, 0
    dsra32 $v1, $v1, 0
    jr    $ra
     dsra32 $v0, $v0, 0

glabel __divdi3
    sw    $a0, ($sp)
    sw    $a1, 4($sp)
    sw    $a2, 8($sp)
    sw    $a3, 0xc($sp)
    ld    $t7, 8($sp)
    ld    $t6, ($sp)
    ddiv  $zero, $t6, $t7
    nop
    bnez  $t7, .L80324228
     nop
    break 7
.L80324228:
    daddiu $at, $zero, -1
    bne   $t7, $at, .L80324244
     daddiu $at, $zero, 1
    dsll32 $at, $at, 0x1f
    bne   $t6, $at, .L80324244
     nop
    break 6
.L80324244:
    mflo  $v0
    dsll32 $v1, $v0, 0
    dsra32 $v1, $v1, 0
    jr    $ra
     dsra32 $v0, $v0, 0

glabel __ashrdi3
     bnez    $a2, .LASHRDI_BNEZ
     li      $v0,32
     move    $v0,$a0
     jr      $ra
     move    $v1,$a1
.LASHRDI_BNEZ:
     subu    $v0,$v0,$a2
     bgtz    $v0, .LASHRDI_BGTZ
     srav    $t0,$a0,$a2
     sra     $t0,$a0,0x1f
     negu    $v0,$v0
     j       .LASHRDI_J
     srav    $t1,$a0,$v0
.LASHRDI_BGTZ:
     sllv    $v1,$a0,$v0
     srlv    $v0,$a1,$a2
     or      $t1,$v0,$v1
.LASHRDI_J:
     move    $v0,$t0
     jr      $ra
     move    $v1,$t1

glabel __lshrdi3
    bnez    $a2, .LSHRDI_BNEZ
    li      $v0,32
    move    $v0,$a0
    jr      $ra
    move    $v1,$a1
.LSHRDI_BNEZ:
    subu    $v0,$v0,$a2
    bgtz    $v0, .LSHRDI_BGTZ
    srlv    $t0,$a0,$a2
    move    $t0,$zero
    negu    $v0,$v0
    j       .LSHRDI_J
    srlv    $t1,$a0,$v0
.LSHRDI_BGTZ:
    sllv    $v1,$a0,$v0
    srlv    $v0,$a1,$a2
    or      $t1,$v0,$v1
.LSHRDI_J:
    move    $v0,$t0
    jr      $ra
    move    $v1,$t1

glabel __ashldi3
    bnez    $a2, .ASHLDI_BNEZ
    li      $v0,32
    move    $v0,$a0
    jr      $ra
    move    $v1,$a1
.ASHLDI_BNEZ:
    subu    $v0,$v0,$a2
    bgtz    $v0, .ASHLDI_BGTZ
    sllv    $t1,$a1,$a2
    move    $t1,$zero
    negu    $v0,$v0
    j       .ASHLDI_J
    sllv    $t0,$a1,$v0
.ASHLDI_BGTZ:
    srlv    $v1,$a1,$v0
    sllv    $v0,$a0,$a2
    or      $t0,$v0,$v1
.ASHLDI_J:
    move    $v0,$t0
    jr      $ra
    move    $v1,$t1
