# README for gr-sakthi_gnu_mod1

# gr-sakthi_gnu_mod1

gr-sakthi_gnu_mod1 is a GNU Radio out-of-tree (OOT) component designed to provide custom signal processing blocks. This component allows users to read inputs, process them, and write outputs within a GNU Radio flowgraph.

## Installation Instructions

To install gr-sakthi_gnu_mod1, follow these steps:

1. **Clone the repository:**
   ```
   git clone https://github.com/yourusername/gr-sakthi_gnu_mod1.git
   cd gr-sakthi_gnu_mod1
   ```

2. **Build the component:**
   ```
   mkdir build
   cd build
   cmake ..
   make
   sudo make install
   ```

3. **Update the GNU Radio configuration:**
   After installation, ensure that GNU Radio can find the new component by updating the `PYTHONPATH`:
   ```
   export PYTHONPATH=$PYTHONPATH:/usr/local/lib/python3/dist-packages
   ```

## Usage Example

To use the component in a GNU Radio flowgraph, you can refer to the example application provided in `apps/sakthi_gnu_mod1_example.py`. This script demonstrates how to initialize the flowgraph and connect the input and output of the custom block.

## Features

- Custom signal processing block for GNU Radio
- Easy integration with existing GNU Radio applications
- Example application for quick start

## Documentation

For detailed documentation on the API and usage of the custom block, refer to the header files located in the `include/sakthi_gnu_mod1` directory.

## License

This project is licensed under the GNU General Public License v3.0. See the LICENSE file for more details.