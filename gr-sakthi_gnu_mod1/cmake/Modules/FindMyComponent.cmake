# FindMyComponent.cmake

# This module finds and configures the MyComponent library

include(FindPackageHandleStandardArgs)

find_package(MyComponent REQUIRED)

if(MyComponent_FOUND)
    message(STATUS "MyComponent found: ${MyComponent_INCLUDE_DIRS}")
    include_directories(${MyComponent_INCLUDE_DIRS})
else()
    message(FATAL_ERROR "MyComponent not found. Please install MyComponent.")
endif()

set(MYCOMPONENT_LIBRARIES ${MyComponent_LIBRARIES} PARENT_SCOPE)
set(MYCOMPONENT_INCLUDE_DIRS ${MyComponent_INCLUDE_DIRS} PARENT_SCOPE)