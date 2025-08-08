#pragma once
#ifdef _WIN32
  #ifdef SAKTHI_UHD_DPDK_EXPORTS
    #define SAKTHI_UHD_DPDK_API __declspec(dllexport)
  #else
    #define SAKTHI_UHD_DPDK_API __declspec(dllimport)
  #endif
#else
  #define SAKTHI_UHD_DPDK_API
#endif
