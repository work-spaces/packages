
"""
Spaces starlark checkout for https://github.com/bazelbuild/bazelisk:v1.31.0
"""


platforms = {
  "macos-aarch64": {
    "url": "https://github.com/bazelbuild/bazelisk/releases/download/v1.31.0/bazelisk-darwin-arm64",
    "sha256": "c3e737c6728970d967a9b0a06d1314fe1b829224f13ffc2360b9b97dae8db0d8",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  },
  "macos-x86_64": {
    "url": "https://github.com/bazelbuild/bazelisk/releases/download/v1.31.0/bazelisk-darwin-amd64",
    "sha256": "27d346ae674aed387a9b6b8f3b6ebd2aca43af9cf0f751b9544def0c95aeda67",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  },
  "windows-x86_64": {
    "url": "https://github.com/bazelbuild/bazelisk/releases/download/v1.31.0/bazelisk-windows-amd64.exe",
    "sha256": "19ec714cfaae7bffbf9379c4f19cf7f7b22fce7f2573950f6815cb0da977e398",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  },
  "windows-aarch64": {
    "url": "https://github.com/bazelbuild/bazelisk/releases/download/v1.31.0/bazelisk-windows-arm64.exe",
    "sha256": "4fb1de3f6e66c88a33d7eb119350d32c229f058f6e50580891670781359d0e93",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  },
  "linux-aarch64": {
    "url": "https://github.com/bazelbuild/bazelisk/releases/download/v1.31.0/bazelisk-linux-arm64",
    "sha256": "202bd85dfd6b427187ffa0cf4892dbae7796ddd37a66f69c75519260492c4aaf",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  },
  "linux-x86_64": {
    "url": "https://github.com/bazelbuild/bazelisk/releases/download/v1.31.0/bazelisk-linux-amd64",
    "sha256": "37c6c243a5a0d2cb6a16a74012c108c47ae9eb5c0455251881e66e7f393a4ce1",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  }
}

