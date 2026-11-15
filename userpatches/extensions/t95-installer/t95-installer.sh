# Local only, not for upstream: patch armbian-install in the image so it keeps
# the Allwinner secure storage (factory MACs, eMMC 6-7 MiB) when it wipes the
# eMMC. Same change as the armbian/configng PR (branch
# install-keep-allwinner-secure-storage). Drop this extension once that PR is
# in a released armbian-config.
#
# Enable with: ./compile.sh ... ENABLE_EXTENSIONS=t95-installer

# Runs after post_armbian_repo_customize_image__install_armbian-config (500)
function post_armbian_repo_customize_image__900_t95_installer_keep_secure_storage() {
	local target="${SDCARD}/usr/lib/armbian-config/config.functions.sh"
	local patchfile="${EXTENSION_DIR}/keep-allwinner-secure-storage.patch"

	[[ -f "${target}" ]] || exit_with_error "t95-installer: armbian-config is not in the image" "${target}"
	if grep -q "keeping Allwinner secure storage" "${target}"; then
		display_alert "t95-installer" "armbian-config already keeps the secure storage, nothing to patch" "info"
		return 0
	fi
	display_alert "t95-installer" "patching armbian-install to keep the Allwinner secure storage" "info"
	patch --forward --no-backup-if-mismatch -r - "${target}" < "${patchfile}" \
		|| exit_with_error "t95-installer: patch does not apply to this armbian-config" "${patchfile}"
	grep -q "keeping Allwinner secure storage" "${target}" \
		|| exit_with_error "t95-installer: patch missing after patching" "${target}"
}
