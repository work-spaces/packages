
"""
Spaces starlark checkout for https://github.com/cli/cli:v2.106.0
"""


platforms = {
  "macos-aarch64": {
    "url": "https://github.com/cli/cli/releases/download/v2.106.0/gh_2.106.0_macOS_arm64.zip",
    "sha256": "22b2b723dfbc69b6022b1b08604ff51c0db5aa8b6774b4ced1a47b8413a995d6",
    "link": "Hard",
    "strip_prefix": "gh_2.106.0_macOS_arm64",
    "add_prefix": "sysroot"
  },
  "macos-x86_64": {
    "url": "https://github.com/cli/cli/releases/download/v2.106.0/gh_2.106.0_macOS_amd64.zip",
    "sha256": "f43a04a5ffe0717e2e39d7591cbc50db24c6c38d09d0ea4998be27cd197758e3",
    "link": "Hard",
    "strip_prefix": "gh_2.106.0_macOS_amd64",
    "add_prefix": "sysroot"
  },
  "windows-aarch64": {
    "url": "https://github.com/cli/cli/releases/download/v2.106.0/gh_2.106.0_windows_arm64.zip",
    "sha256": "6099b15d88eb96b7955050e84bd002432f9572857402d7f342c87cfaeaa83082",
    "link": "Hard",
    "strip_prefix": "gh_2.106.0_windows_arm64",
    "add_prefix": "sysroot"
  },
  "windows-x86_64": {
    "url": "https://github.com/cli/cli/releases/download/v2.106.0/gh_2.106.0_windows_amd64.zip",
    "sha256": "d406f442ca0baa3d3e9c695e9cded1aa48e67dad3294b8947e5ab84f980b4844",
    "link": "Hard",
    "strip_prefix": "gh_2.106.0_windows_amd64",
    "add_prefix": "sysroot"
  },
  "linux-aarch64": {
    "url": "https://github.com/cli/cli/releases/download/v2.106.0/gh_2.106.0_linux_arm64.tar.gz",
    "sha256": "5e8a0c51e1a8345f36bd0b8bb88604b6a5388df16f3ab3e3b9b6d794fa223a67",
    "link": "Hard",
    "strip_prefix": "gh_2.106.0_linux_arm64",
    "add_prefix": "sysroot"
  },
  "linux-x86_64": {
    "url": "https://github.com/cli/cli/releases/download/v2.106.0/gh_2.106.0_linux_amd64.tar.gz",
    "sha256": "a476449fa9625413c54a3734eded62e9e480e49f421ff08e7f3b3879c059a033",
    "link": "Hard",
    "strip_prefix": "gh_2.106.0_linux_amd64",
    "add_prefix": "sysroot"
  }
}

