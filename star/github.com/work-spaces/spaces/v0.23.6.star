
"""
Spaces starlark checkout for https://github.com/work-spaces/spaces:v0.23.6
"""


platforms = {
  "macos-aarch64": {
    "url": "https://github.com/work-spaces/spaces/releases/download/v0.23.6/spaces-v0.23.6-macos-aarch64.zip",
    "sha256": "94f74947587664ba9f22d1435f432b2f61a964eb031b1363135f03256bc8b1cc",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  },
  "linux-aarch64": {
    "url": "https://github.com/work-spaces/spaces/releases/download/v0.23.6/spaces-v0.23.6-linux-aarch64.zip",
    "sha256": "79111167f6b2dae514df6db2947379476b1e937b3943c9822cb80e9a0cf747dc",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  },
  "linux-x86_64": {
    "url": "https://github.com/work-spaces/spaces/releases/download/v0.23.6/spaces-v0.23.6-linux-x86_64.zip",
    "sha256": "e2054f84c398468a7d8bb45508bc45262439e1e1d16f1975d76d04da4bdd8ba8",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  }
}

