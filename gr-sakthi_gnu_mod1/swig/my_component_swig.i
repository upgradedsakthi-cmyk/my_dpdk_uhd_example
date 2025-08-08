%module sakthi_gnu_mod1

%{
#include "sakthi_gnu_mod1/api.h"
#include "sakthi_gnu_mod1/my_block.h"
%}

// Include the header files for the custom block
%include "sakthi_gnu_mod1/api.h"
%include "sakthi_gnu_mod1/my_block.h"

// Specify the custom block class to be wrapped
%include "sakthi_gnu_mod1/my_block.h"