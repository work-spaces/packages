
"""
Spaces starlark checkout for https://github.com/gohugoio/hugo:v0.171.0
"""


platforms = {
  "macos-aarch64": {
    "url": "https://github.com/gohugoio/hugo/releases/download/v0.171.0/hugo_0.171.0_darwin-universal.pkg",
    "sha256": "432d5077cbc728e003b0b129aa4b36dc5ed6d1dff5649701ffaac2ba474e869a",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  },
  "macos-x86_64": {
    "url": "https://github.com/gohugoio/hugo/releases/download/v0.171.0/hugo_0.171.0_darwin-universal.pkg",
    "sha256": "432d5077cbc728e003b0b129aa4b36dc5ed6d1dff5649701ffaac2ba474e869a",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  },
  "linux-aarch64": {
    "url": "https://github.com/gohugoio/hugo/releases/download/v0.171.0/hugo_0.171.0_linux-arm64.tar.gz",
    "sha256": "73721007354eb6f56ea8945d48b7b9020c29f2a61436d24913dfd93cdd896741",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  },
  "linux-x86_64": {
    "url": "https://github.com/gohugoio/hugo/releases/download/v0.171.0/hugo_0.171.0_linux-amd64.tar.gz",
    "sha256": "1529ee0f88812ade2f8b3dbea82f5947e39af2e95e1d68b2c184deb066180150",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  },
  "windows-x86_64": {
    "url": "https://github.com/gohugoio/hugo/releases/download/v0.171.0/hugo_0.171.0_windows-amd64.zip",
    "sha256": "dfb3ce650476a9dd310f3a0a46af48e57842c7f19460bf2d5d17e023fe12b21f",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  },
  "windows-aarch64": {
    "url": "https://github.com/gohugoio/hugo/releases/download/v0.171.0/hugo_0.171.0_windows-arm64.zip",
    "sha256": "2c7ba970cf14179e7c78396a1a0fa3de0dd1cb8d24747f4b14fce076e24ab7ca",
    "link": "Hard",
    "add_prefix": "sysroot/bin"
  }
}

