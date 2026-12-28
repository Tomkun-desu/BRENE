#!/bin/bash
# shellcheck disable=SC2154
MODDIR=${0%/*}
KSU_BIN=/data/adb/ksud
KSU_MODULES_DIR=/data/adb/modules
SUSFS_BIN=/data/adb/ksu/bin/susfs
PERSISTENT_DIR=/data/adb/brene
mkdir -p "${PERSISTENT_DIR}" "${PERSISTENT_DIR}/fake_files"
DEST_BIN_DIR=/data/adb/ksu/bin
CUSTOM_ROM_NAMES="lineage|infinity|evolution|crdroid|mistos|axion|pixelos|rising|lunaris|halcyon|havoc|alphadroid|bliss|calyx|derpfest|graphene|lmodroid|lumine|matrixx|clover|yaap|aospa"

# Load utils
[[ -e "${MODDIR}/utils.sh" ]] && source "${MODDIR}/utils.sh"
# Load config (allowlist parser; never source untrusted file)
# POSIX sh compatible (BusyBox ash, mksh, bash, dash) - KernelSU runs boot
# scripts in BusyBox ash, so no bashisms here (no [[, no printf -v, no ${v:1:-1}).
if [ -e "${PERSISTENT_DIR}/config.sh" ]; then
  while IFS='=' read -r k v || [ -n "$k" ]; do
    # Strip CR (handle CRLF-edited files)
    k=$(printf '%s' "$k" | tr -d '\r')
    v=$(printf '%s' "$v" | tr -d '\r')
    # Trim spaces around the pair: a hand-edited "key = value" line must not be
    # dropped by the allowlist below (it strips anything outside [A-Za-z0-9_]).
    k=${k#"${k%%[![:space:]]*}"}; k=${k%"${k##*[![:space:]]}"}
    v=${v#"${v%%[![:space:]]*}"}; v=${v%"${v##*[![:space:]]}"}
    # Strip one pair of surrounding single or double quotes
    case "$v" in
      \'*\'|\"*\")
        v=${v#?}
        v=${v%?}
        ;;
    esac
    # Allowlist: key must be config_ + [A-Za-z0-9_] only
    case "$k" in
      config_*) ;;
      *) continue ;;
    esac
    case "$k" in
      *[!A-Za-z0-9_]* ) continue ;;
    esac
    # shellcheck disable=SC2034 # config_* values are consumed across module scripts
    # Assign without eval (safe in BusyBox ash, dash, mksh, bash):
    # a plain quoted 'name="$v"' assignment does no word splitting or
    # globbing and never re-executes the value, so '$(...)', backticks
    # and ';' inside $v stay inert. The key is already allowlisted to
    # config_[A-Za-z0-9_]; dispatch on the name explicitly so that no
    # dynamic variable name (and no eval) is needed. When adding a new
    # config_ key, extend this list.
    case "$k" in
      config_brene_logs) config_brene_logs="$v" ;;
      config_custom_uname_kernel_release) config_custom_uname_kernel_release="$v" ;;
      config_custom_uname_kernel_version) config_custom_uname_kernel_version="$v" ;;
      config_custom_spoof_uname) config_custom_spoof_uname="$v" ;;
      config_developer_options) config_developer_options="$v" ;;
      config_disable_child_process_restrictions) config_disable_child_process_restrictions="$v" ;;
      config_enable_avc_log_spoofing) config_enable_avc_log_spoofing="$v" ;;
      config_enable_log) config_enable_log="$v" ;;
      config_expose_sus_paths_to_root_allowed_apps) config_expose_sus_paths_to_root_allowed_apps="$v" ;;
      config_fix_data_local_tmp_inconsistencies) config_fix_data_local_tmp_inconsistencies="$v" ;;
      config_hide_addon_d) config_hide_addon_d="$v" ;;
      config_hide_custom_recovery) config_hide_custom_recovery="$v" ;;
      config_hide_custom_rom_paths) config_hide_custom_rom_paths="$v" ;;
      config_hide_custom_rom_paths_2) config_hide_custom_rom_paths_2="$v" ;;
      config_hide_framework_res_apk) config_hide_framework_res_apk="$v" ;;
      config_hide_gapps) config_hide_gapps="$v" ;;
      config_hide_oem_unlocking_toggle) config_hide_oem_unlocking_toggle="$v" ;;
      config_hide_vector_injection) config_hide_vector_injection="$v" ;;
      config_hide_all_apps_with_uid_10000_and_above) config_hide_all_apps_with_uid_10000_and_above="$v" ;;
      config_hide_injections) config_hide_injections="$v" ;;
      config_hide_ksu_directories) config_hide_ksu_directories="$v" ;;
      config_hide_third_party_apps) config_hide_third_party_apps="$v" ;;
      config_hide_lineage_strings) config_hide_lineage_strings="$v" ;;
      config_hide_sus_mnts_for_non_su_procs) config_hide_sus_mnts_for_non_su_procs="$v" ;;
      config_hide_suspicious_pty) config_hide_suspicious_pty="$v" ;;
      config_kernel_umount) config_kernel_umount="$v" ;;
      config_paths_hiding__data_local_tmp) config_paths_hiding__data_local_tmp="$v" ;;
      config_paths_hiding__non_standard_sdcard) config_paths_hiding__non_standard_sdcard="$v" ;;
      config_paths_hiding__non_standard_sdcard_android) config_paths_hiding__non_standard_sdcard_android="$v" ;;
      config_paths_hiding__sdcard_android_data_media_obb) config_paths_hiding__sdcard_android_data_media_obb="$v" ;;
      config_paths_hiding__user_ca_certs) config_paths_hiding__user_ca_certs="$v" ;;
      config_pif_props) config_pif_props="$v" ;;
      config_rom_props) config_rom_props="$v" ;;
      config_saturation) config_saturation="$v" ;;
      config_selinux_hide) config_selinux_hide="$v" ;;
      config_show_refresh_rate) config_show_refresh_rate="$v" ;;
      config_shrink_buffer_size) config_shrink_buffer_size="$v" ;;
      config_spoof_cmdline_or_bootconfig) config_spoof_cmdline_or_bootconfig="$v" ;;
      config_spoof_date_properties) config_spoof_date_properties="$v" ;;
      config_spoof_fingerprint_properties) config_spoof_fingerprint_properties="$v" ;;
      config_spoof_hosts) config_spoof_hosts="$v" ;;
      config_spoof_libstagefright) config_spoof_libstagefright="$v" ;;
      config_spoof_os_patch_level_property) config_spoof_os_patch_level_property="$v" ;;
      config_spoof_os_security_patch_level_property) config_spoof_os_security_patch_level_property="$v" ;;
      config_spoof_system_properties) config_spoof_system_properties="$v" ;;
      config_spoof_utc_properties) config_spoof_utc_properties="$v" ;;
      config_spoof_vendor_security_patch_level_property) config_spoof_vendor_security_patch_level_property="$v" ;;
      config_su_compat) config_su_compat="$v" ;;
      config_umount_suspicious_mounts) config_umount_suspicious_mounts="$v" ;;
      config_spoof_uname) config_spoof_uname="$v" ;;
      config_usb_debugging) config_usb_debugging="$v" ;;
      config_spoof_verified_boot_hash) config_spoof_verified_boot_hash="$v" ;;
      config_wireless_debugging) config_wireless_debugging="$v" ;;
      *) continue ;; # unknown config_ key: ignore
    esac
  done < "${PERSISTENT_DIR}/config.sh"
fi

until [[ -e "/storage/emulated/0/Android" ]]; do sleep 1; done

# Spoof Android System Properties
if [[ "${config_spoof_system_properties}" == "1" ]]; then
   brene_spoof_system_properties || true

   # Set after vold has settled so the encrypted transition still reaches
   # vendor init triggers (upstream fix).
   if_prop_exits_resetprop_n "ro.crypto.state" "encrypted"
fi
# Spoof Fingerprint Properties
if [[ "${config_spoof_fingerprint_properties}" == "1" ]]; then
   brene_spoof_fingerprint_props || true
fi
# Spoof UTC Properties
if [[ "${config_spoof_utc_properties}" == "1" ]]; then
   brene_spoof_utc_props || true
fi
# Spoof Date Properties
if [[ "${config_spoof_date_properties}" == "1" ]]; then
   brene_spoof_date_props || true
fi
# Spoof OS Security Patch Level Property
if [[ "${config_spoof_os_security_patch_level_property}" == "1" ]]; then
   brene_spoof_os_security_patch_props || true
fi
# Spoof Vendor Security Patch Level Property
if [[ "${config_spoof_vendor_security_patch_level_property}" == "1" ]]; then
   brene_spoof_vendor_security_patch_props || true
fi

# Fingerprint tail re-check: the spoofed fingerprint is final by now. It rides
# on the Spoof System Properties toggle instead of a key of its own.
if [[ "${config_spoof_system_properties}" == "1" ]]; then
   brene_align_fingerprint_tail "Build Props Spoofing (late recheck)" || true
fi


# Helper: wait until DIR shows at least one entry (dent existence alone is not
# enough — FUSE/vold can create the mountpoint before readdir returns entries).
# Bounded only; never blocks boot. rc=0 when non-empty, 1 on timeout.
brene_wait_for_nonempty_listing() {
	local _bwf_dir="$1" _bwf_max="${2:-15}" _bwf_n=0 _bwf_cnt
	while [[ "${_bwf_n}" -lt "${_bwf_max}" ]]; do
		_bwf_cnt=$(ls -1 "${_bwf_dir}" 2>/dev/null | wc -l)
		[[ "${_bwf_cnt}" -gt 0 ]] && return 0
		sleep 2; _bwf_n=$((_bwf_n + 1))
	done
	return 1
}

# brene_is_excluded_from <file> <name>: rc=0 when <name> matches a pattern in <file>.
# Blank lines and # comments are ignored; shell wildcards are allowed.
brene_is_excluded_from() {
	[ -f "$1" ] || return 1
	local _ex_target="$2" _ex_line
	while IFS= read -r _ex_line || [ -n "$_ex_line" ]; do
		_ex_line=${_ex_line%$'\r'}
		[[ -z "${_ex_line// /}" || "${_ex_line// /}" == "#"* ]] && continue
		# shellcheck disable=SC2254 # intentional glob match
		case "${_ex_target}" in
			${_ex_line}) return 0 ;;
		esac
	done < "$1"
	return 1
}

## Remove the '..5.u.S' leftover ##
## THe reason why this sus file is created is because users have grant the MANAGE_EXTERNAL_STORAGE permission for the apps that detecting sus files in /sdcard, or in /sdcard/Android/data where the apps are exploiting the unicode bugs to create files arbitrary.
## susfs redirects the sus path to a supposed not-existing path named '..5.u.S', and this is the only way to settle the cross check of returned errno from various syscalls, but one disadvantage is that if the path itself can be written/created by the app (MANAGE_EXTERNAL_STORAGE granted), then it is futile to hide it, but at least here we automatically delete them on each boot.
## The best practise is to revoke MANAGE_EXTERNAL_STORAGE permission for all third party apps.
# [ -e "/sdcard/..5.u.S" ] && rm -rf "/sdcard/..5.u.S"
# [ -e "/sdcard/Android/data/..5.u.S" ] && rm -rf "/sdcard/Android/data/..5.u.S"
# [ -e "/sdcard/Android/media/..5.u.S" ] && rm -rf "/sdcard/Android/media/..5.u.S"

# Remove "..5.u.S"
TARGET="..5.u.S"
TARGET1="/sdcard/${TARGET}"
TARGET2="/sdcard/Android/data/${TARGET}"
TARGET3="/sdcard/Android/media/${TARGET}"
TARGET4="/sdcard/Android/obb/${TARGET}"
for t in "${TARGET1}" "${TARGET2}" "${TARGET3}" "${TARGET4}"; do
	if [[ -L "$t" ]]; then rm -f -- "$t"; continue; fi
	rm -rf -- "$t"
done
pgrep -x inotifyd >/dev/null 2>&1 || inotifyd "${MODDIR}/inotify.sh" /sdcard:n &

# Hide KernelSU directories
if [[ "${config_hide_ksu_directories}" == "1" ]]; then
	sh "${MODDIR}/remove_ksu_directory.sh"
	inotifyd "${MODDIR}/remove_ksu_directory.sh" /storage/emulated/0/Android/data:n &
	inotifyd "${MODDIR}/remove_ksu_directory.sh" /storage/emulated/0/Android/media:n &
	inotifyd "${MODDIR}/remove_ksu_directory.sh" /storage/emulated/0/Android/obb:n &
fi

# Remove suspicious directories in /sdcard/Android/[data | media | obb]
if [[ -e "${PERSISTENT_DIR}/remove_sus_dir_sdcard_android_data_media_obb.txt" ]]; then
	sh "${MODDIR}/remove_sus_dir.sh"
	inotifyd "${MODDIR}/remove_sus_dir.sh" /storage/emulated/0/Android/data:n &
	inotifyd "${MODDIR}/remove_sus_dir.sh" /storage/emulated/0/Android/media:n &
	inotifyd "${MODDIR}/remove_sus_dir.sh" /storage/emulated/0/Android/obb:n &
fi

## For paths that are frequently modified, we can add them via 'add_sus_path_loop' ##
## Be reminded that without HMA's vold app data enabled, added sus_paths are still vulnerable to zwc exploit, so in this case users also have to add its underlying path as well ##

# Suspicious Paths Hiding

# Non-standard /sdcard
__brene_hide_nonstandard_sdcard_once() {
	local _hide_n=0 _keep_n=0 _seen=0
	local pass i x _name _lname
	local standard_paths
	if [[ -z "$(resetprop ro.miui.ui.version.name)" ]]; then
		standard_paths="Alarms Android Audiobooks DCIM Documents Download Movies Music Notifications Pictures Podcasts Recordings Ringtones"
	else
		standard_paths="Alarms Android Audiobooks DCIM Documents Download Movies Music Notifications Pictures Podcasts Recordings Ringtones MIUI"
	fi

	# POSIX nullglob emulation inside function scope (set -- is local to functions):
	# an unmatched glob stays literal, so detect and drop it.
	set -- /sdcard/*
	if [ "$#" -eq 1 ] && [ ! -e "$1" ]; then set --; fi
	_seen=$#
	for i in "$@"; do
		if [ ! -e "${i}" ]; then
			[ "${config_brene_logs}" = "1" ] && brene_log "[skip] vanished/denied: ${i}"
			continue
		fi
		pass=0
		for x in ${standard_paths}; do
			if [[ "/sdcard/${x}" == "${i}" ]]; then
				pass=1
				break
			fi
		done

		[[ "${pass}" == "1" ]] && continue

		brene_is_excluded_from "${PERSISTENT_DIR}/hide_non_standard_sdcard_paths_exceptions.txt" "$(basename "${i}")" && continue

		# Hiding a whole top-level dir makes every file under it unreachable for apps,
		# so only names that look like root leftovers are hidden. Anything else (user
		# folders, backups, emulator data) stays visible; custom_sus_path_loop.txt is
		# the explicit way to hide a path the patterns miss.
		_name=$(basename "${i}")
		_lname=$(printf '%s' "${_name}" | tr 'ABCDEFGHIJKLMNOPQRSTUVWXYZ' 'abcdefghijklmnopqrstuvwxyz')
		case "${_lname}" in
			*magisk*|*kernelsu*|*ksu*|*susfs*|*apatch*|*twrp*|*orangefox*|*recovery*|\
			*payload*|*zygisk*|*lsposed*|*xposed*|*shamiko*|*kernel*|*playintegrity*) ;;
			*)
				_keep_n=$((_keep_n + 1))
				[ "${config_brene_logs}" = "1" ] && brene_log "[keep] not a root leftover: ${i}"
				continue ;;
		esac

		brene_sus_path_loop "${i}" && _hide_n=$((_hide_n + 1))
	done
	if [ "${config_brene_logs}" = "1" ]; then
		brene_log "[sdcard] hidden=${_hide_n} kept=${_keep_n} seen=${_seen}"
	fi
}
if [[ "${config_paths_hiding__non_standard_sdcard}" == "1" ]]; then
	if [[ "${config_brene_logs}" == "1" ]]; then
			brene_log ""
			brene_log "####################"
			brene_log "Non-standard /sdcard"
			brene_log "####################"
	fi

	if ! brene_wait_for_nonempty_listing "/sdcard" 15 && [[ "${config_brene_logs}" == "1" ]]; then
		brene_log "[wait] /sdcard listing still empty after ~30s, attempting once anyway"
	fi
	__brene_hide_nonstandard_sdcard_once
fi

# Non-standard /sdcard/Android
__brene_hide_nonstandard_sdcard_android_once() {
	local _hide_n=0 _seen=0
	local pass i x
	local standard_paths
	standard_paths="data media obb"
	set -- /sdcard/Android/*
	if [ "$#" -eq 1 ] && [ ! -e "$1" ]; then set --; fi
	_seen=$#
	for i in "$@"; do
		if [ ! -e "${i}" ]; then
			[ "${config_brene_logs}" = "1" ] && brene_log "[skip] vanished/denied: ${i}"
			continue
		fi
		pass=0
		for x in ${standard_paths}; do
			if [[ "/sdcard/Android/${x}" == "${i}" ]]; then
				pass=1
				break
			fi
		done

		[[ "${pass}" == "1" ]] && continue

		brene_sus_path_loop "${i}" && _hide_n=$((_hide_n + 1))
	done
	if [ "${_hide_n}" -eq 0 ] && [ "${config_brene_logs}" = "1" ]; then
		brene_log "[skip] /sdcard/Android pass added 0 entries, entries_seen=${_seen}"
	fi
}
if [[ "${config_paths_hiding__non_standard_sdcard_android}" == "1" ]]; then
	if [[ "${config_brene_logs}" == "1" ]]; then
			brene_log ""
			brene_log "############################"
			brene_log "Non-standard /sdcard/Android"
			brene_log "############################"
	fi

	if ! brene_wait_for_nonempty_listing "/sdcard/Android" 15 && [[ "${config_brene_logs}" == "1" ]]; then
		brene_log "[wait] /sdcard/Android listing still empty after ~30s, attempting once anyway"
	fi
	__brene_hide_nonstandard_sdcard_android_once
fi

# Late second pass: storage often populates after boot-completed. Same functions,
# same allowlists — idempotent retry only. Backgrounded so boot is never blocked.
# NOTE: [b] self-match pattern won't match an attacker argv containing the plain
# string; rc=127 (no pgrep) or other errors -> single safe pass only, never a respawn loop.
if pgrep -f "[b]rene_hide_nonstandard_sdcard" >/dev/null 2>&1; then
   :
else
   _pgrep_rc=$?
   if [[ "${_pgrep_rc}" -eq 1 || "${_pgrep_rc}" -eq 127 ]]; then
      ( sleep 60
        if [[ "${config_brene_logs}" == "1" ]]; then
          brene_log ""
          brene_log "########################"
          brene_log "Late Sdcard Retry"
          brene_log "########################"
        fi
        [[ "${config_paths_hiding__non_standard_sdcard}" == "1" ]] && __brene_hide_nonstandard_sdcard_once
        [[ "${config_paths_hiding__non_standard_sdcard_android}" == "1" ]] && __brene_hide_nonstandard_sdcard_android_once
        [[ "${config_brene_logs}" == "1" ]] && brene_log "[retry] late sdcard hide pass done"
      ) &
   fi
fi

# Hide Custom Recovery Paths
if [[ "${config_hide_custom_recovery}" == "1" ]]; then
        if [[ "${config_brene_logs}" == "1" ]]; then
                        brene_log ""
                        brene_log "########################"
                        brene_log "Hide Custom Recovery"
                        brene_log "########################"
        fi

        [[ -e "/storage/emulated/0/Fox" ]] && brene_sus_path_loop "/storage/emulated/0/Fox"
        [[ -e "/storage/emulated/0/TWRP" ]] && brene_sus_path_loop "/storage/emulated/0/TWRP"
        [[ -e "/data/recovery" ]] && brene_sus_path_loop "/data/recovery"
        [[ -e "/cache/recovery" ]] && brene_sus_path_loop "/cache/recovery"
        [[ -e "/data/cache/recovery" ]] && brene_sus_path_loop "/data/cache/recovery"
        [[ -e "/vendor/bin/install-recovery.sh" ]] && brene_sus_path_loop "/vendor/bin/install-recovery.sh"
        [[ -e "/system/bin/install-recovery.sh" ]] && brene_sus_path_loop "/system/bin/install-recovery.sh"
        [[ -e "/storage/emulated/0/OrangeFox" ]] && brene_sus_path_loop "/storage/emulated/0/OrangeFox"
        [[ -e "/storage/emulated/0/PitchBlack" ]] && brene_sus_path_loop "/storage/emulated/0/PitchBlack"
        [[ -e "/storage/emulated/0/PBRP" ]] && brene_sus_path_loop "/storage/emulated/0/PBRP"
        [[ -e "/storage/emulated/0/SHRP" ]] && brene_sus_path_loop "/storage/emulated/0/SHRP"
        [[ -e "/storage/emulated/0/RedWolf" ]] && brene_sus_path_loop "/storage/emulated/0/RedWolf"
        [[ -e "/storage/emulated/0/.twrps" ]] && brene_sus_path_loop "/storage/emulated/0/.twrps"
        [[ -e "/storage/emulated/0/OFox" ]] && brene_sus_path_loop "/storage/emulated/0/OFox"
        [[ -e "/data/media/0/TWRP" ]] && brene_sus_path_loop "/data/media/0/TWRP"
        [[ -e "/data/media/0/Fox" ]] && brene_sus_path_loop "/data/media/0/Fox"
        [[ -e "/persist/ofrp" ]] && brene_sus_path_loop "/persist/ofrp"
        [[ -e "/data/ofrp" ]] && brene_sus_path_loop "/data/ofrp"
        [[ -e "/metadata/ofrp" ]] && brene_sus_path_loop "/metadata/ofrp"
        [[ -e "/system_ext/bin/install-recovery.sh" ]] && brene_sus_path "/system_ext/bin/install-recovery.sh"
        [[ -e "/vendor/etc/install-recovery.sh" ]] && brene_sus_path "/vendor/etc/install-recovery.sh"
        [[ -e "/system/etc/install-recovery.sh" ]] && brene_sus_path "/system/etc/install-recovery.sh"

        resetprop | awk -F'[][]' '{print $2}' | grep -iE "twrp|ofrp|pbrp|shrp|ro\.fox\." | grep -E '^[a-zA-Z0-9_.-]+$' | while IFS= read -r prop; do
                resetprop -d "${prop}"
        done
fi

# /data/local/tmp
if [[ "${config_paths_hiding__data_local_tmp}" == "1" ]]; then
	if [[ "${config_brene_logs}" == "1" ]]; then
			brene_log ""
			brene_log "###############"
			brene_log "/data/local/tmp"
			brene_log "###############"
	fi

	for i in /data/local/tmp/*; do
		[[ -e "${i}" ]] || continue
		brene_is_excluded_from "${PERSISTENT_DIR}/hide_data_local_tmp_exceptions.txt" "$(basename "${i}")" && continue
		brene_sus_path_loop "${i}"
	done
fi

# Fix /data/local/tmp Inconsistencies
if [[ "${config_fix_data_local_tmp_inconsistencies}" == "1" ]]; then
        target_folder="/data/local/tmp"
        if [ ! -L "${target_folder}" ]; then
        mkdir -p "${target_folder}"
        chmod 0771 "${target_folder}"
        chown shell:shell "${target_folder}"
        chcon u:object_r:shell_data_file:s0 "${target_folder}"
        # add_sus_kstat_statically </path/of/file_or_directory> <ino> <dev> <nlink> <size> <atime> <atime_nsec> <mtime> <mtime_nsec> <ctime> <ctime_nsec> <blocks> <blksize>
        # ino -> %i, dev -> %d, nlink -> %h, atime -> %X, mtime -> %Y, ctime -> %Z, size -> %s, blocks -> %b, blksize -> %B
        # Example: stat -c %i <path>
        ${SUSFS_BIN} add_sus_kstat_statically "${target_folder}" '100' 'default' 'default' '4096' 'default' 'default' 'default' 'default' 'default' 'default' '8' '4096' 2>/dev/null || true
        fi
fi

# Manually-installed User CA Certificates
if [[ "${config_paths_hiding__user_ca_certs}" == "1" ]]; then
	if [[ "${config_brene_logs}" == "1" ]]; then
			brene_log ""
			brene_log "###############################"
			brene_log "User CA Certificates"
			brene_log "###############################"
	fi

	# App processes read conscrypt's default store at /data/misc/keychain/cacerts-added,
	# not the framework's /data/misc/user/<id>/cacerts-added. Hide both roots.
	# Detectors open and list the directory itself, so its path is hidden too: hiding only
	# the entries inside leaves opendir() succeeding and readdir() as the only defence.
	for _ca_root in /data/misc/user/*/cacerts-added /data/misc/keychain/cacerts-added; do
		[[ -d "${_ca_root}" ]] || continue
		brene_sus_path_loop "${_ca_root}"
		for i in "${_ca_root}"/*; do
			[[ -e "${i}" ]] || continue
			brene_sus_path_loop "${i}"
		done
		brene_sus_kstat_static "${_ca_root}"
	done
	unset _ca_root i
fi

# /sdcard/Android/[data | media | obb]
if [[ "${config_paths_hiding__sdcard_android_data_media_obb}" == "1" ]]; then
	if [[ "${config_brene_logs}" == "1" ]]; then
			brene_log ""
			brene_log "####################################"
			brene_log "/sdcard/Android/[data | media | obb]"
			brene_log "####################################"
	fi

	packages="
	io.github.muntashirakon.AppManager
	com.github.capntrips.kernelflasher
	com.machiav3lli.backup
	"

	for i in ${packages}; do
		path1=/sdcard/Android
		full_path1="${path1}/data/${i}"
		full_path2="${path1}/media/${i}"
		full_path3="${path1}/obb/${i}"
		[[ -e "${full_path1}" ]] && brene_sus_path_loop "${full_path1}"
		[[ -e "${full_path2}" ]] && brene_sus_path_loop "${full_path2}"
		[[ -e "${full_path3}" ]] && brene_sus_path_loop "${full_path3}"
	done

	# path1=/sdcard/Android/data
	# path2=/sdcard/Android/media
	# path3=/sdcard/Android/obb
	# for i in $(pm list packages -3 | cut -d':' -f2); do
	# 	full_path1="${path1}/${i}"
	# 	full_path2="${path2}/${i}"
	# 	full_path3="${path3}/${i}"
	# 	[[ -e "${full_path1}" ]] && brene_sus_path_loop "${full_path1}"
	# 	[[ -e "${full_path2}" ]] && brene_sus_path_loop "${full_path2}"
	# 	[[ -e "${full_path3}" ]] && brene_sus_path_loop "${full_path3}"
	# done
fi

## For paths that are read-only all the time, add them via 'add_sus_path' ##
if [[ "${config_brene_logs}" == "1" ]]; then
		brene_log ""
		brene_log "#############################"
		brene_log "Other Suspicious Paths Hiding"
		brene_log "#############################"
fi
# brene_sus_path "/sys/block/loop0"

# Load custom_sus_map.txt (validated: absolute path only, flags rejected,
# empty/comment skipped, missing warned; fail-safe per line)
if [[ -e "${PERSISTENT_DIR}/custom_sus_map.txt" ]]; then
	while IFS= read -r i || [[ -n "${i}" ]]; do
		__brene_cleaned=$(__brene_clean_hide_path "${i}"); __brene_clean_rc=$?
		case "${__brene_clean_rc}" in 0|3) brene_sus_map "${__brene_cleaned}" || true ;; esac
	done < "${PERSISTENT_DIR}/custom_sus_map.txt"
fi

# Load custom_sus_path.txt (validated; same rules as custom_sus_map.txt)
if [[ -e "${PERSISTENT_DIR}/custom_sus_path.txt" ]]; then
	while IFS= read -r i || [[ -n "${i}" ]]; do
		__brene_cleaned=$(__brene_clean_hide_path "${i}"); __brene_clean_rc=$?
		case "${__brene_clean_rc}" in 0|3) brene_sus_path "${__brene_cleaned}" || true ;; esac
	done < "${PERSISTENT_DIR}/custom_sus_path.txt"
fi

# Load custom_sus_path_loop.txt (validated; same rules as custom_sus_map.txt)
if [[ -e "${PERSISTENT_DIR}/custom_sus_path_loop.txt" ]]; then
	while IFS= read -r i || [[ -n "${i}" ]]; do
		# Validated above: absolute path only, flags rejected, missing warned
		__brene_cleaned=$(__brene_clean_hide_path "${i}"); __brene_clean_rc=$?
		case "${__brene_clean_rc}" in 0|3) brene_sus_path_loop "${__brene_cleaned}" || true ;; esac
	done < "${PERSISTENT_DIR}/custom_sus_path_loop.txt"
fi

# Load custom_sus_mount.txt (validated; same rules as custom_sus_map.txt)
if [[ -e "${PERSISTENT_DIR}/custom_sus_mount.txt" ]]; then
	while IFS= read -r i || [[ -n "${i}" ]]; do
		__brene_cleaned=$(__brene_clean_hide_path "${i}"); __brene_clean_rc=$?
		case "${__brene_clean_rc}" in 0|3) brene_sus_mount "${__brene_cleaned}" || true ;; esac
	done < "${PERSISTENT_DIR}/custom_sus_mount.txt"
fi

# Load custom_kernel_umount.txt (validated; same rules as custom_sus_map.txt)
if [[ -e "${PERSISTENT_DIR}/custom_kernel_umount.txt" ]]; then
        while IFS= read -r i || [[ -n "${i}" ]]; do
                __brene_cleaned=$(__brene_clean_hide_path "${i}"); __brene_clean_rc=$?
                case "${__brene_clean_rc}" in 0|3) brene_kernel_umount "${__brene_cleaned}" || true ;; esac
        done < "${PERSISTENT_DIR}/custom_kernel_umount.txt"
fi

# Load custom_sus_path_uid_filter.txt (one package name per line)
_suflist=""
if [[ -e "${PERSISTENT_DIR}/custom_sus_path_uid_filter.txt" ]]; then
	while IFS= read -r i || [[ -n "${i}" ]]; do
		i=${i%$'\r'}
		i=${i//[[:space:]]/}
		[[ -z "${i}" || "${i}" == "#"* ]] && continue
		[[ "${i}" =~ ^[A-Za-z0-9_.]+$ ]] || continue
		case ",${_suflist}," in
			*",${i},"*) ;;
			*) _suflist="${_suflist}${_suflist:+,}${i}" ;;
		esac
	done < "${PERSISTENT_DIR}/custom_sus_path_uid_filter.txt"
fi
# Expose sus paths to root allowed apps: also add packages KernelSU allows as root
# (binary allowlist; strings yields the package name right before u:r:ksu:s0).
if [[ "${config_expose_sus_paths_to_root_allowed_apps}" == "1" ]] && [[ -r /data/adb/ksu/.allowlist ]]; then
	_prev=""
	for _line in $(strings /data/adb/ksu/.allowlist 2>/dev/null); do
		if [[ "${_line}" == "u:r:ksu:s0" && "${_prev}" != "u:r:ksu:s0" && "${_prev}" =~ ^[A-Za-z0-9_.]+$ ]]; then
			case ",${_suflist}," in
				*",${_prev},"*) ;;
				*) _suflist="${_suflist}${_suflist:+,}${_prev}" ;;
			esac
		fi
		_prev="${_line}"
	done
	unset _prev _line
fi
# One call only: each set_sus_path_uid_filter call replaces the whole list.
[ -n "${_suflist}" ] && ${SUSFS_BIN} set_sus_path_uid_filter "${_suflist}" || true

#### Hide the mmapped real file from various maps in /proc/self/, effective only for processes that are marked umounted with uid >= 10000 ####
## - *Please note that it is better to do it in boot-completed starge
##   Since some target path may be mounted by ksu, and make sure the
##   target path has the same dev number as the one in global mnt ns,
##   otherwise the sus map flag won't be seen on the umounted proocess.
## - *Besides, if the source files get umounted and stay only in like zygote's memory maps,
##   then it will not work as well since sus_map checks for real file's inode.
## - To debug the namespace issue, users can do this in a root shell:
##   1. Find the pid and uid of a opened umounted app by running
##      ps -enf | grep myapp
##   2. cat /proc/<pid_of_myapp>/maps | grep "<added/sus_map/path>"'
##   3. In other root shell, run
##      cat /proc/1/mountinfo | grep "<added/sus_map/path>"'
##   4. Finally compare the dev number with both output and see if they are consistent,
##      if so, then it should be working, but if not, then the added sus_map path
##      is probably not working, and you have to find out which mnt ns the dev number
##      from step 2 belongs to, and add the path from that mnt ns:
##         busybox nsenter -t <pid_of_mnt_ns_the_target_dev_number_belongs_to> -m ksu_susfs add_sus_map <target_path>
## Hide some zygisk modules ##
# brene_sus_map /data/adb/modules/my_module/zygisk/arm64-v8a.so

# Injections Hiding
if [[ "${config_hide_injections}" == "1" ]]; then
        if [[ "${config_brene_logs}" == "1" ]]; then
                        brene_log ""
                        brene_log "#################"
                        brene_log "Injections Hiding"
                        brene_log "#################"
        fi

        overlayfs="/data/adb/modules/meta-overlayfs/mnt"
        magic_mount="/data/adb/modules"
        [[ -e "${overlayfs}" ]] && path="${overlayfs}" || path="${magic_mount}"

        for module in "${path}"/*; do
                if [[ -e "${module}/system" ]]; then
                        brene_find "${module}/system" -type f -print0 | while IFS= read -r -d '' file; do
                                brene_sus_map "${file}" || true
                        done
                fi
        done

        brene_find /data/adb/modules -name "*.so" -print0 | while IFS= read -r -d '' file; do
                brene_sus_map "${file}" || true
        done
fi

#### Adding sus mounts to umount list via built-in KernelSU kernel umount (not via add_try_umount from old susfs) ####
# cat <<EOF >/dev/null
# ## Don't forget to notify KernelSU that all ksu modules all mounted and ready ##
# /data/adb/ksu/bin/ksud kernel notify-module-mounted

# ## This is just an example to add the sus mounts to kernel umount ##
# if [ ! -f "/data/adb/susfs_no_auto_add_kernel_umount" ]; then
# 	cat /proc/1/mountinfo | grep -E "^2[0-9]{9,} .*$|KSU" | awk '{print $5}' | while read -r LINE; do /data/adb/ksu/bin/ksud kernel umount add --flags 2 "${LINE}" 2>/dev/null; done
# fi
# EOF

#### Adding sus mounts to umount list via built-in KernelSU kernel umount (not via add_try_umount from old susfs) ####
# Umount Suspicious Mounts
if [[ "${config_umount_suspicious_mounts}" == "1" ]]; then
	## Don't forget to notify KernelSU that all ksu modules all mounted and ready ##
	${KSU_BIN} kernel notify-module-mounted 2>/dev/null || true

	cat /proc/1/mountinfo | grep -E "^2[0-9]{9,} .*$|KSU" | awk '{print $5}' | sed -e 's/\\040/ /g' -e 's/\\011/	/g' -e 's/\\134/\\/g' | while IFS= read -r mount; do
		# \012 (newline) cannot survive a line-based loop: skip honestly instead of corrupting the path
		case "${mount}" in
			*\\012*)
				[[ "${config_brene_logs}" == "1" ]] && brene_log "[skip] mountpoint contains newline escape (\\012): ${mount}"
				continue
				;;
		esac
		if [[ -z "${mount}" ]]; then
			[[ "${config_brene_logs}" == "1" ]] && brene_log "[decode] FAILED (empty mountpoint after unescape), skipping"
			continue
		fi
		${KSU_BIN} kernel umount add -f 2 -- "${mount}" 2>/dev/null || true
	done
fi

# Hide framework-res.apk
if [[ "${config_hide_framework_res_apk}" == "1" ]]; then
	brene_find /system -iname "*framework-res.apk" -print0 | while IFS= read -r -d '' path; do
		brene_sus_map "${path}" || true
	done
fi

# Remove Custom ROM Properties
if [[ "${config_rom_props}" == "1" ]]; then
	# Late pass: needs /storage/emulated/0/Android accessible.
	# Match on prop NAME only (value may legitimately contain e.g. "lineage" in fingerprint)
	resetprop | awk -F'[][]' '{print $2}' | grep -iE "${CUSTOM_ROM_NAMES}" | grep -E '^[a-zA-Z0-9_.-]+$' | while IFS= read -r prop; do
		resetprop -d "${prop}"
	done

	resetprop -d "ro.modversion"
fi

# Remove Play Integrity Fix Properties
if [[ "${config_pif_props}" == "1" ]]; then
	resetprop | grep -iE "pihook|pixelprops|spoof" | awk -F'[][]' '{print $2}' | grep -E '^[a-zA-Z0-9_.-]+$' | while IFS= read -r prop; do
		resetprop -d -p "${prop}"
	done
fi

# Load custom_sus_kstat.txt
# Format per line (see brene_kstat_add_line in utils.sh):
#   bare `/absolute/path`            : normal -> add_sus_kstat <path>
#   bare `fullclone:/absolute/path`  : full_clone -> add_sus_kstat <path>
#   13 fields (TAB-separated):       : static -> add_sus_kstat_statically <path> <12 values>
#     <path> <ino> <dev> <nlink> <size> <atime> <atime_nsec> <mtime> <mtime_nsec> <ctime> <ctime_nsec> <blocks> <blksize>
# Use the literal word 'default' for any static field to leave it as the real current value.
# Every outcome is logged as [custom_sus_kstat:<mode>]: OK / FAILED rc=N :: err / SKIPPED (reason).
if [[ -e "${PERSISTENT_DIR}/custom_sus_kstat.txt" ]]; then
        if [[ "${config_brene_logs}" == "1" ]]; then
                        brene_log ""
                        brene_log "########################"
                        brene_log "Custom KSTAT"
                        brene_log "########################"
        fi
        while IFS= read -r i || [[ -n "${i}" ]]; do
                brene_kstat_add_line "${i}" || true
        done < "${PERSISTENT_DIR}/custom_sus_kstat.txt"
fi

# Late update for custom kstat entries: must run after the adds above.
# Mapping (see brene_kstat_update_line in utils.sh):
#   normal (bare path) -> update_sus_kstat
#   full_clone (fullclone:/path) -> update_sus_kstat_full_clone
#   static (13-field line) -> update_sus_kstat (completes the static add
#     after mounts are up, per susfs docs; same as brene_sus_kstat_static)
# Every outcome is logged as [custom_sus_kstat:update*]: OK / FAILED rc=N.
# Skip the whole stage when the list has no real line (comments/blank only).
if [[ -e "${PERSISTENT_DIR}/custom_sus_kstat.txt" ]] && grep -qEv '^[[:space:]]*(#|$)' "${PERSISTENT_DIR}/custom_sus_kstat.txt"; then
        if [[ "${config_brene_logs}" == "1" ]]; then
                        brene_log ""
                        brene_log "########################"
                        brene_log "Custom KSTAT (late update)"
                        brene_log "########################"
        fi
        while IFS= read -r i || [[ -n "${i}" ]]; do
                brene_kstat_update_line "${i}" || true
        done < "${PERSISTENT_DIR}/custom_sus_kstat.txt"
fi

# Load custom_open_redirect.txt
# Format per line (TAB-separated): <src><TAB><dst><TAB><uid_scheme>
# Example: /system/etc/hosts<TAB>/data/adb/brene/fake_files/hosts<TAB>3
# uid_scheme: 0 non-app (uid<10000), 1 non-su uid 0, 2 non-su,
#             3 umounted uid>=10000 (default), 4 umounted
# NOTE: dst is NOT auto-created and SELinux is NOT auto-fixed here;
# both paths must already exist (see brene_open_redirect in utils.sh).
if [[ -e "${PERSISTENT_DIR}/custom_open_redirect.txt" ]]; then
        if [[ "${config_brene_logs}" == "1" ]]; then
                        brene_log ""
                        brene_log "########################"
                        brene_log "Custom OPEN REDIRECT"
                        brene_log "########################"
        fi
        set -f
        while IFS= read -r i || [[ -n "${i}" ]]; do
                # Strip CR (unquoted $'\r': quoting it would strip literal $'\r' chars)
                i=${i%$'\r'}
                trimmed="$(printf '%s' "${i}" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')"
                [[ -z "${trimmed}" || "${trimmed}" == "#"* ]] && continue

                OLDIFS="${IFS}"
                IFS=$'\t'
                set -- ${i}
                IFS="${OLDIFS}"

                if [[ "$#" -eq 3 ]]; then
                        # brene_open_redirect logs FAILED itself; log success here like the kstat loader.
                        if brene_open_redirect "$1" "$2" "$3"; then
                                [[ "${config_brene_logs}" == "1" ]] && brene_log "[custom_open_redirect]: ${i}"
                        fi
                else
                        [[ "${config_brene_logs}" == "1" ]] && brene_log "[custom_open_redirect] SKIPPED (expected 3 TAB-separated fields, got $#): ${i}"
                fi
        done < "${PERSISTENT_DIR}/custom_open_redirect.txt"
        set +f

fi

# Spoof /system/etc/hosts
# Serve a stock-looking hosts file through open_redirect (instead of only
# faking its stat), then report the faked stat with size 56 like upstream.
if [[ "${config_spoof_hosts}" == "1" ]]; then
    path=/system/etc/hosts
    safe="$(printf '%s' "${path}" | tr '/' '_')"
    fake_file_path="${PERSISTENT_DIR}/fake_files/${safe}"

    busybox chcon --reference="${path}" "${PERSISTENT_DIR}/fake_files" 2>/dev/null || true
    [ -L "${fake_file_path}" ] && rm -f -- "${fake_file_path}"
    if [[ ! -f "${fake_file_path}" ]]; then
        printf '127.0.0.1       localhost\n::1             ip6-localhost\n' > "${fake_file_path}"
    fi

    brene_clone_perm "${fake_file_path}" "${path}" || true
    brene_open_redirect "${path}" "${fake_file_path}" '3' || true

    ${SUSFS_BIN} add_sus_kstat_statically "${path}" '100' 'default' 'default' '56' 'default' 'default' 'default' 'default' 'default' 'default' '1' '4096' 2>/dev/null || true
fi

# Hide /system/addon.d Path
if [[ "${config_hide_addon_d}" == "1" ]]; then
	brene_sus_map "/system/addon.d" || true
    brene_sus_path_loop "/system/addon.d" || true
fi

# Hide Gapps
if [[ "${config_hide_gapps}" == "1" ]]; then
	keyword="gapps"

	brene_find /system /system_ext /vendor /product -iname "*${keyword}*" -print0 | while IFS= read -r -d '' path; do
		brene_sus_map "${path}" || true
		brene_sus_path_loop "${path}" || true
	done

	brene_find /data -maxdepth 1 -iname "*${keyword}*" -print0 | while IFS= read -r -d '' path; do
		brene_sus_map "${path}" || true
		brene_sus_path_loop "${path}" || true
	done

	brene_find /data/misc /data/dalvik-cache /data/resource-cache -iname "*${keyword}*" -print0 | while IFS= read -r -d '' path; do
		brene_sus_map "${path}" || true
		brene_sus_path_loop "${path}" || true
	done
fi

# Hide Custom ROM Paths
if [[ "${config_hide_custom_rom_paths}" == "1" ]]; then
	for i in ${CUSTOM_ROM_NAMES//|/ }; do
		brene_find /system /system_ext /vendor /product -iname "*${i}*" -print0 | while IFS= read -r -d '' path; do
			brene_sus_map "${path}" || true
			brene_sus_path_loop "${path}" || true
		done


		brene_find /data -maxdepth 1 -iname "*${i}*" -print0 | while IFS= read -r -d '' path; do
			brene_sus_path_loop "${path}" || true
		done
	done
fi

# Hide Custom ROM Paths (Extended)
if [[ "${config_hide_custom_rom_paths_2}" == "1" ]]; then
        for i in ${CUSTOM_ROM_NAMES//|/ }; do
                brene_find /data/misc /data/dalvik-cache /data/resource-cache -iname "*${i}*" -print0 | while IFS= read -r -d '' path; do
                        brene_sus_map "${path}" || true
                        brene_sus_path_loop "${path}" || true
                done
        done
fi

# Hide Suspicious PTYs
if [[ "${config_hide_suspicious_pty}" == "1" ]]; then
	if [[ "${config_brene_logs}" == "1" ]]; then
			brene_log ""
			brene_log "####################"
			brene_log "Hide Suspicious PTYs"
			brene_log "####################"
	fi

	for i in $(seq 0 9); do
		brene_sus_path_loop "/dev/pts/${i}" || true
	done
fi

# Developer Options
if [[ "${config_developer_options}" == "1" ]]; then
	command -v settings >/dev/null 2>&1 && settings put global development_settings_enabled 1
elif [[ "${config_developer_options}" == "0" ]]; then
	command -v settings >/dev/null 2>&1 && settings put global development_settings_enabled 0
fi

# USB Debugging
if [[ "${config_usb_debugging}" == "1" ]]; then
	command -v settings >/dev/null 2>&1 && settings put global adb_enabled 1
elif [[ "${config_usb_debugging}" == "0" ]]; then
	command -v settings >/dev/null 2>&1 && settings put global adb_enabled 0
fi

# Wireless Debugging
if [[ "${config_wireless_debugging}" == "1" ]]; then
	command -v settings >/dev/null 2>&1 && settings put global adb_wifi_enabled 1
elif [[ "${config_wireless_debugging}" == "0" ]]; then
	command -v settings >/dev/null 2>&1 && settings put global adb_wifi_enabled 0
fi

# Disable Child Process Restrictions
if [[ "${config_disable_child_process_restrictions}" == "1" ]]; then
        # No -p (--persistent): upstream e6bcf86 removed it because a persistent
        # resetprop broke this override on some devices.
        resetprop -n persist.sys.fflag.override.settings_enable_monitor_phantom_procs false 2>/dev/null || true
fi

# Hide OEM unlocking toggle
if [[ "${config_hide_oem_unlocking_toggle}" == "1" ]]; then
    if_prop_exits_resetprop_n "ro.oem_unlock_supported" "0"
fi

# Spoof /system/lib64/libstagefright.so
if [[ "${config_spoof_libstagefright}" == "1" ]]; then
        if [[ "${config_brene_logs}" == "1" ]]; then
                brene_log ""
                brene_log "########################"
                brene_log "Spoof libstagefright"
                brene_log "########################"
        fi
        path=/system/lib64/libstagefright.so
        safe="$(printf '%s' "${path}" | tr '/' '_')"
        fake_file_path="${PERSISTENT_DIR}/fake_files/${safe}"
        busybox chcon --reference="${path}" "${PERSISTENT_DIR}/fake_files" 2>/dev/null || true
        [ -L "${fake_file_path}" ] && rm -f -- "${fake_file_path}"
        [[ ! -f "${fake_file_path}" ]] && {
                touch "${fake_file_path}"
        }

        brene_clone_perm "${fake_file_path}" "${path}" || true

        brene_open_redirect "${path}" "${fake_file_path}" '3' || true
fi

# Hide LineageOS Strings
if [[ "${config_hide_lineage_strings}" == "1" ]]; then
	if [[ "${config_brene_logs}" == "1" ]]; then
		brene_log ""
		brene_log "########################"
		brene_log "Hide LineageOS Strings"
		brene_log "########################"
	fi
	brene_find /system /system_ext /vendor /product \( -iname "*sepolicy.cil" -o -iname "*file_contexts" \) -print0 | while IFS= read -r -d '' path; do
		safe="$(printf '%s' "$path" | tr '/' '_')"
		fake_file_path="${PERSISTENT_DIR}/fake_files/${safe}"
		busybox chcon --reference="${path}" "${PERSISTENT_DIR}/fake_files" 2>/dev/null || true
		[ -L "${fake_file_path}" ] && rm -f -- "${fake_file_path}"
                if [[ ! -f "${fake_file_path}" ]]; then
                        cp "${path}" "${fake_file_path}" || continue
                        sed -i "s/lineage//g" "${fake_file_path}"
                fi

                brene_clone_perm "${fake_file_path}" "${path}" || true
		brene_open_redirect "${path}" "${fake_file_path}" '3' || true
	done

	brene_find /system_ext/etc/permissions -maxdepth 1 -iname "Updater.xml" -print0 | while IFS= read -r -d '' path; do
		[ -e "${path}" ] || continue
		safe="$(printf '%s' "${path}" | tr '/' '_')"
			fake_file_path="${PERSISTENT_DIR}/fake_files/${safe}"
			busybox chcon --reference="${path}" "${PERSISTENT_DIR}/fake_files" 2>/dev/null || true
			[ -L "${fake_file_path}" ] && rm -f -- "${fake_file_path}"
			if [[ ! -f "${fake_file_path}" ]]; then
				cp "${path}" "${fake_file_path}" || continue
				sed -i "s/lineage//g" "${fake_file_path}"
			fi

			brene_clone_perm "${fake_file_path}" "${path}" || true
			brene_open_redirect "${path}" "${fake_file_path}" '3' || true
	done
fi

# Hide LineageOS Strings in RC files
if [[ "${config_hide_lineage_strings}" == "1" ]]; then
        if [[ "${config_brene_logs}" == "1" ]]; then
                brene_log ""
                brene_log "########################"
                brene_log "Hide LineageOS Strings (RC)"
                brene_log "########################"
        fi
        brene_find /system /system_ext /vendor /product -iname "*.rc" -print0 | while IFS= read -r -d '' path; do
                if grep -iq "lineage" "${path}"; then
                        safe="$(printf '%s' "$path" | tr '/' '_')"
                        fake_file_path="${PERSISTENT_DIR}/fake_files/${safe}"

                        [[ ! -d "${PERSISTENT_DIR}/fake_files" ]] && mkdir -p "${PERSISTENT_DIR}/fake_files"
                        busybox chcon --reference="${path}" "${PERSISTENT_DIR}/fake_files" 2>/dev/null || true
                        [ -L "${fake_file_path}" ] && rm -f -- "${fake_file_path}"
                        if [[ ! -f "${fake_file_path}" ]]; then
                                cp "${path}" "${fake_file_path}" || continue
                                sed -i "s/lineage//g" "${fake_file_path}"
                        fi

                        brene_clone_perm "${fake_file_path}" "${path}" || true
                        brene_open_redirect "${path}" "${fake_file_path}" '3' || true
                fi
        done
fi

# Hide Vector Injection (Xposed Framework)
if [[ "${config_hide_vector_injection}" == "1" ]]; then
	for i in /data/adb/modules/zygisk_vector/zygisk/*; do
		[ -e "${i}" ] || continue

		brene_sus_map "${i}" || true
	done
fi

# Hide third party apps
if [[ "${config_hide_third_party_apps}" == "1" || "${config_hide_all_apps_with_uid_10000_and_above}" == "1" ]]; then
	[ -f "${MODDIR}/apply_uid_filter.sh" ] && config_brene_logs="${config_brene_logs}" config_hide_all_apps_with_uid_10000_and_above="${config_hide_all_apps_with_uid_10000_and_above}" sh "${MODDIR}/apply_uid_filter.sh"
fi

resetprop -c --force 2>/dev/null || true
update_module_description "Active ✅"

if [[ "${config_brene_logs}" == "1" ]]; then
	echo "✅ post-boot.sh" >> "${PERSISTENT_DIR}/log.txt"
fi
