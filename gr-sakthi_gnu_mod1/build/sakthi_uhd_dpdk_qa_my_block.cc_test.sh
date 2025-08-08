#!/usr/bin/sh
export VOLK_GENERIC=1
export GR_DONT_LOAD_PREFS=1
export srcdir="/home/reio/sakthi_sample/SAKTHI_UHD_DPDK/gr-sakthi_gnu_mod1"
export GR_CONF_CONTROLPORT_ON=False
export PATH="/home/reio/sakthi_sample/SAKTHI_UHD_DPDK/gr-sakthi_gnu_mod1/build":"$PATH"
export LD_LIBRARY_PATH="":$LD_LIBRARY_PATH
export PYTHONPATH=/home/reio/sakthi_sample/SAKTHI_UHD_DPDK/gr-sakthi_gnu_mod1/build/test_modules:$PYTHONPATH
sakthi_uhd_dpdk_qa_my_block.cc 
