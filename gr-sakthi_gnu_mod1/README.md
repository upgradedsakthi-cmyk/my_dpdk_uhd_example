# gr-sakthi_gnu_mod1/gr-sakthi_gnu_mod1/README.md

# SAKTHI_GNU_MOD1

This is a GNU Radio custom module prepared for DPDK-based transport for UHD. All code and configuration have been renamed from the original template. 

## Next Steps
- Implement DPDK and UHD logic in the C++ block.
- Build and install the module as usual.
- Use the block in GNU Radio Companion.

## Overview

gr-sakthi_gnu_mod1 is a GNU Radio out-of-tree (OOT) component that provides a custom block for processing signals. This component is designed to be easily integrated into GNU Radio applications, allowing users to read inputs and write outputs seamlessly.

## Features

- Custom signal processing block
- Easy integration with GNU Radio flowgraphs
- Example application demonstrating usage
- Python bindings for use in Python-based applications

## Installation

To install gr-sakthi_gnu_mod1, follow these steps:

1. Clone the repository:
   ```
   git clone https://github.com/yourusername/gr-sakthi_gnu_mod1.git
   cd gr-sakthi_gnu_mod1
   ```

2. Build the component:
   ```
   mkdir build
   cd build
   cmake ..
   make
   sudo make install
   ```

3. Verify the installation:
   ```
   gnuradio-companion
   ```

## Usage

To use the custom block in your GNU Radio flowgraph, you can add it from the block library. Refer to the example application in `apps/sakthi_gnu_mod1_example.py` for a demonstration of how to connect the input and output of the block.

## Documentation

For detailed documentation, including API references and usage examples, please refer to the `docs/README.md` file.

## Contributing

Contributions are welcome! Please submit a pull request or open an issue for any enhancements or bug fixes.

## License

This project is licensed under the GNU General Public License v3.0. See the LICENSE file for more details.