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
  version "1.8.1"
  license "MIT"

  depends_on "ffmpeg"
  depends_on "mpv"
  depends_on "yt-dlp"

  on_macos do
    on_arm do
      url "https://github.com/Ochichan/Yututui/releases/download/v1.8.1/yututui-macos-arm64.tar.gz"
      sha256 "6903d82b4bc5168a3721e99db9c7e9957d9170e290e6f0753ef56d278118ef1a"
    end
    on_intel do
      url "https://github.com/Ochichan/Yututui/releases/download/v1.8.1/yututui-macos-x64.tar.gz"
      sha256 "0855760e6a9a94ea94fe7d8b97978650a8b94f0f50c630b7a6658ff08c43b2d9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ochichan/Yututui/releases/download/v1.8.1/yututui-linux-arm64.tar.gz"
      sha256 "5977be17130efff8d8dfd116f1375f7df17699ccd0bf2369f39f0853fa633fd3"
    end
    on_intel do
      url "https://github.com/Ochichan/Yututui/releases/download/v1.8.1/yututui-linux-x64.tar.gz"
      sha256 "fdacc2359108e40180ddc49dd72b6221a0f26f4e31f533ae710616b39d0d507e"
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
