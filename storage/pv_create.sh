#!/bin/bash

target_disk="/dev/sda8"

create_pv(){
	sudo pvcreate "$target_disk"
}

display_pv(){
	sudo pvs "$target_disk"
}

#create_pv
display_pv
