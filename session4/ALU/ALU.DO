#############################################################################
#                                                                           #
# do_file to use together with model alu and file alu.vhd.                  #
# it generates values for the following signals in the vhdl_description:    #
#     A   std_logic_vector (7 downto 0)                                     #
#     B   std_logic_vector (7 downto 0)                                     #
#     sel std_logic_vector (3 downto 0)                                     #        
# A bit in A or B is toggled when it is clicked with mouse_button1          #
# The bit that will be changed is shown in red.                             #
# The value of sel is given when the appropriate command is chosen          #
# The signals that are monitored are:                                       #
#     result std_logic_vector (7 downto 0)                                  #
#     oflw   std_logic                                                      #
#     zero   std_logic                                                      #
# In result the bit_result of the opearation is shown. The numbers between  #
# parentheses after A, B and result are its decimal equivalents.            #
# If oflw = '1' then an overflow has occurred during the operation.         #
# If zero = '1' then the result of the operation is "00000000".             #
#                                                                           #
#############################################################################

#
# first make a list of the operators specified with constant-statements
# in the alu.sv file
#

set opr_list {}
set fp [open alu.sv]
while {![eof $fp]} {
  set txt [gets $fp]
  set idx [string first = $txt]
echo "idx:$idx--"
  if {$idx > 0} {
    set txt [string range $txt 0 $idx]
	echo "txt:$txt--"
    if {[string tolower [lindex $txt 0]] == "parameter"} {
       lappend opr_list [lindex $txt 2]
    }
  }
}
echo "opr_list: $opr_list"
#
# determine if the vectors are defined as signed or unsigned
#
set rdx "none"
seek $fp 0
while {![eof $fp]} {
   set txt [gets $fp]
   set idx_c [string first "--" $txt]
   if {$idx_c < 0} {
      set idx_c [expr 100]
   }
   set idx_r [string first "unsigned" $txt]
   if {($idx_r > 0) && ($idx_r < $idx_c)} {
      set rdx "unsigned"
      break;
   }
   set idx_r [string first "signed" $txt]
   if {($idx_r > 0) && ($idx_r < $idx_c)} {
      set rdx "signed"
      break;
   }
}
close $fp
if {$rdx == "none"} {
   echo "ERROR: signed nor unsiged defined for the signals"
}

toplevel .alu
canvas      .alu.cv -width 250 -height 200 -bg wheat -bd 1 -relief raised\
                    -highlightbackground wheat
frame       .alu.fr -bd 1 -relief raised -bg wheat -highlightbackground wheat
label       .alu.fr.lbl -bg wheat -text "operation" -height 2 -anchor c
button      .alu.fr.qt  -bg wheat -text "Quit" -highlightbackground wheat\
                        -activebackground red -command {destroy .alu}

pack .alu.fr -side left -fill y
pack .alu.fr.lbl -side top -fill x
pack .alu.fr.qt  -side bottom -fill x
pack .alu.cv -side right -fill both -expand 1

#
# generate radiobuttons for the commands given in the opr_list.
# the values are obtained via an examine command of the simulator.
#
for {set i [expr 0]} { $i < [llength $opr_list]} {incr i} {
   radiobutton .alu.fr.rb$i -text [lindex $opr_list $i]\
                            -value [examine [lindex $opr_list $i]]\
                            -variable opr\
                            -bg wheat\
                            -highlightbackground wheat\
                            -activebackground white\
                            -selectcolor red\
                            -anchor w\
                            -command {force  /sel $opr; run 100 ns}
   pack .alu.fr.rb$i  -side top -fill x
}

tkwait visibility .alu.cv
                       
set fnt1 "-*-Courier-Bold-R-Normal--*-240-*"
set W [winfo width .alu.cv]
set H [winfo height .alu.cv]
set dx_char [expr 15]
set nchar [expr 8]
set h_box [expr 30] 
set dx_box [expr 20]
set y_inptxt [expr 15]
set yc_ibox1 [expr 45]
set yc_ibox2 [expr 85]
set w_lbox [expr $nchar*$dx_char]
set w_sbox [expr 2*$dx_char]
set xc_ilbox [expr ($W+$w_sbox+$dx_box)/2.]
set xc_isbox [expr ($W-$w_lbox-$dx_box)/2.]
set xl_isbox [expr $xc_isbox - $w_sbox/2.]
set xr_isbox [expr $xc_isbox + $w_sbox/2.]
set xl_ilbox [expr $xc_ilbox - $w_lbox/2.]
set xr_ilbox [expr $xc_ilbox + $w_lbox/2.]
set yb_isbox1 [expr $yc_ibox1 + $h_box/2.]
set yt_isbox1 [expr $yc_ibox1 - $h_box/2.]
set yb_isbox2 [expr $yc_ibox2 + $h_box/2.]
set yt_isbox2 [expr $yc_ibox2 - $h_box/2.]
set yc_obox [expr $H - 30]
set yb_obox [expr $yc_obox + $h_box/2.]
set yt_obox [expr $yc_obox - $h_box/2.]
set xc_olbox [expr $W/2.+$w_sbox+$dx_box]
set xc_osbox1 [expr $xc_olbox - ($w_lbox + 3*$w_sbox)/2. - 2*$dx_box]
set xc_osbox2 [expr $xc_osbox1 + $dx_box + $w_sbox]
set xl_olbox [expr $xc_olbox - $w_lbox/2.]
set xr_olbox [expr $xc_olbox + $w_lbox/2.]
set xl_osbox1 [expr $xc_osbox1 - $w_sbox/2.]
set xr_osbox1 [expr $xc_osbox1 + $w_sbox/2.]
set xl_osbox2 [expr $xc_osbox2 - $w_sbox/2.]
set xr_osbox2 [expr $xc_osbox2 + $w_sbox/2.]
set yc_outptxt [expr $yt_obox -15]
set opr "0000"

.alu.cv create rectangle $xl_ilbox $yb_isbox1 $xr_ilbox $yt_isbox1\
                         -fill white -outline black -width 2
.alu.cv create rectangle $xl_ilbox $yb_isbox2 $xr_ilbox $yt_isbox2\
                         -fill white -outline black -width 2
.alu.cv create rectangle $xl_osbox1 $yt_obox $xr_osbox1 $yb_obox\
                         -fill white -outline black -width 3
.alu.cv create rectangle $xl_osbox2 $yt_obox $xr_osbox2 $yb_obox\
                         -fill white -outline black -width 3
.alu.cv create rectangle $xl_olbox $yt_obox $xr_olbox $yb_obox\
                         -fill white -outline black -width 3
.alu.cv create text [expr $W/2.] $y_inptxt -text "inputs" 
.alu.cv create text $xc_isbox $yc_ibox1 -text "A (0)" -tag int_A
.alu.cv create text $xc_isbox $yc_ibox2 -text "B (0)" -tag int_B
.alu.cv create text $xc_osbox1 $yc_outptxt -text "zero" 
.alu.cv create text $xc_osbox2 $yc_outptxt -text "oflw" 
.alu.cv create text $xc_olbox $yc_outptxt -text "result ()" -tag int_res
.alu.cv create text $xc_osbox1 $yc_obox -text "X" -font $fnt1\
                           -fill black -tag zero
.alu.cv create text $xc_osbox2 $yc_obox -text "X" -font $fnt1\
                           -fill black -tag oflw
.alu.cv create text $xc_olbox $yc_obox -text "XXXXXXXX" -font $fnt1\
                            -fill black -tag outcome

for {set i [expr 0]} {$i < 8} {incr i} {
   .alu.cv create text [expr $xr_ilbox - ($i+0.5)*$dx_char] $yc_ibox1\
                                       -text 0 -tag A_$i -font $fnt1 
   .alu.cv bind A_$i <Enter> "set_col A $i red"
   .alu.cv bind A_$i <Leave> "set_col A $i black"
   .alu.cv bind A_$i <ButtonPress-1> "set_value A $i"
   .alu.cv create text [expr $xr_ilbox - ($i+0.5)*$dx_char] $yc_ibox2\
                            -text 0 -tag B_$i -font $fnt1
   .alu.cv bind B_$i <Enter> "set_col B $i red"
   .alu.cv bind B_$i <Leave> "set_col B $i black"
   .alu.cv bind B_$i <ButtonPress-1> "set_value B $i"
}
restart -force
force /A 8'b00000000 0
force /B 8'b00000000 0
force /sel 4'b0000 0
run -all

when {/result} {
   global rdx
   .alu.cv itemconfigure outcome -text [examine /result]
   .alu.cv itemconfigure int_res -text "result ([examine -$rdx /result])"
}

when {/oflw} {
   .alu.cv itemconfigure oflw -text [examine /oflw]
}

when {/zero} {
   .alu.cv itemconfigure zero -text [examine /zero]
}

proc set_col {name nbr color} {
   .alu.cv itemconfigure ${name}_$nbr -fill $color
}

proc set_value {name nbr} {
   global rdx
   set value [string range [examine /[format %s $name]\[$nbr\]] 3 end]
   if {$value=="0"} {
      force /[format %s $name]\[$nbr\] 1 0
      .alu.cv itemconfigure ${name}_$nbr -text 1
   }\
   else {
       force /[format %s $name]\[$nbr\] 0 0
       
      .alu.cv itemconfigure ${name}_$nbr -text 0
   }
   run 100 ns
   .alu.cv itemconfigure int_$name -text "$name ([examine -$rdx /$name])"
   update
}    
   
