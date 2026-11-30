
"""
Spaces starlark checkout for https://github.com/can1357/oh-my-pi:v19.4.0
"""


platforms = {
  "macos-aarch64": {
    "url": "https://github.com/can1357/oh-my-pi/releases/download/v19.4.0/omp-darwin-arm64",
    "sha256": "67b2cce774bd353c4d402a6ea1710ca3050603feeec60c2ac54ad453514bea62",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  },
  "windows-aarch64": {
    "url": "https://github.com/can1357/oh-my-pi/releases/download/v19.4.0/omp-windows-arm64.exe",
    "sha256": "0f7d6f91c5658bb69e8e56d93479e45ed4bbcde2d8200a67b50eb9c9d07f1e69",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  },
  "windows-x86_64": {
    "url": "https://github.com/can1357/oh-my-pi/releases/download/v19.4.0/omp-windows-x64.exe",
    "sha256": "844fab3ddbb4666d7a4b69d778f4bc7f268267102738ee2030561561815ac23f",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  },
  "linux-aarch64": {
    "url": "https://github.com/can1357/oh-my-pi/releases/download/v19.4.0/omp-linux-arm64",
    "sha256": "3a4a9be722fcec4831627c53afa1fc69ab18cbe8f3a98b1f3a8b5122425ddec4",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  },
  "linux-x86_64": {
    "url": "https://github.com/can1357/oh-my-pi/releases/download/v19.4.0/omp-linux-x64",
    "sha256": "2f1c455f5c29d349608971fbb0f2b188e94868924fd447ef5107ac43209463f5",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  }
}

