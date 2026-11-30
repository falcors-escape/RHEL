#!/bin/bash

target_disk="/dev/sda8"
vg_name="vg_kvm"

vg_create(){
	local vg_name="$1"
	local target_disk="$2"

	sudo vgcreate "${vg_name}" "${target_disk}" &&
	sudo vgdisplay "${vg_name}"
}

vg_create "${vg_name}" "${target_disk}"

