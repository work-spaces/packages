
"""
Spaces starlark checkout for https://github.com/google-antigravity/antigravity-cli:1.5.20
"""


platforms = {
  "macos-x86_64": {
    "url": "https://github.com/google-antigravity/antigravity-cli/releases/download/1.5.20/agy_cli_mac_x64.tar.gz",
    "sha256": "57f24d7068cf49f023759a3f930cd9aabc40e973b754d300d2a7191bbec1e13a",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  },
  "windows-aarch64": {
    "url": "https://github.com/google-antigravity/antigravity-cli/releases/download/1.5.20/agy_cli_windows_arm64.zip",
    "sha256": "d6fb805e5c500588194a5d1a67cada866752168c55ad30eb921ec0362102cae8",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  },
  "linux-aarch64": {
    "url": "https://github.com/google-antigravity/antigravity-cli/releases/download/1.5.20/agy_cli_linux_arm64.tar.gz",
    "sha256": "561694715657ff8d3e790fd723de0a5e8be624e95f8b839f171cbafdf334ab9b",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  },
  "linux-x86_64": {
    "url": "https://github.com/google-antigravity/antigravity-cli/releases/download/1.5.20/agy_cli_linux_x64.tar.gz",
    "sha256": "7a29d559fed896471a846e067023eee84e4bed60654f1dd0c9e00f70671565eb",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  }
}

