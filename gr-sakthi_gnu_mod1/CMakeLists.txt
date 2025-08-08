message(STATUS "Using install prefix: ${CMAKE_INSTALL_PREFIX}")
message(STATUS "Building for version: ${VERSION} / ${LIBVER}")

########################################################################
# Setup project
########################################################################
cmake_minimum_required(VERSION 3.5)
project(gr-sakthi_uhd_dpdk)

########################################################################
# Find required packages
########################################################################
find_package(Gnuradio REQUIRED)
find_package(UHD REQUIRED)
find_package(PkgConfig REQUIRED)
pkg_check_modules(DPDK REQUIRED libdpdk)

########################################################################
# Include directories
########################################################################
include_directories(
    ${CMAKE_CURRENT_SOURCE_DIR}/include
)

########################################################################
# Build library
########################################################################

list(APPEND sakthi_uhd_dpdk_sources
    lib/my_block_impl.cc
    lib/dpdk_uhd_impl.cc
)

add_library(sakthi_uhd_dpdk SHARED ${sakthi_uhd_dpdk_sources})
target_link_libraries(sakthi_uhd_dpdk
    gnuradio::gnuradio-runtime
    ${UHD_LIBRARIES}
    ${DPDK_LIBRARIES}
)
include_directories(${UHD_INCLUDE_DIRS} ${DPDK_INCLUDE_DIRS})
link_directories(${UHD_LIBRARY_DIRS} ${DPDK_LIBRARY_DIRS})

########################################################################
# Install library
########################################################################
install(TARGETS sakthi_uhd_dpdk
    EXPORT sakthi_uhd_dpdkTargets
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
)

########################################################################
# Install GRC blocks
########################################################################
install(FILES
    grc/sakthi_gnu_mod1.block.yml
    DESTINATION share/gnuradio/grc/blocks
)

########################################################################
# Install Python modules
########################################################################
install(FILES
    python/sakthi_uhd_dpdk/my_block.py
    DESTINATION lib/python3/dist-packages/sakthi_uhd_dpdk
)

# Create __init__.py
file(WRITE ${CMAKE_CURRENT_BINARY_DIR}/python/sakthi_uhd_dpdk/__init__.py "from .my_block import MyBlock\n")
install(FILES
    ${CMAKE_CURRENT_BINARY_DIR}/python/sakthi_uhd_dpdk/__init__.py
    DESTINATION lib/python3/dist-packages/sakthi_uhd_dpdk
)

########################################################################
# Export targets
########################################################################
install(EXPORT sakthi_uhd_dpdkTargets
    FILE sakthi_uhd_dpdkTargets.cmake
    NAMESPACE sakthi_uhd_dpdk::
    DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/sakthi_uhd_dpdk
)

########################################################################
# Build and register unit tests
########################################################################
include(GrTest)

list(APPEND test_sakthi_uhd_dpdk_sources
    qa_my_block.cc
)

if(NOT test_sakthi_uhd_dpdk_sources)
    MESSAGE(STATUS "No C++ unit tests... skipping")
    return()
endif(NOT test_sakthi_uhd_dpdk_sources)

foreach(qa_file ${test_sakthi_uhd_dpdk_sources})
    GR_ADD_CPP_TEST("sakthi_uhd_dpdk_${qa_file}"
        ${CMAKE_CURRENT_SOURCE_DIR}/${qa_file}
    )
endforeach(qa_file)

########################################################################
# Print summary
########################################################################
message(STATUS "Build complete for sakthi_uhd_dpdk")