#!/usr/bin/env bash
#==========================================================================
# Initial author of this file: Martin.Vahi@softf1.com
# This file is in public domain.
#
# The following line is a spdx.org license label line:
# SPDX-License-Identifier: 0BSD
#==========================================================================
S_FP_DIR_TMP_0="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
if [ "$MMMV_USERSPACE_DISTRO_T1_HOME" == "" ]; then
    MMMV_USERSPACE_DISTRO_T1_HOME="`cd $S_FP_DIR_TMP_0/../../../../../; pwd`"
fi
#--------------------------------------------------------------------------
if [ "$MMMV_USERSPACE_DISTRO_T1_BASHRC_PREFIX_LOAD_MODE_T1" != "mode_ok_to_load" ]; then
    S_ERR_CODE="1"
    echo ""
    echo "This script is expected to be a sub-part of the "
    #--------------------
    echo "$MMMV_USERSPACE_DISTRO_T1_HOME/mmmv/etc/common_bashrc/common_bashrc_main.bash"
    #--------------------
    if [ "$MMMV_USERSPACE_DISTRO_T1_BASHRC_PREFIX_LOAD_MODE_T1" != "" ]; then
        echo ""
        echo "    MMMV_USERSPACE_DISTRO_T1_BASHRC_PREFIX_LOAD_MODE_T1==$MMMV_USERSPACE_DISTRO_T1_BASHRC_PREFIX_LOAD_MODE_T1"
        echo ""
    fi
    echo -e "\e[31mExiting with an error code $S_ERR_CODE . \e[39m"
    echo "GUID=='4e80a3f0-a091-4ab5-8276-118301f0cae7'"
    echo ""
    exit $S_ERR_CODE # exit with an error
fi
#==========================================================================

func_mmmv_userspace_distro_t1_create_Nyxt_web_browser_config_file_if_Nyxt_is_installed_from_Flathub_t1(){
    #----------------------------------------------------------------------
    # It is OK for the
    local S_FP_0="$HOME/.var/app/engineer.atlas.Nyxt/config"
    # to be missing. It exists if the Nyxt web browser
    #     https://nyxt.atlas.engineer/
    #     https://github.com/atlas-engineer/nyxt/
    # has been installed from Flathub.
    local S_FP_1="$S_FP_0/nyxt"
    local S_FP_2="$S_FP_1/config.lisp"
    local SB_ERR_S_FP_2="f" # domain: {"t","f"}
    local S_FP_3="$HOME/m_local/etc"
    local S_FP_4="$S_FP_3/Nyxt_web_browser_config.lisp" # optionally present
    #----------------------------------------------------------------------
    if [ -e "$S_FP_4" ]; then
        if [ ! -d "$S_FP_4" ]; then
            #--------------------------------------------------------------
            if [ -e "$S_FP_0" ]; then # OK to be missing if Nyxt has not been installed from Flathub
                if [ -d "$S_FP_0" ]; then # if exists, then must be a folder
                    #------------------------------------------------------
                    if [ ! -e "$S_FP_1" ]; then
                        if [ ! -h "$S_FP_1" ]; then
                            #----------------------------------------------
                            mkdir -p $S_FP_1
                            if [ "$?" == "0" ]; then
                                func_mmmv_wait_and_sync_t1
                            else
                                if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                                    echo ""
                                    echo -e "\e[31mFailed to create\e[39m a folder with a path of"
                                    echo "    $S_FP_1"
                                    echo "It is OK for it to be missing, but it is supposed to"
                                    echo "be a parent folder of an optional "
                                    echo "    $S_FP_2"
                                    echo "GUID=='e3810936-8c8f-4881-a276-118301f0cae7'"
                                    echo ""
                                fi
                            fi
                            #----------------------------------------------
                        else
                            if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                                echo ""
                                echo "The "
                                echo "    $S_FP_1"
                                echo -e "\e[31mis a broken symlink\e[39m."
                                echo "It is OK for it to be missing, but if it is"
                                echo "a broken symlink, then probably something went wrong."
                                echo "GUID=='14f3761b-8a63-45be-8476-118301f0cae7'"
                                echo ""
                            fi
                        fi
                    fi
                    #------------------------------------------------------
                    if [ -e "$S_FP_1" ]; then
                        if [ -d "$S_FP_1" ]; then
                            #----------------------------------------------
                            if [ ! -e "$S_FP_2" ]; then
                                if [ ! -h "$S_FP_2" ]; then
                                    #--------------------------------------
                                    ln -s $S_FP_4 $S_FP_2
                                    if [ "$?" == "0" ]; then
                                        func_mmmv_wait_and_sync_t1
                                    else
                                        SB_ERR_S_FP_2="t"
                                        if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                                            echo ""
                                            echo -e "\e[31mFailed to create symlink\e[39m"
                                            echo "    $S_FP_2 "
                                            echo "The target of the symlink:"
                                            echo "    $S_FP_4 "
                                            echo "GUID=='7e2331d6-efaf-4c87-b276-118301f0cae7'"
                                            echo ""
                                        fi
                                    fi
                                    #--------------------------------------
                                fi
                            fi
                            #----------------------------------------------
                        fi
                    fi
                    #------------------------------------------------------
                else
                    if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                        func_mmmv_verify_that_the_folder_exists_but_do_not_exit_t1 "$S_FP_0" \
                            "65b1f526-c39b-4561-8276-118301f0cae7"
                    fi
                fi
            fi
            #--------------------------------------------------------------
        else # the S_FP_4  exists, but it is a folder or a symlink to a folder
            # It is     OK for the S_FP_4 to be missing, but
            # it is NOT OK for the S_FP_4 to be a folder or a broken symlink.
            if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                func_mmmv_verify_that_the_file_exists_but_do_not_exit_t1 "$S_FP_4" \
                    "fd5c5b1f-125f-4834-8276-118301f0cae7"
            fi
        fi
    else # the S_FP_4  does not exist or it is a broken symlink
        if [ -h $S_FP_4 ]; then
            # It is     OK for the S_FP_4 to be missing, but
            # it is NOT OK for the S_FP_4 to be a folder or a broken symlink.
            if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                func_mmmv_verify_that_the_file_exists_but_do_not_exit_t1 "$S_FP_4" \
                    "12862d35-1d57-425a-8276-118301f0cae7"
            fi
        else
            #--------------------------------------------------------------
            if [ -e "$S_FP_0" ]; then
                if [ -d "$S_FP_0" ]; then
                    #------------------------------------------------------
                    if [ -e "$S_FP_3" ]; then
                        if [ -d "$S_FP_3" ]; then
                            alias mmmv_admin_create_Nyxt_config_t1="if [ -e $S_FP_4 ]; then echo \"The \" ; echo \"    $S_FP_4 \" ; echo -e \"\\e[31malready exists\\e[39m. Not overwriting it.\" ; else echo '' > $S_FP_4 ; if [ \"\$?\" == \"0\" ]; then echo -e \"\\e[32mCreated \\e[39m\" ; else echo -e \"\\e[31mFailed to create\\e[39m\" ; fi ; echo \"    $S_FP_4\" ; echo \"\" ; sync ; fi "
                        fi
                    fi
                    #------------------------------------------------------
                fi
            fi
            #--------------------------------------------------------------
        fi
    fi
    #----------------------------------------------------------------------
    if [ "$SB_ERR_S_FP_2" == "f" ]; then
        if [ ! -e "$S_FP_2" ]; then
            if [ -h "$S_FP_2" ]; then # a broken symlink
                #------------------------------------------------------
                if [ "$SB_DISPLAY_VERIFICATION_FAILURE_MESSAGE_DEFAULT" == "t" ]; then
                    func_mmmv_verify_that_the_file_exists_but_do_not_exit_t1 "$S_FP_2" \
                        "71c5d582-9d8b-4484-8976-118301f0cae7"
                fi
                #------------------------------------------------------
            fi
        fi
    fi
    #----------------------------------------------------------------------
} # func_mmmv_userspace_distro_t1_create_Nyxt_web_browser_config_file_if_Nyxt_is_installed_from_Flathub_t1

#--------------------------------------------------------------------------
if [ "$SB_FLATPAK_EXISTS_ON_PATH" == "t" ]; then
    #----------------------------------------------------------------------
    if [ "$SB_NYXT_EXISTS_ON_PATH" == "t" ]; then
        func_mmmv_userspace_distro_t1_create_Nyxt_web_browser_config_file_if_Nyxt_is_installed_from_Flathub_t1
    fi
    #----------------------------------------------------------------------
fi
#==========================================================================
# S_VERSION_OF_THIS_FILE="a3a7a224-7c08-4a93-8376-118301f0cae7"
#==========================================================================
