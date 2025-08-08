#----------------------------------------------------------------
# Generated CMake target import file.
#----------------------------------------------------------------

# Commands may need to know the format version.
set(CMAKE_IMPORT_FILE_VERSION 1)

# Import target "sakthi_uhd_dpdk::sakthi_uhd_dpdk" for configuration ""
set_property(TARGET sakthi_uhd_dpdk::sakthi_uhd_dpdk APPEND PROPERTY IMPORTED_CONFIGURATIONS NOCONFIG)
set_target_properties(sakthi_uhd_dpdk::sakthi_uhd_dpdk PROPERTIES
  IMPORTED_LOCATION_NOCONFIG "${_IMPORT_PREFIX}/lib/libsakthi_uhd_dpdk.so"
  IMPORTED_SONAME_NOCONFIG "libsakthi_uhd_dpdk.so"
  )

list(APPEND _IMPORT_CHECK_TARGETS sakthi_uhd_dpdk::sakthi_uhd_dpdk )
list(APPEND _IMPORT_CHECK_FILES_FOR_sakthi_uhd_dpdk::sakthi_uhd_dpdk "${_IMPORT_PREFIX}/lib/libsakthi_uhd_dpdk.so" )

# Commands beyond this point should not need to know the version.
set(CMAKE_IMPORT_FILE_VERSION)
