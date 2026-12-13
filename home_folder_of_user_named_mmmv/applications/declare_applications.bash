#!/usr/bin/env bash
#==========================================================================
# Initial author of this file: Martin.Vahi@softf1.com
# This file is in public domain.
#
# The following line is a spdx.org license label line:
# SPDX-License-Identifier: 0BSD
#==========================================================================
S_FP_DIR_TMP_0="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
S_FN_SCRIPTFILE_TMP_0="`basename ${BASH_SOURCE[0]}`"
if [ "$MMMV_USERSPACE_DISTRO_T1_HOME" == "" ]; then
    MMMV_USERSPACE_DISTRO_T1_HOME="`cd $S_FP_DIR_TMP_0/../; pwd`/mmmv_userspace_distro_t1"
fi
#--------------------------------------------------------------------------

if [ "$MMMV_USERSPACE_DISTRO_T1_BASHRC_PREFIX_LOAD_MODE_T1" != "mode_ok_to_load" ]; then
    S_ERR_CODE="1"
    echo ""
    echo "This script is expected to be a sub-part of the "
    #--------------------
    #echo "/home/mmmv/mmmv_userspace_distro_t1/mmmv/etc/common_bashrc/common_bashrc_main.bash"
    echo "$MMMV_USERSPACE_DISTRO_T1_HOME/mmmv/etc/common_bashrc/common_bashrc_main.bash"
    #--------------------
    if [ "$MMMV_USERSPACE_DISTRO_T1_BASHRC_PREFIX_LOAD_MODE_T1" != "" ]; then
        echo ""
        echo "    MMMV_USERSPACE_DISTRO_T1_BASHRC_PREFIX_LOAD_MODE_T1==$MMMV_USERSPACE_DISTRO_T1_BASHRC_PREFIX_LOAD_MODE_T1"
        echo ""
    fi
    echo -e "\e[31mExiting with an error code $S_ERR_CODE\e[39m ."
    echo "GUID=='100b0224-3ea5-4a1e-aa37-213321d0cae7'"
    echo ""
    exit $S_ERR_CODE # exit with an error
fi
#--------------------------------------------------------------------------
SB_APPLICATION_DECLARATION_SCRIPT_CUSTOMISED="t"
func_first_use_warning(){
    echo ""
    echo ""
    echo -e "\e[33mPlease customise this script\e[39m, the "
    echo ""
    echo -e "\e[33m    $S_FP_DIR_TMP_0/$S_FN_SCRIPTFILE_TMP_0\e[39m"
    echo ""
    echo "so that it matches Your setup. This message has been "
    echo "displayed from Bash code that resides near the following GUID:"
    echo "GUID=='410f5b10-be03-4f20-8537-213321d0cae7'"
    echo "Thank You."
    echo ""
    SB_APPLICATION_DECLARATION_SCRIPT_CUSTOMISED="f"
    # "exit 1" must not be here, because
    # an exit clause would end the login session.
} # func_first_use_warning
#func_first_use_warning # Please outcomment this line after
                       # the customisations have been made. Thank You.
#--------------------------------------------------------------------------
func_declare_OpenJ9_alias_t1(){
    #----------------------------------------
    local MMMV_OPENJ9_HOME="$1"
    local S_ALIAS_NAME="$2"
    #----------------------------------------
    local MMMV_OPENJ9_LD_LIBRARY_PATH="$MMMV_OPENJ9_HOME/lib:$MMMV_OPENJ9_HOME/lib/server:$MMMV_OPENJ9_HOME/lib/j9vm:$MMMV_OPENJ9_HOME/lib/default"
    local S_TMP_0="mmmv/etc/common_bashrc/subparts/mmmv_userspace_distro_t1_specific/common_bashrc_Java_related_OpenJ9.bash"
    local S_FP_OPENJ9_CONFIG="/home/mmmv/mmmv_userspace_distro_t1/$S_TMP_0"
    if [ "$MMMV_USERSPACE_DISTRO_T1_HOME" != "" ]; then
        S_FP_OPENJ9_CONFIG="$MMMV_USERSPACE_DISTRO_T1_HOME/$S_TMP_0"
    fi
    #----------------------------------------
    func_mmmv_verify_that_the_folder_exists_but_do_not_exit_t1 \
        "$MMMV_OPENJ9_HOME" "38cecf1a-9317-47f8-a137-213321d0cae7" \
        "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        #----------------------------------------
        func_mmmv_verify_that_the_file_exists_but_do_not_exit_t1 \
            "$S_FP_OPENJ9_CONFIG" "518fe422-7448-4fbe-9237-213321d0cae7" \
            "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT"
        if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
            #alias mmmv_ui_add2PATH_Java_OpenJ9_2_envs_t1="export JAVA_HOME=\"$MMMV_OPENJ9_HOME\" ; export PATH=\"$MMMV_OPENJ9_HOME/bin:\$PATH\" ; export MANPATH=\"$MMMV_OPENJ9_HOME/man:\$MANPATH\" ; export LD_LIBRARY_PATH=\"$MMMV_OPENJ9_LD_LIBRARY_PATH:\$LD_LIBRARY_PATH\" ; source \"$S_FP_OPENJ9_CONFIG\" ; "
            S_TMP_0="alias $S_ALIAS_NAME=\"export JAVA_HOME=\\\"$MMMV_OPENJ9_HOME\\\" ; export PATH=\\\"$MMMV_OPENJ9_HOME/bin:\\\$PATH\\\" ; export MANPATH=\\\"$MMMV_OPENJ9_HOME/man:\\\$MANPATH\\\" ; export LD_LIBRARY_PATH=\\\"$MMMV_OPENJ9_LD_LIBRARY_PATH:\\\$LD_LIBRARY_PATH\\\" ; source \\\"$S_FP_OPENJ9_CONFIG\\\" ; \""
            eval ${S_TMP_0}
        fi
        #----------------------------------------
    fi
    #----------------------------------------
} # func_declare_OpenJ9_alias

#--------------------------------------------------------------------------

# Does not throw. Returns the test result as the value of SB_VERIFICATION_FAILED in_set{"t","f"}
func_test_GNU_Core_Utilities_operating_system_distribution_version_and_buildable_version_match(){
    local S_EXPECTED_STRING_AT_LSDASHDASHVERSION_OUTPUT="$1" # ls --version | grep 'the expected string'
    #----------------------------------------------------------------------
    SB_VERIFICATION_FAILED="f"
    #----------------------------------------------------------------------
    if [ "$S_EXPECTED_STRING_AT_LSDASHDASHVERSION_OUTPUT" == "" ]; then
        SB_VERIFICATION_FAILED="t"
        # A value that consists of only spaces and tabulation
        # charactersh should also be illegal, but that check
        # would clutter this script.
        echo ""
        echo -e "\e[31mThis Bash script is flawed \e[39m."
        echo "GUID=='f26e3e99-f718-4b76-9537-213321d0cae7'"
        echo ""
    fi
    #----------------------------------------------------------------------
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        #------------------------------------------------------------------
        # According to 2026_08_09 version of mistral.ai
        # mistral-large-latest chatbot different Linux, BSD, Solaris
        # distributions, including the Windows Subsystem for Linux, may
        # have the program "ls" at one of the following paths:
        #
        #     /bin/ls
        #     /data/data/com.termux/files/usr/bin/ls
        #     /run/current-system/profile/bin/ls
        #     /run/current-system/sw/bin/ls
        #     /usr/bin/ls
        #     /usr/gnu/bin/ls
        #     /usr/local/bin/ls
        #     /usr/ucb/ls
        #     /usr/xpg4/bin/ls
        #
        # The "which ls" is not usable here, because the PATH might have
        # been modified so that the "which ls" does not give the path
        # that the operating system distribution originally used for the "ls".
        local S_FP_LS_DISTRO="/tmp/not_yet_initialized"
        # The conditions of the fallowing nested if-clauses try to catch the
        # most frequently used cases first.
        S_FP_LS_DISTRO="/usr/bin/ls"
        if [ "`which $S_FP_LS_DISTRO 2> /dev/null`" == "" ]; then
            S_FP_LS_DISTRO="/bin/ls"
            if [ "`which $S_FP_LS_DISTRO 2> /dev/null`" == "" ]; then
                S_FP_LS_DISTRO="/usr/local/bin/ls"
                if [ "`which $S_FP_LS_DISTRO 2> /dev/null`" == "" ]; then
                    S_FP_LS_DISTRO="/usr/gnu/bin/ls"
                    if [ "`which $S_FP_LS_DISTRO 2> /dev/null`" == "" ]; then
                        S_FP_LS_DISTRO="/usr/ucb/ls"
                        if [ "`which $S_FP_LS_DISTRO 2> /dev/null`" == "" ]; then
                            S_FP_LS_DISTRO="/run/current-system/sw/bin/ls"
                            if [ "`which $S_FP_LS_DISTRO 2> /dev/null`" == "" ]; then
                                S_FP_LS_DISTRO="/run/current-system/profile/bin/ls"
                                if [ "`which $S_FP_LS_DISTRO 2> /dev/null`" == "" ]; then
                                    S_FP_LS_DISTRO="/usr/xpg4/bin/ls"
                                    if [ "`which $S_FP_LS_DISTRO 2> /dev/null`" == "" ]; then
                                        S_FP_LS_DISTRO="/data/data/com.termux/files/usr/bin/ls"
                                        if [ "`which $S_FP_LS_DISTRO 2> /dev/null`" == "" ]; then
                                            #------------------------------
                                            SB_VERIFICATION_FAILED="t"
                                            echo -e "\e[31m"
                                            echo -e "Failed to find the path of the "
                                            echo -e "operating system distribution binary \"ls\".\e[39m The "
                                            echo ""
                                            echo "    \`which ls\`==\"`which ls`\""
                                            echo ""
                                            echo -e "but this script requires a full path of"
                                            echo -e "the \"ls\" that is not derived from the"
                                            echo -e "value of the PATH environment variable."
                                            echo "GUID=='7da8696e-4576-4625-b537-213321d0cae7'"
                                            echo ""
                                            #------------------------------
                                        fi
                                    fi
                                fi
                            fi
                        fi
                    fi
                fi
            fi
        fi
        #------------------------------------------------------------------
    fi
    #----------------------------------------------------------------------
    local S_LS_DISTRO=""
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        S_LS_DISTRO="` ls --version | grep \"$S_EXPECTED_STRING_AT_LSDASHDASHVERSION_OUTPUT\" `"
        # echo "S_LS_DISTRO==[$S_LS_DISTRO]"
        if [ "$S_LS_DISTRO" == "" ]; then
            #------------------------------
            SB_VERIFICATION_FAILED="t"
            echo ""
            echo -e "GNU Core Utilities depend on Linux kernel and therefore the"
            echo -e "version of GNU Core Utilities that can be compiled/built/used"
            echo -e "depends on the version of Linux kernel that runs the build"
            echo -e "computer. As the only reason for recompiling GNU Core"
            echo -e "Utilities is to be able to use CPU specific binaries, it"
            echo -e "is highly recommended to compile/build the same version of"
            echo -e "GNU Core Utilities that got installed by default as part of"
            echo -e "operating system distribution. As of 2026_08_09 the home page"
            echo -e "of GNU Core Utilities is:"
            echo -e ""
            echo -e "    https://www.gnu.org/software/coreutils/"
            echo -e "    https://ftp.gnu.org/gnu/coreutils/"
            echo -e ""
            echo -e "GUID=='5c68edb4-096a-4333-9137-213321d0cae7'"
            echo ""
            #------------------------------
        fi
    fi
    #----------------------------------------------------------------------
    if [ "$SB_VERIFICATION_FAILED" != "t" ]; then
        if [ "$SB_VERIFICATION_FAILED" != "f" ]; then
            #--------------------------------------------------------------
            SB_VERIFICATION_FAILED="t"
            echo ""
            echo -e "\e[31mThe code of this Bash function is flawed.\e[39m."
            echo "GUID=='5aaa7a63-9394-491b-8837-213321d0cae7'"
            echo ""
            #--------------------------------------------------------------
        fi
    fi
    #----------------------------------------------------------------------
} # func_test_GNU_Core_Utilities_operating_system_distribution_version_and_buildable_version_match

#--------------------------------------------------------------------------

func_mmmv_userspace_distro_t1_declare_applications_bash_GNU_Core_Utilities_v_9_1(){
    S_TMP_0="$S_FP_APPLICATIONS/GNU_Core_Utilities_id_est_coreutils/v_9_1"
    func_test_GNU_Core_Utilities_operating_system_distribution_version_and_buildable_version_match \
        "ls (GNU coreutils) 9.1"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
            "$S_TMP_0" "643e3532-f34f-4812-b137-213321d0cae7"
    fi
} # func_mmmv_userspace_distro_t1_declare_applications_bash_GNU_Core_Utilities_v_9_1

func_mmmv_userspace_distro_t1_declare_applications_bash_GNU_Core_Utilities_v_9_4(){
    S_TMP_0="$S_FP_APPLICATIONS/GNU_Core_Utilities_id_est_coreutils/v_9_4"
    func_test_GNU_Core_Utilities_operating_system_distribution_version_and_buildable_version_match \
        "ls (GNU coreutils) 9.4"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
            "$S_TMP_0" "349183a4-ee2d-4ad2-8237-213321d0cae7"
    fi
} # func_mmmv_userspace_distro_t1_declare_applications_bash_GNU_Core_Utilities_v_9_4

#--------------------------------------------------------------------------
if [ "$SB_APPLICATION_DECLARATION_SCRIPT_CUSTOMISED" == "t" ]; then
#--------------------------------------------------------------------------
    S_FP_APPLICATIONS="$S_FP_DIR_TMP_0"
    #----------------------------------------------------------------------
    export M2="$S_FP_APPLICATIONS/Maven/v_3_6_3" # ..../bin/mvn depends on sh
    if [ "$SB_SH_EXISTS_ON_PATH" == "t" ]; then # TODO: eliminate the if-clause by updating the function below
        SB_MAVEN_EXISTS_ON_PATH="f"
        func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
            "$M2" "b34f0c33-ca08-4d0e-8237-213321d0cae7"
        if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
            SB_MAVEN_EXISTS_ON_PATH="t"
            alias mmmv_admin_mvn_download_plugin_org_apache_maven_plugins="nice -n 5 mvn dependency:get -DrepoUrl=mvnrepository.com/artifact/org.apache.maven.plugins "
        fi
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/Ruby/v_x_x_x_in_use"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "c8d0f616-568a-492a-b237-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_RUBY_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    #S_TMP_0="$S_FP_APPLICATIONS/rhash/v_1_4_2"
    S_TMP_0="$S_FP_APPLICATIONS/rhash/v_1_4_4"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "4c381939-5286-4c6d-9137-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_RHASH_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/xxHash/v_0_8_3"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "3900e0a2-e7a0-4dc4-8537-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_XXHASH_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/Par_text_formatter/v_1_53_0"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "f4157c48-3897-464e-8427-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_PAR_TEXT_FORMATTER_EXISTS_ON_PATH="t"
        export PARINIT="rTbgqR B=.,?_A_a Q=_s>|" # from the par man page
    fi
    #----------------------------------------------------------------------
    #S_TMP_0="$S_FP_APPLICATIONS/glimpse_search_engine/v_4_18_6"
    S_TMP_0="$S_FP_APPLICATIONS/glimpse_search_engine/v_4_18_6_modification_01"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "b3adba14-da1c-4804-9127-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_GLIMPSE_EXISTS_ON_PATH="t"
        SB_GLIMPSEINDEX_EXISTS_ON_PATH="t"
        SB_AGREP_EXISTS_ON_PATH="t"
        export MANPATH="$S_TMP_0/man:$MANPATH" # needed due to nonconventional path
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/libtool_GNU/v_2_4_6"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "329a3f30-342c-48c9-9127-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_LIBTOOL_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    # GNU Core Utilities depend on Linux Kernel version, so only the version
    # that comes with the operating system distribution by default should be
    # used, but custom-compiling them is an efficiency/speed hack anyway, so if
    # its build script fails for whatever reason, for example, if some of GNU
    # Core Utilities tests fail, which are run by the build script, then it's
    # recommended to just not bother custom-compiling them. The binaries that
    # come with operating system distribution work just fine.
    # func_mmmv_userspace_distro_t1_declare_applications_bash_GNU_Core_Utilities_v_9_1
    # func_mmmv_userspace_distro_t1_declare_applications_bash_GNU_Core_Utilities_v_9_4
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/Fossil/v_2_19"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "a7ecea38-90ca-433c-9527-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_FOSSIL_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/geomyidae_Gopher_server/v2025_05_10"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "49202d0a-6a69-4ba2-a327-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_GEOMYIDAE_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/GNU_grep/v_3_11"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "eb65ba59-234d-4e70-a327-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_GREP_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/Silver_Searcher_text_search_program/v2025_09_28_Debian_branch"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "15d4afa2-8852-4831-b627-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_AG_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/Zettair_search_engine/v_0_9_4_09_03_modified_by_MV_01"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "d5120c39-09f8-4553-b227-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_ZET_EXISTS_ON_PATH="t"
        SB_ZET_CAT_EXISTS_ON_PATH="t"
        SB_ZET_IMPACTIFY_EXISTS_ON_PATH="t"
        SB_ZET_TREC_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/GNU_sed/v_4_9"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "8a61e347-bdff-4c93-8527-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_SED_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/jq_JSON_processing_tool/v2026_07_19"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "371d26fe-784b-463d-b327-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_JQ_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    #S_TMP_0="$S_FP_APPLICATIONS/DilloPlus_web_browser/v2024_12_18_DilloPlus"
    S_TMP_0="$S_FP_APPLICATIONS/DilloPlus_web_browser/v2024_12_18_DilloPlus_tweaked_1"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "c41dd487-aed4-4943-b227-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_DILLOPLUS_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/MotionProject_security_camera_software/v_4_6_0_1"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "9824561e-af35-4290-a527-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_MOTIONPROJECT_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/DoubleCommander_file_manager/v_1_1_22"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "35e5d85b-3af8-4751-a827-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_DOUBLECOMMANDER_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/Inkscape/v_1_3"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "9457ba9a-7551-4ece-be27-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_INKSCAPE_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/NeoMutt_email_client/v2025_01_13"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "563a3743-f3c5-4a05-b127-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_NEOMUTT_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/GNU_M4/v_1_4_20"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "02343a3d-5cfa-42ea-a427-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_M4_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/GNU_Make/v_4_4_1"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "3aebf45f-1a36-400e-8227-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_MAKE_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    # S_TMP_0="$S_FP_APPLICATIONS/ParaSail/parasail_release_9_3/install"
    # func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
    #     "$S_TMP_0" "c26a341d-e492-4c43-a227-213321d0cae7"
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/mmmv_hardwarethreadcount_t1"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "b78ed521-902c-419a-8427-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
       SB_MMMV_HARDWARETHREADCOUNT_T1_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/mmmv_CPUoperationwaster_t1"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "7d56aa1f-c2e5-4353-8427-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
       SB_MMMV_CPUOPERATIONWASTER_T1_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/CMake/v_3_25_1"
    S_TMP_1="$S_FP_APPLICATIONS/CMake/v_4_4_3"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_1" "fbbff420-e34f-4f6e-9127-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        #-------------------------------
        SB_CMAKE_EXISTS_ON_PATH="t"
        #-------------------------------
        # CMake version 4.4.3 is not backwards compatible with
        # CMake version 3.x.x, but some software has CMake Makefile
        # analogues only for the version 3.x.x or earlier.
        if [ -e "$S_TMP_0" ]; then
            if [ -d "$S_TMP_0" ]; then
                alias mmmv_ui_add2PATH_CMake_v_3_25_1="export PATH=\"$S_TMP_0/bin:\$PATH\"; export MANPATH=\"$S_TMP_0/share/man:\$MANPATH\" "
            fi
        fi
        #-------------------------------
    else
        #-------------------------------
        func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
            "$S_TMP_0" "11be9ae2-32b4-4d60-a327-213321d0cae7"
        if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
            SB_CMAKE_EXISTS_ON_PATH="t"
        fi
        #-------------------------------
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/AutoGen/v_5_18_16"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "aa46e422-00c7-40ad-9527-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_AUTOGEN_EXISTS_ON_PATH="t"
        #alias mmmv_ui_add2PATH_AutoGen_v_5_18_16="export PATH=\"$S_TMP_0/bin:\$PATH\"; export MANPATH=\"$S_TMP_0/share/man:\$MANPATH\" "
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/Ninja_build_system/v_1_13_1"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "55925d9f-f3c1-4946-b407-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_NINJA_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/DRAKON/v2014_08_04_DRAKON"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "530250a5-eadb-4f78-b507-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_DRAKON_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/Graphviz/v_13_1_0"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "1e4ce43a-8905-4527-8307-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_GRAPHVIZ_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    #S_TMP_0="$S_FP_APPLICATIONS/Doxygen/v_1_14_0"
    S_TMP_0="$S_FP_APPLICATIONS/Doxygen/v_1_18_0"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "2c7d6f4c-a911-4d45-a407-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_DOXYGEN_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/KreativeKorp_Hexcellent_hex_editor/KreativeKorp_Hexcellent_v_1_0_1"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "2988193f-7e99-4f3b-8207-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_KREATIVEKORPHEXCELLENT_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/Lapce_code_editor/v_0_4_6"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "29cc1916-0cd7-4663-9407-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_LAPCECODEEDITOR_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/KreativeKorp_PowerPaint/2024_12_20_downloaded_KreativeKorp_PowerPaint/src_and_bytecode_compiled_with_OpenJ9_JVM_Java8"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "56db9642-9336-46c2-b507-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_KREATIVEKORPPOWERPAINT_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/Logisim/v_2_7_1"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "5e7cfc25-aad7-4630-8407-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_LOGISIM_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/JAVA_gnuplot_GUI/precompiled_with_OpenJ9_Java8"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "7bc89a51-e239-4cce-9507-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_JAVAGNUPLOTGUI_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/QBE_compiler_backend/v_1_2"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "3e9fad38-5409-496d-a307-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_QBE_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/scdoc/v2025_12_15"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "10c5ef31-52a4-4f0e-8107-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_SCDOC_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/tiv/v2023_12_07"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "e89b2f10-1226-4f9f-b507-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_TIV_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/neofetch/v2021_12_10"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "2dcb05e1-6970-4472-8b07-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_NEOFETCH_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/rsync_file_copier/v_3_2_8"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "62d27752-b1bf-4ca3-8207-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_RSYNC_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/Brother_scanner_utility_brscan/v_0_2_4_4"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "04de2296-f084-4fe1-bb07-213321d0cae7"
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/par2_file_corruption_mitigator/v2023_05_31"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "1ddb43e2-24fd-49b5-a407-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_PAR2_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/redupe_file_corruption_mitigator/v2024_08_12_redupe"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "539f9a5e-c619-4285-8407-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_REDUPE_EXISTS_ON_PATH="t"
        export LD_LIBRARY_PATH="$S_TMP_0/lib:$LD_LIBRARY_PATH"
        export CPLUS_INCLUDE_PATH="$S_TMP_0/include:$CPLUS_INCLUDE_PATH"
        S_TMP_1="nice -n 17 "
        alias mmmv_redupe_05="$S_TMP_1 redupe -o  5 "
        alias mmmv_redupe_10="$S_TMP_1 redupe -o 10 "
        alias mmmv_redupe_15="$S_TMP_1 redupe -o 15 "
        alias mmmv_redupe_20="$S_TMP_1 redupe -o 20 "
        alias mmmv_redupe_25="$S_TMP_1 redupe -o 25 "
        alias mmmv_redupe_30="$S_TMP_1 redupe -o 30 "
        alias mmmv_redupe_35="$S_TMP_1 redupe -o 35 "
        alias mmmv_redupe_40="$S_TMP_1 redupe -o 40 "
        alias mmmv_redupe_45="$S_TMP_1 redupe -o 45 "
        alias mmmv_redupe_50="$S_TMP_1 redupe -o 50 "
        alias mmmv_redupe_55="$S_TMP_1 redupe -o 55 "
        alias mmmv_redupe_60="$S_TMP_1 redupe -o 60 "
        alias mmmv_redupe_65="$S_TMP_1 redupe -o 65 "
        alias mmmv_redupe_70="$S_TMP_1 redupe -o 70 "
        alias mmmv_redupe_75="$S_TMP_1 redupe -o 75 "
        alias mmmv_redupe_80="$S_TMP_1 redupe -o 80 "
        alias mmmv_redupe_85="$S_TMP_1 redupe -o 85 "
        alias mmmv_redupe_90="$S_TMP_1 redupe -o 90 "
        alias mmmv_redupe_95="$S_TMP_1 redupe -o 95 "
    fi
    #----------------------------------------------------------------------
    #S_TMP_0="$S_FP_APPLICATIONS/ffmpeg/v_2026_01_10_frugal"
    S_TMP_0="$S_FP_APPLICATIONS/ffmpeg/v_2026_01_10_ample"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "683f151b-9975-4d0d-9107-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_FFMPEG_EXISTS_ON_PATH="t"
        export LD_LIBRARY_PATH="$S_TMP_0/lib:$LD_LIBRARY_PATH"
        export CPLUS_INCLUDE_PATH="$S_TMP_0/include:$CPLUS_INCLUDE_PATH"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/sc-im_spreadsheet_program/v_0_8_4"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "44719d95-9ad9-4a7a-a307-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_SCIMSPREADSHEETPROGRAM_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/calcurse_calendar/v_4_8_2"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "d228fe10-19bc-4bc9-a207-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_CALCURSE_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/static-web-server_net/v_2_24_1"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "92cab056-2e86-46a8-9307-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_STATICWEBSERVERNET_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/Tor/v_0_4_8_15"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "b3901a55-4951-434b-8507-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_TOR_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/ncdu/v_1_19"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "c3932bd0-315a-409a-9607-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_NCDU_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/REDUCE_Computer_Algebra_System/v_svn6547"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "88453f59-d79b-4fef-a307-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_REDUCE_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    #S_TMP_0="$S_FP_APPLICATIONS/Vim/v_8_1"
    S_TMP_0="$S_FP_APPLICATIONS/Vim/2024_06_22_cloned_v_9_1_512"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "0550635a-5c63-4292-a107-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_VIM_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    #S_TMP_0="$S_FP_APPLICATIONS/Geany/v_2_0"
    S_TMP_0="$S_FP_APPLICATIONS/Geany/v_2_1_0"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "571d8620-8b0a-4327-9507-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_GEANY_EXISTS_ON_PATH="t"
        export LD_LIBRARY_PATH="$S_TMP_0/lib:$LD_LIBRARY_PATH"
        export CPATH="$S_TMP_0/include:$CPATH"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/GNU_Wget/v_1_21"      # wget  from 2020_12_31
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "d9a6621f-4c39-4ca7-a207-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_WGET_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/GNU_Wget/v_2_1_0" # wget2 from 2023_08_31
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "1acc7475-e6fe-4878-9407-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_WGET2_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/Xdialog/v_2_3_1"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "cee6773d-68c0-4b48-a5f6-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_XDIALOG_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/lrzsz_BBS_X_Y_Z_Modem_file_upload_software/v_0_12_20"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "847d4b56-6286-43a4-81f6-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_LRZSZBBSXYZMODEMFILEUPLOADSOFTWARE_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/Worker_file_manager/v_5_1_0"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "5c6a467b-f413-4ef7-81f6-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_WORKERFILEMANAGER_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/nnn_file_manager/v_5_0"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "f877274f-7d80-47e4-a2f6-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_NNNFILEMANAGER_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    #S_TMP_0="$S_FP_APPLICATIONS/lib_openssl/v_3_1_4"
    #func_mmmv_add_lib_2_LD_LIBRARY_PATH_and_include_2_CPATH_t1 \
    #    "$S_TMP_0" "123e4d4b-feae-4584-9bf6-213321d0cae7"
    #if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
    #    SB_LIBOPENSSL_EXISTS_ON_PATH="t"
    #fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/lib_popt/v_1_19"
    func_mmmv_add_lib_2_LD_LIBRARY_PATH_and_include_2_CPATH_t1 \
        "$S_TMP_0" "f350513e-2aec-46c2-84f6-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_LIBPOPT_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/lib_NetCDF_C/v_4_10_0"
    func_mmmv_add_lib_2_LD_LIBRARY_PATH_and_include_2_CPATH_t1 \
        "$S_TMP_0" "1df44f45-dd01-41dd-84f6-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_LIBNETCDFC_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/lib_jemalloc/v_5_3_0"
    func_mmmv_add_lib_2_LD_LIBRARY_PATH_and_include_2_CPATH_t1 \
        "$S_TMP_0" "199b5e04-6831-491f-89f6-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_LIBJEMALLOC_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/FOX_Toolkit/v_1_7_84"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "1fa11cd2-7f9d-42fc-81f6-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_FOXTOOLKIT_EXISTS_ON_PATH="t"
        export LD_LIBRARY_PATH="$S_TMP_0/lib:$LD_LIBRARY_PATH"
        export CPLUS_INCLUDE_PATH="$S_TMP_0/include:$CPLUS_INCLUDE_PATH"
    fi
    #----------------------------------------------------------------------
    MMMV_OPENJ9_HOME_JAVA8="$S_FP_APPLICATIONS/Java/jdk8u312-b07"
    if [ -e "$MMMV_OPENJ9_HOME_JAVA8" ]; then
        func_declare_OpenJ9_alias_t1 \
          "$MMMV_OPENJ9_HOME_JAVA8" \
          "mmmv_ui_add2PATH_Java_OpenJ9_Java8"
    fi
    MMMV_OPENJ9_HOME_JAVA17="$S_FP_APPLICATIONS/Java/jdk-17.0.1+12"
    if [ -e "$MMMV_OPENJ9_HOME_JAVA17" ]; then
        func_declare_OpenJ9_alias_t1 \
            "$MMMV_OPENJ9_HOME_JAVA17" \
            "mmmv_ui_add2PATH_Java_OpenJ9_Java17"
    fi
    MMMV_OPENJ9_HOME_JAVA26="$S_FP_APPLICATIONS/Java/jdk-26.0.2.10"
    if [ -e "$MMMV_OPENJ9_HOME_JAVA26" ]; then
        func_declare_OpenJ9_alias_t1 \
            "$MMMV_OPENJ9_HOME_JAVA26" \
            "mmmv_ui_add2PATH_Java_OpenJ9_Java26"
    fi
    #----------------------------------------------------------------------
    S_TMP_0="$S_FP_APPLICATIONS/Java/Eclipse_Java_Development_Tools_Language_Server_v_1_62_0"
    func_mmmv_add_bin_2_Z_PATH_and_optionally_share_man_2_MANPATH_t1 \
        "$S_TMP_0" "bdcbf733-581e-43d2-b1f6-213321d0cae7"
    if [ "$SB_VERIFICATION_FAILED" == "f" ]; then
        SB_JDTLS_EXISTS_ON_PATH="t"
    fi
    #----------------------------------------------------------------------
else
    if [ "$SB_APPLICATION_DECLARATION_SCRIPT_CUSTOMISED" != "f" ]; then
        echo ""
        echo -e "\e[31mThis script is flawed.\e[39m"
        echo "SB_APPLICATION_DECLARATION_SCRIPT_CUSTOMISED == \"$SB_APPLICATION_DECLARATION_SCRIPT_CUSTOMISED\""
        echo "GUID=='ccfaba3b-e290-4c2d-9337-213321d0cae7'"
        echo ""
        # "exit 1" must not be here, because
        # an exit clause would end the login session.
    fi
fi # SB_APPLICATION_DECLARATION_SCRIPT_CUSTOMISED == "t"
#--------------------------------------------------------------------------
S_FP_0="`cd $MMMV_USERSPACE_DISTRO_T1_HOME/../ ; pwd `/applications/doc_incomplete_dependence_graph"
if [ -e "$S_FP_0" ]; then
    if [ -d "$S_FP_0" ]; then
        #------------------------------------------------------------------
        S_FP_1="$S_FP_0/graph.jpeg"
        if [ -e "$S_FP_1" ]; then
            if [ ! -d "$S_FP_1" ]; then
                if [ "$SB_VIEWNIOR_EXISTS_ON_PATH" == "" ]; then
                    SB_VIEWNIOR_EXISTS_ON_PATH="f"
                    if [ "`which viewnior 2> /dev/null`" != "" ]; then
                        SB_VIEWNIOR_EXISTS_ON_PATH="t"
                    fi
                fi
                if [ "$SB_VIEWNIOR_EXISTS_ON_PATH" == "t" ]; then
                    alias mmmv_devel_mmmv_userspace_distro_t1_display_partial_dependence_graph_t1="nice -n 5 viewnior --fullscreen $S_FP_1 ; "
                fi
            else
                # if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                #     echo ""
                #     echo "The "
                #     echo ""
                #     echo "    $S_FP_1"
                #     echo ""
                #     echo -e "\e[31mis a folder\e[39m, but a file is expected."
                #     echo "GUID=='20ba4e61-ac55-4b4a-8737-213321d0cae7'"
                #     echo ""
                # fi
                func_mmmv_verify_that_the_file_exists_but_do_not_exit_t1 \
                    "$S_FP_1" "10f4f512-3b69-4438-81f6-213321d0cae7" \
                    "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT"
            fi
        else
            # It's OK for the file to be totally missing.
            if [ -h "$S_FP_1" ]; then # a broken symlink
                # if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                #     echo ""
                #     echo "The "
                #     echo ""
                #     echo "    $S_FP_1"
                #     echo ""
                #     echo -e "\e[31mis a broken symlink\e[39m, but a file is expected."
                #     echo "GUID=='2ec6d411-b42b-4560-a737-213321d0cae7'"
                #     echo ""
                # fi
                func_mmmv_verify_that_the_file_exists_but_do_not_exit_t1 \
                    "$S_FP_1" "2d40b514-f64a-4cfb-95f6-213321d0cae7" \
                    "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT"
            fi
            #--------------------------------------------------------------
        fi
    else
        func_mmmv_verify_that_the_folder_exists_but_do_not_exit_t1 \
            "$S_FP_0" "e20f3a2b-3850-4fb5-b2f6-213321d0cae7" \
            "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT"
    fi
fi
#==========================================================================
# S_VERSION_OF_THIS_FILE="79388a24-fb1f-4ab1-94f6-213321d0cae7"
#==========================================================================
