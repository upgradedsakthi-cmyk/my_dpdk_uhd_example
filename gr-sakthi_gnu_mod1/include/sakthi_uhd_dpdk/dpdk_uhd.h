#pragma once
#include <gnuradio/block.h>
#include <sakthi_uhd_dpdk/api.h>

namespace gr {
namespace sakthi_uhd_dpdk {

class dpdk_uhd : virtual public gr::block
{
public:
    typedef boost::shared_ptr<dpdk_uhd> sptr;
    static sptr make();
};

} // namespace sakthi_uhd_dpdk
} // namespace gr
