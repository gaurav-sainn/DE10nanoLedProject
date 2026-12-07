transcript on
if ![file isdirectory top_iputf_libs] {
	file mkdir top_iputf_libs
}

if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

###### Libraries for IPUTF cores 
###### End libraries for IPUTF cores 
###### MIF file copy and HDL compilation commands for IPUTF cores 


vlog "C:/QuartusPrimeProjects/DE10nanoLedProject/pll_125_sim/pll_125.vo"

vlog  -work work +incdir+C:/QuartusPrimeProjects/DE10nanoLedProject {C:/QuartusPrimeProjects/DE10nanoLedProject/top.v}
vlog  -work work +incdir+C:/QuartusPrimeProjects/DE10nanoLedProject {C:/QuartusPrimeProjects/DE10nanoLedProject/debounce.v}

vlog  -work work +incdir+C:/QuartusPrimeProjects/DE10nanoLedProject {C:/QuartusPrimeProjects/DE10nanoLedProject/tb_top.v}

vsim -t 1ps -L altera_ver -L lpm_ver -L sgate_ver -L altera_mf_ver -L altera_lnsim_ver -L cyclonev_ver -L cyclonev_hssi_ver -L cyclonev_pcie_hip_ver -L rtl_work -L work -voptargs="+acc"  top_tb

add wave *
view structure
view signals
run -all
