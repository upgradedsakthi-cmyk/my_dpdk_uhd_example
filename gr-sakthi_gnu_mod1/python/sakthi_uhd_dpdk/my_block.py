from gnuradio import gr
import numpy as np

class MyBlock(gr.sync_block):
    def __init__(self, name="SAKTHI_UHD_DPDK", in_sig=[gr.sizeof_float], out_sig=[gr.sizeof_float]):
        gr.sync_block.__init__(self,
            name=name,
            in_sig=in_sig,
            out_sig=out_sig)

    def work(self, input_items, output_items):
        output_items[0][:] = input_items[0]
        return len(output_items[0])