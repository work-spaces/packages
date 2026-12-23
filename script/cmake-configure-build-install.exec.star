#!/usr/bin/env spaces
"""
Configure, build, and install a CMake project under an exclusive build-directory lock.
"""

load(
    "//@star/prelude/exec/args.star",
    "args_flag",
    "args_list",
    "args_opt",
    "args_parse",
    "args_parser",
    "args_pos",
)
load("//@star/prelude/exec/fs.star", "fs_mkdir", "fs_with_file_lock")
load("//@star/prelude/exec/log.star", "log_error", "log_info")
load("//@star/prelude/exec/path.star", "path_join")
load(
    "//@star/prelude/exec/process.star",
    "process_options",
    "process_run",
    "process_stderr_inherit",
    "process_stdout_inherit",
)
load("//@star/prelude/exec/sys.star", "sys_exit")

def _run_cmake(phase: str, args: list[str]) -> int:
    log_info("Running CMake {}".format(phase))
    result = process_run(process_options(
        "cmake",
        args = args,
        stdout = process_stdout_inherit(),
        stderr = process_stderr_inherit(),
    ))
    status = result.get("status")
    if status != 0:
        log_error("CMake {} failed with exit status {}".format(phase, status))
    return status

def _run_steps(config: dict) -> int:
    if config["configure"]:
        use_system_paths = "TRUE" if config["find_using_cmake_system_path"] else "FALSE"
        configure_args = [
            "-S",
            config["source_directory"],
            "-B",
            config["build_directory"],
            "-DCMAKE_FIND_USE_CMAKE_SYSTEM_PATH={}".format(use_system_paths),
        ]
        if config["prefix_paths"]:
            configure_args = configure_args + [
                "-DCMAKE_PREFIX_PATH={}".format(";".join(config["prefix_paths"])),
            ]
        configure_args = configure_args + config["configure_args"]
        status = _run_cmake("configure", configure_args)
        if status != 0:
            return status

    if config["build"]:
        build_args = ["--build", config["build_directory"]] + config["build_args"]
        status = _run_cmake("build", build_args)
        if status != 0:
            return status

    if config["install"]:
        install_args = ["--install", config["build_directory"]]
        if config["install_path"]:
            install_args = install_args + ["--prefix", config["install_path"]]
        status = _run_cmake("install", install_args)
        if status != 0:
            return status

    return 0

def _run_locked(config: dict) -> int:
    build_directory = config["build_directory"]
    fs_mkdir(build_directory, parents = True, exist_ok = True)
    lock_path = path_join([build_directory, ".cmake-configure-build-install.lock"])
    return fs_with_file_lock(
        lock_path,
        lambda: _run_steps(config),
        exclusive = True,
        blocking = True,
        create = True,
    )

def main() -> int:
    """
    Run the requested CMake phases while holding an exclusive build-directory lock.

    Returns:
        0 when all requested phases succeed, 1 when CMake fails, or 2 for invalid usage.
    """
    parsed = args_parse(args_parser(
        name = "cmake-configure-build-install.exec.star",
        description = "Run a CMake phase: configure, build, or install.",
        options = [
            args_opt("--source-directory", help = "Path to the CMake source directory."),
            args_opt("--build-directory", help = "Path to the CMake build directory."),
            args_flag("--find-using-cmake-system-path", help = "Allow CMake to search system paths."),
            args_list("--prefix-path", help = "Add a path to CMAKE_PREFIX_PATH."),
            args_list("--configure-arg", help = "Add an argument to CMake configure."),
            args_list("--build-arg", help = "Add an argument to CMake build."),
            args_opt("--install-path", help = "Install the project to this prefix."),
        ],
        positional = [args_pos("phase", required = True)],
    ))

    phase = parsed.get("phase", "")
    if phase not in ["configure", "build", "install"]:
        log_error("Phase must be configure, build, or install; got: {}".format(phase))
        return 2
    if not parsed["source_directory"]:
        log_error("Specify --source-directory")
        return 2
    if not parsed["build_directory"]:
        log_error("Specify --build-directory")
        return 2

    config = {
        "source_directory": parsed["source_directory"],
        "build_directory": parsed["build_directory"],
        "configure": True,
        "build": phase == "build" or phase == "install",
        "install": phase == "install",
        "prefix_paths": parsed["prefix_path"],
        "configure_args": parsed["configure_arg"],
        "build_args": parsed["build_arg"],
        "install_path": parsed["install_path"],
        "find_using_cmake_system_path": parsed["find_using_cmake_system_path"],
    }
    return _run_locked(config)

sys_exit(main())
