vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO bertalanaron/devkit
    REF port-fix
    SHA512 ac45b6905dcca0cae3c684876a7e34691faa4d1ac31b4c62c6093c7963393ba002b3548bb24c48a5037435c4aed77f8ebfa42df5cb392644015b45e8d6a1b33e
)

# Add the configuration step
vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
)

# This will now trigger the build AND the install rules you added above
vcpkg_cmake_install()

# Fix up the location of the config files
vcpkg_cmake_config_fixup(PACKAGE_NAME devkit CONFIG_PATH share/devkit)

# Install copyright
file(INSTALL "${SOURCE_PATH}/docs/README.md" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}" RENAME copyright)
