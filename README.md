# Mini-C 3-Pass Compiler

A modular compiler frontend developed using **Flex** and **Bison**. This project demonstrates foundational compiler construction techniques used in industry-standard tools.

## Key Technical Features
* **Parsing Logic Optimization**: Resolved the "Dangling Else" ambiguity by handling **Shift-Reduce conflicts** using Bison precedence directives (`%nonassoc`).
* **3-Pass Architecture**:
    1. **Pass 1**: Lexical Analysis and Syntax Parsing (AST Construction).
    2. **Pass 2**: Semantic Analysis (Symbol Table management and Type Checking).
    3. **Pass 3**: Intermediate Code Generation (ICG).

## Relevance to GPU Compilers
Understanding front-end grammar resolution and multi-pass architectures is essential for building efficient language translators that eventually target hardware-specific backends like AMD's ROCm/HIP.
