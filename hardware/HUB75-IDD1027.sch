<?xml version="1.0" encoding="utf-8"?>
<!DOCTYPE eagle SYSTEM "eagle.dtd">
<eagle version="9.6.2">
<drawing>
<settings>
<setting alwaysvectorfont="yes"/>
</settings>
<grid distance="0.05" unitdist="inch" unit="inch" style="lines" multiple="1" display="no" altdistance="0.01" altunitdist="inch" altunit="inch"/>
<layers>
<layer number="91" name="Nets" color="2" fill="1" visible="yes" active="yes"/>
<layer number="92" name="Busses" color="1" fill="1" visible="yes" active="yes"/>
<layer number="93" name="Pins" color="2" fill="1" visible="no" active="yes"/>
<layer number="94" name="Symbols" color="4" fill="1" visible="yes" active="yes"/>
<layer number="95" name="Names" color="7" fill="1" visible="yes" active="yes"/>
<layer number="96" name="Values" color="7" fill="1" visible="yes" active="yes"/>
<layer number="97" name="Info" color="7" fill="1" visible="yes" active="yes"/>
<layer number="98" name="Guide" color="6" fill="1" visible="yes" active="yes"/>
</layers>
<schematic>
<libraries>
<library name="HUB75">
<symbols>
<symbol name="U1">
<wire x1="0" y1="22.86" x2="38.1" y2="22.86" width="0.254" layer="94"/>
<wire x1="38.1" y1="22.86" x2="38.1" y2="132.08" width="0.254" layer="94"/>
<wire x1="38.1" y1="132.08" x2="0" y2="132.08" width="0.254" layer="94"/>
<wire x1="0" y1="132.08" x2="0" y2="22.86" width="0.254" layer="94"/>
<text x="0" y="137.16" size="2.54" layer="95" font="vector" ratio="12">&gt;NAME</text>
<text x="10.16" y="137.16" size="2.54" layer="96" font="vector" ratio="12">&gt;VALUE</text>
<pin name="GPIO4" x="43.18" y="124.460" visible="pin" length="middle" direction="pas" rot="R180"/>
<pin name="GPIO5" x="43.18" y="118.11" visible="pin" length="middle" direction="pas" rot="R180"/>
<pin name="GPIO6" x="43.18" y="111.76" visible="pin" length="middle" direction="pas" rot="R180"/>
<pin name="GPIO7" x="43.18" y="99.06" visible="pin" length="middle" direction="pas" rot="R180"/>
<pin name="GPIO15" x="43.18" y="92.710" visible="pin" length="middle" direction="pas" rot="R180"/>
<pin name="GPIO16" x="43.18" y="86.36" visible="pin" length="middle" direction="pas" rot="R180"/>
<pin name="GPIO46" x="43.18" y="80.01" visible="pin" length="middle" direction="pas" rot="R180"/>
<pin name="GPIO18" x="43.18" y="73.66" visible="pin" length="middle" direction="pas" rot="R180"/>
<pin name="GPIO8" x="43.18" y="67.31" visible="pin" length="middle" direction="pas" rot="R180"/>
<pin name="GPIO3" x="43.18" y="60.96" visible="pin" length="middle" direction="pas" rot="R180"/>
<pin name="GPIO42" x="43.18" y="54.61" visible="pin" length="middle" direction="pas" rot="R180"/>
<pin name="GPIO41" x="43.18" y="48.26" visible="pin" length="middle" direction="pas" rot="R180"/>
<pin name="GPIO40" x="43.18" y="41.910" visible="pin" length="middle" direction="pas" rot="R180"/>
<pin name="GPIO2" x="43.18" y="35.56" visible="pin" length="middle" direction="pas" rot="R180"/>
<pin name="GND" x="43.18" y="29.21" visible="pin" length="middle" direction="pas" rot="R180"/>
</symbol>
<symbol name="A1">
<wire x1="0" y1="22.86" x2="66.04" y2="22.86" width="0.254" layer="94"/>
<wire x1="66.04" y1="22.86" x2="66.04" y2="132.08" width="0.254" layer="94"/>
<wire x1="66.04" y1="132.08" x2="0" y2="132.08" width="0.254" layer="94"/>
<wire x1="0" y1="132.08" x2="0" y2="22.86" width="0.254" layer="94"/>
<text x="0" y="137.16" size="2.54" layer="95" font="vector" ratio="12">&gt;NAME</text>
<text x="10.16" y="137.16" size="2.54" layer="96" font="vector" ratio="12">&gt;VALUE</text>
<pin name="IN_R1" x="-5.08" y="124.460" visible="pin" length="middle" direction="pas" rot="R0"/>
<pin name="P1_R1" x="71.12" y="124.460" visible="pin" length="middle" direction="pas" rot="R180"/>
<pin name="IN_G1" x="-5.08" y="118.11" visible="pin" length="middle" direction="pas" rot="R0"/>
<pin name="P2_G1" x="71.12" y="118.11" visible="pin" length="middle" direction="pas" rot="R180"/>
<pin name="IN_B1" x="-5.08" y="111.76" visible="pin" length="middle" direction="pas" rot="R0"/>
<pin name="P3_B1" x="71.12" y="111.76" visible="pin" length="middle" direction="pas" rot="R180"/>
<pin name="P4_TBD" x="71.12" y="105.41" visible="pin" length="middle" direction="pas" rot="R180"/>
<pin name="IN_R2" x="-5.08" y="99.06" visible="pin" length="middle" direction="pas" rot="R0"/>
<pin name="P5_R2" x="71.12" y="99.06" visible="pin" length="middle" direction="pas" rot="R180"/>
<pin name="IN_G2" x="-5.08" y="92.710" visible="pin" length="middle" direction="pas" rot="R0"/>
<pin name="P6_G2" x="71.12" y="92.710" visible="pin" length="middle" direction="pas" rot="R180"/>
<pin name="IN_B2" x="-5.08" y="86.36" visible="pin" length="middle" direction="pas" rot="R0"/>
<pin name="P7_B2" x="71.12" y="86.36" visible="pin" length="middle" direction="pas" rot="R180"/>
<pin name="IN_E" x="-5.08" y="80.01" visible="pin" length="middle" direction="pas" rot="R0"/>
<pin name="P8_E" x="71.12" y="80.01" visible="pin" length="middle" direction="pas" rot="R180"/>
<pin name="IN_A" x="-5.08" y="73.66" visible="pin" length="middle" direction="pas" rot="R0"/>
<pin name="P9_A" x="71.12" y="73.66" visible="pin" length="middle" direction="pas" rot="R180"/>
<pin name="IN_B" x="-5.08" y="67.31" visible="pin" length="middle" direction="pas" rot="R0"/>
<pin name="P10_B" x="71.12" y="67.31" visible="pin" length="middle" direction="pas" rot="R180"/>
<pin name="IN_C" x="-5.08" y="60.96" visible="pin" length="middle" direction="pas" rot="R0"/>
<pin name="P11_C" x="71.12" y="60.96" visible="pin" length="middle" direction="pas" rot="R180"/>
<pin name="IN_D" x="-5.08" y="54.61" visible="pin" length="middle" direction="pas" rot="R0"/>
<pin name="P12_D" x="71.12" y="54.61" visible="pin" length="middle" direction="pas" rot="R180"/>
<pin name="IN_CLK" x="-5.08" y="48.26" visible="pin" length="middle" direction="pas" rot="R0"/>
<pin name="P13_CLK" x="71.12" y="48.26" visible="pin" length="middle" direction="pas" rot="R180"/>
<pin name="IN_LAT" x="-5.08" y="41.910" visible="pin" length="middle" direction="pas" rot="R0"/>
<pin name="P14_LAT" x="71.12" y="41.910" visible="pin" length="middle" direction="pas" rot="R180"/>
<pin name="IN_OE" x="-5.08" y="35.56" visible="pin" length="middle" direction="pas" rot="R0"/>
<pin name="P15_OE" x="71.12" y="35.56" visible="pin" length="middle" direction="pas" rot="R180"/>
<pin name="IN_GND" x="-5.08" y="29.21" visible="pin" length="middle" direction="pas" rot="R0"/>
<pin name="P16_GND" x="71.12" y="29.21" visible="pin" length="middle" direction="pas" rot="R180"/>
</symbol>
<symbol name="J1">
<wire x1="0" y1="22.86" x2="40.64" y2="22.86" width="0.254" layer="94"/>
<wire x1="40.64" y1="22.86" x2="40.64" y2="132.08" width="0.254" layer="94"/>
<wire x1="40.64" y1="132.08" x2="0" y2="132.08" width="0.254" layer="94"/>
<wire x1="0" y1="132.08" x2="0" y2="22.86" width="0.254" layer="94"/>
<text x="0" y="137.16" size="2.54" layer="95" font="vector" ratio="12">&gt;NAME</text>
<text x="10.16" y="137.16" size="2.54" layer="96" font="vector" ratio="12">&gt;VALUE</text>
<pin name="1_R1" x="-5.08" y="124.460" visible="pin" length="middle" direction="pas" rot="R0"/>
<pin name="2_G1" x="-5.08" y="118.11" visible="pin" length="middle" direction="pas" rot="R0"/>
<pin name="3_B1" x="-5.08" y="111.76" visible="pin" length="middle" direction="pas" rot="R0"/>
<pin name="4_GND" x="-5.08" y="105.41" visible="pin" length="middle" direction="pas" rot="R0"/>
<pin name="5_R2" x="-5.08" y="99.06" visible="pin" length="middle" direction="pas" rot="R0"/>
<pin name="6_G2" x="-5.08" y="92.710" visible="pin" length="middle" direction="pas" rot="R0"/>
<pin name="7_B2" x="-5.08" y="86.36" visible="pin" length="middle" direction="pas" rot="R0"/>
<pin name="8_E" x="-5.08" y="80.01" visible="pin" length="middle" direction="pas" rot="R0"/>
<pin name="9_A" x="-5.08" y="73.66" visible="pin" length="middle" direction="pas" rot="R0"/>
<pin name="10_B" x="-5.08" y="67.31" visible="pin" length="middle" direction="pas" rot="R0"/>
<pin name="11_C" x="-5.08" y="60.96" visible="pin" length="middle" direction="pas" rot="R0"/>
<pin name="12_D" x="-5.08" y="54.61" visible="pin" length="middle" direction="pas" rot="R0"/>
<pin name="13_CLK" x="-5.08" y="48.26" visible="pin" length="middle" direction="pas" rot="R0"/>
<pin name="14_LAT" x="-5.08" y="41.910" visible="pin" length="middle" direction="pas" rot="R0"/>
<pin name="15_OE" x="-5.08" y="35.56" visible="pin" length="middle" direction="pas" rot="R0"/>
<pin name="16_GND" x="-5.08" y="29.21" visible="pin" length="middle" direction="pas" rot="R0"/>
</symbol>
<symbol name="RES">
<wire x1="-3.81" y1="-1.27" x2="3.81" y2="-1.27" width="0.254" layer="94"/>
<wire x1="3.81" y1="-1.27" x2="3.81" y2="1.27" width="0.254" layer="94"/>
<wire x1="3.81" y1="1.27" x2="-3.81" y2="1.27" width="0.254" layer="94"/>
<wire x1="-3.81" y1="1.27" x2="-3.81" y2="-1.27" width="0.254" layer="94"/>
<text x="-3.81" y="2.54" size="2.03" layer="95" font="vector" ratio="12">&gt;NAME</text>
<text x="-3.81" y="-5.08" size="2.03" layer="96" font="vector" ratio="12">&gt;VALUE</text>
<pin name="1" x="-6.35" y="0" visible="off" length="short" direction="pas"/>
<pin name="2" x="6.35" y="0" visible="off" length="short" direction="pas" rot="R180"/>
</symbol>
</symbols>
<devicesets>
<deviceset name="U1" prefix="U">
<gates>
<gate name="G$1" symbol="U1" x="0" y="0"/>
</gates>
<devices>
<device name="">
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="A1" prefix="A">
<gates>
<gate name="G$1" symbol="A1" x="0" y="0"/>
</gates>
<devices>
<device name="">
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="J1" prefix="J">
<gates>
<gate name="G$1" symbol="J1" x="0" y="0"/>
</gates>
<devices>
<device name="">
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="RES" prefix="R" uservalue="yes">
<gates>
<gate name="G$1" symbol="RES" x="0" y="0"/>
</gates>
<devices>
<device name="">
<technologies>
<technology name=""/>
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
</libraries>
<attributes/>
<variantdefs/>
<classes>
<class number="0" name="default" width="0" drill="0"/>
</classes>
<parts>
<part name="U1" library="HUB75" deviceset="U1" device="" value="ESP32-S3"/>
<part name="A1" library="HUB75" deviceset="A1" device="" value="IDD1027"/>
<part name="J1" library="HUB75" deviceset="J1" device="" value="PANEL IN"/>
<part name="R1" library="HUB75" deviceset="RES" device="" value="10k"/>
</parts>
<sheets>
<sheet>
<plain>
<wire x1="0" y1="-25.4" x2="325.12" y2="-25.4" width="0.254" layer="94"/>
<wire x1="325.12" y1="-25.4" x2="325.12" y2="165.1" width="0.254" layer="94"/>
<wire x1="325.12" y1="165.1" x2="0" y2="165.1" width="0.254" layer="94"/>
<wire x1="0" y1="165.1" x2="0" y2="-25.4" width="0.254" layer="94"/>
<wire x1="0" y1="147.32" x2="325.12" y2="147.32" width="0.254" layer="94"/>
<wire x1="233.68" y1="-25.4" x2="233.68" y2="147.32" width="0.254" layer="94"/>
<wire x1="0" y1="17.78" x2="233.68" y2="17.78" width="0.254" layer="94"/>
<text x="7.62" y="152.4" size="3.81" layer="97" font="vector" ratio="12">HUB75   /   ESP32-S3   +   IDD1027</text>
<text x="241.3" y="154.94" size="2.03" layer="97" font="vector" ratio="12">WLED    /    64 x 64    /    REV B</text>
<text x="241.3" y="137.16" size="2.54" layer="97" font="vector" ratio="12">OPEN CHECKS</text>
<text x="241.3" y="127" size="2.03" layer="97" font="vector" ratio="12">01   E SELECT   /   P8</text>
<text x="241.3" y="119.38" size="2.03" layer="97" font="vector" ratio="12">GPIO46 jumper documented.</text>
<text x="241.3" y="114.3" size="2.03" layer="97" font="vector" ratio="12">Verify selector pads and buffer</text>
<text x="241.3" y="109.22" size="2.03" layer="97" font="vector" ratio="12">path on this board revision.</text>
<text x="241.3" y="99.06" size="2.03" layer="97" font="vector" ratio="12">02   RETURN   /   P4</text>
<text x="241.3" y="91.44" size="2.03" layer="97" font="vector" ratio="12">Panel pin 4 is GND. Adapter</text>
<text x="241.3" y="86.36" size="2.03" layer="97" font="vector" ratio="12">P4 left open pending check.</text>
<text x="241.3" y="81.28" size="2.03" layer="97" font="vector" ratio="12">Pin 16 is signal ground.</text>
<text x="241.3" y="71.12" size="2.03" layer="97" font="vector" ratio="12">03   POWER   /   OMITTED</text>
<text x="241.3" y="63.5" size="2.03" layer="97" font="vector" ratio="12">Verify panel supply, polarity,</text>
<text x="241.3" y="58.42" size="2.03" layer="97" font="vector" ratio="12">return and controller feed.</text>
<text x="241.3" y="53.34" size="2.03" layer="97" font="vector" ratio="12">Check USB isolation.</text>
<text x="241.3" y="43.18" size="2.03" layer="97" font="vector" ratio="12">04   J1   /   PANEL INPUT</text>
<text x="241.3" y="35.56" size="2.03" layer="97" font="vector" ratio="12">Verify pin 1 and cable direction.</text>
<text x="241.3" y="30.48" size="2.03" layer="97" font="vector" ratio="12">Pin pairs in numerical order</text>
<text x="7.62" y="-12.7" size="2.03" layer="97" font="vector" ratio="12">Source    IDD1027_PINS   /   hub75_pin_test connector table   /   ElectroDragon IDD1027</text>
<text x="7.62" y="-20.32" size="2.03" layer="97" font="vector" ratio="12">Logical channels only.   OE is active low.   Reserve GPIO15 for G2.   No PCB footprints.</text>
<wire x1="0" y1="-5.08" x2="233.68" y2="-5.08" width="0.254" layer="94"/>
<wire x1="233.68" y1="48.26" x2="325.12" y2="48.26" width="0.254" layer="94"/>
<wire x1="243.84" y1="-20.32" x2="314.96" y2="-20.32" width="0.254" layer="94"/>
<wire x1="314.96" y1="-20.32" x2="314.96" y2="25.4" width="0.254" layer="94"/>
<wire x1="314.96" y1="25.4" x2="243.84" y2="25.4" width="0.254" layer="94"/>
<wire x1="243.84" y1="25.4" x2="243.84" y2="-20.32" width="0.254" layer="94"/>
<wire x1="279.4" y1="-20.32" x2="279.4" y2="25.4" width="0.254" layer="94"/>
<text x="248.920" y="20.32" size="2.28" layer="95" font="vector" ratio="12">01     R1</text>
<text x="284.48" y="20.32" size="2.28" layer="95" font="vector" ratio="12">02     G1</text>
<text x="248.920" y="14.732" size="2.28" layer="95" font="vector" ratio="12">03     B1</text>
<text x="284.48" y="14.732" size="2.28" layer="95" font="vector" ratio="12">04     GND</text>
<text x="248.920" y="9.144" size="2.28" layer="95" font="vector" ratio="12">05     R2</text>
<text x="284.48" y="9.144" size="2.28" layer="95" font="vector" ratio="12">06     G2</text>
<text x="248.920" y="3.556" size="2.28" layer="95" font="vector" ratio="12">07     B2</text>
<text x="284.48" y="3.556" size="2.28" layer="95" font="vector" ratio="12">08     E</text>
<text x="248.920" y="-2.032" size="2.28" layer="95" font="vector" ratio="12">09     A</text>
<text x="284.48" y="-2.032" size="2.28" layer="95" font="vector" ratio="12">10     B</text>
<text x="248.920" y="-7.62" size="2.28" layer="95" font="vector" ratio="12">11     C</text>
<text x="284.48" y="-7.62" size="2.28" layer="95" font="vector" ratio="12">12     D</text>
<text x="248.920" y="-13.208" size="2.28" layer="95" font="vector" ratio="12">13     CLK</text>
<text x="284.48" y="-13.208" size="2.28" layer="95" font="vector" ratio="12">14     LAT</text>
<text x="248.920" y="-18.796" size="2.28" layer="95" font="vector" ratio="12">15     OE</text>
<text x="284.48" y="-18.796" size="2.28" layer="95" font="vector" ratio="12">16     GND</text>
<text x="157.48" y="106.426" size="1.6" layer="94" font="vector" ratio="12">CHECK</text>
<text x="81.28" y="8.89" size="2.54" layer="94" font="vector" ratio="12">05   /   10k PULL-DOWN     CHECK SIGNAL END</text>
<text x="81.28" y="1.27" size="2.03" layer="97" font="vector" ratio="12">R1 pin 1 is unassigned. Trace its pad before linking a GPIO.</text>
</plain>
<instances>
<instance part="U1" gate="G$1" x="7.62" y="0" smashed="yes">
<attribute name="NAME" x="7.62" y="137.16" size="2.54" layer="95"/>
<attribute name="VALUE" x="17.78" y="137.16" size="2.54" layer="96"/>
</instance>
<instance part="A1" gate="G$1" x="81.28" y="0" smashed="yes">
<attribute name="NAME" x="81.28" y="137.16" size="2.54" layer="95"/>
<attribute name="VALUE" x="91.44" y="137.16" size="2.54" layer="96"/>
</instance>
<instance part="J1" gate="G$1" x="185.420" y="0" smashed="yes">
<attribute name="NAME" x="185.420" y="137.16" size="2.54" layer="95"/>
<attribute name="VALUE" x="195.57999999999998" y="137.16" size="2.54" layer="96"/>
</instance>
<instance part="R1" gate="G$1" x="40.64" y="6.35" smashed="yes">
<attribute name="NAME" x="36.83" y="8.89" size="2.54" layer="95"/>
<attribute name="VALUE" x="36.83" y="1.27" size="2.54" layer="96"/>
</instance>
</instances>
<busses/>
<nets>
<net name="IO_R1" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="GPIO4"/>
<pinref part="A1" gate="G$1" pin="IN_R1"/>
<wire x1="50.8" y1="124.460" x2="76.2" y2="124.460" width="0.254" layer="91"/>
</segment>
</net>
<net name="R1" class="0">
<segment>
<pinref part="A1" gate="G$1" pin="P1_R1"/>
<pinref part="J1" gate="G$1" pin="1_R1"/>
<wire x1="152.4" y1="124.460" x2="180.34" y2="124.460" width="0.254" layer="91"/>
</segment>
</net>
<net name="IO_G1" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="GPIO5"/>
<pinref part="A1" gate="G$1" pin="IN_G1"/>
<wire x1="50.8" y1="118.11" x2="76.2" y2="118.11" width="0.254" layer="91"/>
</segment>
</net>
<net name="G1" class="0">
<segment>
<pinref part="A1" gate="G$1" pin="P2_G1"/>
<pinref part="J1" gate="G$1" pin="2_G1"/>
<wire x1="152.4" y1="118.11" x2="180.34" y2="118.11" width="0.254" layer="91"/>
</segment>
</net>
<net name="IO_B1" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="GPIO6"/>
<pinref part="A1" gate="G$1" pin="IN_B1"/>
<wire x1="50.8" y1="111.76" x2="76.2" y2="111.76" width="0.254" layer="91"/>
</segment>
</net>
<net name="B1" class="0">
<segment>
<pinref part="A1" gate="G$1" pin="P3_B1"/>
<pinref part="J1" gate="G$1" pin="3_B1"/>
<wire x1="152.4" y1="111.76" x2="180.34" y2="111.76" width="0.254" layer="91"/>
</segment>
</net>
<net name="IO_R2" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="GPIO7"/>
<pinref part="A1" gate="G$1" pin="IN_R2"/>
<wire x1="50.8" y1="99.06" x2="76.2" y2="99.06" width="0.254" layer="91"/>
</segment>
</net>
<net name="R2" class="0">
<segment>
<pinref part="A1" gate="G$1" pin="P5_R2"/>
<pinref part="J1" gate="G$1" pin="5_R2"/>
<wire x1="152.4" y1="99.06" x2="180.34" y2="99.06" width="0.254" layer="91"/>
</segment>
</net>
<net name="IO_G2" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="GPIO15"/>
<pinref part="A1" gate="G$1" pin="IN_G2"/>
<wire x1="50.8" y1="92.710" x2="76.2" y2="92.710" width="0.254" layer="91"/>
</segment>
</net>
<net name="G2" class="0">
<segment>
<pinref part="A1" gate="G$1" pin="P6_G2"/>
<pinref part="J1" gate="G$1" pin="6_G2"/>
<wire x1="152.4" y1="92.710" x2="180.34" y2="92.710" width="0.254" layer="91"/>
</segment>
</net>
<net name="IO_B2" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="GPIO16"/>
<pinref part="A1" gate="G$1" pin="IN_B2"/>
<wire x1="50.8" y1="86.36" x2="76.2" y2="86.36" width="0.254" layer="91"/>
</segment>
</net>
<net name="B2" class="0">
<segment>
<pinref part="A1" gate="G$1" pin="P7_B2"/>
<pinref part="J1" gate="G$1" pin="7_B2"/>
<wire x1="152.4" y1="86.36" x2="180.34" y2="86.36" width="0.254" layer="91"/>
</segment>
</net>
<net name="IO_E" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="GPIO46"/>
<pinref part="A1" gate="G$1" pin="IN_E"/>
<wire x1="50.8" y1="80.01" x2="76.2" y2="80.01" width="0.254" layer="91"/>
</segment>
</net>
<net name="E" class="0">
<segment>
<pinref part="A1" gate="G$1" pin="P8_E"/>
<pinref part="J1" gate="G$1" pin="8_E"/>
<wire x1="152.4" y1="80.01" x2="180.34" y2="80.01" width="0.254" layer="91"/>
</segment>
</net>
<net name="IO_A" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="GPIO18"/>
<pinref part="A1" gate="G$1" pin="IN_A"/>
<wire x1="50.8" y1="73.66" x2="76.2" y2="73.66" width="0.254" layer="91"/>
</segment>
</net>
<net name="A" class="0">
<segment>
<pinref part="A1" gate="G$1" pin="P9_A"/>
<pinref part="J1" gate="G$1" pin="9_A"/>
<wire x1="152.4" y1="73.66" x2="180.34" y2="73.66" width="0.254" layer="91"/>
</segment>
</net>
<net name="IO_B" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="GPIO8"/>
<pinref part="A1" gate="G$1" pin="IN_B"/>
<wire x1="50.8" y1="67.31" x2="76.2" y2="67.31" width="0.254" layer="91"/>
</segment>
</net>
<net name="B" class="0">
<segment>
<pinref part="A1" gate="G$1" pin="P10_B"/>
<pinref part="J1" gate="G$1" pin="10_B"/>
<wire x1="152.4" y1="67.31" x2="180.34" y2="67.31" width="0.254" layer="91"/>
</segment>
</net>
<net name="IO_C" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="GPIO3"/>
<pinref part="A1" gate="G$1" pin="IN_C"/>
<wire x1="50.8" y1="60.96" x2="76.2" y2="60.96" width="0.254" layer="91"/>
</segment>
</net>
<net name="C" class="0">
<segment>
<pinref part="A1" gate="G$1" pin="P11_C"/>
<pinref part="J1" gate="G$1" pin="11_C"/>
<wire x1="152.4" y1="60.96" x2="180.34" y2="60.96" width="0.254" layer="91"/>
</segment>
</net>
<net name="IO_D" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="GPIO42"/>
<pinref part="A1" gate="G$1" pin="IN_D"/>
<wire x1="50.8" y1="54.61" x2="76.2" y2="54.61" width="0.254" layer="91"/>
</segment>
</net>
<net name="D" class="0">
<segment>
<pinref part="A1" gate="G$1" pin="P12_D"/>
<pinref part="J1" gate="G$1" pin="12_D"/>
<wire x1="152.4" y1="54.61" x2="180.34" y2="54.61" width="0.254" layer="91"/>
</segment>
</net>
<net name="IO_CLK" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="GPIO41"/>
<pinref part="A1" gate="G$1" pin="IN_CLK"/>
<wire x1="50.8" y1="48.26" x2="76.2" y2="48.26" width="0.254" layer="91"/>
</segment>
</net>
<net name="CLK" class="0">
<segment>
<pinref part="A1" gate="G$1" pin="P13_CLK"/>
<pinref part="J1" gate="G$1" pin="13_CLK"/>
<wire x1="152.4" y1="48.26" x2="180.34" y2="48.26" width="0.254" layer="91"/>
</segment>
</net>
<net name="IO_LAT" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="GPIO40"/>
<pinref part="A1" gate="G$1" pin="IN_LAT"/>
<wire x1="50.8" y1="41.910" x2="76.2" y2="41.910" width="0.254" layer="91"/>
</segment>
</net>
<net name="LAT" class="0">
<segment>
<pinref part="A1" gate="G$1" pin="P14_LAT"/>
<pinref part="J1" gate="G$1" pin="14_LAT"/>
<wire x1="152.4" y1="41.910" x2="180.34" y2="41.910" width="0.254" layer="91"/>
</segment>
</net>
<net name="IO_OE" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="GPIO2"/>
<pinref part="A1" gate="G$1" pin="IN_OE"/>
<wire x1="50.8" y1="35.56" x2="76.2" y2="35.56" width="0.254" layer="91"/>
</segment>
</net>
<net name="OE" class="0">
<segment>
<pinref part="A1" gate="G$1" pin="P15_OE"/>
<pinref part="J1" gate="G$1" pin="15_OE"/>
<wire x1="152.4" y1="35.56" x2="180.34" y2="35.56" width="0.254" layer="91"/>
</segment>
</net>
<net name="GND" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="GND"/>
<pinref part="A1" gate="G$1" pin="IN_GND"/>
<wire x1="50.8" y1="29.21" x2="76.2" y2="29.21" width="0.254" layer="91"/>
</segment>
<segment>
<pinref part="A1" gate="G$1" pin="P16_GND"/>
<pinref part="J1" gate="G$1" pin="16_GND"/>
<wire x1="152.4" y1="29.21" x2="180.34" y2="29.21" width="0.254" layer="91"/>
</segment>
<segment>
<pinref part="J1" gate="G$1" pin="4_GND"/>
<wire x1="180.34" y1="105.41" x2="170.18" y2="105.41" width="0.254" layer="91"/>
<label x="170.18" y="105.41" size="1.27" layer="95"/>
</segment>
<segment>
<pinref part="R1" gate="G$1" pin="2"/>
<wire x1="46.99" y1="6.35" x2="58.42" y2="6.35" width="0.254" layer="91"/>
<label x="58.42" y="6.35" size="2.03" layer="95"/>
</segment>
</net>
<net name="PD_TBD" class="0">
<segment>
<pinref part="R1" gate="G$1" pin="1"/>
<wire x1="34.29" y1="6.35" x2="12.7" y2="6.35" width="0.254" layer="91"/>
<label x="12.7" y="6.35" size="2.03" layer="95"/>
</segment>
</net>
</nets>
</sheet>
</sheets>
</schematic>
</drawing>
</eagle>
