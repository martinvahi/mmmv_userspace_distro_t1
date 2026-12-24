#!/usr/bin/env bash
#==========================================================================
# Initial author of this file: Martin.Vahi@softf1.com
# This file is in public domain.
#
# The following line is a spdx.org license label line:
# SPDX-License-Identifier: 0BSD
#==========================================================================
S_FP_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
S_FP_ORIG="`pwd`"
#--------------------------------------------------------------------------

func_mmmv_verify_that_the_file_exists_but_do_not_exit_t1() {  # S_FP, S_GUID_CANDIDATE
    local S_FP="$1"
    local S_GUID_CANDIDATE="$2"
    local SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE="$3" # domain: {"t","f",""}
                                                       # ""==="t", default "t"
    #----------------------------------------------------------------------
    # A global variable for storing function output.
    SB_VERIFICATION_FAILED="f" # domain: "t", "f" .
    #------------------------------
    if [ "$S_GUID_CANDIDATE" == "" ]; then
        echo ""
        echo -e "\e[31mThe code that calls this function is flawed.\e[39m"
        echo "This function requires 2 parameters: S_FP, S_GUID_CANDIDATE"
        echo "and has an optional 3. parameter: SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE"
        echo "GUID=='65ec3822-d9cf-4446-83b5-03b33071bae7'"
        echo ""
        #--------
        SB_VERIFICATION_FAILED="t"
    fi
    #------------------------------
    local SB_DISPLAY_VERIF_FAILURE_MSG="t" # the default
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE" != "" ]; then
            if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE" == "f" ]; then
                SB_DISPLAY_VERIF_FAILURE_MSG="f"
            else
                if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE" != "t" ]; then
                    echo ""
                    echo -e "\e[31mThe code that calls this function is flawed.\e[39m"
                    echo ""
                    echo "  SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE==\"$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE\""
                    echo ""
                    echo "Valid values are: \"t\", \"f\", \"\" ."
                    echo "\"\" defaults to \"t\"."
                    echo "GUID=='20c6e61f-5996-4abb-a1b5-03b33071bae7'"
                    echo ""
                    #--------
                    SB_VERIFICATION_FAILED="t"
                fi
            fi
        fi
    fi
    #------------------------------
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        if [ ! -e "$S_FP" ]; then
            if [ -h "$S_FP" ]; then
                if [ "$SB_DISPLAY_VERIF_FAILURE_MSG" == "t" ]; then
                    echo ""
                    echo "The path "
                    echo ""
                    echo "    $S_FP "
                    echo ""
                    echo -e "points to a\e[31m broken symlink\e[39m, but a file or"
                    echo "a symlink to a file is expected."
                    echo "GUID==\"$S_GUID_CANDIDATE\""
                    echo "GUID=='456268f3-53a0-4229-91b5-03b33071bae7'"
                    echo ""
                fi
                #--------
                SB_VERIFICATION_FAILED="t"
            else
                if [ "$SB_DISPLAY_VERIF_FAILURE_MSG" == "t" ]; then
                    echo ""
                    echo "The file "
                    echo ""
                    echo "    $S_FP "
                    echo ""
                    echo -e "\e[31mdoes not exist\e[39m."
                    echo "GUID==\"$S_GUID_CANDIDATE\""
                    echo "GUID=='4beb4cf2-c6aa-4009-a9b5-03b33071bae7'"
                    echo ""
                fi
                #--------
                SB_VERIFICATION_FAILED="t"
            fi
        else
            if [ -d "$S_FP" ]; then
                if [ "$SB_DISPLAY_VERIF_FAILURE_MSG" == "t" ]; then
                    echo ""
                    if [ -h "$S_FP" ]; then
                        echo "The symlink to the folder "
                    else
                        echo "The folder "
                    fi
                    echo ""
                    echo "    $S_FP "
                    echo ""
                    echo -e "exists, but a\e[31m file or a symlink to a file is expected\e[39m."
                    echo "GUID==\"$S_GUID_CANDIDATE\""
                    echo "GUID=='f512b82b-25a2-4e68-b3b5-03b33071bae7'"
                    echo ""
                fi
                #--------
                SB_VERIFICATION_FAILED="t"
            fi
        fi
    fi #  "$SB_VERIFICATION_FAILED" == "f"
    #------------------------------
    if [ "$SB_VERIFICATION_FAILED" != "t" ]; then
        if [ "$SB_VERIFICATION_FAILED" != "f" ]; then
            echo ""
            echo -e "\e[31mThe code of this Bash function is flawed.\e[39m"
            echo "GUID=='158cbb21-3916-4b38-89b5-03b33071bae7'"
            echo ""
        fi
    fi
    #------------------------------
} # func_mmmv_verify_that_the_file_exists_but_do_not_exit_t1

#--------------------------------------------------------------------------

func_mmmv_assert_error_code_zero_t1(){
    local S_ERR_CODE="$1" # the "$?"
    local S_GUID_CANDIDATE="$2"
    #----------------------------------------------------------------------
    if [ "$S_GUID_CANDIDATE" == "" ]; then
        echo ""
        echo -e "\e[31mThe Bash code that calls this function is flawed. \e[39m"
        echo ""
        echo "    S_GUID_CANDIDATE==\"\""
        echo ""
        echo "but it is expected to be a GUID."
        echo "Aborting script."
        echo "GUID=='ecd26fd2-e101-44d4-95b5-03b33071bae7'"
        echo "S_GUID_CANDIDATE=='$S_GUID_CANDIDATE'"
        echo ""
        #--------
        cd "$S_FP_ORIG"
        exit 1
    fi
    #------------------------------
    # If the "$?" were evaluated in this function,
    # then it would be "0" even, if it is
    # something else at the calling code.
    if [ "$S_ERR_CODE" != "0" ];then
        echo ""
        echo "Something went wrong. Error code: $S_ERR_CODE"
        echo -e "\e[31mAborting script. \e[39m"
        echo "GUID=='212f8f28-97e4-4ece-a2b5-03b33071bae7'"
        echo "S_GUID_CANDIDATE=='$S_GUID_CANDIDATE'"
        echo ""
        #--------
        cd "$S_FP_ORIG"
        exit 1
    fi
    #------------------------------
} # func_mmmv_assert_error_code_zero_t1

#--------------------------------------------------------------------------

func_mmmv_exit_if_not_on_path_t2() { # S_COMMAND_NAME
    local S_COMMAND_NAME="$1"
    #--------
    local S_LOCAL_VARIABLE="`which $S_COMMAND_NAME 2>/dev/null`"
    if [ "$S_LOCAL_VARIABLE" == "" ]; then
        echo ""
        echo "Command \"$S_COMMAND_NAME\" could not be found from the PATH. "
        echo "The execution of this Bash script is aborted."
        echo "GUID=='c5b1bc06-9ccc-467f-a1b5-03b33071bae7'"
        echo ""
        cd "$S_FP_ORIG"
        exit 1;
    fi
} # func_mmmv_exit_if_not_on_path_t2

#func_mmmv_exit_if_not_on_path_t2 "pip3"
func_mmmv_exit_if_not_on_path_t2 "pipx"

#--------------------------------------------------------------------------

func_install(){
    #----------------------------------------------------------------------
    local S_PACKETNAME="$1"
    #----------------------------------------------------------------------
    # local S_FP_PIP3_BASH="$S_FP_DIR/mmmv_pip3_install"
    # func_mmmv_verify_that_the_file_exists_but_do_not_exit_t1 \
    #     "$S_FP_PIP3_BASH" \
    #     "5cd09765-8a31-4a10-9cb5-03b33071bae7"
    #----------------------------------------------------------------------
    local S_CMD_NICE="nice -n 15 "
    $S_CMD_NICE pipx install --include-deps --force "$S_PACKETNAME"
    func_mmmv_assert_error_code_zero_t1 "$?" \
        "fda4133e-5144-48c4-85b5-03b33071bae7"
    #----------------------------------------------------------------------
} # func_install

#==========================================================================
# The autopep8
# https://pypi.org/project/autopep8/
# is a Python code formatter that
# formats the code so that it conforms to the
# Python Style Guide "PEP 8"
# https://peps.python.org/pep-0008/
func_install autopep8
#--------------------------------------------------------------------------
# The trafilatura
#     https://github.com/adbar/trafilatura
# is a Python3 program that parses HTML and outputs
# the analysis/parsing results in some structured text format.
# For example, JSON. Usage example:
#
#     trafilatura --precision --no-comments --json --URL "https://sogenbits.com"  | \
#         python -m json.tool | jq '.["raw_text"]'
#
# The json.tool at the line above is a Python2 program that
# is used for formatting/pretty-printing JSON. The jq
#     https://github.com/jqlang/jq
#     https://jqlang.github.io/jq/manual/#Basicfilters
# is a C program that can probably be obtained from
# a standard package collection.
func_install trafilatura
#--------------------------------------------------------------------------
# https://github.com/tldr-pages/tldr
# The "tldr" is a set of man page like documentation for
# various command line tools.
func_install tldr
#--------------------------------------------------------------------------
# https://pdm-project.org/en/latest/
#     ------------------citation----start-------------------------
#     PDM, as described, is a modern Python package and dependency
#     manager supporting the latest PEP standards. But it is more
#     than a package manager. It boosts your development workflow
#     in various aspects.
#     ------------------citation----end---------------------------
func_install pdm
#--------------------------------------------------------------------------
# https://www.antlr.org/
# https://github.com/antlr/
func_install antlr4-tools
#--------------------------------------------------------------------------
# Python3 language server with a command line name "pylsp".
func_install python-lsp-server

# Python3 language server with a usage command:
#     pyright-langserver --stdio
func_install pyright
#--------------------------------------------------------------------------
# https://www.jefftk.com/icdiff
func_install icdiff
#--------------------------------------------------------------------------
# uv is a Python package manager that is implemented in Rust.
# https://github.com/astral-sh/uv
func_install uv
# The following command may come handy:
#
#     uv self update
#
#--------------------------------------------------------------------------
# meson is yet another GNU Make analogue.
# https://mesonbuild.com/
# https://github.com/mesonbuild/meson
func_install meson

func_install BobBuildTool
#--------------------------------------------------------------------------
# The sphinx is like Doxygen for C++.
func_install sphinx
func_install sphinx_rtd_theme
func_install myst_parser
#--------------------------------------------------------------------------
# https://www.docutils.org/
# As of 2026_04 the
func_install docutils
# installs the following programs:
#     docutils, rst2html, rst2html4, rst2html5, rst2latex,
#     rst2man, rst2odt, rst2pseudoxml, rst2s5, rst2xetex, rst2xml.
#--------------------------------------------------------------------------
# The rst2pdf generates PDF-files.
# https://rst2pdf.org/
func_install rst2pdf
#==========================================================================
# S_VERSION_OF_THIS_FILE="c46e9819-fa1c-45b6-b3b5-03b33071bae7"
#==========================================================================
