#ifndef SAKTHI_UHD_DPDK_MY_BLOCK_H
#define SAKTHI_UHD_DPDK_MY_BLOCK_H

#include <gnuradio/block.h>
#include <gnuradio/io_signature.h>

namespace sakthi_uhd_dpdk {

class my_block : public gr::block {
public:
    typedef boost::shared_ptr<my_block> sptr;

    static sptr make();

    virtual ~my_block() {}

protected:
    my_block();

    // Override the work function
    virtual int work(int noutput_items,
                     gr_vector_const_void_star &input_items,
                     gr_vector_void_star &output_items);
};

} // namespace sakthi_uhd_dpdk

#endif // SAKTHI_UHD_DPDK_MY_BLOCK_H