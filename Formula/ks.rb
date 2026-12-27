# ks — the KeepState CLI. Checksums pin the public-CI release artifacts.
class Ks < Formula
  desc "KeepState CLI: durable agent sessions (checkpoint, kill, wake, resume)"
  homepage "https://keepstate.ai"
  version "0.1.60"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keepstateai/cli/releases/download/v0.1.60/ks-darwin-arm64"
      sha256 "0aeb062a51b69bd5d2e264005d5026c362daa93ef03ccbc6ca706e78f09232c4"
    else
      url "https://github.com/keepstateai/cli/releases/download/v0.1.60/ks-darwin-amd64"
      sha256 "c30408cb3cee066ad066b5696281c3c33e23a96590cb897300d9ccdd94c43c66"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keepstateai/cli/releases/download/v0.1.60/ks-linux-arm64"
      sha256 "c990f27bd8523bc7b06b002e010b61b6f4c8b6f59163041dbe0a4b2faca3ba5d"
    else
      url "https://github.com/keepstateai/cli/releases/download/v0.1.60/ks-linux-amd64"
      sha256 "73ac117643cfbc0bd04ae2e2d25d9865d9ece9c6077e771ce47a021c32caebc7"
    end
  end

  def install
    bin.install Dir["ks-*"].first => "ks"
  end

  test do
    assert_match "ks v", shell_output("#{bin}/ks version")
  end
end
