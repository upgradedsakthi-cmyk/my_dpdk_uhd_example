# MANIFEST.md

# Project: gr-sakthi_gnu_mod1

## Overview
This document outlines the contents of the gr-sakthi_gnu_mod1 project, which is a GNU Radio out-of-tree (OOT) component designed to read inputs and write outputs through a custom block.

## Directory Structure
- **apps/**: Contains example applications demonstrating how to use the component.
  - `sakthi_gnu_mod1_example.py`: Example application that initializes the GNU Radio flowgraph and connects the input and output of the custom block.

- **cmake/**: Contains CMake modules for building the project.
  - **Modules/**: CMake modules for finding and configuring the component.
    - `FindMyComponent.cmake`: CMake module to find and configure the custom component during the build process.

- **docs/**: Documentation for the component.
  - `README.md`: Provides installation instructions and usage examples.

- **include/**: Header files for the component.
  - **sakthi_gnu_mod1/**: Contains API and block declarations.
    - `api.h`: Defines the API for the component, including constants and function declarations.
    - `my_block.h`: Declares the custom block class, defining input and output ports.

- **lib/**: Implementation files for the component.
  - `my_block_impl.cc`: Contains the implementation of the custom block's methods, including the constructor, destructor, and work function.
  - `my_block_impl.h`: Defines implementation details of the custom block, including member variables and private methods.

- **python/**: Python wrapper for the component.
  - **sakthi_gnu_mod1/**: Contains Python files for the custom block.
    - `my_block.py`: Provides a wrapper for the custom block for use in Python-based GNU Radio applications.

- **swig/**: SWIG interface files for generating Python bindings.
  - `sakthi_gnu_mod1_swig.i`: SWIG interface file for generating necessary bindings for the custom block.

- `CMakeLists.txt`: Build configuration file specifying how to compile the component and its dependencies.

- `MANIFEST.md`: This file outlining the contents of the project.

- `README.md`: Overview of the project, including its purpose, features, and how to get started.

- `setup.py`: Setup script for the Python package, specifying dependencies and installation instructions for the component.

## Packaging Information
This project is structured to facilitate easy packaging and distribution as a GNU Radio out-of-tree component. Ensure all dependencies are met and follow the installation instructions provided in the `README.md` for successful integration with GNU Radio.