
"""
Spaces starlark checkout for https://github.com/docker/compose:v5.8.1
"""


platforms = {
  "macos-aarch64": {
    "url": "https://github.com/docker/compose/releases/download/v5.8.1/docker-compose-darwin-aarch64",
    "sha256": "775ddf9cfad37b21a29dd83707481d3806c2a83ed2139bc5f19543857d341d81",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  },
  "macos-x86_64": {
    "url": "https://github.com/docker/compose/releases/download/v5.8.1/docker-compose-darwin-x86_64",
    "sha256": "59ddcb7f6a077b2b11b361fca4c62a1de20fd44054ec6c98188c9bb993db4fbb",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  },
  "linux-x86_64": {
    "url": "https://github.com/docker/compose/releases/download/v5.8.1/docker-compose-linux-x86_64",
    "sha256": "cf2713394ca63900da5d00e0be12045634cea93a504e1ab2f2ae24eed7f2d359",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  },
  "linux-aarch64": {
    "url": "https://github.com/docker/compose/releases/download/v5.8.1/docker-compose-linux-aarch64",
    "sha256": "e169103deb35aa6633a78eca0a2a0658275d573dd689a33c839c71badfa00cce",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  },
  "windows-x86_64": {
    "url": "https://github.com/docker/compose/releases/download/v5.8.1/docker-compose-windows-x86_64.exe",
    "sha256": "7a0e8c884521adfb5dbf7c6250f89172cd7f5cb68ce284c401cc3fe1a116f988",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  }
}

