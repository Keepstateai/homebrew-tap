# ks — the KeepState CLI. Checksums pin the public-CI release artifacts.
class Ks < Formula
  desc "KeepState CLI: durable agent sessions (checkpoint, kill, wake, resume)"
  homepage "https://keepstate.ai"
  version "0.1.61"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keepstateai/cli/releases/download/v0.1.61/ks-darwin-arm64"
      sha256 "81c9906f3037f98ab969a80d62834c364a50bd7177c35007e5d0dd9c501ed26b"
    else
      url "https://github.com/keepstateai/cli/releases/download/v0.1.61/ks-darwin-amd64"
      sha256 "995a7e30aea0572158ffec389feddb6d705545d2aa385f3ae45deab19b45a9b4"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keepstateai/cli/releases/download/v0.1.61/ks-linux-arm64"
      sha256 "ca78cb3db4317e7c6c07224a1866a7992b0267312c6343cfcca469a0f34b59a3"
    else
      url "https://github.com/keepstateai/cli/releases/download/v0.1.61/ks-linux-amd64"
      sha256 "c199b9368af93ee5721d3675983467a19b50e387def7272379b6de5967d0b74a"
    end
  end

  def install
    bin.install Dir["ks-*"].first => "ks"
  end

  test do
    assert_match "ks v", shell_output("#{bin}/ks version")
  end
end
