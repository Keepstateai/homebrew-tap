# ks — the KeepState CLI. Checksums pin the public-CI release artifacts.
class Ks < Formula
  desc "KeepState CLI: durable agent sessions (checkpoint, kill, wake, resume)"
  homepage "https://keepstate.ai"
  version "0.1.54"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keepstateai/cli/releases/download/v0.1.54/ks-darwin-arm64"
      sha256 "69dcec643156d4a18b436ee25a9579cab577cc0ea23d94215b4ecdac332b7f36"
    else
      url "https://github.com/keepstateai/cli/releases/download/v0.1.54/ks-darwin-amd64"
      sha256 "34edc1980f11124f6f4995ea528e7e0ad58f02b2db86fb39bbe49955577e34b3"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keepstateai/cli/releases/download/v0.1.54/ks-linux-arm64"
      sha256 "cfe9a4527e7726fdca7f4532098b817d11aee000fc0cccd787be6488959d5c1f"
    else
      url "https://github.com/keepstateai/cli/releases/download/v0.1.54/ks-linux-amd64"
      sha256 "fc3180993cbdc1a58f0c109eb62efe871e61e3a63d861b87b26833409ae64114"
    end
  end

  def install
    bin.install Dir["ks-*"].first => "ks"
  end

  test do
    assert_match "ks v", shell_output("#{bin}/ks version")
  end
end
