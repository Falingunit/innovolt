SIM ?= icarus
TOPLEVEL_LANG = verilog

VERILOG_SOURCES = $(wildcard $(CURDIR)/rtl/*.v)

COCOTB_TOPLEVEL ?= alu
COCOTB_TEST_MODULES ?= test_alu

export PYTHONPATH := $(CURDIR)/tests:$(PYTHONPATH)

SIM_BUILD = sim_build/$(SIM)/$(COCOTB_TOPLEVEL)

include $(shell cocotb-config --makefiles)/Makefile.sim
