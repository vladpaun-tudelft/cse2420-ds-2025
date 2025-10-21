toplevel .rt -bg wheat
canvas .rt.cv -width 200 -height 200 -bg wheat
button .rt.btn -text Quit -bg wheat -activebackground red\
                          -highlightbackground wheat -command {destroy .rt}
button .rt.cv.reset -text start -bg wheat -highlightbackground wheat\
                    -activebackground white\
                    -command { force /start 0 0, 1 150 ms}
button .rt.cv.stop -text stop -bg wheat -highlightbackground wheat\
                   -activebackground white\
                   -command { force /stop 0 0, 1 150 ms}
scale .rt.cv.speed -bg wheat -showvalue 0 -highlightbackground wheat\
                   -activebackground white -troughcolor wheat\
                   -from 1 -to 10 -variable delay
pack .rt.btn -side bottom -fill x
pack .rt.cv -side top -fill both -expand 1


set w_digit  [expr 25]
set h_digit  [expr 50]
set dx_digit [expr 10]
set x0_1     [expr 90]
set x0_0     [expr 140]
set y0       [expr 150]
set dig_olap [expr 5]
set x0_led   [expr 150]
set y0_led   [expr 50]
set dim_led  [expr 50]

wm title .rt reaction_timer

#
# reset en stop-buttons
#
.rt.cv create window 90 25 -window .rt.cv.reset
.rt.cv create window 90 75 -window .rt.cv.stop
.rt.cv create text 25 10 -text speed
.rt.cv create text 25 30 -text max
.rt.cv create text 25 180 -text min
.rt.cv create window 25 100 -window .rt.cv.speed

#
# led om op te reageren
#
.rt.cv create oval [expr $x0_led - $dim_led/2.]\
                   [expr $y0_led - $dim_led/2.]\
                   [expr $x0_led + $dim_led/2.]\
                   [expr $y0_led + $dim_led/2.]\
                   -fill wheat -tag led
#

# minst significante cijfer
#
.rt.cv create rectangle [expr $x0_0 - ($w_digit+$dx_digit)/2. - $dig_olap]\
                        [expr $y0 - $h_digit/2. - $dig_olap]\
                        [expr $x0_0 + ($w_digit+$dx_digit)/2. + $dig_olap]\
                        [expr $y0 + $h_digit/2. + $dig_olap]\
                        -fill black
.rt.cv create line [expr $x0_0 - ($w_digit-$dx_digit)/2.]\
                   [expr $y0 - $h_digit/2.]\
                   [expr $x0_0 + ($w_digit+$dx_digit)/2.]\
                   [expr $y0 - $h_digit/2.]\
                   -fill gray40 -width 5 -tag seg0_0
.rt.cv create line [expr $x0_0 + ($w_digit+$dx_digit)/2.]\
                   [expr $y0 - $h_digit/2.]\
                   [expr $x0_0 + $w_digit/2.] $y0\
                   -fill gray40 -width 5 -tag seg0_1
.rt.cv create line [expr $x0_0 + $w_digit/2.] $y0\
                   [expr $x0_0 + ($w_digit-$dx_digit)/2.]\
                   [expr $y0 + $h_digit/2.]\
                   -fill gray40 -width 5 -tag seg0_2
.rt.cv create line [expr $x0_0 - ($w_digit+$dx_digit)/2.]\
                   [expr $y0 + $h_digit/2.]\
                   [expr $x0_0 + ($w_digit-$dx_digit)/2.]\
                   [expr $y0 + $h_digit/2.]\
                   -fill gray40 -width 5 -tag seg0_3
.rt.cv create line [expr $x0_0 - $w_digit/2.] $y0\
                   [expr $x0_0 - ($w_digit+$dx_digit)/2.]\
                   [expr $y0 + $h_digit/2.]\
                   -fill gray40 -width 5 -tag seg0_4
.rt.cv create line [expr $x0_0 - $w_digit/2.] $y0\
                   [expr $x0_0 - ($w_digit-$dx_digit)/2.]\
                   [expr $y0 - $h_digit/2.]\
                   -fill gray40 -width 5 -tag seg0_5
.rt.cv create line [expr $x0_0 - $w_digit/2.] $y0\
                   [expr $x0_0 + $w_digit/2.] $y0\
                   -fill gray40 -width 5 -tag seg0_6
                   
#
# meest significante cijfer
#
.rt.cv create rectangle [expr $x0_1 - ($w_digit+$dx_digit)/2. - $dig_olap]\
                        [expr $y0 - $h_digit/2. - $dig_olap]\
                        [expr $x0_1 + ($w_digit+$dx_digit)/2. + $dig_olap]\
                        [expr $y0 + $h_digit/2. + $dig_olap]\
                        -fill black
.rt.cv create line [expr $x0_1 - ($w_digit-$dx_digit)/2.]\
                   [expr $y0 - $h_digit/2.]\
                   [expr $x0_1 + ($w_digit+$dx_digit)/2.]\
                   [expr $y0 - $h_digit/2.]\
                   -fill gray40 -width 5 -tag seg1_0
.rt.cv create line [expr $x0_1 + ($w_digit+$dx_digit)/2.]\
                   [expr $y0 - $h_digit/2.]\
                   [expr $x0_1 + $w_digit/2.] $y0\
                   -fill gray40 -width 5 -tag seg1_1
.rt.cv create line [expr $x0_1 + $w_digit/2.] $y0\
                   [expr $x0_1 + ($w_digit-$dx_digit)/2.]\
                   [expr $y0 + $h_digit/2.]\
                   -fill gray40 -width 5 -tag seg1_2
.rt.cv create line [expr $x0_1 - ($w_digit+$dx_digit)/2.]\
                   [expr $y0 + $h_digit/2.]\
                   [expr $x0_1 + ($w_digit-$dx_digit)/2.]\
                   [expr $y0 + $h_digit/2.]\
                   -fill gray40 -width 5 -tag seg1_3
.rt.cv create line [expr $x0_1 - $w_digit/2.] $y0\
                   [expr $x0_1 - ($w_digit+$dx_digit)/2.]\
                   [expr $y0 + $h_digit/2.]\
                   -fill gray40 -width 5 -tag seg1_4
.rt.cv create line [expr $x0_1 - $w_digit/2.] $y0\
                   [expr $x0_1 - ($w_digit-$dx_digit)/2.]\
                   [expr $y0 - $h_digit/2.]\
                   -fill gray40 -width 5 -tag seg1_5
.rt.cv create line [expr $x0_1 - $w_digit/2.] $y0\
                   [expr $x0_1 + $w_digit/2.] $y0\
                   -fill gray40 -width 5 -tag seg1_6
                   
				   
				   
				  
force /uut/lbl5/state 2'b00 @0ms -cancel 10ms
force /uut/lbl4/cnt 9'b000000000 @0ms -cancel 10ms


when {/seg0} {
   for {set i [expr 0]} {$i < 7} { incr i} {
	  set seg0_val [format %s [examine /seg0\[$i\]]]
      if {$seg0_val == "1'h1"} {
         .rt.cv itemconfigure seg0_$i -fill gray40
      }\
      else {\
         .rt.cv itemconfigure seg0_$i -fill red
      }
   }
   update
}

when {/seg1} {
   for {set i_2 [expr 0]} {$i_2 < 7} { incr i_2} {
	  set seg1_val [format %s [examine /seg1\[$i_2\]]]
      if {$seg1_val == "1'h1"} {
         .rt.cv itemconfigure seg1_$i_2 -fill gray40
      }\
      else {\
         .rt.cv itemconfigure seg1_$i_2 -fill red
      }
   }
   update
}

when {/led} { 
	set led_val [format %s [examine /led]]
    if {$led_val == "1'h1"} {
      .rt.cv itemconfigure led -fill wheat
   }\
   else {
      .rt.cv itemconfigure led -fill red
   }
   update
}
           
		   
when {/clk} {
	if {[examine /led] == 0} {
		global delay
		
		after [expr $delay*$delay*$delay] update
	}\
	else {
	after 1 update
	}
}