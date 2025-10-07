onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -divider {TOP LEVEL INPUTS}
add wave -noupdate -divider cpu
add wave -noupdate -radix hexadecimal /testbench/clk
add wave -noupdate -radix hexadecimal /testbench/rst
add wave -noupdate -radix hexadecimal /testbench/u_RISCV/jump_addr_
add wave -noupdate -radix hexadecimal /testbench/u_RISCV/pc
add wave -noupdate -radix hexadecimal /testbench/u_RISCV/inst_r
add wave -noupdate -radix hexadecimal /testbench/u_RISCV/opcode_
add wave -noupdate -radix hexadecimal /testbench/u_RISCV/addr_rd_r
add wave -noupdate -radix unsigned -childformat {{{/testbench/u_RISCV/u_Reg_file/regs[0]} -radix unsigned} {{/testbench/u_RISCV/u_Reg_file/regs[1]} -radix unsigned} {{/testbench/u_RISCV/u_Reg_file/regs[2]} -radix unsigned} {{/testbench/u_RISCV/u_Reg_file/regs[3]} -radix unsigned} {{/testbench/u_RISCV/u_Reg_file/regs[4]} -radix unsigned} {{/testbench/u_RISCV/u_Reg_file/regs[5]} -radix unsigned} {{/testbench/u_RISCV/u_Reg_file/regs[6]} -radix unsigned} {{/testbench/u_RISCV/u_Reg_file/regs[7]} -radix unsigned} {{/testbench/u_RISCV/u_Reg_file/regs[8]} -radix unsigned} {{/testbench/u_RISCV/u_Reg_file/regs[9]} -radix unsigned} {{/testbench/u_RISCV/u_Reg_file/regs[10]} -radix unsigned} {{/testbench/u_RISCV/u_Reg_file/regs[11]} -radix unsigned} {{/testbench/u_RISCV/u_Reg_file/regs[12]} -radix unsigned} {{/testbench/u_RISCV/u_Reg_file/regs[13]} -radix unsigned} {{/testbench/u_RISCV/u_Reg_file/regs[14]} -radix unsigned} {{/testbench/u_RISCV/u_Reg_file/regs[15]} -radix unsigned} {{/testbench/u_RISCV/u_Reg_file/regs[16]} -radix unsigned} {{/testbench/u_RISCV/u_Reg_file/regs[17]} -radix unsigned} {{/testbench/u_RISCV/u_Reg_file/regs[18]} -radix unsigned} {{/testbench/u_RISCV/u_Reg_file/regs[19]} -radix unsigned} {{/testbench/u_RISCV/u_Reg_file/regs[20]} -radix unsigned} {{/testbench/u_RISCV/u_Reg_file/regs[21]} -radix unsigned} {{/testbench/u_RISCV/u_Reg_file/regs[22]} -radix unsigned} {{/testbench/u_RISCV/u_Reg_file/regs[23]} -radix unsigned} {{/testbench/u_RISCV/u_Reg_file/regs[24]} -radix unsigned} {{/testbench/u_RISCV/u_Reg_file/regs[25]} -radix unsigned} {{/testbench/u_RISCV/u_Reg_file/regs[26]} -radix unsigned} {{/testbench/u_RISCV/u_Reg_file/regs[27]} -radix unsigned} {{/testbench/u_RISCV/u_Reg_file/regs[28]} -radix unsigned} {{/testbench/u_RISCV/u_Reg_file/regs[29]} -radix unsigned} {{/testbench/u_RISCV/u_Reg_file/regs[30]} -radix unsigned} {{/testbench/u_RISCV/u_Reg_file/regs[31]} -radix unsigned}} -expand -subitemconfig {{/testbench/u_RISCV/u_Reg_file/regs[0]} {-radix unsigned} {/testbench/u_RISCV/u_Reg_file/regs[1]} {-radix unsigned} {/testbench/u_RISCV/u_Reg_file/regs[2]} {-radix unsigned} {/testbench/u_RISCV/u_Reg_file/regs[3]} {-radix unsigned} {/testbench/u_RISCV/u_Reg_file/regs[4]} {-radix unsigned} {/testbench/u_RISCV/u_Reg_file/regs[5]} {-radix unsigned} {/testbench/u_RISCV/u_Reg_file/regs[6]} {-radix unsigned} {/testbench/u_RISCV/u_Reg_file/regs[7]} {-radix unsigned} {/testbench/u_RISCV/u_Reg_file/regs[8]} {-radix unsigned} {/testbench/u_RISCV/u_Reg_file/regs[9]} {-radix unsigned} {/testbench/u_RISCV/u_Reg_file/regs[10]} {-radix unsigned} {/testbench/u_RISCV/u_Reg_file/regs[11]} {-radix unsigned} {/testbench/u_RISCV/u_Reg_file/regs[12]} {-radix unsigned} {/testbench/u_RISCV/u_Reg_file/regs[13]} {-radix unsigned} {/testbench/u_RISCV/u_Reg_file/regs[14]} {-radix unsigned} {/testbench/u_RISCV/u_Reg_file/regs[15]} {-radix unsigned} {/testbench/u_RISCV/u_Reg_file/regs[16]} {-radix unsigned} {/testbench/u_RISCV/u_Reg_file/regs[17]} {-radix unsigned} {/testbench/u_RISCV/u_Reg_file/regs[18]} {-radix unsigned} {/testbench/u_RISCV/u_Reg_file/regs[19]} {-radix unsigned} {/testbench/u_RISCV/u_Reg_file/regs[20]} {-radix unsigned} {/testbench/u_RISCV/u_Reg_file/regs[21]} {-radix unsigned} {/testbench/u_RISCV/u_Reg_file/regs[22]} {-radix unsigned} {/testbench/u_RISCV/u_Reg_file/regs[23]} {-radix unsigned} {/testbench/u_RISCV/u_Reg_file/regs[24]} {-radix unsigned} {/testbench/u_RISCV/u_Reg_file/regs[25]} {-radix unsigned} {/testbench/u_RISCV/u_Reg_file/regs[26]} {-radix unsigned} {/testbench/u_RISCV/u_Reg_file/regs[27]} {-radix unsigned} {/testbench/u_RISCV/u_Reg_file/regs[28]} {-radix unsigned} {/testbench/u_RISCV/u_Reg_file/regs[29]} {-radix unsigned} {/testbench/u_RISCV/u_Reg_file/regs[30]} {-radix unsigned} {/testbench/u_RISCV/u_Reg_file/regs[31]} {-radix unsigned}} /testbench/u_RISCV/u_Reg_file/regs
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {135280 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {0 ps} {623464 ps}
