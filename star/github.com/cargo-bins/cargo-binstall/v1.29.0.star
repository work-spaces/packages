
"""
Spaces starlark checkout for https://github.com/cargo-bins/cargo-binstall:v1.29.0
"""


platforms = {
  "macos-aarch64": {
    "url": "https://github.com/cargo-bins/cargo-binstall/releases/download/v1.29.0/cargo-binstall-aarch64-apple-darwin.zip",
    "sha256": "f33afe9a60170a0c8771a72c1d007ec7893ac16fccf938ed876d2b132f6dbd2a",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  },
  "macos-x86_64": {
    "url": "https://github.com/cargo-bins/cargo-binstall/releases/download/v1.29.0/cargo-binstall-x86_64-apple-darwin.zip",
    "sha256": "8d48cf01932b414ca827e00c37b0aabcd583e3bed2d8aa0d0e860003dade4ea6",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  },
  "windows-aarch64": {
    "url": "https://github.com/cargo-bins/cargo-binstall/releases/download/v1.29.0/cargo-binstall-aarch64-pc-windows-msvc.zip",
    "sha256": "0640cb34f07c066a4cd7583135012e97a3f62051062e226f5d3b619afb93f52c",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  },
  "windows-x86_64": {
    "url": "https://github.com/cargo-bins/cargo-binstall/releases/download/v1.29.0/cargo-binstall-x86_64-pc-windows-msvc.zip",
    "sha256": "31ac80fa69a258bf7b763693af63273f2b5beb8b836427649f75b5d4a6b30a95",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  },
  "linux-aarch64": {
    "url": "https://github.com/cargo-bins/cargo-binstall/releases/download/v1.29.0/cargo-binstall-aarch64-unknown-linux-gnu.tgz",
    "sha256": "3ddd9a4358e57f29c87ff212f42d045c5b26aa3a36b446ec413490e89e4693ae",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  },
  "linux-x86_64": {
    "url": "https://github.com/cargo-bins/cargo-binstall/releases/download/v1.29.0/cargo-binstall-x86_64-unknown-linux-gnu.tgz",
    "sha256": "fdda1db5b611ff427c5ce072334ed07f6c804a6cef6eeb0e674c2bd97c69b18a",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  }
}

