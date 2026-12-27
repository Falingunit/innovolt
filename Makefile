SIM ?= icarus
TOPLEVEL_LANG = verilog

VERILOG_SOURCES = $(shell find $(CURDIR)/rtl -name '*.v')

COCOTB_TOPLEVEL ?= pc
COCOTB_TEST_MODULES ?= test_pc

export PYTHONPATH := $(CURDIR)/tests:$(PYTHONPATH)

SIM_BUILD = sim_build/$(SIM)/$(COCOTB_TOPLEVEL)

include $(shell cocotb-config --makefiles)/Makefile.sim
