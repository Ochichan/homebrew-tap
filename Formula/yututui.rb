# Source of truth for the Homebrew formula in Ochichan/homebrew-tap.
# The `build` workflow renders this on every v* tag (filling the version and the four
# SHA-256 placeholders from the release checksums.txt) and pushes the result to
# Formula/yututui.rb in the tap. Do not edit the tap copy by hand — edit this template.
#
# A prebuilt-binary formula: it installs the binaries straight from the GitHub release
# (no Rust toolchain, no compile) and pulls in the three runtime tools as dependencies, so
# `brew install Ochichan/tap/yututui` is genuinely one command. macOS also gets `yututray`,
# the menu-bar companion (`yututray --background`, or `yututray --install-startup`
# for login). The
# tarball's YuTuTui!.app / YuTuTray!.app bundles are Finder conveniences; the formula
# installs only the CLIs and ignores the .apps.
class Yututui < Formula
  desc "Fast, low-RAM YouTube Music player for your terminal"
  homepage "https://github.com/Ochichan/Yututui"
  version "1.8.3"
  license "MIT"

  depends_on "ffmpeg"
  depends_on "mpv"
  depends_on "yt-dlp"

  on_macos do
    on_arm do
      url "https://github.com/Ochichan/Yututui/releases/download/v1.8.3/yututui-macos-arm64.tar.gz"
      sha256 "06285180bde26b1acb1556f0934d89933b7564855d5d00459bac322dc8cc1e50"
    end
    on_intel do
      url "https://github.com/Ochichan/Yututui/releases/download/v1.8.3/yututui-macos-x64.tar.gz"
      sha256 "e2ee9b7ff42e37fdf74741e7db6084f95dc684a6208663ab521f5574aaf61a0b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ochichan/Yututui/releases/download/v1.8.3/yututui-linux-arm64.tar.gz"
      sha256 "2655d2143a83ff258cf6d3c6822bb3cd15aa15704b6d582ee0b1d60a410dc420"
    end
    on_intel do
      url "https://github.com/Ochichan/Yututui/releases/download/v1.8.3/yututui-linux-x64.tar.gz"
      sha256 "e6d9e6e602617d577c4f813da8509bfa4ced6d59e136d3209ce78171257a7f2e"
    end
  end

  def install
    bin.install "ytt"
    # The menu-bar companion ships in the macOS tarballs only; Linux is covered by
    # the MPRIS session built into `ytt` itself.
    bin.install "yututray" if OS.mac?
  end

  def caveats
    on_macos do
      <<~EOS
        The menu-bar companion is installed as `yututray`.
        Start it now with `yututray --background`, or keep it at login with:
          yututray --install-startup
      EOS
    end
  end

  test do
    assert_path_exists bin/"ytt"
    assert_path_exists bin/"yututray" if OS.mac?
  end
end
