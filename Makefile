SHELL := /bin/bash
PART = xc7z020clg400-1

OUT_DIR := ./out
SRC_DIR := ./src
SCRIPTS_DIR := ./scripts

SRC_FILES := $(shell find $(SRC_DIR) -name *.v -o -name *.sv)

BD_NAME := block_design
BD_PATH := ./bd/$(BD_NAME)/$(BD_NAME).bd

all: route

.PHONEY: clean bd clean_bd
FORCE: ;

synth $(OUT_DIR)/synth.dcp: $(SRC_FILES) $(BD_PATH)
	source ~/Xilinx/2025.2/Vivado/settings64.sh; \
	vivado -mode batch -source $(SCRIPTS_DIR)/synth.tcl -tclargs $(PART)

place $(OUT_DIR)/place.dcp: $(OUT_DIR)/synth.dcp
	source ~/Xilinx/2025.2/Vivado/settings64.sh; \
	vivado -mode batch -source $(SCRIPTS_DIR)/place.tcl -tclargs $(PART)

route $(OUT_DIR)/route.dcp: $(OUT_DIR)/place.dcp
	source ~/Xilinx/2025.2/Vivado/settings64.sh; \
	vivado -mode batch -source $(SCRIPTS_DIR)/route.tcl -tclargs $(PART)

hw_platform $(OUT_DIR)/hw_platform.xsa: $(OUT_DIR)/route.dcp
	source ~/Xilinx/2025.2/Vivado/settings64.sh; \
	vivado -mode batch -source $(SCRIPTS_DIR)/write_hw_platform.tcl -tclargs $(PART)

open_synth: FORCE
	source ~/Xilinx/2025.2/Vivado/settings64.sh; \
	vivado -mode batch -source $(SCRIPTS_DIR)/open_checkpoint.tcl -tclargs synth

open_place: FORCE
	source ~/Xilinx/2025.2/Vivado/settings64.sh; \
	vivado -mode batch -source $(SCRIPTS_DIR)/open_checkpoint.tcl -tclargs place

open_route: FORCE
	source ~/Xilinx/2025.2/Vivado/settings64.sh; \
	vivado -mode batch -source $(SCRIPTS_DIR)/open_checkpoint.tcl -tclargs route

bd: FORCE
	source ~/Xilinx/2025.2/Vivado/settings64.sh; \
	vivado -mode batch -source $(SCRIPTS_DIR)/open_bd.tcl -tclargs $(PART)

simulate: FORCE
	source ~/Xilinx/2025.2/Vivado/settings64.sh; \
	vivado -mode batch -source $(SCRIPTS_DIR)/simulate.tcl -tclargs $(PART)

clean:
	find . -type f \( -name '*.jou' -o -name '*.log' -o -name '*.zip' \) -print -delete
	rm -f ./bd/block_design/hdl/block_design_wrapper.v
	rm -rf ./out/*
	rm -f clockInfo.txt
	rm -rf .Xil

clean_bd: clean
	rm -rf ./bd/block_design
