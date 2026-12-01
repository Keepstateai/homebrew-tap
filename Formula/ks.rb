# ks — the KeepState CLI. Checksums pin the public-CI release artifacts.
class Ks < Formula
  desc "KeepState CLI: durable agent sessions (checkpoint, kill, wake, resume)"
  homepage "https://keepstate.ai"
  version "0.1.52"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keepstateai/cli/releases/download/v0.1.52/ks-darwin-arm64"
      sha256 "d78528f2cce54d42b129563b90c1fd23956c6e5b60a52191be3d9a7b65cc39ed"
    else
      url "https://github.com/keepstateai/cli/releases/download/v0.1.52/ks-darwin-amd64"
      sha256 "92ebafde1a512689ae9893f0a2a2c89851a6746d7ea8280b47a515841661fcd2"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keepstateai/cli/releases/download/v0.1.52/ks-linux-arm64"
      sha256 "bf32ae4590cf45c35019d56f30668792eccba76aa6b9ffcebda7fd0d331a9b44"
    else
      url "https://github.com/keepstateai/cli/releases/download/v0.1.52/ks-linux-amd64"
      sha256 "fa69a96867a655b1de9a6f47d97f86473d5df6b9fc9c7ed07c6b553c3ad92c3d"
    end
  end

  def install
    bin.install Dir["ks-*"].first => "ks"
  end

  test do
    assert_match "ks v", shell_output("#{bin}/ks version")
  end
end
