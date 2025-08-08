#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Example application for the sakthi_uhd_dpdk GNU Radio out-of-tree module.
This script demonstrates how to use the custom block by initializing a flowgraph
that connects the input and output of the block.
"""

from gnuradio import gr
from sakthi_uhd_dpdk import my_block  # Import the custom block

class MyComponentExample(gr.top_block):
    def __init__(self):
        gr.top_block.__init__(self, "My Component Example")

        # Create instances of the custom block
        self.my_block_instance = my_block.my_block()

        # Connect the input and output of the custom block
        self.connect(self.my_block_instance)

if __name__ == '__main__':
    # Create and run the flowgraph
    tb = MyComponentExample()
    tb.run()