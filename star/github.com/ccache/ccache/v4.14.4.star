
"""
Spaces starlark checkout for https://github.com/ccache/ccache:v4.14.4
"""


platforms = {
  "macos-aarch64": {
    "url": "https://github.com/ccache/ccache/releases/download/v4.14.4/ccache-4.14.4-darwin.tar.gz",
    "sha256": "de1429cbcd37d761c5b01153aa99f6f7df7b9a6796d0bd6661bea72782954c72",
    "link": "Hard",
    "strip_prefix": "ccache-4.14.4-darwin",
    "add_prefix": "sysroot/bin"
  },
  "macos-x86_64": {
    "url": "https://github.com/ccache/ccache/releases/download/v4.14.4/ccache-4.14.4-darwin.tar.gz",
    "sha256": "de1429cbcd37d761c5b01153aa99f6f7df7b9a6796d0bd6661bea72782954c72",
    "link": "Hard",
    "strip_prefix": "ccache-4.14.4-darwin",
    "add_prefix": "sysroot/bin"
  },
  "linux-aarch64": {
    "url": "https://github.com/ccache/ccache/releases/download/v4.14.4/ccache-4.14.4-linux-aarch64-musl-static.tar.gz",
    "sha256": "9d0232495e07dc10ba498b33a3650db339b8970ed022f254af6d8270250be490",
    "link": "Hard",
    "strip_prefix": "ccache-4.14.4-linux-aarch64-musl-static",
    "add_prefix": "sysroot/bin"
  },
  "linux-x86_64": {
    "url": "https://github.com/ccache/ccache/releases/download/v4.14.4/ccache-4.14.4-linux-x86_64-musl-static.tar.gz",
    "sha256": "0bc8e7d2f7f23a9c31d824955d51e6b61eb4ffbe32ae2615696769d87c3a07a2",
    "link": "Hard",
    "strip_prefix": "ccache-4.14.4-linux-x86_64-musl-static",
    "add_prefix": "sysroot/bin"
  },
  "windows-x86_64": {
    "url": "https://github.com/ccache/ccache/releases/download/v4.14.4/ccache-4.14.4-windows-x86_64.zip",
    "sha256": "e3084bd3660319dd27d561edb95e33a926b11ca1617985ea50ed8a2ec24fe80e",
    "link": "Hard",
    "strip_prefix": "ccache-4.14.4-window-x86_64",
    "add_prefix": "sysroot/bin"
  }
}

