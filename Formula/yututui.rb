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
  version "1.8.2"
  license "MIT"

  depends_on "ffmpeg"
  depends_on "mpv"
  depends_on "yt-dlp"

  on_macos do
    on_arm do
      url "https://github.com/Ochichan/Yututui/releases/download/v1.8.2/yututui-macos-arm64.tar.gz"
      sha256 "c6c3c24f970df91661032723c2be56de87142f5fd17d40510b6411aa1dca8595"
    end
    on_intel do
      url "https://github.com/Ochichan/Yututui/releases/download/v1.8.2/yututui-macos-x64.tar.gz"
      sha256 "47dac3c877be1c1baa4aba1f1b8f7f61ad43702c12d8eb9bec7ca44414b350b6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ochichan/Yututui/releases/download/v1.8.2/yututui-linux-arm64.tar.gz"
      sha256 "1bf41ca0307506b823ad78048da02359f6c0f72813a255e414ed3f85f2dcebb0"
    end
    on_intel do
      url "https://github.com/Ochichan/Yututui/releases/download/v1.8.2/yututui-linux-x64.tar.gz"
      sha256 "9ac327aa52ea929998d9092ceda6508036cbed6e542006d5029e975119971fbc"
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
