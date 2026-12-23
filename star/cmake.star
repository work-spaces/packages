"""
Add CMake to your sysroot.
"""

load("//@star/prelude/rules/deps.star", "deps_new")
load("//@star/prelude/rules/run.star", "run_add_exec")
load("//@star/prelude/rules/ws.star", "workspace_get_absolute_path")
load(
    "//@star/sdk/star/checkout.star",
    "checkout_add_platform_archive",
    "checkout_update_asset",
)
load("//@star/sdk/star/visibility.star", "visibility_private")
load("github.com/Kitware/CMake/packages.star", "packages")

def cmake_add(name: str, version: str, visibility: str | dict[str, list[str]] | None = None):
    """
    Add CMake to your sysroot.

    This also recommends the `txws.cmake` extension for Visual Studio Code.

    Example:

    ```python
    load("//@star/packages/star/cmake.star", "cmake_add")

    cmake_add("cmake3", "v3.21.7")
    ```

    Args:
        name: The name of the rule.
        version: CMake version from github.com/Kitware/CMake
        visibility: Rule visibility. See visibility.star for more info.
    """

    platform_rule = "{}_platform".format(name)
    checkout_add_platform_archive(
        platform_rule,
        platforms = packages[version],
        visibility = visibility_private(),
    )

    checkout_update_asset(
        name,
        destination = ".vscode/extensions.json",
        value = {
            "recommendations": ["twxs.cmake"],
        },
        deps = [platform_rule],
        visibility = visibility,
    )

def _option_args(option: str, values: list[str]) -> list[str]:
    return ["{}={}".format(option, value) for value in values]

def _env_option_args(option: str, values: dict) -> list[str]:
    result = []
    for key, value in values.items():
        result = result + ["{}={}".format(option, "{}={}".format(key, value))]
    return result

def cmake_add_configure_build_install(
        name: str,
        source_directory: str,
        build_directory: str | None = None,
        prefix_paths: list[str] | None = None,
        files: list[str] | None = None,
        configure_args: list[str] = [],
        env: dict = {},
        build_args: list[str] = [],
        deps: list[str] = [],
        install_path: str | None = None,
        skip_install: bool = False,
        find_using_cmake_system_path: bool = False,
        visibility: str | dict[str, list[str]] | None = None,
        workspace_vars: list[str] = []):
    """
    Add a CMake project to the build

    Args:
        name: The name of the project
        build_directory: The directory to build the project in (default is build/<name>)
        source_directory: The directory of the project
        globs: The inputs for the configure/build step. Default uses source directory
        prefix_paths: The paths to add to the CMAKE_PREFIX_PATH: default is sysroot;build/install (uses absolute paths)
        configure_args: The arguments to pass to the configure script
        build_args: The arguments to pass to the build command
        deps: The dependencies of the project
        install_path: The path to install the project
        skip_install: Skip the install step
        find_using_cmake_system_path: Allow cmake to look at system paths
        env: The environment variables to set during configure, make, and install
        visibility: Rule visibility: `Public|Private|Rules[]`. See visbility.star for more info.
        workspace_vars: Workspace environment variables to pass to the build.
    """

    effective_build_directory = build_directory if build_directory != None else "build/{}".format(name)
    effective_install_path = install_path if install_path != None else "{}/build/install".format(workspace)
    effective_prefix_paths = prefix_paths
    if effective_prefix_paths == None:
        effective_prefix_paths = [effective_install_path, "{}/sysroot".format(workspace)]

    effective_globs = files if files != None else ["//{}/**".format(source_directory)]

    args = ["build"] if skip_install else ["install"]
    args = args + _option_args("--prefix-path", effective_prefix_paths)
    args = args + _option_args(
        "--configure-arg",
        ["-DCMAKE_INSTALL_PREFIX={}".format(effective_install_path)] + configure_args,
    )
    args = args + _option_args("--build-arg", build_args)
    if find_using_cmake_system_path:
        args = args + ["--find-using-cmake-system-path"]
    if not skip_install:
        args = args + ["--install-path={}".format(effective_install_path)]
    args = args + [
        "--source-directory={}".format(source_directory),
        "--build-directory={}".format(effective_build_directory),
    ]

    run_add_exec(
        name,
        command = "@star/packages/script/cmake-configure-build-install.exec.star",
        args = args,
        deps = deps_new(
            files = effective_globs,
            rules = deps,
        ),
        env = env,
        workspace_vars = workspace_vars,
        target_dirs = ["//" + effective_build_directory],
        help = "Configure, build, and install with CMake: {}".format(name),
        visibility = visibility,
    )
