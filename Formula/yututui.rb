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
  version "1.8.0"
  license "MIT"

  depends_on "ffmpeg"
  depends_on "mpv"
  depends_on "yt-dlp"

  on_macos do
    on_arm do
      url "https://github.com/Ochichan/Yututui/releases/download/v1.8.0/yututui-macos-arm64.tar.gz"
      sha256 "61aa7f18090a198ef6dbab9c22515017aa8400128e630c15fc3d086933da1478"
    end
    on_intel do
      url "https://github.com/Ochichan/Yututui/releases/download/v1.8.0/yututui-macos-x64.tar.gz"
      sha256 "c726cbc3375be3a2998137db575f4dd14a8bfb4eac408d8969a2e4206ec97586"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ochichan/Yututui/releases/download/v1.8.0/yututui-linux-arm64.tar.gz"
      sha256 "2eac8ef705823e8c4179188c607300a6afd3137d5e08b61a7a7c21a98dfc2d3b"
    end
    on_intel do
      url "https://github.com/Ochichan/Yututui/releases/download/v1.8.0/yututui-linux-x64.tar.gz"
      sha256 "a68f8b614dc4d7e3aa87aa2e3409ffbfbf4b6c5069234c4553c9e79bc5d92bb0"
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
