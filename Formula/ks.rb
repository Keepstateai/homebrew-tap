# ks — the KeepState CLI. Checksums pin the public-CI release artifacts.
class Ks < Formula
  desc "KeepState CLI: durable agent sessions (checkpoint, kill, wake, resume)"
  homepage "https://keepstate.ai"
  version "0.1.58"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keepstateai/cli/releases/download/v0.1.58/ks-darwin-arm64"
      sha256 "aabe11e1ec2c397642911853d3290e9eb1e06fb8377c3f7d5bee6a0ae004ac78"
    else
      url "https://github.com/keepstateai/cli/releases/download/v0.1.58/ks-darwin-amd64"
      sha256 "82c115a0a22d2e78346ca4dd6bb42c6394fba6c92b52e454e7dcaa554cb2600d"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keepstateai/cli/releases/download/v0.1.58/ks-linux-arm64"
      sha256 "7d502e68616a45c3ed6f8b4aa862751d7c6bc8b0dc8807ca56607ebaf792c5fb"
    else
      url "https://github.com/keepstateai/cli/releases/download/v0.1.58/ks-linux-amd64"
      sha256 "9f4c0068d377c90a5f847770b69ad5476a028a8dd46a3bdaec6f2af5f7fc9f15"
    end
  end

  def install
    bin.install Dir["ks-*"].first => "ks"
  end

  test do
    assert_match "ks v", shell_output("#{bin}/ks version")
  end
end
