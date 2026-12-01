#!/bin/bash

vg_name="vg_kvm"

lv_create(){
	local vg_name="$1"
	local lv_name="$2"
	local lv_size="$3"

	sudo lvcreate -L "${lv_size}" -n "${lv_name}" "${vg_name}" &&
	sudo lvdisplay "/dev/${vg_name}/${lv_name}"
}

lv_create "${vg_name}" "lv_isos" "50G"
lv_create "${vg_name}" "lv_vms" "350G"
lv_create "${vg_name}" "lv_storage" "100G"



