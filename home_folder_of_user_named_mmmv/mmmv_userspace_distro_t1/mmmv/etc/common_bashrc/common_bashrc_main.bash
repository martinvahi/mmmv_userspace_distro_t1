#!/usr/bin/env bash
#==========================================================================
# Initial author of this file: Martin.Vahi@softf1.com
# This file is in public domain.
#
# The following line is a spdx.org license label line:
# SPDX-License-Identifier: 0BSD
#--------------------------------------------------------------------------
#
# Users that use the mmmv_userspace_distro_t1 are expected to
# have the following line in an uncommented form at their ~/.bashrc
#
#     source /home/mmmv/mmmv_userspace_distro_t1/mmmv/etc/common_bashrc/common_bashrc_main.bash
#
# Supposedly
#
#     https://www.shell-tips.com/bash/comments/
#     https://web.archive.org/web/20210823063955/https://www.shell-tips.com/bash/comments/
#     2. archival copy: https://archive.is/xelDR
#
# the Bash command line
#
#     shopt -s interactive_comments
#
# might help to cope with some "#" related Bash errors.
#
#--------------------------------------------------------------------------
# The
export MMMV_USERSPACE_DISTRO_T1_VERSION="2cbf86c2-3028-4d22-b911-f1c230b0bae7"
# does NOT duplicate the
# S_VERSION_OF_THIS_FILE="954acf50-4b2d-4561-9141-f1c230b0bae7"
# because S_VERSION_OF_THIS_FILE is a "mmmv-standard" way to
# indicate source file versions and the S_VERSION_OF_THIS_FILE
# is meant to be available for string processing scripts.
#--------------------------------------------------------------------------
if [ "$MMMV_USERSPACE_DISTRO_T1_SLEEP_DURATION_IN_SECONDS_01" == "" ]; then
    # The
    export MMMV_USERSPACE_DISTRO_T1_SLEEP_DURATION_IN_SECONDS_01="0.05" # 1/20 of a second
    # is expected to be set at $HOME/.bashrc or some of its sub-parts
    # other than this file here. The context is that the following line
    #
    #     time sleep 0.05
    #
    # works on both, Linux and BSD and programs can do messaging
    # portably by polling:
    #
    #     #----Bash--demo--start-----
    #     #!/usr/bin/env bash
    #     #
    #     S_FP_FILE="/tmp/foo.txt"
    #     #if [ "$MMMV_USERSPACE_DISTRO_T1_SLEEP_DURATION_IN_SECONDS_01" == "" ]; then
    #         export MMMV_USERSPACE_DISTRO_T1_SLEEP_DURATION_IN_SECONDS_01="0.05"
    #     #fi
    #     bash -c "sleep 3.0 ; wait ; echo 'Hello' > $S_FP_FILE ; sync ; wait ; sleep 1 ; rm -f $S_FP_FILE " &
    #     while [ ! -e $S_FP_FILE ]; do
    #         sleep $MMMV_USERSPACE_DISTRO_T1_SLEEP_DURATION_IN_SECONDS_01
    #         printf '.'
    #     done
    #     #----Bash--demo--end------
fi
#--------------------------------------------------------------------------
S_FP_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
S_FN_SCRIPTFILE="`basename ${BASH_SOURCE[0]}`"
MMMV_FP_COMMON_BASHRC_MAIN="$S_FP_DIR/$S_FN_SCRIPTFILE"
S_FP_ORIG="`pwd`"
S_TIMESTAMP="`date +%Y`_`date +%m`_`date +%d`_T_`date +%H`h_`date +%M`min_`date +%S`s"
#--------------------------------------------------------------------------
# The sync command is intentionally avoided in the following 2 aliases
S_FP_0="/tmp/flag_mmmv_userspace_distro_t1_bash_debug_mode_enabled.txt"
alias mmmv_devel_enable_mmmv_userspace_distro_t1_bash_debug_mode="echo 'The existence of this file switches on the bash debug mode.' > $S_FP_0 ; S_ERR=\"\$?\" ; echo \"\" ; if [ \"\$S_ERR\" != \"0\" ]; then echo -e \"\\e[31mFailed to create\\e[39m\" ; else echo -e \"\\e[32mCreated the debug mode switch on flag-file\\e[39m\" ; fi ; echo \"    $S_FP_0\" ; echo \"\" ; "
alias mmmv_devel_disable_mmmv_userspace_distro_t1_bash_debug_mode="rm -f \"$S_FP_0\" ; wait ; echo \"\" ;  if [ -e $S_FP_0 ]; then echo -e \"\\e[31mFailed to delete\\e[39m\" ; else echo -e \"\\e[32mDebug mode disabled\\e[39m by removing flag-file \" ; fi ; echo \"    $S_FP_0\" ; echo \"\" ; "
# because syncing to an SSHFS-mounted folders over a slow network connection
# or syncing to some faulty local storage device might take a long time and
# de facto hang the Bash process.
if [ -e $S_FP_0 ]; then
    set -x #  enable Bash debug mode
else
    set +x # disable Bash debug mode
fi
#--------------------------------------------------------------------------
if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "" ]; then
    # The
    export SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT="t" # must be set to "f"
    #export SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT="f"
    # if the machine is accessible only over SSH, because SSH clients
    # may interpret any stdout output during ~/.bashrc execution as an
    # error condition and automatically disconnect, id est any stdout
    # output during ~/.bashrc execution may cause a failure to start
    # a session. A workaround is to use some non-bash shell during SSH
    # login and then execute bash manually.
else
    if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" != "t" ]; then
        if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" != "f" ]; then
            echo ""
            echo -e "\e[31mThe ~/.bashrc or some subpart of it is flawed. \e[39m"
            echo ""
            echo "    SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT==\"$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT\""
            echo ""
            echo "but the valid values are: \"\", \"t\", \"f\"."
            echo "default: \"\" -> \"t\""
            echo "GUID=='01613e72-2384-42b9-a491-f1c230b0bae7'"
            echo ""
        fi
    fi
fi
#--------------------------------------------------------------------------
if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
    printf "Running the ~/.bashrc sub-part common_bashrc_main.bash .. " # might take about 30s.
fi
#--------------------------------------------------------------------------
if [ "$MMMV_USERSPACE_DISTRO_T1_SB_DEBUG" == "" ]; then
    MMMV_USERSPACE_DISTRO_T1_SB_DEBUG="t" # the default
fi
if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
    if [ "$MMMV_USERSPACE_DISTRO_T1_SB_DEBUG" != "t" ]; then
        if [ "$MMMV_USERSPACE_DISTRO_T1_SB_DEBUG" != "f" ]; then
            echo ""
            echo -e "\e[31mThe ~/.bashrc or some subpart of it is flawed. \e[39m"
            echo ""
            echo "    MMMV_USERSPACE_DISTRO_T1_SB_DEBUG==\"$MMMV_USERSPACE_DISTRO_T1_SB_DEBUG\""
            echo ""
            echo "but the valid values are: \"\", \"t\", \"f\"."
            echo "default: \"\" -> \"t\""
            echo "GUID=='71222ae5-9ff4-437d-8e61-f1c230b0bae7'"
            echo ""
        fi
    fi
fi
#--------------------------------------------------------------------------
if [ "$MMMV_USERSPACE_DISTRO_T1_SB_LOOK_FOR_DEVELOPMENT_TOOLS" == "" ]; then
    MMMV_USERSPACE_DISTRO_T1_SB_LOOK_FOR_DEVELOPMENT_TOOLS="t" # the default
fi
if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
    if [ "$MMMV_USERSPACE_DISTRO_T1_SB_LOOK_FOR_DEVELOPMENT_TOOLS" != "t" ]; then
        if [ "$MMMV_USERSPACE_DISTRO_T1_SB_LOOK_FOR_DEVELOPMENT_TOOLS" != "f" ]; then
            echo ""
            echo -e "\e[31mThe ~/.bashrc or some subpart of it is flawed. \e[39m"
            echo ""
            echo "    MMMV_USERSPACE_DISTRO_T1_SB_LOOK_FOR_DEVELOPMENT_TOOLS==\"$MMMV_USERSPACE_DISTRO_T1_SB_LOOK_FOR_DEVELOPMENT_TOOLS\""
            echo ""
            echo "but the valid values are: \"\", \"t\", \"f\"."
            echo "default: \"\" -> \"t\""
            echo "GUID=='4851f595-4e57-4712-ab41-f1c230b0bae7'"
            echo ""
        fi
    fi
fi
#--------------------------------------------------------------------------
if [ "$MMMV_SB_LOOK_FOR_OFFICE_SOFTWARE" == "" ]; then
    MMMV_SB_LOOK_FOR_OFFICE_SOFTWARE="t" # the default
fi
if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
    if [ "$MMMV_SB_LOOK_FOR_OFFICE_SOFTWARE" != "t" ]; then
        if [ "$MMMV_SB_LOOK_FOR_OFFICE_SOFTWARE" != "f" ]; then
            echo ""
            echo -e "\e[31mThe ~/.bashrc or some subpart of it is flawed. \e[39m"
            echo ""
            echo "    MMMV_SB_LOOK_FOR_OFFICE_SOFTWARE==\"$MMMV_SB_LOOK_FOR_OFFICE_SOFTWARE\""
            echo ""
            echo "but the valid values are: \"\", \"t\", \"f\"."
            echo "default: \"\" -> \"t\""
            echo "GUID=='2bf39a83-77a7-4372-ba11-f1c230b0bae7'"
            echo ""
        fi
    fi
fi
#--------------------------------------------------------------------------
export SB_OPERATINGSYSTEM_BSD="f"                    # domain: {"f","t"}
export SB_OPERATINGSYSTEM_BSD_FREEBSD="f"            # domain: {"f","t"}
export SB_OPERATINGSYSTEM_LINUX="f"                  # domain: {"f","t"}
export SB_OPERATINGSYSTEM_LINUX_WSL="f"              # domain: {"f","t"}
export SB_OPERATINGSYSTEM_LINUX_ANDROID="f"          # domain: {"f","t"}
export SB_OPERATINGSYSTEM_LINUX_ANDROID_TERMUX="f"   # domain: {"f","t"}
#------------------------------------------
S_UNAME_A="`uname -a `"
S_TMP_0="`echo \"$S_UNAME_A\" | grep -i Linux`"
if [ "$S_TMP_0" != "" ]; then
    export SB_OPERATINGSYSTEM_LINUX="t"
    S_TMP_1="`echo \"$S_UNAME_A\" | grep -i -E '(Microsoft|Windows)' `"
    if [ "$S_TMP_1" != "" ]; then
        export SB_OPERATINGSYSTEM_LINUX_WSL="t"
    else
        S_TMP_0="`echo \"$S_UNAME_A\" | grep -i Android `"
        if [ "$S_TMP_0" != "" ]; then
            #--------------------
            export SB_OPERATINGSYSTEM_LINUX_ANDROID="t"
            #--------------------
            # https://www.reddit.com/r/termux/comments/voultk/safe_way_to_detect_if_inside_termux/
            # archival copy: https://archive.ph/Twy3q
            if [ "$TERMUX_VERSION" != "" ]; then
                SB_PKG_EXISTS_ON_PATH="f"
                if [ "`which pkg 2> /dev/null`" != "" ]; then
                    SB_PKG_EXISTS_ON_PATH="t"
                    S_TMP_1="`echo \"$PREFIX\" | grep -i 'termux' `"
                    if [ "$S_TMP_1" != "" ]; then
                        export SB_OPERATINGSYSTEM_LINUX_ANDROID_TERMUX="t" # one hopes
                    fi
                fi
            fi
            #--------------------
        fi
    fi
else
    #----------------------------------------------------------------------
    S_TMP_0="`echo \"$S_UNAME_A\" | grep -i BSD `"
    if [ "$S_TMP_0" != "" ]; then
        export SB_OPERATINGSYSTEM_BSD="t"
        S_TMP_1="`echo \"$S_UNAME_A\" | grep -i 'FreeBSD' `"
        if [ "$S_TMP_1" != "" ]; then
            export SB_OPERATINGSYSTEM_BSD_FREEBSD="t"
        fi
    else
        if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
            echo ""
            echo -e "\e[31mThe operating system is neither Linux, nor BSD. \e[39m"
            echo "The mmmv aliases are probably not tested "
            echo "with the current operating system."
            echo "GUID=='7babca22-5274-429f-8d31-f1c230b0bae7'"
            echo ""
        fi
    fi
    #----------------------------------------------------------------------
fi

#--------------------------------------------------------------------------

func_mmmv_include_bashfile_if_possible_t2(){
    local S_FP_BASHFILE="$1" # Full path to the file
    local S_GUID_CANDIDATE="$2"
    local SB_OK_4_THE_BASHFILE_2_BE_MISSING_OPTIONAL="$3" # domain: {"","t","f"}
                                                          # default: "" -> "f"
    #----------------------------------------------------------------------
    # ~/.bashrc must not call the "exit" command.
    #----------------------------------------------------------------------
    if [ "$SB_OK_4_THE_BASHFILE_2_BE_MISSING_OPTIONAL" == "" ]; then
        SB_OK_4_THE_BASHFILE_2_BE_MISSING_OPTIONAL="f" # the default value
    else
        if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
            if [ "$SB_OK_4_THE_BASHFILE_2_BE_MISSING_OPTIONAL" != "t" ]; then
                if [ "$SB_OK_4_THE_BASHFILE_2_BE_MISSING_OPTIONAL" != "f" ]; then
                    echo ""
                    echo "The "
                    echo ""
                    echo "    SB_OK_4_THE_BASHFILE_2_BE_MISSING_OPTIONAL==$SB_OK_4_THE_BASHFILE_2_BE_MISSING_OPTIONAL"
                    echo ""
                    echo "but the valid values are: \"\", \"t\", \"f\"."
                    echo "Using the default value of \"f\"."
                    if [ "$S_GUID_CANDIDATE" != "" ]; then
                        echo "S_GUID_CANDIDATE=='$S_GUID_CANDIDATE'"
                    fi
                    echo "GUID=='11b2084e-bedf-43f0-8611-f1c230b0bae7'"
                    echo ""
                    SB_OK_4_THE_BASHFILE_2_BE_MISSING_OPTIONAL="f" # the default value
                fi
            fi
        fi
    fi
    #----------------------------------------------------------------------
    local SB_INCLUSION_POSSIBLE="t"
    if [ "$S_FP_BASHFILE" == "" ]; then
        SB_INCLUSION_POSSIBLE="f"
        #-----------------------------
        # The SB_OK_4_THE_BASHFILE_2_BE_MISSING_OPTIONAL if-block is not
        # used here, because the current situation indicates a flaw at
        # the code that calls this function, not a situation, where the
        # file is allowed to be absent.
        #-----------------------------
        if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
            echo ""
            echo -e "\e[31mThe S_FP_BASHFILE had a value of an empty string.\e[39m"
            if [ "$S_GUID_CANDIDATE" != "" ]; then
                echo "S_GUID_CANDIDATE=='$S_GUID_CANDIDATE'"
            fi
            echo "GUID=='572ef6c1-cd9d-48fb-8b21-f1c230b0bae7'"
            echo ""
        fi
    fi
    #-----------------------------------------
    if [ "$SB_INCLUSION_POSSIBLE" == "t" ]; then
        if [ ! -e "$S_FP_BASHFILE" ]; then
            SB_INCLUSION_POSSIBLE="f"
            if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                if [ "$SB_OK_4_THE_BASHFILE_2_BE_MISSING_OPTIONAL" == "f" ]; then
                    echo ""
                    echo "The "
                    echo ""
                    echo "    $S_FP_BASHFILE"
                    echo ""
                    echo "does not exist or it is a broken symlink."
                    if [ "$S_GUID_CANDIDATE" != "" ]; then
                        echo "S_GUID_CANDIDATE=='$S_GUID_CANDIDATE'"
                    fi
                    echo "GUID=='63cb4c83-298a-4ccd-8421-f1c230b0bae7'"
                    echo ""
                fi
            fi
        fi
    fi
    #-----------------------------------------
    if [ "$SB_INCLUSION_POSSIBLE" == "t" ]; then
        if [ -d "$S_FP_BASHFILE" ]; then
            SB_INCLUSION_POSSIBLE="f"
            #-----------------------------
            # The SB_OK_4_THE_BASHFILE_2_BE_MISSING_OPTIONAL if-block is
            # not used here, because the current situation differs from
            # the situation, where the file is allowed to be absent.
            #-----------------------------
            if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                echo ""
                echo "The "
                echo ""
                echo "    $S_FP_BASHFILE"
                echo ""
                echo "references a folder, but it must reference a file."
                if [ "$S_GUID_CANDIDATE" != "" ]; then
                    echo "S_GUID_CANDIDATE=='$S_GUID_CANDIDATE'"
                fi
                echo "GUID=='590a9583-d07b-493d-bf41-f1c230b0bae7'"
                echo ""
            fi
        fi
    fi
    #----------------------------------------------------------------------
    if [ "$SB_INCLUSION_POSSIBLE" == "t" ]; then
        source "$S_FP_BASHFILE"
        #---------dependency--elimination--inlining--start----
        # func_mmmv_wait_and_sync_t1(){
              wait # for background processes started by this Bash script to exit/finish
              sync # network drives, USB-sticks, etc.
              wait # for sync
        # } # func_mmmv_wait_and_sync_t1
        #---------dependency--elimination--inlining--end------
        S_FP_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )" # to restore its value
    else
        if [ "$SB_INCLUSION_POSSIBLE" != "f" ]; then
            if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                echo ""
                echo -e "\e[31mThe implementation of this function is flawed.\e[39m"
                echo "SB_INCLUSION_POSSIBLE==$SB_INCLUSION_POSSIBLE"
                if [ "$S_GUID_CANDIDATE" != "" ]; then
                    echo "S_GUID_CANDIDATE=='$S_GUID_CANDIDATE'"
                fi
                echo "GUID=='34e65dc5-f6f5-4df3-8121-f1c230b0bae7'"
                echo ""
            fi
        fi
    fi
} # func_mmmv_include_bashfile_if_possible_t2

func_mmmv_userspace_distro_t1_specific_Bash_file_inclusion_t1(){
    local S_FP_DECLARATION_BASH="$1"
    #--------
    MMMV_USERSPACE_DISTRO_T1_BASHRC_PREFIX_LOAD_MODE_T1="mode_ok_to_load"
        func_mmmv_include_bashfile_if_possible_t2 "$S_FP_DECLARATION_BASH" \
            "1d9e9624-f30d-449a-ab11-f1c230b0bae7"
    MMMV_USERSPACE_DISTRO_T1_BASHRC_PREFIX_LOAD_MODE_T1="mode_loading_complete"
} # func_mmmv_userspace_distro_t1_specific_Bash_file_inclusion_t1

#--------------------------------------------------------------------------

S_FP_0="$MMMV_USERSPACE_DISTRO_T1_HOME/mmmv/etc/common_bashrc/subparts/mmmv_userspace_distro_t1_specific/common_bashrc_program_availability_expectations_by_operating_system_01.bash"
func_mmmv_userspace_distro_t1_specific_Bash_file_inclusion_t1 "$S_FP_0"

#--------------------------------------------------------------------------
SB_OK_TO_DISPLAY_COMMENT="f"

func_mmmv_userspace_distro_t1_ok_to_display_console_program_related_comment_t1(){
    local S_CONSOLE_PROGRAM_NAME="$1"
    local S_GUID_CANDIDATE="$2"
    #--------------------
    if [ "$S_GUID_CANDIDATE" == "" ]; then
        if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
            echo ""
            echo -e "\e[31mThe value of the S_GUID_CANDIDATE is an empty string\e[39m,"
            echo "but it is expected to be a GUID."
            echo "GUID=='4cff4735-5fe5-463b-a251-f1c230b0bae7'"
            echo ""
        fi
    fi
    #--------------------
    SB_OK_TO_DISPLAY_COMMENT="f"
    if [ "$S_CONSOLE_PROGRAM_NAME" != "" ]; then
        if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
            if [ "$SB_BASHRC_OPTIONAL_EXTRA_00_LOADED" == "t" ]; then
                SB_IS_PRESENT_IN_LIST="f"
                func_mmmv_userspace_distro_t1_OK_for_the_program_to_be_missing "$S_CONSOLE_PROGRAM_NAME"
                if [ "$SB_IS_PRESENT_IN_LIST" == "f" ]; then
                    SB_OK_TO_DISPLAY_COMMENT="t"
                fi
            else
                SB_OK_TO_DISPLAY_COMMENT="t"
            fi
        fi
    else
        if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
            echo ""
            echo -e "\e[31mThe value of the S_CONSOLE_PROGRAM_NAME is an empty string\e[39m,"
            echo "but it is expected to be a console program name, which "
            echo "can not be an empty string."
            if [ "$S_GUID_CANDIDATE" != "" ]; then
                echo "S_GUID_CANDIDATE=='$S_GUID_CANDIDATE'"
            fi
            echo "GUID=='4250caa8-2b8f-43d0-a811-f1c230b0bae7'"
            echo ""
        fi
    fi
    wait
    #--------------------
} # func_mmmv_userspace_distro_t1_ok_to_display_console_program_related_comment_t1

#--------------------------------------------------------------------------

func_mmmv_userspace_distro_t1_err_msg_console_program_missing_t1(){
    local S_CONSOLE_PROGRAM_NAME="$1"
    local S_GUID_CANDIDATE="$2"
    #--------------------
    if [ "$S_GUID_CANDIDATE" == "" ]; then
        if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
            echo ""
            echo -e "\e[31mThe value of the S_GUID_CANDIDATE is an empty string\e[39m,"
            echo "but it is expected to be a GUID."
            echo "GUID=='414c552b-6fb9-4316-b411-f1c230b0bae7'"
            echo ""
        fi
    fi
    #--------------------
    if [ "$S_CONSOLE_PROGRAM_NAME" != "" ]; then
        func_mmmv_userspace_distro_t1_ok_to_display_console_program_related_comment_t1 \
            "$S_CONSOLE_PROGRAM_NAME" "4246e551-fd9a-439e-b031-f1c230b0bae7"
        if [ "$SB_OK_TO_DISPLAY_COMMENT" == "t" ]; then
            echo ""
            echo -e "The console program \"\e[31m$S_CONSOLE_PROGRAM_NAME\e[39m\" is missing form PATH."
            if [ "$S_GUID_CANDIDATE" != "" ]; then
                echo "S_GUID_CANDIDATE=='$S_GUID_CANDIDATE'"
            fi
            echo "GUID=='52905714-b978-401f-aa21-f1c230b0bae7'"
            echo ""
        fi
    else
        if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
            echo ""
            echo -e "\e[31mThe value of the S_CONSOLE_PROGRAM_NAME is an empty string\e[39m,"
            echo "but it is expected to be a console program name, which "
            echo "can not be an empty string."
            if [ "$S_GUID_CANDIDATE" != "" ]; then
                echo "S_GUID_CANDIDATE=='$S_GUID_CANDIDATE'"
            fi
            echo "GUID=='71b47bf1-7a76-4b6f-8631-f1c230b0bae7'"
            echo ""
        fi
    fi
    wait
    #--------------------
} # func_mmmv_userspace_distro_t1_err_msg_console_program_missing_t1
#--------------------------------------------------------------------------
S_FP_NICE="`which nice 2> /dev/null`"
SB_NICE_EXISTS_ON_PATH="f"
if [ "$S_FP_NICE" != "" ]; then
    SB_NICE_EXISTS_ON_PATH="t"
else
    if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
        echo ""
        echo -e "Either the\e[31m code of this Bash file is flawed\e[39m"
        echo "or there is something else very wrong, because the "
        echo -e "command \"\e[31mnice\e[39m\"\e[31m is missing from PATH\e[39m."
        echo ""
        echo "GUID=='23b63c5f-5878-423d-9830-f1c230b0bae7'"
        echo ""
    fi
fi
#--------------------------------------------------------------------------

# Declares an alias like
#
#     my_awesome_alias="cd /some/useful/folder "
#
# on a condition that the /some/useful/folder exists and is
# a folder or a symlink to a folder. If the folder does not
# exist, then it does NOT create the folder.
func_mmmv_userspace_distro_t1_declare_alias_cd_t1(){
    local S_ALIAS_NAME="$1"
    local S_FP_FOLDER_PATH_CANDIDATE="$2" # Full path to the folder.
    local S_GUID_CANDIDATE="$3"
    local SB_OPTIONAL_DISPLAY_ERROR_MESSAGE_IF_FOLDER_MISSING="$4" # domain: {"","t","f"}
                                                   # default: "" -> "t"
                                                   # The default is "t"
                                                   # for backwards
                                                   # compatibility.
    #----------------------------------------------------------------------
    # ~/.bashrc must not call the "exit" command.
    #----------------------------------------------------------------------
    local SB_OK2ATTEMPT="t" # domain: {"t","f"}
    local S_TMP_0=""
    local SB_ERROR="f" # tends to duplicate the SB_OK2ATTEMPT, but more specific
    local SB_VERIFICATION_FAILED_LOCAL="f"
    #----------------------------------------------------------------------
    if [ "$SB_OK2ATTEMPT" == "t" ]; then
        if [ "$SB_OPTIONAL_DISPLAY_ERROR_MESSAGE_IF_FOLDER_MISSING" == "" ]; then
            #--------------------------------------------------------------
            SB_OPTIONAL_DISPLAY_ERROR_MESSAGE_IF_FOLDER_MISSING="t"
            # That's not an error condition, because the
            # SB_OPTIONAL_DISPLAY_ERROR_MESSAGE_IF_FOLDER_MISSING is, as
            # its name suggets, an optional parameter.
            #--------------------------------------------------------------
        else
            #--------------------------------------------------------------
            # The
            #
            #     func_mmmv_verify_sb_t_f_but_do_not_exit_t2 \
            #         "$SB_OPTIONAL_DISPLAY_ERROR_MESSAGE_IF_FOLDER_MISSING" \
            #         "SB_OPTIONAL_DISPLAY_ERROR_MESSAGE_IF_FOLDER_MISSING" \
            #         "18bc7143-eabe-4d8b-9b51-f1c230b0bae7"
            #
            # can not be used here, because its error message
            # claims that the domain is only {"t","f"}, but
            # in this case the "" is also part of the domain.
            #
            if [ "$SB_OPTIONAL_DISPLAY_ERROR_MESSAGE_IF_FOLDER_MISSING" != "t" ]; then
                if [ "$SB_OPTIONAL_DISPLAY_ERROR_MESSAGE_IF_FOLDER_MISSING" != "f" ]; then
                    if [ "$SB_VERIFICATION_FAILED" == "t" ]; then
                        if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                            echo ""
                            echo -e "\e[31mSB_OPTIONAL_DISPLAY_ERROR_MESSAGE_IF_FOLDER_MISSING==\"$SB_OPTIONAL_DISPLAY_ERROR_MESSAGE_IF_FOLDER_MISSING\"\e[39m"
                            echo "but its domain is: {\"\",\"t\",\"f\"}"
                            echo "GUID=='528b5a94-abad-447a-9d30-f1c230b0bae7'"
                            echo ""
                        fi
                        SB_OPTIONAL_DISPLAY_ERROR_MESSAGE_IF_FOLDER_MISSING="t"
                        SB_VERIFICATION_FAILED_LOCAL="t"
                        SB_OK2ATTEMPT="f"
                    fi
                fi
            fi
            #--------------------------------------------------------------
        fi
    fi
    #----------------------------------------------------------------------
    if [ "$SB_OK2ATTEMPT" == "t" ]; then
        if [ "$S_GUID_CANDIDATE" == "" ]; then
            if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                echo ""
                echo -e "\e[31mThe value of the S_GUID_CANDIDATE is an empty string\e[39m,"
                echo "but it is expected to be a GUID."
                echo "Leaving at least one alias undefined."
                echo "GUID=='c27342b8-0999-4110-9e20-f1c230b0bae7'"
                echo ""
            fi
            SB_VERIFICATION_FAILED_LOCAL="t"
            SB_OK2ATTEMPT="f"
        fi
    fi #-------------------------------------------------------------------
    if [ "$SB_OK2ATTEMPT" == "t" ]; then
        if [ "$S_ALIAS_NAME" == "" ]; then
            if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                echo ""
                echo -e "\e[31mThe value of the S_ALIAS_NAME is an empty string\e[39m,"
                echo "but it is expected to be an alias name."
                echo "Leaving at least one alias undefined."
                echo "GUID=='629755c2-434e-48e3-bd20-f1c230b0bae7'"
                echo "S_GUID_CANDIDATE=='$S_GUID_CANDIDATE'"
                echo ""
            fi
            SB_VERIFICATION_FAILED_LOCAL="t"
            SB_OK2ATTEMPT="f"
        fi
    fi #-------------------------------------------------------------------
    if [ "$SB_OK2ATTEMPT" == "t" ]; then
        if [ "$S_FP_FOLDER_PATH_CANDIDATE" == "" ]; then
            if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                echo ""
                echo -e "\e[31mThe value of the S_FP_FOLDER_PATH_CANDIDATE is an empty string\e[39m,"
                echo "but it is expected to be a full path to a folder."
                echo "Leaving at least one alias undefined."
                echo "GUID=='24b76041-b8d7-435b-b050-f1c230b0bae7'"
                echo "S_GUID_CANDIDATE=='$S_GUID_CANDIDATE'"
                echo ""
            fi
            SB_VERIFICATION_FAILED_LOCAL="t"
            SB_OK2ATTEMPT="f"
        fi
    fi #-------------------------------------------------------------------
    #::::::::start:::of:::the:::core:::code:::of:::this:::function:::::::::
    #----------------------------------------------------------------------
    if [ "$SB_OK2ATTEMPT" == "t" ]; then
        if [ "$SB_OPTIONAL_DISPLAY_ERROR_MESSAGE_IF_FOLDER_MISSING" == "t" ]; then
            #--------------------------------------------------------------
            func_mmmv_verify_that_the_folder_exists_but_do_not_exit_t1 \
                "$S_FP_FOLDER_PATH_CANDIDATE" \
                "1c176933-4714-489c-b821-f1c230b0bae7" \
                "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT"
            if [ "$SB_VERIFICATION_FAILED" == "t" ]; then
                if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                    echo "Leaving at least one alias undefined."
                    echo "GUID=='2710ec50-629e-44cf-9f10-f1c230b0bae7'"
                    if [ "$S_GUID_CANDIDATE" != "" ]; then
                        echo "S_GUID_CANDIDATE=='$S_GUID_CANDIDATE'"
                    fi
                    echo ""
                fi
                SB_VERIFICATION_FAILED_LOCAL="t"
                SB_OK2ATTEMPT="f"
            fi
            #--------------------------------------------------------------
        else
            #--------------------------------------------------------------
            if [ ! -e "$S_FP_FOLDER_PATH_CANDIDATE" ]; then
                SB_VERIFICATION_FAILED_LOCAL="t"
                SB_OK2ATTEMPT="f"
            else
                if [ ! -d "$S_FP_FOLDER_PATH_CANDIDATE" ]; then
                    SB_VERIFICATION_FAILED_LOCAL="t"
                    SB_OK2ATTEMPT="f"
                # else
                #     # It might be a folder or a symlink to a folder.
                #     # Both, a folder and a symlink to a folder, are OK here.
                fi
            fi
            #--------------------------------------------------------------
        fi
    fi
    #----------------------------------------------------------------------
    if [ "$SB_OK2ATTEMPT" == "t" ]; then
        SB_ERROR="f"
        if [ "`cd $S_FP_FOLDER_PATH_CANDIDATE; pwd`" != "$S_FP_FOLDER_PATH_CANDIDATE" ]; then
            SB_ERROR="t"
            SB_VERIFICATION_FAILED_LOCAL="t"
            SB_OK2ATTEMPT="f"
        fi
        if [ "$SB_ERROR" == "t" ]; then
            if [ "$SB_OPTIONAL_DISPLAY_ERROR_MESSAGE_IF_FOLDER_MISSING" == "t" ]; then
                if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                    echo ""
                    echo "The folder "
                    echo ""
                    echo "    $S_FP_FOLDER_PATH_CANDIDATE"
                    echo ""
                    echo "exists, but either it is not accessible to the"
                    echo "current user or the pwd-value in it differs from the"
                    echo "path given to this Bash function."
                    echo "Leaving at least one alias undefined."
                    echo "GUID=='9923a493-9c52-4aeb-a320-f1c230b0bae7'"
                    if [ "$S_GUID_CANDIDATE" != "" ]; then
                        echo "S_GUID_CANDIDATE=='$S_GUID_CANDIDATE'"
                    fi
                    echo ""
                fi
            fi
        fi
    fi #-------------------------------------------------------------------
    if [ "$SB_OK2ATTEMPT" == "t" ]; then
        S_TMP_0="alias $S_ALIAS_NAME=\"cd $S_FP_FOLDER_PATH_CANDIDATE \""
        eval ${S_TMP_0}
    fi #-------------------------------------------------------------------
    func_mmmv_verify_sb_t_f_but_do_not_exit_t2 \
        "$SB_OK2ATTEMPT" "SB_OK2ATTEMPT" \
        "d113b9bb-ea42-46d2-9b11-f1c230b0bae7"
    #----------------------------------------------------------------------
    func_mmmv_verify_sb_t_f_but_do_not_exit_t2 \
        "$SB_VERIFICATION_FAILED_LOCAL" "SB_VERIFICATION_FAILED_LOCAL" \
        "126286d4-4447-4fe5-a911-f1c230b0bae7"
    if [ "$SB_VERIFICATION_FAILED" == "t" ]; then
        SB_VERIFICATION_FAILED_LOCAL="t"
    fi
    SB_VERIFICATION_FAILED="$SB_VERIFICATION_FAILED_LOCAL"
    #----------------------------------------------------------------------
} # func_mmmv_userspace_distro_t1_declare_alias_cd_t1
#
# The tests:
#func_mmmv_userspace_distro_t1_declare_alias_cd_t1 \
#    "mmmv_nonsense_01" \
#    "/root" \
#    "a0c4d4d1-46f2-46a2-9a31-f1c230b0bae7"
#
#func_mmmv_userspace_distro_t1_declare_alias_cd_t1 \
#    "mmmv_nonsense_02" \
#    "/tmp/olematu" \
#    "d18d47a8-c19a-487a-8c21-f1c230b0bae7"
#
#func_mmmv_userspace_distro_t1_declare_alias_cd_t1 \
#    "mmmv_nonsense_03" \
#    "$MMMV_USERSPACE_DISTRO_T1_HOME/mmmv/etc/common_bashrc/common_bashrc_main.bash" \
#    "2bacb001-c717-4c8f-b131-f1c230b0bae7"
#
#--------------------------------------------------------------------------
S_FP_0="$S_FP_DIR/subparts/general/_bashrc_subpart_func_core_t3c"
func_mmmv_include_bashfile_if_possible_t2 "$S_FP_0" "52e47926-7fc7-457c-8a51-f1c230b0bae7"
func_mmmv_report_missing_from_path_and_do_NOT_exit_t1 "grep"
#--------------------------------------------------------------------------
S_WHOAMI="`whoami`"
#--------------------------------------------------------------------------
SB_USERNAME_IS_root="f"  # domain: {"t","f"}
SB_USERNAME_IS_mmmv="f"  # domain: {"t","f"}
if [ "$S_WHOAMI" == "root" ]; then
    SB_USERNAME_IS_root="t"
else
    if [ "$S_WHOAMI" == "mmmv" ]; then
        SB_USERNAME_IS_mmmv="t"
    fi
fi
#--------------------------------------------------------------------------
# https://stackoverflow.com/questions/55673886/what-is-the-difference-between-c-utf-8-and-en-us-utf-8-locales/
# archival copy: https://archive.vn/ivNHa
# Summary:
#     The "C" in the "C.UTF-8" stands for "computer" and supposedly the
#     "C.UTF-8" switches in a more computer-readable text output mode
#     than the "en_US.UTF-8".
export LC_TIME="C.UTF-8"
export LC_ALL="C.UTF-8" # useful on FreeBSD for making the tar work
export LANG="C.UTF-8"
#--------------------------------------------------------------------------
# For some reason the "-mtune=native" fails on
# Raspberry Pi 3, Raspbian.
#     https://bugs.ruby-lang.org/issues/13509
#     (archival copy: https://archive.is/llUWb )

MMMV_CFLAGS_COMMON=" -ftree-vectorize -O3 "

# Includes binary code for both, the current and for the older CPUs:
    #MMMV_CFLAGS_TEMPLATE=" -mtune=native $MMMV_CFLAGS_COMMON "

# No backwards compatibility support, smaller binaries, current CPU only:
    MMMV_CFLAGS_TEMPLATE=" -march=native -mtune=native $MMMV_CFLAGS_COMMON "

# According to 2025_04_15 Microsoft Bing chatbot the
    # S_TMP_0=" -march=armv6 -mtune=generic-arm "
# is supposed to work as a CFLAGS/CXXFLAGS value
# for Raspberry_Pi models 1, 2, 3, 4, 400 and 5.
# but for some reason it does not work on
# Raspberry_Pi_400 with "uname -a "
#
#     Linux raspberrypi 6.12.20+rpt-rpi-v8 #1 SMP PREEMPT Debian 1:6.12.20-1+rpt1~bpo12+1 (2025-03-19) aarch64 GNU/Linux

    # MMMV_CFLAGS_TEMPLATE="$S_TMP_0 $MMMV_CFLAGS_COMMON "
# According to 2025_04_15 Microsoft Bing chatbot the
    # S_TMP_0=" -mtune=arm1176jzf-s "
# is supposed to be Raspberry_Pi_1 specific which
# is supposed to be supported also by
# Raspberry_Pi models 2,3,4,400 and 5.
    # MMMV_CFLAGS_TEMPLATE="$S_TMP_0 $MMMV_CFLAGS_COMMON "

if [ "$SB_OPERATINGSYSTEM_LINUX_ANDROID_TERMUX" == "t" ]; then
    # For some reason the " -march=native " triggers an error on Termux,
    # if the classical configure script is run.  The error message is
    # something along the lines that a compiler does not work.
    MMMV_CFLAGS_TEMPLATE=" -mtune=native $MMMV_CFLAGS_COMMON "
fi
#----------------------------------------
if [ "$CFLAGS" == "" ]; then
    export CFLAGS="$MMMV_CFLAGS_TEMPLATE"
fi
if [ "$CXXFLAGS" == "" ]; then
    export CXXFLAGS="$MMMV_CFLAGS_TEMPLATE"
fi
#--------------------------------------------------------------------------
# https://gcc.gnu.org/onlinedocs/gcc/C_002b_002b-Modules.html
# archival copy: https://archive.vn/JFNH3
export MMMV_CXXFLAGS_EXTRA_GCC=" -std=c++20 -fmodules-ts "

# https://clang.llvm.org/docs/Modules.html#problems-modules-do-not-solve
# archival copy: https://archive.vn/QYqMU
export MMMV_CXXFLAGS_EXTRA_LLVM=" -fmodules -fbuiltin-module-map -fmodules-decluse -fmodules-search-all "

#--------------------------------------------------------------------------
# The clang and clang++ seem to introduce linking problems on Raspberry
# Pi 3, Raspbian.  A general rule is that binaries produced by different
# C/C++ compilers can not be linked together.
if [ "$CC" == "" ]; then
    export CC="gcc"
    # export CC="clang"
fi
if [ "$CXX" == "" ]; then
    export CXX="g++"
    # export CXX="clang++"
fi
#--------------------------------------------------------------------------
export MMMV_PATH_00="$PATH"
Z_PATH="$PATH"
#--------------------------------------------------------------------------
func_add_rust_applications_2_PATH(){
    # The tool for installing Rust:
    #
    #     https://rustup.rs/
    #     https://github.com/rust-lang/rustup
    #
    # As of 2022_08_10 the rustup can be installed by executing:
    #
    #     curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
    #
    S_FP_0="$HOME/.cargo" # the folder for the Rust package system
    S_FP_1="$S_FP_0/env"  # Rust related $HOME/.bashrc subpart
    if [ -e "$S_FP_0" ]; then
        if [ -d "$S_FP_0" ]; then
            #----------------------------------------
            func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
                "$S_FP_0" \
                "939826c4-dbc6-46f4-9a51-f1c230b0bae7"
            #----------------------------------------
            func_mmmv_verify_that_the_file_exists_but_do_not_exit_t1 \
                "$S_FP_1" "5f204bb5-c3c8-486f-b251-f1c230b0bae7" \
                "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT"
            if [ -e "$S_FP_1" ]; then
                if [ ! -d "$S_FP_1" ]; then
                    source "$S_FP_1"
                fi
            fi
            #----------------------------------------
        fi
    else
        if [ -h "$S_FP_0" ]; then # broken symlink
            func_mmmv_verify_that_the_folder_exists_but_do_not_exit_t1 \
                "$S_FP_0" "cc118de5-31d9-4c39-a031-f1c230b0bae7" \
                "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT"
        fi
    fi
} # func_add_rust_applications_2_PATH
# The
func_add_rust_applications_2_PATH
# must be called before the /mmmv/applications/declare_applications.bash
# is executed, because otherwise it is not possible to override
# some of the rust/cargo programs like the exa.
#
#     https://github.com/ogham/exa/archive/refs/tags/v0.10.1.tar.gz
#
# The Rust/cargo upstream solution was to add
#
#     ". $HOME/.cargo/env"
#
# without the quotation marks, to the ~/.bashrc.
# That would be equivalent to
#
#     source "$HOME/.cargo/env"
#
#--------------------------------------------------------------------------
MMMV_USERSPACE_DISTRO_T1_HOME_USERDECLARED="$MMMV_USERSPACE_DISTRO_T1_HOME"
# Usually the
#     export MMMV_USERSPACE_DISTRO_T1_HOME="/home/mmmv/mmmv_userspace_distro_t1"
# would do, but there are use cases, where user "mmmv" is not used and
# for that reason the path is derived:
S_TMP_0="`cd $S_FP_DIR/../../../ ; pwd`"
func_mmmv_verify_that_the_folder_exists_but_do_not_exit_t1 \
    "$S_TMP_0" "39a79063-e61f-4367-9320-f1c230b0bae7" \
    "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT"
if [ "$SB_VERIFICATION_FAILED" == "t" ]; then
    if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
        echo ""
        echo -e "\e[31mFailed to derive a value for the MMMV_USERSPACE_DISTRO_T1_HOME .\e[39m"
        echo "Assigning "
        export MMMV_USERSPACE_DISTRO_T1_HOME="/home/mmmv/mmmv_userspace_distro_t1"
        echo ""
        echo "    MMMV_USERSPACE_DISTRO_T1_HOME:=$MMMV_USERSPACE_DISTRO_T1_HOME"
        echo ""
        echo "GUID=='1d293d15-0762-4a31-b420-f1c230b0bae7'"
        echo ""
    fi
else
    if [ "$SB_VERIFICATION_FAILED" != "f" ]; then
        if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
            echo ""
            echo -e "\e[31mThe code of this Bash file is flawed.\e[39m"
            echo ""
            echo "     SB_VERIFICATION_FAILED==\"$SB_VERIFICATION_FAILED\" "
            echo ""
            echo "GUID=='2b1563b4-13ab-4aa0-a760-f1c230b0bae7'"
            echo ""
        fi
    fi
    export MMMV_USERSPACE_DISTRO_T1_HOME="$S_TMP_0"
    S_TMP_1="$MMMV_USERSPACE_DISTRO_T1_HOME/mmmv/bin"
    func_mmmv_verify_that_the_folder_exists_but_do_not_exit_t1 \
        "$S_TMP_1" "aaf3deae-79ad-45c2-96f0-f1c230b0bae7" \
        "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        Z_PATH="$S_TMP_1:$Z_PATH"
    fi
fi
if [ "$MMMV_USERSPACE_DISTRO_T1_HOME_USERDECLARED" != "" ]; then
    if [ "$MMMV_USERSPACE_DISTRO_T1_HOME_USERDECLARED" != "$MMMV_USERSPACE_DISTRO_T1_HOME" ]; then
        if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
            echo ""
            echo ""
            echo -e "\e[31mUserdeclared version\e[39m of the MMMV_USERSPACE_DISTRO_T1_HOME "
            echo ""
            echo "    $MMMV_USERSPACE_DISTRO_T1_HOME_USERDECLARED"
            echo ""
            echo -e "and the\e[31m derived version\e[39m of the MMMV_USERSPACE_DISTRO_T1_HOME"
            echo ""
            echo "    $MMMV_USERSPACE_DISTRO_T1_HOME"
            echo ""
            echo -e "\e[31mdiffer\e[39m. Using the derived version."
            echo "GUID=='5d732164-d783-458e-a840-f1c230b0bae7'"
            echo ""
        fi
        func_mmmv_verify_that_the_folder_exists_but_do_not_exit_t1 \
            "$MMMV_USERSPACE_DISTRO_T1_HOME_USERDECLARED" \
            "4cebe274-591e-4e70-ab20-f1c230b0bae7" \
            "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT"
    fi
fi
#--------------------------------------------------------------------------
export MMMV_USERSPACE_DISTRO_T1_LINUX_WSL="$MMMV_USERSPACE_DISTRO_T1_HOME/mmmv/operating_system_specific/Linux_WSL"
func_mmmv_verify_that_the_folder_exists_but_do_not_exit_t1 \
    "$MMMV_USERSPACE_DISTRO_T1_LINUX_WSL" \
    "21dcfe0c-8bdb-47e4-8d10-f1c230b0bae7" \
    "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT"
#-------------------
export MMMV_USERSPACE_DISTRO_T1_LINUX_ANDROID_TERMUX="$MMMV_USERSPACE_DISTRO_T1_HOME/mmmv/operating_system_specific/Linux_Android_Termux"
func_mmmv_verify_that_the_folder_exists_but_do_not_exit_t1 \
    "$MMMV_USERSPACE_DISTRO_T1_LINUX_ANDROID_TERMUX" \
    "65b9a6e4-d56c-4d99-8830-f1c230b0bae7" \
    "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT"
#--------------------------------------------------------------------------
export MMMV_USERSPACE_DISTRO_T1_USER_TMP="/tmp"
S_TMP_1="$HOME/tmp_"
if [ -e "$S_TMP_1" ]; then
    if [ -d "$S_TMP_1" ]; then
        export MMMV_USERSPACE_DISTRO_T1_USER_TMP="$S_TMP_1"
    fi
fi
if [ "$MMMV_USERSPACE_DISTRO_T1_USER_TMP" == "/tmp" ]; then
    S_TMP_1="$HOME/tmp"
    if [ -e "$S_TMP_1" ]; then
        if [ -d "$S_TMP_1" ]; then
            export MMMV_USERSPACE_DISTRO_T1_USER_TMP="$S_TMP_1"
        fi
    fi
fi
if [ "$MMMV_USERSPACE_DISTRO_T1_USER_TMP" == "/tmp" ]; then
    if [ "$SB_CONSOLE_OUTPUT_IS_ALLOWED" == "t" ]; then
        # Probably the SB_CONSOLE_OUTPUT_IS_ALLOWED=="", but it
        # might have been set to "t" at the ~/.bashrc , if the
        # code at the ~/.bashrc has determined that the session
        # is a local session, not an SSH session.
        if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
            echo ""
            echo ""
            echo "You may want to use the alias "
            echo -e "\e[33m    mmmv_admin_create_home_tmp_t1 \e[39m"
            echo "for creating a symlink "
            S_TMP_0="_tmp_"
            echo "    /home/$S_WHOAMI/tmp_  -->  /tmp/$S_WHOAMI$S_TMP_0 "
            echo "GUID=='545970b1-fc6f-4e03-9f10-f1c230b0bae7'"
            echo ""
        fi
    fi
fi
#--------------------------------------------------------------------------
if [ -e "/usr/sbin" ]; then
    # The
    func_mmmv_verify_that_the_folder_exists_but_do_not_exit_t1 \
        "/usr/sbin" "dcf2dbc8-31fc-42aa-ae50-f1c230b0bae7" \
        "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT"
    # is for displaying an error message, if the "/usr/sbin" is not a folder.
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        Z_PATH="/usr/sbin:$Z_PATH"
    else
        if [ "$SB_VERIFICATION_FAILED" != "t" ]; then
            if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                echo ""
                echo -e "\e[31m The function \e[39m"
                echo -e "\e[31m func_mmmv_verify_that_the_folder_exists_but_do_not_exit_t1(...) \e[39m"
                echo -e "\e[31m is flawed. \e[39m"
                echo "GUID=='f982ae41-4f11-4700-8430-f1c230b0bae7'"
                echo ""
            fi
        fi
    fi
fi
#--------------------------------------------------------------------------
S_FP_0="$HOME/.local/bin" # pipx, a yet anothrer Python pip analogue,
                          # creates symlinks to thtat folder.
if [ -e "$S_FP_0" ]; then
    if [ -d "$S_FP_0" ]; then
        Z_PATH="$S_FP_0:$Z_PATH"
    fi
fi
#--------------------------------------------------------------------------
S_FP_0="$MMMV_USERSPACE_DISTRO_T1_HOME/mmmv/bin_hostname_specific/`hostname`"
if [ -e "$S_FP_0" ]; then
    if [ -d "$S_FP_0" ]; then
        Z_PATH="$S_FP_0:$Z_PATH"
    else
        func_mmmv_verify_that_the_folder_exists_but_do_not_exit_t1 \
            "$S_FP_0" "d30cf468-2447-469e-bd30-f1c230b0bae7" \
            "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT"
    fi
#else
#    # It's OK for that folder to be missing.
fi
#--------------------------------------------------------------------------
S_FP_0="$HOME/m_local/bin" # yet anohter place for host specific executables
if [ -e "$S_FP_0" ]; then
    if [ -d "$S_FP_0" ]; then
        Z_PATH="$S_FP_0:$Z_PATH"
    fi
#else
#    # It's OK for that folder to be missing.
fi
#----------------------------------------
S_FP_0="/home/mmmv/m_local/bin" # yet anohter place for host specific executables
if [ -e "$S_FP_0" ]; then
    if [ -d "$S_FP_0" ]; then
        Z_PATH="$S_FP_0:$Z_PATH"
    fi
#else
#    # It's OK for that folder to be missing.
fi
#--------------------------------------------------------------------------
export PATH="$Z_PATH" # to have the $MMMV_USERSPACE_DISTRO_T1_HOME/mmmv/bin
                      # on PATH before starting to declare aliases that
                      # depend on its content.
#--------------------------------------------------------------------------
if [ "$S_WHOAMI" == "mmmv" ]; then
    Z_PATH="$MMMV_USERSPACE_DISTRO_T1_HOME/mmmv/bin_user_specific/mmmv:$Z_PATH"
fi
#--------------------------------------------------------------------------
# The
S_FP_0="$HOME/m_local/etc/_bashrc_optional_extra_00.bash"
# declares the list of programs that are allowed to be missing
# from PATH without warning/complaining about their absence.
SB_BASHRC_OPTIONAL_EXTRA_00_LOADED="f"
if [ -e "$S_FP_0" ]; then
    if [ ! -d "$S_FP_0" ]; then
        func_mmmv_userspace_distro_t1_specific_Bash_file_inclusion_t1 "$S_FP_0"
        SB_BASHRC_OPTIONAL_EXTRA_00_LOADED="t"
    else
        # The
        func_mmmv_verify_that_the_file_exists_but_do_not_exit_t1 \
            "$S_FP_0" "291bcaf4-444a-4009-9330-f1c230b0bae7" \
            "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT"
        # is here for outputting an error message.
    fi
fi
#--------------------------------------------------------------------------
export PATH="$Z_PATH"
#--------------------------------------------------------------------------
if [ "$SB_MMMV_CRE_TEMPORARY_FILE_T1_EXISTS_ON_PATH" == "" ]; then
    SB_MMMV_CRE_TEMPORARY_FILE_T1_EXISTS_ON_PATH="f"
    if [ "`which mmmv_cre_temporary_file_t1 2> /dev/null`" != "" ]; then
        SB_MMMV_CRE_TEMPORARY_FILE_T1_EXISTS_ON_PATH="t"
        # Some Bash alias declarations at the common_bashrc_alias_declarations_01.bash
        # depend on the SB_MMMV_CRE_TEMPORARY_FILE_T1_EXISTS_ON_PATH , which
        # is why it has to be declared before reading_in/running the
        # common_bashrc_alias_declarations_01.bash .
    else
        #------------------------------------------------------------------
        if [ "$SB_OPERATINGSYSTEM_LINUX_ANDROID" == "f" ]; then
            #--------------------------------------------------------------
            # As of 2023 RAM partitions are difficult to use,
            # if not impossible to use, on Windows Subsystem
            # for Linux (WSL) and Android Linux.
            #--------------------------------------------------------------
            func_mmmv_userspace_distro_t1_err_msg_console_program_missing_t1 \
                "mmmv_cre_temporary_file_t1" "52ee0c61-3c66-49d0-ac10-f1c230b0bae7"
            #--------------------------------------------------------------
            if [ "$SB_OPERATINGSYSTEM_LINUX_WSL" == "f" ]; then
                if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                    S_TMP_0="$MMMV_USERSPACE_DISTRO_T1_HOME/mmmv/bin/mmmv_cre_temporary_file_t1_host_independent"
                    if [ -e "$S_TMP_0" ]; then
                        if [ ! -d "$S_TMP_0" ]; then
                            echo -e "The\e[31m mmmv_cre_temporary_file_t1 \e[39mis meant to be a host specific copy of the "
                            echo ""
                            echo -e "\e[33m  $MMMV_USERSPACE_DISTRO_T1_HOME/mmmv/bin/mmmv_cre_temporary_file_t1_host_independent \e[39m"
                            echo ""
                            echo -e "The idea is that the\e[31m mmmv_cre_temporary_file_t1\e[39m can create"
                            echo "temporary files to a RAM-partiton that has been specified at"
                            echo ""
                            echo -e "\e[33m   /etc/fstab \e[39m"
                            echo ""
                            echo "On year 2023 mainstream Linux distributions the "
                            echo -e "line at the\e[33m /etc/fstab \e[39mMIGHT look like "
                            echo -e "\e[33m"
                            echo "tmpfs  /some/folder/created_by_root_and_with_permissions_1777/RAM_10MiB  tmpfs  nodev,size=10M  0 0 "
                            echo -e "\e[39m"
                            echo -e "The motivation for using a custom script like the\e[31m mmmv_cre_temporary_file_t1 \e[39m"
                            echo -e "is that if the\e[31m mmmv_cre_temporary_file_t1 \e[39mis called like "
                            echo ""
                            echo -e "\e[36m    S_TEMPORARY_FILE_PATH=\"\`\e[31mmmmv_cre_temporary_file_t1\e[36m --max_file_size_64KiB \`\"\e[39m"
                            echo ""
                            echo "then the temporary file with a random file name is"
                            echo "created to a RAM partition that has been mounted to"
                            echo "a folder that may have . a host specific path. This"
                            echo "increases code reuse by eliminating temporary file"
                            echo "creation code, including file name generation code,"
                            echo "from all Bash scripts that use this script. The use of"
                            echo "RAM partition for storing very short-lived temporary"
                            echo "files reduces nonvolatile storage device wear in cases,"
                            echo "where the sync command is used. In the case of year"
                            echo "2023 mainstream Linux distributions the sync command is"
                            echo "needed in Bash scripts to make sure that a newly created"
                            echo "file is fully present at the file system for reading."
                            echo "GUID=='9697b682-b652-4517-9220-f1c230b0bae7'"
                            echo ""
                        fi
                    fi
                fi
                #----------------------------------------------------------
            fi
        fi
        #------------------------------------------------------------------
    fi
fi
#--------------------------------------------------------------------------
# To save operating system userspace distribution creators from studying
# this huge ./common_bashrc_main.bash , the userspace distribution
# specific parts are placed to a separate, dedicated, file:
#---------------------------------------
S_FP_0="$S_FP_DIR/subparts/mmmv_userspace_distro_t1_specific/appliance_instance_specific_Bash_code/appliance_instance_specific_main.bash"
func_mmmv_userspace_distro_t1_specific_Bash_file_inclusion_t1 "$S_FP_0"
# which optionally includes the
#
#     /home/mmmv/applications/declare_applications.bash
#
export PATH="$Z_PATH" # to take into account the optional /home/mmmv/applications/declare_applications.bash
#---------------------------------------
# The
S_FP_0="$S_FP_DIR/subparts/mmmv_userspace_distro_t1_specific/common_bashrc_Ruby_related.bash"
func_mmmv_userspace_distro_t1_specific_Bash_file_inclusion_t1 "$S_FP_0"
# has to be included only after the application delcaration
# Bash scripts have been included.
#-------------------
S_FP_0="$S_FP_DIR/subparts/mmmv_userspace_distro_t1_specific/common_bashrc_Python_related.bash"
func_mmmv_userspace_distro_t1_specific_Bash_file_inclusion_t1 "$S_FP_0"
#-------------------
S_FP_0="$S_FP_DIR/subparts/mmmv_userspace_distro_t1_specific/common_bashrc_dot_NET_related.bash"
func_mmmv_userspace_distro_t1_specific_Bash_file_inclusion_t1 "$S_FP_0"
#-------------------
S_FP_0="$S_FP_DIR/subparts/mmmv_userspace_distro_t1_specific/common_bashrc_Nodejs_related.bash"
func_mmmv_userspace_distro_t1_specific_Bash_file_inclusion_t1 "$S_FP_0"
export PATH="$Z_PATH" # to take into account the possible Z_PATH changes.
#-------------------
S_FP_0="$S_FP_DIR/subparts/mmmv_userspace_distro_t1_specific/common_bashrc_Go_related.bash"
func_mmmv_userspace_distro_t1_specific_Bash_file_inclusion_t1 "$S_FP_0"
#-------------------
export PATH="$Z_PATH" # to take into account the possible Z_PATH changes.
#-------------------
export MMMV_DEVEL_TOOLS_HOME="$MMMV_USERSPACE_DISTRO_T1_HOME/mmmv/lib/mmmv_devel_tools/2015_01_22_mmmv_devel_tools_without_JumpGUID_and_IDE_integration_v_02_with_UpGUID_bugfix"
S_FP_0="$MMMV_DEVEL_TOOLS_HOME/src/api/mmmv_devel_tools_bashrc_extension.bash"
func_mmmv_userspace_distro_t1_specific_Bash_file_inclusion_t1 "$S_FP_0"
#-------------------
export PATH="$Z_PATH" # to take into account the possible Z_PATH changes.
#--------------------------------------------------------------------------
# The
S_FP_0="$S_FP_DIR/subparts/mmmv_userspace_distro_t1_specific/common_bashrc_program_availability_checks_01.bash"
# has to be included
func_mmmv_userspace_distro_t1_specific_Bash_file_inclusion_t1 "$S_FP_0"
# after all of the more specialized inclusion files.
export PATH="$Z_PATH" # to take into account the possible Z_PATH changes.
#-------------------
S_FP_0="$MMMV_USERSPACE_DISTRO_T1_HOME/mmmv/lib/core_applications_set_01/_bashrc_subpart_that_adds_core_applications_set_01_elements_to_Z_PATH_according_to_availability_tests.bash"
func_mmmv_userspace_distro_t1_specific_Bash_file_inclusion_t1 "$S_FP_0"
export PATH="$Z_PATH"
#-------------------
S_FP_0="$S_FP_DIR/subparts/mmmv_userspace_distro_t1_specific/common_bashrc_alias_mmmv_image_viewer.bash"
func_mmmv_userspace_distro_t1_specific_Bash_file_inclusion_t1 "$S_FP_0"
export PATH="$Z_PATH"
#-------------------
# The
S_FP_0="$MMMV_USERSPACE_DISTRO_T1_HOME/mmmv/bin_installed_program_specific/_bashrc_subpart_that_contains_the_set_of_checks_and_declarations_01.bash"
# might add more programs to the Z_PATH.
func_mmmv_userspace_distro_t1_specific_Bash_file_inclusion_t1 "$S_FP_0"
export PATH="$Z_PATH" # to take into account the possible Z_PATH changes.
#--------------------------------------------------------------------------
S_FP_0="$S_FP_DIR/subparts/mmmv_userspace_distro_t1_specific/common_bashrc_alias_declarations_01.bash"
func_mmmv_userspace_distro_t1_specific_Bash_file_inclusion_t1 "$S_FP_0"
export PATH="$Z_PATH" # here just in case, for comfort
#--------------------------------------------------------------------------
S_FP_0="$S_FP_DIR/subparts/mmmv_userspace_distro_t1_specific/common_bashrc_alias_declarations_02_cre_HTML_ls.bash"
func_mmmv_userspace_distro_t1_specific_Bash_file_inclusion_t1 "$S_FP_0"
export PATH="$Z_PATH" # here just in case, for comfort
#--------------------------------------------------------------------------
S_FP_0="$S_FP_DIR/subparts/mmmv_userspace_distro_t1_specific/common_bashrc_alias_declarations_03_ffmpeg_and_alike.bash"
func_mmmv_userspace_distro_t1_specific_Bash_file_inclusion_t1 "$S_FP_0"
export PATH="$Z_PATH" # here just in case, for comfort
#--------------------------------------------------------------------------
# The newline trick
S_NEWLINE=$'\n'
# originates from the answer of Gordon Davisson:
# https://stackoverflow.com/questions/17821277/how-to-separate-multiple-commands-passed-to-eval-in-bash
# archival copy: https://archive.fo/7XI3a
#--------------------------------------------------------------------------
# https://superuser.com/questions/365847/where-should-the-xdg-config-home-variable-be-defined
# archival copy: https://archive.ph/m7cFg
export XDG_CONFIG_HOME="$HOME/.config" # must be reinitialized for each user
#--------------------------------------------------------------------------
# Please choose the editor of Your choice:
    #S_TEXTFILE_EDITOR_COMMANDLINE_PROGRAM_NAME="mcedit" # for novice
    #S_TEXTFILE_EDITOR_COMMANDLINE_PROGRAM_NAME="joe" # legacy
    S_TEXTFILE_EDITOR_COMMANDLINE_PROGRAM_NAME="vim" # for more experienced text editor users

S_TMP_0="`which $S_TEXTFILE_EDITOR_COMMANDLINE_PROGRAM_NAME 2> /dev/null`"
if [ "$S_TMP_0" == "" ]; then
    func_mmmv_report_missing_from_path_and_do_NOT_exit_t1 \
        "$S_TEXTFILE_EDITOR_COMMANDLINE_PROGRAM_NAME"
    if [ "$EDITOR" == "" ]; then
        if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
            echo ""
            echo -e "\e[31mThe environment variable EDITOR has not been set\e[39m"
            echo "and its initialization to \"$S_TEXTFILE_EDITOR_COMMANDLINE_PROGRAM_NAME\" "
            echo "failed because the \"$S_TEXTFILE_EDITOR_COMMANDLINE_PROGRAM_NAME\""
            echo "is missing from PATH."
            echo "GUID=='114e7c21-a491-4f74-9750-f1c230b0bae7'"
            echo ""
        fi
    fi
else
    export EDITOR="$S_TMP_0"
fi
#----------------------------------------
if [ "$VISUAL" == "" ]; then
    # According to the
    #
    #     https://unix.stackexchange.com/questions/4859/visual-vs-editor-what-s-the-difference
    #     archival copies:
    #         https://archive.vn/gxCus
    #         https://web.archive.org/web/20200829113827/https://unix.stackexchange.com/questions/4859/visual-vs-editor-what-s-the-difference
    #
    # the idea behind the environment variable
    export VISUAL="$EDITOR"
    # is that back in the teletype era text editors that could move
    # the cursor were difficult to use and supposedly scripts had a
    # convention that if the text editor that was determined by the value
    # of the VISUAL could not be used, then the scripts used the text
    # editor that was determined by the environment variable EDITOR.  In
    # 2020 the difference might be that the VISUAL references a graphical
    # text editor and the EDITOR references a console text editor. It's
    # OK to make them both to reference a console text editor.
fi
#--------------------------------------------------------------------------
if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
    # In some cases the
    printf "\e[?2004l"
    # makes sure that text can be copy-pasted to terminal
    # without being surrounded by tildes like "~copypastedtext~".
    #     https://unix.stackexchange.com/questions/196098/copy-paste-in-xfce4-terminal-adds-0-and-1
    # archival copies:
    #     https://archive.is/xf6KZ
    #     https://web.archive.org/web/20161125181111/https://unix.stackexchange.com/questions/196098/copy-paste-in-xfce4-terminal-adds-0-and-1
fi

# As of 2020 the
export  CONFIG_SHELL="`which bash`"
# is compulsory for building projects like the GCC, because
# supposedly other shells have more flaws/bugs.
#--------------------------------------------------------------------------
if [ "$SB_OPERATINGSYSTEM_LINUX_WSL" == "t" ]; then
    #--------------------
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        export MMMV_USERSPACE_DISTRO_T1_LINUX_WSL_BIN="$MMMV_USERSPACE_DISTRO_T1_LINUX_WSL/bin"
        func_mmmv_verify_that_the_folder_exists_but_do_not_exit_t1 \
            "$MMMV_USERSPACE_DISTRO_T1_LINUX_WSL_BIN" \
            "cb610334-d352-403c-b010-f1c230b0bae7" \
            "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT"
        if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
            Z_PATH="$MMMV_USERSPACE_DISTRO_T1_LINUX_WSL_BIN:$Z_PATH"
        fi
    fi
    #--------------------
fi
#--------------------------------------------------------------------------
export MMMV_USERSPACE_DISTRO_T1_LINUX_GENERAL_ONLY="$MMMV_USERSPACE_DISTRO_T1_HOME/mmmv/operating_system_specific/Linux_general_only"
func_mmmv_verify_that_the_folder_exists_but_do_not_exit_t1 \
    "$MMMV_USERSPACE_DISTRO_T1_LINUX_GENERAL_ONLY" \
    "2f3001d2-942e-4f83-8630-f1c230b0bae7" \
    "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT"
if [ "$SB_OPERATINGSYSTEM_BSD" == "f" ]; then
    if [ "$SB_OPERATINGSYSTEM_LINUX_ANDROID_TERMUX" == "f" ]; then
        if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
            #--------------------
            export MMMV_USERSPACE_DISTRO_T1_LINUX_GENERAL_ONLY_BIN="$MMMV_USERSPACE_DISTRO_T1_LINUX_GENERAL_ONLY/bin"
            func_mmmv_verify_that_the_folder_exists_but_do_not_exit_t1 \
                "$MMMV_USERSPACE_DISTRO_T1_LINUX_GENERAL_ONLY_BIN" \
                "049bcafd-627b-427d-9360-f1c230b0bae7" \
                "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT"
            if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
                Z_PATH="$MMMV_USERSPACE_DISTRO_T1_LINUX_GENERAL_ONLY_BIN:$Z_PATH"
            fi
            #--------------------
        fi
    fi
fi
#--------------------------------------------------------------------------
if [ "$SB_RUBY_EXISTS_ON_PATH" == "t" ]; then
    S_TMP_0="$MMMV_USERSPACE_DISTRO_T1_HOME/mmmv/bin/mmmv_polish_ABC_2_B_C_A_exec_t1" # is written in Ruby
    func_mmmv_verify_that_the_file_exists_but_do_not_exit_t1 \
        "$S_TMP_0" "033c3799-49a8-41af-ba80-f1c230b0bae7" \
        "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        # The space at the next line beofero the "; S_ERROR_CODE=..." is important.
        export MMMV_ALIAS_ERROR_CODE_CHECK_T1="mmmv_polish_ABC_2_B_C_A_exec_t1 ' ; S_ERR_CODE=\"\$?\" ; if [ \"\$S_ERR_CODE\" != \"0\" ]; then echo \"\" ; echo -e \"Program exited with \\\e[31merror code \$S_ERR_CODE\\\e[39m .\" ; echo \"GUID==\\\"785efa41-25b5-46ea-8a59-9053d0a0c6e7\\\"\" ; echo \"\" ; fi ' "
        alias mmmv_userspace_distro_t1_test_error_code_check_t1="$MMMV_ALIAS_ERROR_CODE_CHECK_T1 ls "
        alias mmmv_run_with_error_code_check_t1="$MMMV_ALIAS_ERROR_CODE_CHECK_T1 "
    fi
fi
#--------------------
# Some tested code fragments for developing this idea further:
#
#     # The space at the next line before the "; S_ERROR_CODE=..." is important.
#     S_ERROR_CODE_CHECK="mmmv_polish_ABC_2_B_C_A_exec_t1  ' ; S_ERR_CODE=\"\$?\" ; if [ \"\$S_ERR_CODE\" != \"0\" ]; then echo \"\" ; echo -e \"Program exited with \\\e[31merror code \$S_ERR_CODE\\\e[39m .\" ; echo \"GUID==\\\"\$S_GUID\\\"\" ; echo \"\" ; fi ' "
#     S_SUMMAARNE_PREFIKS="export S_GUID='ahoo' ; $S_ERROR_CODE_CHECK "
#     alias testalias_01="$S_SUMMAARNE_PREFIKS ls "
#
# The solution here might be to create some heavily customized version of
# mmmv_polish_ABC_2_B_C_A_exec_t1. For example, the error checking suffix Bash
# might be part of that customised Ruby script.
#--------------------------------------------------------------------------
func_mmmv_userspace_distro_t1_include_optional_bashrc_supbpart_that_is_host_specific(){
    local SB_PRE_POGRAM_AVAILABILITY_CHECKS="$1" # domain: {"f","t"}
                                                 # "t" -> "_pre_program_availability_checks"
                                                 # "f" -> "post_program_availability_checks"
    #----------------------------------------------------------------------
    local SB_OK_TO_INCLUDE="t"
    if [ "$SB_PRE_POGRAM_AVAILABILITY_CHECKS" != "t" ]; then
        if [ "$SB_PRE_POGRAM_AVAILABILITY_CHECKS" != "f" ]; then
            SB_OK_TO_INCLUDE="f"
            if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                echo ""
                echo -e "\e[31mThe ~/.bashrc or some subpart of it is flawed. \e[39m"
                echo "    SB_PRE_POGRAM_AVAILABILITY_CHECKS==\"$SB_PRE_POGRAM_AVAILABILITY_CHECKS\""
                echo ""
                echo "GUID=='4567128f-2454-4f92-895e-f1c230b0bae7'"
                echo ""
            fi
        fi
    fi
    #----------------------------------------------------------------------
    if [ "$SB_OK_TO_INCLUDE" == "t" ]; then
        #------------------------------------------------------------------
        local S_TMP_0="_home_mmmv_bashrc_subpart__pre_program_availability_checks.bash"
        if [ "$SB_PRE_POGRAM_AVAILABILITY_CHECKS" == "f" ]; then
            S_TMP_0="_home_mmmv_bashrc_subpart_post_program_availability_checks.bash"
        fi
        local S_TMP_1="/m_local/etc/$HOSTNAME$S_TMP_0"
        local S_FP_0="/home/mmmv$S_TMP_1" # does NOT need to exist
        if [ ! -e "$S_FP_0" ]; then
            S_FP_0="$HOME$S_TMP_1"  # does NOT need to exist
        fi
        if [ -e "$S_FP_0" ]; then
            #----------------------------------------
            if [ ! -d "$S_FP_0" ]; then
                func_mmmv_userspace_distro_t1_specific_Bash_file_inclusion_t1 "$S_FP_0"
            else
                # The
                func_mmmv_verify_that_the_file_exists_but_do_not_exit_t1 \
                    "$S_FP_0" \
                    "1beea574-7a26-4f25-9910-f1c230b0bae7" \
                    "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT"
                # is here to conditionally display an error message.
            fi
            #----------------------------------------
        else
            if [ "$MMMV_USERSPACE_DISTRO_T1_SB_DEBUG" == "t" ]; then
                if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                    echo ""
                    echo "Could not find an optioally used file "
                    echo ""
                    echo "    $S_FP_0"
                    echo ""
                    echo "that You might find useful for storing "
                    echo "host specific general ~/.bashrc subpart code."
                    echo "GUID=='60472235-11ef-437b-8e3e-f1c230b0bae7'"
                    echo ""
                fi
            fi
        fi
        #------------------------------------------------------------------
    fi
    #----------------------------------------------------------------------
} # func_mmmv_userspace_distro_t1_include_optional_bashrc_supbpart_that_is_host_specific
func_mmmv_userspace_distro_t1_include_optional_bashrc_supbpart_that_is_host_specific \
    "t" # "t" -> "_pre_program_availability_checks"
        # "f" -> "post_program_availability_checks"
#--------------------------------------------------------------------------
func_mmmv_userspace_distro_t1_initialize_nonuserspecific_flagfiles_folder_t1(){
    #----------------------------------------------------------------------
    local SB_CARRY_OUT_NEXT_STEP="t"
    if [ "$MMMV_USERSPACE_DISTRO_T1_FP_FLAGFILES_FOR_ALL_USERS" != "" ]; then
        SB_CARRY_OUT_NEXT_STEP="f"
        #------------------------------------------------------------------
        if [ ! -e "$MMMV_USERSPACE_DISTRO_T1_FP_FLAGFILES_FOR_ALL_USERS" ]; then
            if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                echo ""
                echo "Environment variable "
                echo ""
                echo "    MMMV_USERSPACE_DISTRO_T1_FP_FLAGFILES_FOR_ALL_USERS=="
                echo "        ==\"$MMMV_USERSPACE_DISTRO_T1_FP_FLAGFILES_FOR_ALL_USERS\""
                echo ""
                if [ -h "$MMMV_USERSPACE_DISTRO_T1_FP_FLAGFILES_FOR_ALL_USERS" ]; then
                    echo -e "references\e[31m a broken symlink\e[39m, but "
                else
                    echo -e "references\e[31m nothing\e[39m, but "
                fi
                echo "it is supposed to reference a folder."
                echo "GUID=='7f422515-d28e-4e31-bd4e-f1c230b0bae7'"
                echo ""
            fi
        else
            if [ ! -d "$MMMV_USERSPACE_DISTRO_T1_FP_FLAGFILES_FOR_ALL_USERS" ]; then
                if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                    echo ""
                    echo "Environment variable "
                    echo ""
                    echo "    MMMV_USERSPACE_DISTRO_T1_FP_FLAGFILES_FOR_ALL_USERS=="
                    echo "        ==\"$MMMV_USERSPACE_DISTRO_T1_FP_FLAGFILES_FOR_ALL_USERS\""
                    echo ""
                    if [ -h "$MMMV_USERSPACE_DISTRO_T1_FP_FLAGFILES_FOR_ALL_USERS" ]; then
                        echo -e "references\e[31m a symlink to a file\e[39m, but "
                    else
                        echo -e "references\e[31m a file\e[39m, but "
                    fi
                    echo "it is supposed to reference a folder."
                    echo "GUID=='454aaf41-326f-40d2-b42d-f1c230b0bae7'"
                    echo ""
                fi
            fi
        fi
        #------------------------------------------------------------------
    fi
    #----------------------------------------------------------------------
    if [ "$SB_CARRY_OUT_NEXT_STEP" == "t" ]; then
        #------------------------------------------------------------------
        if [ "$MMMV_USERSPACE_DISTRO_T1_FP_FLAGFILES_FOR_ALL_USERS" != "" ]; then
            SB_CARRY_OUT_NEXT_STEP="f"
            if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                echo ""
                echo -e "\e[31mCode at the $HOME/.bashrc subpart that outputs this message is flawed.\e[39m"
                echo "GUID=='5e2ca3f4-67c5-4d67-b65d-f1c230b0bae7'"
                echo ""
            fi
        fi
        #------------------------------------------------------------------
    fi
    #----------------------------------------------------------------------
    local S_FP_FLAGFILES_FOR_ALL_USERS=""
    local S_FP_0=""
    if [ "$SB_CARRY_OUT_NEXT_STEP" == "t" ]; then
        #------------------------------------------------------------------
        S_FP_0="/tmp"
        if [ "$MMMV_USERSPACE_DISTRO_T1_FP_RAM_PARTITION_64K" != "" ]; then
            S_FP_0="$MMMV_USERSPACE_DISTRO_T1_FP_RAM_PARTITION_64K"
        fi
        S_FP_FLAGFILES_FOR_ALL_USERS="$S_FP_0/flagfiles"
        if [ ! -e "$S_FP_FLAGFILES_FOR_ALL_USERS" ]; then
            if [ ! -h "$S_FP_FLAGFILES_FOR_ALL_USERS" ]; then
                mkdir -p $S_FP_FLAGFILES_FOR_ALL_USERS
                sync ; wait
                chmod 1777 $S_FP_FLAGFILES_FOR_ALL_USERS
                sync ; wait
            else
                SB_CARRY_OUT_NEXT_STEP="f"
                if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                    echo ""
                    echo "The "
                    echo ""
                    echo -e "    $S_FP_FLAGFILES_FOR_ALL_USERS "
                    echo ""
                    echo "is a broken symlink, but a folder is expected."
                    echo "GUID=='4f5015a3-5325-41de-954d-f1c230b0bae7'"
                    echo ""
                fi
            fi
        else
            if [ ! -d "$S_FP_FLAGFILES_FOR_ALL_USERS" ]; then
                SB_CARRY_OUT_NEXT_STEP="f"
                if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                    echo ""
                    echo "The "
                    echo ""
                    echo -e "    $S_FP_FLAGFILES_FOR_ALL_USERS "
                    echo ""
                    if [ -h "$S_FP_FLAGFILES_FOR_ALL_USERS" ]; then
                        echo "is a symlink to a file, but"
                    else
                        echo "is a file, but"
                    fi
                    echo "a folder is expected."
                    echo "GUID=='22813361-e762-4248-b25d-f1c230b0bae7'"
                    echo ""
                fi
            fi
        fi
        #------------------------------------------------------------------
    fi
    #----------------------------------------------------------------------
    if [ "$SB_CARRY_OUT_NEXT_STEP" == "t" ]; then
        #------------------------------------------------------------------
        if [ "$S_FP_FLAGFILES_FOR_ALL_USERS" == "" ]; then
            SB_CARRY_OUT_NEXT_STEP="f"
            if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                echo ""
                echo -e "\e[31mCode at the $HOME/.bashrc subpart that outputs this message is flawed.\e[39m"
                echo "GUID=='16714442-1914-44d0-ba3d-f1c230b0bae7'"
                echo ""
            fi
        else
            export MMMV_USERSPACE_DISTRO_T1_FP_FLAGFILES_FOR_ALL_USERS="$S_FP_FLAGFILES_FOR_ALL_USERS"
        fi
        #------------------------------------------------------------------
    fi
    #----------------------------------------------------------------------
} # func_mmmv_userspace_distro_t1_initialize_nonuserspecific_flagfiles_folder_t1
func_mmmv_userspace_distro_t1_initialize_nonuserspecific_flagfiles_folder_t1
#--------------------------------------------------------------------------
func_mmmv_userspace_distro_t1_alias_admin_create_home_tmp_t1(){
    #----------------------------------------------------------------------
    # /home might be at a partition that uses the NilFS2 file system.
    # /tmp might reside at a partition that uses the ext4 file system.
    # NilFS2 file system is optimized for safeguarding data to the point
    # that as of 2023_01 it lacks the fsck tool, because the NilFS2 does
    # not need that tool. The space of files that are deleted from a
    # NilFS2 partition is released by a nilfs-clean daemon. If the daemon
    # is not running, deleting files from a NilFS2 partition consumes
    # extra space, because the record that says, that a file is deleted,
    # takes extra space. From speed point of view it makes sense to
    # keep all temporary files at some non-NilFS2 partition. For example,
    # build folders should be at non-NilFS2 partitions and all valuable
    # data that must be retained, including installation folders, should
    # reside at a NilFS2 partition.
    #----------------------------------------------------------------------
    local S_TMP_0="_tmp_"
    local S_FP_GLOBALTMP="/tmp/`whoami`$S_TMP_0"  # hopefully at a non-NilFS2
                                          # partition, may be at an ext4 partition
    local S_FP_USERTMP="$HOME/tmp_"  # Assumption is that /home resides
                                     #at a NilFS2 partition.
    #----------------------------------------------------------------------
    if [ ! -e "$S_FP_USERTMP" ]; then  # might be a broken symlink
        #------------------------------------------------------------------
        if [ ! -e "$S_FP_GLOBALTMP" ]; then
            if [ ! -h "$S_FP_GLOBALTMP" ]; then
                mkdir -p $S_FP_GLOBALTMP
                func_mmmv_wait_and_sync_t1
                if [ -e "$S_FP_GLOBALTMP" ]; then
                    chmod -f -R 0700 $S_FP_GLOBALTMP
                    func_mmmv_wait_and_sync_t1
                fi
                func_mmmv_verify_that_the_folder_exists_but_do_not_exit_t1 \
                    "$S_FP_GLOBALTMP" "30f96c91-cc41-4493-865e-f1c230b0bae7" \
                    "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT"
            else
                if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                    echo ""
                    echo -e "$S_FP_GLOBALTMP is a\e[31m broken symlink \e[39m."
                    echo "GUID=='a5cff48f-8e43-4249-9e8d-f1c230b0bae7'"
                    echo ""
                fi
            fi
        fi
        #----------------------------------------
        if [ ! -e "$S_FP_USERTMP" ]; then
            #----------------------------------------
            # The S_FP_USERTMP might have referenced
            # a broken symlink that might have become
            # a non-broken symlink after the
            #     mkdir -p $S_FP_GLOBALTMP"
            if [ -e "$S_FP_GLOBALTMP" ]; then
                if [ -d "$S_FP_GLOBALTMP" ]; then
                    #----------------------------------------
                    if [ ! -h "$S_FP_USERTMP" ]; then
                        # At this line the $S_FP_USERTMP was actually missing.
                        ln -s "$S_FP_GLOBALTMP" "$S_FP_USERTMP"
                        func_mmmv_wait_and_sync_t1
                        if [ -e "$S_FP_USERTMP" ]; then
                            chmod -f -R 0700 $S_FP_USERTMP
                            func_mmmv_wait_and_sync_t1
                        else
                            if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                                echo ""
                                echo -e "\e[31m Failed to create a symlink \e[39m"
                                echo "    $S_FP_USERTMP"
                                echo "that would point to to "
                                echo "    $S_FP_GLOBALTMP"
                                echo "GUID=='20439091-8c1e-491c-aa4d-f1c230b0bae7'"
                                echo ""
                            fi
                        fi
                    else
                        if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                            echo ""
                            echo -e "$S_FP_USERTMP is a\e[31m broken symlink \e[39m."
                            echo "GUID=='336a6256-d5b1-43b9-8d1d-f1c230b0bae7'"
                            echo ""
                        fi
                    fi
                    #----------------------------------------
                fi
            fi
            #----------------------------------------
        fi
        #------------------------------------------------------------------
    fi
    #----------------------------------------------------------------------
} # func_mmmv_userspace_distro_t1_alias_admin_create_home_tmp_t1
# The code that implements the
alias mmmv_admin_create_home_tmp_t1="func_mmmv_userspace_distro_t1_alias_admin_create_home_tmp_t1 ;"
# can NOT be called automatically at login, because it needs to output
# warning messages and that might terminate an SSH session. Sometimes
# SSH clients interpret any stdout output during the execution of the
# ~/.bashrc as a login related error condition.
#--------------------------------------------------------------------------
S_TMP_0="echo -e '\\a' ; "
alias mmmv_bell="$S_TMP_0"
alias mmmv_system_bell="$S_TMP_0"
#--------------------------------------------------------------------------
if [ "$SB_MMMV_HARDWARETHREADCOUNT_T1_EXISTS_ON_PATH" == "" ]; then
    # The SB_MMMV_HARDWARETHREADCOUNT_T1_EXISTS_ON_PATH
    # might have been set at the Bash file that puts the
    # mmmv_hardwarethreadcount_t1 on PATH.
    SB_MMMV_HARDWARETHREADCOUNT_T1_EXISTS_ON_PATH="f"
    if [ "`which mmmv_hardwarethreadcount_t1 2> /dev/null`" != "" ]; then
        SB_MMMV_HARDWARETHREADCOUNT_T1_EXISTS_ON_PATH="t"
    fi
fi
func_initialise_if_needed_and_possible_MMMV_USERSPACE_DISTRO_T1_SI_N_OF_COMPILATION_THREADS_T1(){
    if [ "$MMMV_USERSPACE_DISTRO_T1_SI_N_OF_COMPILATION_THREADS_T1" == "" ]; then
        if [ "$SB_BC_EXISTS_ON_PATH" == "" ]; then
            SB_BC_EXISTS_ON_PATH="f"
            if [ "`which bc 2> /dev/null`" != "" ]; then
                SB_BC_EXISTS_ON_PATH="t"
            fi
        fi
        if [ "$SB_TR_EXISTS_ON_PATH" == "" ]; then
            SB_TR_EXISTS_ON_PATH="f"
            if [ "`which tr 2> /dev/null`" != "" ]; then
                SB_TR_EXISTS_ON_PATH="t"
            fi
        fi
        if [ "$SB_BC_EXISTS_ON_PATH" == "t" ]; then
            if [ "$SB_TR_EXISTS_ON_PATH" == "t" ]; then
                if [ "`which mmmv_hardwarethreadcount_t1 2> /dev/null`" != "" ]; then
                    S_TMP_0="`mmmv_hardwarethreadcount_t1 `"
                    #------------------------------------------------------
                    # The line:
                    #     echo " 4-1 " | bc | tr -d '\n'
                    # works on both, FreeBSD and Linux.
                    #------------------------------------------------------
                    S_TMP_1="`echo \" $S_TMP_0-1 \" | bc | tr -d '\\n' `"
                    export MMMV_USERSPACE_DISTRO_T1_SI_N_OF_COMPILATION_THREADS_T1="$S_TMP_1"
                fi
                #----------------------------------------------------------
            fi
        fi
    fi
} # func_initialise_if_needed_and_possible_MMMV_USERSPACE_DISTRO_T1_SI_N_OF_COMPILATION_THREADS_T1
func_initialise_if_needed_and_possible_MMMV_USERSPACE_DISTRO_T1_SI_N_OF_COMPILATION_THREADS_T1
#--------------------------------------------------------------------------
export PATH="$Z_PATH" # To at least somewhat accurately check
                      # the availability of Python/pip/pip3
                      # and other package collection based
                      # installed programs. There's another
                      # line like that later.
#--------------------------------------------------------------------------
if [ "$SB_SH_EXISTS_ON_PATH" == "t" ]; then
    if [ "$SB_CURL_EXISTS_ON_PATH" == "t" ]; then
        #alias mmmv_admin_install_Rust_t1="rm -fr $HOME/.rustup ; wait ; rm -fr $HOME/.cargo ; wait ; sync ; wait ; $S_FP_NICE -n 2 curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh "
        alias mmmv_admin_install_Rust_or_overwrite_former_installation_of_Rust_including_all_its_packages_t1="rm -fr $HOME/.rustup ; wait ; rm -fr $HOME/.cargo ; wait ; sync ; wait ; $S_FP_NICE -n 2 curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh ; wait ; sync ; wait ; S_FP_RUSTUP=\"$HOME/.cargo/bin/rustup\" ; if [ -e \"\$S_FP_RUSTUP\" ]; then \$S_FP_RUSTUP default stable ; wait ; sync ; fi "
    fi
fi
#--------------------------------------------------------------------------

func_mmmv_userspace_distro_t1_create_link_2_central_rc_file_if_local_rc_missing_t1(){
    local S_FP_LOCAL="$1"
    local S_FP_CENTRAL="$2"
    #-------------------
    local SB_OK_TO_CREATE_LINK="t"
    #-------------------
    # S_FP_CENTRAL file system checks
    if [ -h "$S_FP_CENTRAL" ]; then
        #echo "symbolic link, regardless of whether it is broken or not"
        if [ ! -e "$S_FP_CENTRAL" ]; then
            SB_OK_TO_CREATE_LINK="f"
            if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                echo ""
                echo "The "
                echo ""
                echo "    $S_FP_CENTRAL "
                echo ""
                echo "is a broken symlink."
                echo "GUID=='8572fa4b-2b03-410e-87dd-f1c230b0bae7'"
                echo ""
            fi
        else
            if [ -d "$S_FP_CENTRAL" ]; then
                SB_OK_TO_CREATE_LINK="f"
                if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                    echo ""
                    echo "The "
                    echo ""
                    echo "    $S_FP_CENTRAL "
                    echo ""
                    echo "is a symlink to a folder, but "
                    echo "it must be a file or a symlink to a file."
                    echo "GUID=='554d11b4-2326-4659-854d-f1c230b0bae7'"
                    echo ""
                fi
            fi
        fi
    else
        if [ ! -e "$S_FP_CENTRAL" ]; then
            SB_OK_TO_CREATE_LINK="f"
            if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                echo ""
                echo "The "
                echo ""
                echo "    $S_FP_CENTRAL "
                echo ""
                echo "is missing."
                echo "GUID=='21b2e365-73c0-4d6c-a14c-f1c230b0bae7'"
                echo ""
            fi
        else
            if [ -d "$S_FP_CENTRAL" ]; then
                SB_OK_TO_CREATE_LINK="f"
                if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                    echo ""
                    echo "The "
                    echo ""
                    echo "    $S_FP_CENTRAL "
                    echo ""
                    echo "is a folder, but it must be a file or a symlink to a file."
                    echo "GUID=='4b7a60b3-f395-495d-a25c-f1c230b0bae7'"
                    echo ""
                fi
            fi
        fi
    fi
    #-------------------
    # S_FP_LOCAL file system checks
    if [ "$SB_OK_TO_CREATE_LINK" == "t" ]; then
        if [ -h "$S_FP_LOCAL" ]; then
            if [ ! -e "$S_FP_LOCAL" ]; then
                rm -f $S_FP_LOCAL # deletes a broken symlink
            else
                # The symlink is not broken.
                SB_OK_TO_CREATE_LINK="f"
                if [ -d "$S_FP_LOCAL" ]; then
                    if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                        echo ""
                        echo "The "
                        echo ""
                        echo "    $S_FP_LOCAL "
                        echo ""
                        echo "is a symlink to a folder, but "
                        echo "it must be a file or a symlink to a file."
                        echo "GUID=='58f47682-9afc-4d51-b75c-f1c230b0bae7'"
                        echo ""
                    fi
                fi
            fi # symlink_is_not_broken(S_FP_LOCAL)
        else # file or folder, not a symlink
            if [ -e "$S_FP_LOCAL" ]; then
                SB_OK_TO_CREATE_LINK="f"
                if [ -d "$S_FP_LOCAL" ]; then
                    if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                        echo ""
                        echo "The "
                        echo ""
                        echo "    $S_FP_LOCAL "
                        echo ""
                        echo "is a folder, but it must be "
                        echo "a file or a symlink to a file."
                        echo "GUID=='49742184-2cdd-4726-bc5c-f1c230b0bae7'"
                        echo ""
                    fi
                fi
            fi # exists(S_FP_LOCAL)
        fi # is_symlink(S_FP_LOCAL)
    fi # SB_OK_TO_CREATE_LINK === "t"
    #-------------------
    if [ "$SB_OK_TO_CREATE_LINK" == "t" ]; then
        ln -s $S_FP_CENTRAL $S_FP_LOCAL
        func_mmmv_wait_and_sync_t1
        if [ -h $S_FP_LOCAL ]; then
            if [ ! -e $S_FP_LOCAL ]; then
                if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                    echo ""
                    echo "The "
                    echo ""
                    echo "    $S_FP_LOCAL "
                    echo ""
                    echo "is a broken symlink to the "
                    echo ""
                    echo "    $S_FP_CENTRAL "
                    echo ""
                    echo "GUID=='4d468275-30f0-4209-ad7c-f1c230b0bae7'"
                    echo ""
                fi
            fi
        else
            if [ ! -e $S_FP_LOCAL ]; then
                if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                    echo ""
                    echo "The "
                    echo ""
                    echo "    $S_FP_LOCAL "
                    echo ""
                    echo "is missing."
                    echo "GUID=='388feea5-712d-4995-a94c-f1c230b0bae7'"
                    echo ""
                fi
            fi
        fi
    fi # SB_OK_TO_CREATE_LINK === "t"
} # func_mmmv_userspace_distro_t1_create_link_2_central_rc_file_if_local_rc_missing_t1

#--------------------------------------------------------------------------

func_mmmv_userspace_distro_t1_create_link_2_central_rc_folder_if_local_rc_missing_t1(){
    local S_FP_LOCAL="$1"
    local S_FP_CENTRAL="$2"
    #-------------------
    local SB_OK_TO_CREATE_LINK="t"
    #-------------------
    # S_FP_CENTRAL file system checks
    if [ -h "$S_FP_CENTRAL" ]; then
        #echo "symbolic link, regardless of whether it is broken or not"
        if [ ! -e "$S_FP_CENTRAL" ]; then
            SB_OK_TO_CREATE_LINK="f"
            if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                echo ""
                echo "The "
                echo ""
                echo "    $S_FP_CENTRAL "
                echo ""
                echo "is a broken symlink."
                echo "GUID=='d1476f27-eb38-4a95-855c-f1c230b0bae7'"
                echo ""
            fi
        else
            if [ ! -d "$S_FP_CENTRAL" ]; then
                SB_OK_TO_CREATE_LINK="f"
                if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                    echo ""
                    echo "The "
                    echo ""
                    echo "    $S_FP_CENTRAL "
                    echo ""
                    echo "is a symlink to a file, but "
                    echo "it must be a folder or a symlink to a folder."
                    echo "GUID=='45956a94-cbd7-450b-a53c-f1c230b0bae7'"
                    echo ""
                fi
            fi
        fi
    else
        if [ ! -e "$S_FP_CENTRAL" ]; then
            SB_OK_TO_CREATE_LINK="f"
            if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                echo ""
                echo "The "
                echo ""
                echo "    $S_FP_CENTRAL "
                echo ""
                echo "is missing."
                echo "GUID=='e3867d75-4c7f-4721-943c-f1c230b0bae7'"
                echo ""
            fi
        else
            if [ ! -d "$S_FP_CENTRAL" ]; then
                SB_OK_TO_CREATE_LINK="f"
                if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                    echo ""
                    echo "The "
                    echo ""
                    echo "    $S_FP_CENTRAL "
                    echo ""
                    echo "is a file, but it must be a folder or a symlink to a folder."
                    echo "GUID=='1f2ffe82-da0b-441e-804c-f1c230b0bae7'"
                    echo ""
                fi
            fi
        fi
    fi
    #-------------------
    # S_FP_LOCAL file system checks
    if [ "$SB_OK_TO_CREATE_LINK" == "t" ]; then
        if [ -h "$S_FP_LOCAL" ]; then
            if [ ! -e "$S_FP_LOCAL" ]; then
                rm -f $S_FP_LOCAL # deletes a broken symlink
            else
                # The symlink is not broken.
                SB_OK_TO_CREATE_LINK="f"
                if [ ! -d "$S_FP_LOCAL" ]; then
                    if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                        echo ""
                        echo "The "
                        echo ""
                        echo "    $S_FP_LOCAL "
                        echo ""
                        echo "is a symlink to a file, but "
                        echo "it must be a folder or a symlink to a folder."
                        echo "GUID=='36781742-600c-44db-8e4c-f1c230b0bae7'"
                        echo ""
                    fi
                fi
            fi # symlink_is_not_broken(S_FP_LOCAL)
        else # file or folder, not a symlink
            if [ -e "$S_FP_LOCAL" ]; then
                SB_OK_TO_CREATE_LINK="f"
                if [ ! -d "$S_FP_LOCAL" ]; then
                    if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                        echo ""
                        echo "The "
                        echo ""
                        echo "    $S_FP_LOCAL "
                        echo ""
                        echo "is a file, but it must be "
                        echo "a folder or a symlink to a folder."
                        echo "GUID=='560abf42-391a-4ae8-865c-f1c230b0bae7'"
                        echo ""
                    fi
                fi
            fi # exists(S_FP_LOCAL)
        fi # is_symlink(S_FP_LOCAL)
    fi # SB_OK_TO_CREATE_LINK === "t"
    #-------------------
    if [ "$SB_OK_TO_CREATE_LINK" == "t" ]; then
        ln -s $S_FP_CENTRAL $S_FP_LOCAL
        func_mmmv_wait_and_sync_t1
        if [ -h $S_FP_LOCAL ]; then
            if [ ! -e $S_FP_LOCAL ]; then
                if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                    echo ""
                    echo "The "
                    echo ""
                    echo "    $S_FP_LOCAL "
                    echo ""
                    echo "is a broken symlink to the "
                    echo ""
                    echo "    $S_FP_CENTRAL "
                    echo ""
                    echo "GUID=='55525bd7-9932-42ba-b37c-f1c230b0bae7'"
                    echo ""
                fi
            fi
        else
            if [ ! -e $S_FP_LOCAL ]; then
                if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                    echo ""
                    echo "The "
                    echo ""
                    echo "    $S_FP_LOCAL "
                    echo ""
                    echo "is missing."
                    echo "GUID=='8cff9f45-3322-4167-a62b-f1c230b0bae7'"
                    echo ""
                fi
            fi
        fi
    fi # SB_OK_TO_CREATE_LINK === "t"
} # func_mmmv_userspace_distro_t1_create_link_2_central_rc_folder_if_local_rc_missing_t1

#--------------------------------------------------------------------------
S_FP_RCFILE_USERSPECIFIC="$HOME/.vimrc"
S_FP_RCFILE_SHARED="$MMMV_USERSPACE_DISTRO_T1_HOME/mmmv/etc/_vimrc"
func_mmmv_userspace_distro_t1_create_link_2_central_rc_file_if_local_rc_missing_t1 \
  "$S_FP_RCFILE_USERSPECIFIC" \
  "$S_FP_RCFILE_SHARED"

S_FP_RCFILE_USERSPECIFIC="$HOME/.octaverc"
S_FP_RCFILE_SHARED="$MMMV_USERSPACE_DISTRO_T1_HOME/mmmv/etc/_octaverc"
func_mmmv_userspace_distro_t1_create_link_2_central_rc_file_if_local_rc_missing_t1 \
  "$S_FP_RCFILE_USERSPECIFIC" \
  "$S_FP_RCFILE_SHARED"

S_FP_RCFILE_USERSPECIFIC="$HOME/.Xdefaults"
S_FP_RCFILE_SHARED="$MMMV_USERSPACE_DISTRO_T1_HOME/mmmv/etc/_Xdefaults"
func_mmmv_userspace_distro_t1_create_link_2_central_rc_file_if_local_rc_missing_t1 \
  "$S_FP_RCFILE_USERSPECIFIC" \
  "$S_FP_RCFILE_SHARED"

S_FP_RCFILE_USERSPECIFIC="$HOME/.inputrc"
S_FP_RCFILE_SHARED="$MMMV_USERSPACE_DISTRO_T1_HOME/mmmv/etc/_inputrc"
func_mmmv_userspace_distro_t1_create_link_2_central_rc_file_if_local_rc_missing_t1 \
  "$S_FP_RCFILE_USERSPECIFIC" \
  "$S_FP_RCFILE_SHARED"

#--------------------------------------------------------------------------
S_FP_FONTS_HOME="$HOME/.fonts"
S_FP_FONTS_CENTRAL="$MMMV_USERSPACE_DISTRO_T1_HOME/mmmv/etc/_fonts"
#--------
SB_S_FP_FONTS_HOME_EXISTS_BEFORE_SYMLINK_CREATION_ATTEMPT="f"
if [ -e "$S_FP_FONTS_HOME" ]; then
    if [ -d "$S_FP_FONTS_HOME" ]; then
        SB_S_FP_FONTS_HOME_EXISTS_BEFORE_SYMLINK_CREATION_ATTEMPT="t"
    else
        # Outputs an error message.
        func_mmmv_verify_that_the_folder_exists_but_do_not_exit_t1 \
            "$S_FP_FONTS_HOME" "1be1a363-7ab3-437e-862e-f1c230b0bae7" \
            "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT"
    fi
fi
#--------
func_mmmv_userspace_distro_t1_create_link_2_central_rc_folder_if_local_rc_missing_t1 \
  "$S_FP_FONTS_HOME" \
  "$S_FP_FONTS_CENTRAL"
#--------
if [ "$SB_S_FP_FONTS_HOME_EXISTS_BEFORE_SYMLINK_CREATION_ATTEMPT" == "f" ]; then
    if [ -e "$S_FP_FONTS_HOME" ]; then
        if [ -d "$S_FP_FONTS_HOME" ]; then
            if [ "$SB_FCCACHE_EXISTS_ON_PATH" == "t" ]; then
                if [ "$SB_OPERATINGSYSTEM_LINUX" == "t" ]; then
                    # https://www.techrepublic.com/blog/linux-and-open-source/how-do-i-install-and-use-fonts-in-linux/
                    # archival copy: https://archive.vn/UgphK
                    $S_FP_NICE -n 15 fc-cache -f -v
                    # Related Bash alias: mmmv_admin_refresh_fonts_cache_t1
                fi
            fi
        else
            # Outputs an error message.
            func_mmmv_verify_that_the_folder_exists_but_do_not_exit_t1 \
                "$S_FP_FONTS_HOME" "1b5af5a1-bdb3-47e0-be1d-f1c230b0bae7" \
                "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT"
        fi
    fi
fi
#--------------------------------------------------------------------------
func_mmmv_wait_and_sync_t1 # Just to be sure.
#--------------------------------------------------------------------------
S_FP_0="$HOME/m_local/etc/_bashrc_optional_extra_01"
if [ -e "$S_FP_0" ]; then
    if [ ! -d "$S_FP_0" ]; then
        func_mmmv_userspace_distro_t1_specific_Bash_file_inclusion_t1 "$S_FP_0"
    else
        # The
        func_mmmv_verify_that_the_file_exists_but_do_not_exit_t1 \
            "$S_FP_0" "55b71681-05ee-4fd0-a14d-f1c230b0bae7" \
            "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT"
        # is here for outputting an error message.
    fi
fi
S_FP_0="$HOME/m_local/etc/_bashrc_optional_extra_01.bash"
if [ -e "$S_FP_0" ]; then
    if [ ! -d "$S_FP_0" ]; then
        func_mmmv_userspace_distro_t1_specific_Bash_file_inclusion_t1 "$S_FP_0"
    else
        # The
        func_mmmv_verify_that_the_file_exists_but_do_not_exit_t1 \
            "$S_FP_0" "830593c1-514d-44d5-a32d-f1c230b0bae7" \
            "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT"
        # is here for outputting an error message.
    fi
fi
#--------------------------------------------------------------------------
S_FP_0="$HOME/.avfs/home"
if [ "$SB_MOUNTAVFS_EXISTS_ON_PATH" == "t" ]; then
    if [ ! -e "$S_FP_0" ]; then
        nice -n 2 mountavfs -o allow_other
    fi
fi
#--------------------------------------------------------------------------
# This has to be at the very end, because the actions can depend on, what
# is available on PATH and what configuration files and folders have been
# created by the _bashrc_optional_extra_01(.bash). For example, there is
# no point of crating a cache folder of a program that is not available on
# PATH. Another reason for it to be at the very end is that some default
# configurations files might depend on the environment variable
# MMMV_USERSPACE_DISTRO_T1_SI_N_OF_COMPILATION_THREADS_T1
S_FP_0="$S_FP_DIR/subparts/mmmv_userspace_distro_t1_specific/common_bashrc_optional_creation_of_cache_folders_and_default_configuration_files.bash"
func_mmmv_userspace_distro_t1_specific_Bash_file_inclusion_t1 "$S_FP_0"
#--------------------------------------------------------------------------
# The
if [ "$MMMV_USERSPACE_DISTRO_T1_FP_RAM_PARTITION_64K" == "" ]; then
    # has to be after the inclusion of the various other parts
    # of this Bash file, because the MMMV_USERSPACE_DISTRO_T1_FP_RAM_PARTITION_64K
    # might be declared at the $HOME/m_local/etc/.... or /home/mmmv/m_local/etc/...
    #----------------------------------------------------------------------
    if [ "$SB_OPERATINGSYSTEM_LINUX_WSL" == "f" ]; then
        if [ "$MMMV_USERSPACE_DISTRO_T1_SB_DEBUG" == "t" ]; then
            if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                #--------------------------------------------------------------
                echo ""
                echo -e "You may want to create a RAM partition and put its mounting folder"
                echo -e "path to the environment variable named"
                echo -e ""
                echo -e "\e[33m    MMMV_USERSPACE_DISTRO_T1_FP_RAM_PARTITION_64K \e[39m"
                echo -e ""
                echo -e "because then some scripts can create temporary files to that RAM"
                echo -e "partition in stead of creating them to some non-RAM-storage device,"
                echo -e "The goal is to avoid wearing the non-RAM storage device. An added"
                echo -e "benefit of using a RAM partition for temporary files in stead of"
                echo -e "storing them at a non-RAM storage device is a reduction of IO of the"
                echo -e "non-RAM storage device."
                echo "GUID=='1ba4b434-380b-4315-8e1b-f1c230b0bae7'"
                echo ""
                #--------------------------------------------------------------
            fi
        fi
    fi
    unset MMMV_USERSPACE_DISTRO_T1_FP_RAM_PARTITION_64K # just to be consistent, not that needed here
    #----------------------------------------------------------------------
else
    #----------------------------------------------------------------------
    if [ ! -e "$MMMV_USERSPACE_DISTRO_T1_FP_RAM_PARTITION_64K" ]; then
        #------------------------------------------------------------------
        if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
            echo -e "\e[31m"
            echo -e "Environment variable MMMV_USERSPACE_DISTRO_T1_FP_RAM_PARTITION_64K "
            if [ -h "$MMMV_USERSPACE_DISTRO_T1_FP_RAM_PARTITION_64K" ]; then
                echo -e "points to a broken symlink\e[39m. "
            else
                echo -e "points to a nonexistent folder\e[39m. "
            fi
            echo -e "Undeclaring the MMMV_USERSPACE_DISTRO_T1_FP_RAM_PARTITION_64K ."
            echo "GUID=='06e3494f-1324-474c-839b-f1c230b0bae7'"
            echo ""
        fi
        unset MMMV_USERSPACE_DISTRO_T1_FP_RAM_PARTITION_64K
        #------------------------------------------------------------------
    else
        #------------------------------------------------------------------
        if [ ! -d "$MMMV_USERSPACE_DISTRO_T1_FP_RAM_PARTITION_64K" ]; then
            if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                echo -e "\e[31m"
                echo -e "Environment variable MMMV_USERSPACE_DISTRO_T1_FP_RAM_PARTITION_64K "
                if [ -h "$MMMV_USERSPACE_DISTRO_T1_FP_RAM_PARTITION_64K" ]; then
                     echo -e "points to a symlink to a file\e[39m, but "
                else
                     echo -e "points to a file\e[39m, but "
                fi
                echo -e "a folder or a symlink to a folder is expected."
                echo -e "Undeclaring the MMMV_USERSPACE_DISTRO_T1_FP_RAM_PARTITION_64K ."
                echo "GUID=='26677a15-8e55-4cb7-823b-f1c230b0bae7'"
                echo ""
            fi
            unset MMMV_USERSPACE_DISTRO_T1_FP_RAM_PARTITION_64K # at the end to avoid deleting before symlink test.
        fi
        #------------------------------------------------------------------
    fi
    #----------------------------------------------------------------------
fi
#--------------------------------------------------------------------------
Z_PATH="$Z_PATH:$PATH" # to take into account the possible
                       # Z_PATH and PATH changes at the
                       # _bashrc_optional_extra_01.bash and
                       # _bashrc_optional_extra_01 .
                       # TODO: remove duplicate paths from the Z_PATH value
                       # while retaining the leftmost instance of the path-string.
# The
func_mmmv_userspace_distro_t1_include_optional_bashrc_supbpart_that_is_host_specific \
    "f" # "t" -> "_pre_program_availability_checks"
        # "f" -> "post_program_availability_checks"
# might add something to PATH and MANPATH and other variables like that.
Z_PATH="$Z_PATH:$PATH" # to take into account the possible
export PATH="$Z_PATH"
#--------------------------------------------------------------------------
S_FUNCTION_OUTPUT_0=""
func_mmmv_userspace_distro_t1_try_to_remove_duplicate_paths_and_put_paths_to_home_folder_or_its_subfolders_to_front_t1(){
    # There is no guarantee that any changes are done, because the command
    # line programs that are required for the changes MIGHT not be at PATH.
    # If changes are done, then the precedence of paths is:
    #
    #     /home/Some_NONmmmv_user/whatever:/home/mmmv/whatever:/NONhome/whatever"
    #
    local S_PATH_OR_MANPATH_OR_ALIKE="$1"
    S_FUNCTION_OUTPUT_0="$S_PATH_OR_MANPATH_OR_ALIKE"  # by default there are no changes
    #----------------------------------------------------------------------
    local SB_PROGRAMS_AVAILABLE="f"
    if [ "$SB_TR_EXISTS_ON_PATH" == "t" ]; then
        if [ "$SB_GREP_EXISTS_ON_PATH" == "t" ]; then
            if [ "$SB_SORT_EXISTS_ON_PATH" == "t" ]; then
                if [ "$SB_UNIQ_EXISTS_ON_PATH" == "t" ]; then
                    if [ "$SB_PRINTF_EXISTS_ON_PATH" == "t" ]; then
                        if [ "$SB_GSED_EXISTS_ON_PATH" == "t" ]; then
                            SB_PROGRAMS_AVAILABLE="t"
                        fi
                    fi
                fi
            fi
        fi
    fi
    #----------------------------------------------------------------------
    local S_0=""
    local S_1=""
    local S_2=""
    local S_3=""
    local S_4=""
    local S_5=""
    local S_6=""
    local SB_RUN_NEXT_STEP="t"
    if [ "$SB_PROGRAMS_AVAILABLE" == "t" ]; then
        #------------------------------------------------------------------
        if [ "$SB_RUN_NEXT_STEP" == "t" ]; then
            #--------------------------------------------------------------
            S_0="`printf \"\$S_PATH_OR_MANPATH_OR_ALIKE\" | \
                tr ':' '\\n' | \
                sort | \
                uniq | \
                gsed -e 's/^[[:blank:]]*\$//g' | \
                gsed -e '/^[[:blank:]]*\$/d' | \
                tr '\\n' ':' | \
                gsed -e 's/[:]\\+\$//g' `"
            if [ "$?" != "0" ]; then
                SB_RUN_NEXT_STEP="f"
                if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                    echo ""
                    echo -e "\e[31mCode at the $HOME/.bashrc subpart that outputs this message is flawed.\e[39m"
                    echo "GUID=='ab15af1b-e11b-41b6-b45b-f1c230b0bae7'"
                    echo ""
                fi
            fi
            #--------------------------------------------------------------
        fi
        #------------------------------------------------------------------
        if [ "$SB_RUN_NEXT_STEP" == "t" ]; then
            #--------------------------------------------------------------
            S_1="`printf \"\$S_0\" | \
                tr ':' '\\n' | \
                grep -E '^[/]home[/]' | \
                tr '\\n' ':' | \
                gsed -e 's/[:]\\+\$//g' `"
            if [ "$?" != "0" ]; then
                SB_RUN_NEXT_STEP="f"
                if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                    echo ""
                    echo -e "\e[31mCode at the $HOME/.bashrc subpart that outputs this message is flawed.\e[39m"
                    echo "GUID=='369db953-9bf1-4cda-ba5b-f1c230b0bae7'"
                    echo ""
                fi
            fi
            #--------------------------------------------------------------
        fi
        #------------------------------------------------------------------
        if [ "$SB_RUN_NEXT_STEP" == "t" ]; then
            #--------------------------------------------------------------
            S_2="`printf \"\$S_0\" | \
                tr ':' '\\n' | \
                grep -v -E '^[/]home[/]' | \
                tr '\\n' ':' | \
                gsed -e 's/[:]\\+\$//g' `"
            if [ "$?" != "0" ]; then
                SB_RUN_NEXT_STEP="f"
                if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                    echo ""
                    echo -e "\e[31mCode at the $HOME/.bashrc subpart that outputs this message is flawed.\e[39m"
                    echo "GUID=='598f1851-9ef2-492d-8e5b-f1c230b0bae7'"
                    echo ""
                fi
            fi
            #--------------------------------------------------------------
        fi
        #------------------------------------------------------------------
        if [ "$SB_RUN_NEXT_STEP" == "t" ]; then
            #--------------------------------------------------------------
            S_3="`printf \"\$S_1\" | \
                tr ':' '\\n' | \
                grep -E '^[/]home[/]mmmv[/]' | \
                tr '\\n' ':' | \
                gsed -e 's/[:]\\+\$//g' `"
            if [ "$?" != "0" ]; then
                SB_RUN_NEXT_STEP="f"
                if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                    echo ""
                    echo -e "\e[31mCode at the $HOME/.bashrc subpart that outputs this message is flawed.\e[39m"
                    echo "GUID=='d17b23ce-e607-43ee-872b-f1c230b0bae7'"
                    echo ""
                fi
            fi
            #--------------------------------------------------------------
        fi
        #------------------------------------------------------------------
        if [ "$SB_RUN_NEXT_STEP" == "t" ]; then
            #--------------------------------------------------------------
            S_4="`printf \"\$S_1\" | \
                tr ':' '\\n' | \
                grep -v -E '^[/]home[/]mmmv[/]' | \
                tr '\\n' ':' | \
                gsed -e 's/[:]\\+\$//g' `"
            if [ "$?" != "0" ]; then
                SB_RUN_NEXT_STEP="f"
                if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                    echo ""
                    echo -e "\e[31mCode at the $HOME/.bashrc subpart that outputs this message is flawed.\e[39m"
                    echo "GUID=='e2bd6305-ed91-4291-971b-f1c230b0bae7'"
                    echo ""
                fi
            fi
            #--------------------------------------------------------------
        fi
        #------------------------------------------------------------------
        if [ "$SB_RUN_NEXT_STEP" == "t" ]; then
            # /home/Some_NONmmmv_user/whatever:/home/mmmv/whatever:/NONhome/whatever"
            S_0=":"
            S_5=""
            if [ "$S_4" != "" ]; then
                S_5="$S_4"
            fi
            if [ "$S_3" != "" ]; then
                if [ "$S_5" == "" ]; then
                    S_6="$S_3"
                else
                    S_6="$S_5$S_0$S_3"
                fi
                S_5="$S_6"
            fi
            if [ "$S_2" != "" ]; then
                if [ "$S_5" == "" ]; then
                    S_6="$S_2"
                else
                    S_6="$S_5$S_0$S_2"
                fi
                S_5="$S_6"
            fi
            if [ "$S_5" != "" ]; then
                S_FUNCTION_OUTPUT_0="$S_5"
            fi
        fi
        #------------------------------------------------------------------
    fi
    #----------------------------------------------------------------------
} # func_mmmv_userspace_distro_t1_try_to_remove_duplicate_paths_and_put_paths_to_home_folder_or_its_subfolders_to_front_t1
func_mmmv_userspace_distro_t1_try_to_remove_duplicate_paths_and_put_paths_to_home_folder_or_its_subfolders_to_front_t1 "$PATH"
if [ "$S_FUNCTION_OUTPUT_0" != "" ]; then
    export PATH="$S_FUNCTION_OUTPUT_0"
fi
func_mmmv_userspace_distro_t1_try_to_remove_duplicate_paths_and_put_paths_to_home_folder_or_its_subfolders_to_front_t1 "$MANPATH"
if [ "$S_FUNCTION_OUTPUT_0" != "" ]; then
    export MANPATH="$S_FUNCTION_OUTPUT_0"
fi
func_mmmv_userspace_distro_t1_try_to_remove_duplicate_paths_and_put_paths_to_home_folder_or_its_subfolders_to_front_t1 "$LD_LIBRARY_PATH"
if [ "$S_FUNCTION_OUTPUT_0" != "" ]; then
    export LD_LIBRARY_PATH="$S_FUNCTION_OUTPUT_0"
fi
func_mmmv_userspace_distro_t1_try_to_remove_duplicate_paths_and_put_paths_to_home_folder_or_its_subfolders_to_front_t1 "$CPLUS_INCLUDE_PATH"
if [ "$S_FUNCTION_OUTPUT_0" != "" ]; then
    export CPLUS_INCLUDE_PATH="$S_FUNCTION_OUTPUT_0"
fi
func_mmmv_userspace_distro_t1_try_to_remove_duplicate_paths_and_put_paths_to_home_folder_or_its_subfolders_to_front_t1 "$C_INCLUDE_PATH"
if [ "$S_FUNCTION_OUTPUT_0" != "" ]; then
    export C_INCLUDE_PATH="$S_FUNCTION_OUTPUT_0"
fi
#--------------------------------------------------------------------------
if [ "`which mcfly 2> /dev/null`" != "" ]; then
    unset MCFLY_HISTORY
    #unset TMPDIR
fi
#--------------------------------------------------------------------------
export MMMV_MANPATH_0="$MANPATH"
alias mmmv_ui_set_MANPATH_0="export MANPATH=\"$MMMV_MANPATH_0\""
#----------------------------------------
export MMMV_LD_LIBRARY_PATH_0="export LD_LIBRARY_PATH=\"$LD_LIBRARY_PATH\""
export CPLUS_INCLUDE_PATH_0="export CPLUS_INCLUDE_PATH=\"$CPLUS_INCLUDE_PATH\""
export C_INCLUDE_PATH_0="export C_INCLUDE_PATH=\"$C_INCLUDE_PATH\""
#----------------------------------------
export MMMV_PATH_0="$PATH"
alias mmmv_ui_set_PATH_0="export PATH=\"$MMMV_PATH_0\""
alias mmmv_ui_reset_PATH_MANPATH_LD_LIBRARY_PATH_CPLUS_INCLUDE_PATH_C_INCLUDE_PATH="export PATH=\"$MMMV_PATH_0\" ; export MANPATH=\"$MMMV_MANPATH_0\" ; export LD_LIBRARY_PATH=\"$MMMV_LD_LIBRARY_PATH_0\" ; export CPLUS_INCLUDE_PATH=\"$CPLUS_INCLUDE_PATH_0\" ; export C_INCLUDE_PATH=\"$C_INCLUDE_PATH_0\" ; "
#--------------------------------------------------------------------------
func_mmmv_wait_and_sync_t1 # Just to be sure.
#--------------------------------------------------------------------------
export SB_MMMV_USERSPACE_DISTRO_T1_FIRST_SESSION="f" # domain: {"","f","t"}
                                                     # default: "" -> "t"
#--------------------------------------------------------------------------
if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
    #echo "~/.bashrc execution complete." # might be printed after error messages.
    echo "common_bashrc_main.bash execution complete." # might be printed after error messages.
    #echo "✓" # might be printed after error messages.
fi
#==========================================================================
