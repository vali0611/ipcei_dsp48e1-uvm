# ==============================================================================
# Script Tcl pentru rularea mediului de verificare UVM (DSP48E1) in Vivado
#
# Rulare din terminal / Vivado Tcl Shell / Command Prompt:
#   vivado -source run_sim.tcl
#
# Sau direct din Tcl Console din Vivado GUI:
#   source C:/Users/Vali/Desktop/IPCEI/IPCEI_DSP48E1/run_sim.tcl
# ==============================================================================

set root_dir  [file normalize [file dirname [info script]]]
set proj_name "ipcei_dsp48e1_sim"
set proj_dir  "$root_dir/sim_proj"
set test_name "ipcei_dsp48e1_test"
set verbosity "UVM_HIGH"

# Inchidem eventuala simulare sau proiect deschis anterior (pentru re-rulare curata)
catch {close_sim -force}
catch {close_project}

# Alegem automat un FPGA 7-Series instalat (contine primitiva DSP48E1)
set candidate_parts [get_parts xc7*]
if {[llength $candidate_parts] > 0} {
    set part_name [lindex $candidate_parts 0]
} else {
    set part_name [lindex [get_parts] 0]
}
puts "INFO: Se creeaza proiectul Vivado folosind part-ul: $part_name"

# 1. Creare proiect Vivado
create_project -force $proj_name $proj_dir -part $part_name
set_property target_language Verilog [current_project]

# 2. Adaugare fisiere de compilare in sim_1 (ordine stricta: if -> pkg -> testbench)
#    Celelalte fisiere .sv sunt incluse prin `include in ipcei_dsp48e1_pkg.sv
set sim_files [list \
    "$root_dir/tb/agent/ipcei_dsp48e1_if.sv" \
    "$root_dir/tb/test/ipcei_dsp48e1_pkg.sv" \
    "$root_dir/tb/test/ipcei_dsp48e1_testbench.sv" \
]
add_files -fileset sim_1 -norecurse $sim_files
set_property file_type SystemVerilog [get_files -of_objects [get_filesets sim_1] *.sv]

# 3. Setare directoare de include (+incdir) si macro USE_DSP48E1
set_property include_dirs [list \
    "$root_dir/tb/agent" \
    "$root_dir/tb/env" \
    "$root_dir/tb/seqs" \
    "$root_dir/tb/test" \
] [get_filesets sim_1]

set_property verilog_define [list USE_DSP48E1] [get_filesets sim_1]

# 4. Setare modul top si pastrarea ordinii de compilare (if -> pkg -> testbench)
set_property top testbench [get_filesets sim_1]
set_property top_lib xil_defaultlib [get_filesets sim_1]
update_compile_order -fileset sim_1

set_property source_mgmt_mode DisplayOnly [current_project]
catch {
    reorder_files -fileset sim_1 \
        -before [get_files -of_objects [get_filesets sim_1] *ipcei_dsp48e1_pkg.sv] \
        [get_files -of_objects [get_filesets sim_1] *ipcei_dsp48e1_if.sv]
}

# 5. Configurare XSIM pentru UVM 1.2 + UNISIM (DSP48E1 + glbl)
set_property -name {xsim.compile.xvlog.more_options} \
    -value {-L uvm} \
    -objects [get_filesets sim_1]

set_property -name {xsim.elaborate.load_glbl} \
    -value {true} \
    -objects [get_filesets sim_1]

set_property -name {xsim.elaborate.xelab.more_options} \
    -value {-L uvm -L unisims_ver -debug typical} \
    -objects [get_filesets sim_1]

set_property -name {xsim.simulate.xsim.more_options} \
    -value "-testplusarg UVM_TESTNAME=$test_name -testplusarg UVM_VERBOSITY=$verbosity" \
    -objects [get_filesets sim_1]

# Deschidem simularea la 0ns, adaugam semnalele in Waveform si apoi rulam testul complet
set_property -name {xsim.simulate.runtime} -value {0ns} -objects [get_filesets sim_1]
set_property -name {xsim.simulate.log_all_signals} -value {true} -objects [get_filesets sim_1]

# Daca a fost pornit in modul Tcl ('vivado -mode tcl -source run_sim.tcl'), deschidem GUI-ul
if {[info exists ::rdi::mode] && $::rdi::mode eq "tcl"} {
    start_gui
}

# 6. Lansare simulare, adaugare semnale interfata in Waveform si rulare test UVM
launch_simulation

catch {
    add_wave_divider "DSP48E1 Interface"
    add_wave /testbench/dsp48e1_if/*
}

run all
