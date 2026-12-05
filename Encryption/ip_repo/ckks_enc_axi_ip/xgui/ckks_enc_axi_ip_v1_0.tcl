# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "AUDIO_MEM" -parent ${Page_0}
  ipgui::add_param $IPINST -name "PK_A_FILE" -parent ${Page_0}
  ipgui::add_param $IPINST -name "PK_B_FILE" -parent ${Page_0}


}

proc update_PARAM_VALUE.AUDIO_MEM { PARAM_VALUE.AUDIO_MEM } {
	# Procedure called to update AUDIO_MEM when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.AUDIO_MEM { PARAM_VALUE.AUDIO_MEM } {
	# Procedure called to validate AUDIO_MEM
	return true
}

proc update_PARAM_VALUE.PK_A_FILE { PARAM_VALUE.PK_A_FILE } {
	# Procedure called to update PK_A_FILE when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.PK_A_FILE { PARAM_VALUE.PK_A_FILE } {
	# Procedure called to validate PK_A_FILE
	return true
}

proc update_PARAM_VALUE.PK_B_FILE { PARAM_VALUE.PK_B_FILE } {
	# Procedure called to update PK_B_FILE when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.PK_B_FILE { PARAM_VALUE.PK_B_FILE } {
	# Procedure called to validate PK_B_FILE
	return true
}


proc update_MODELPARAM_VALUE.AUDIO_MEM { MODELPARAM_VALUE.AUDIO_MEM PARAM_VALUE.AUDIO_MEM } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.AUDIO_MEM}] ${MODELPARAM_VALUE.AUDIO_MEM}
}

proc update_MODELPARAM_VALUE.PK_A_FILE { MODELPARAM_VALUE.PK_A_FILE PARAM_VALUE.PK_A_FILE } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.PK_A_FILE}] ${MODELPARAM_VALUE.PK_A_FILE}
}

proc update_MODELPARAM_VALUE.PK_B_FILE { MODELPARAM_VALUE.PK_B_FILE PARAM_VALUE.PK_B_FILE } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.PK_B_FILE}] ${MODELPARAM_VALUE.PK_B_FILE}
}

