from setuptools import setup, find_packages

setup(
    name='gr-sakthi_uhd_dpdk',
    version='0.1.0',
    description='GNU Radio Out-of-Tree Component for My Component',
    author='Your Name',
    author_email='your.email@example.com',
    url='https://github.com/yourusername/gr-sakthi_uhd_dpdk',
    packages=find_packages(where='python'),
    package_dir={'': 'python'},
    install_requires=[
        'gnuradio>=3.8.0',  # Adjust the version as necessary
    ],
    classifiers=[
        'Programming Language :: Python',
        'Programming Language :: Python :: 3',
        'License :: OSI Approved :: GNU General Public License v3 (GPL-3.0)',
        'Operating System :: OS Independent',
    ],
    python_requires='>=3.6',
)