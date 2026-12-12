# ks — the KeepState CLI. Checksums pin the public-CI release artifacts.
class Ks < Formula
  desc "KeepState CLI: durable agent sessions (checkpoint, kill, wake, resume)"
  homepage "https://keepstate.ai"
  version "0.1.57"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keepstateai/cli/releases/download/v0.1.57/ks-darwin-arm64"
      sha256 "d28e96b1e0883f7549f9b9567310c2c953f0a4740a7d9db1d26c421937337013"
    else
      url "https://github.com/keepstateai/cli/releases/download/v0.1.57/ks-darwin-amd64"
      sha256 "fee07ab66b23ecc3b1f0b7e9a5adcecd0893c0148ce870187f93122baedc2185"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keepstateai/cli/releases/download/v0.1.57/ks-linux-arm64"
      sha256 "35e260de46a8e328e21bfbe0f3b5f310797afe7d80da13ce3b5cd42e7d6e19de"
    else
      url "https://github.com/keepstateai/cli/releases/download/v0.1.57/ks-linux-amd64"
      sha256 "bc0f3b0e1048516d7dc36f63465d92c0d4a8c278af3b3245467b104ff9674521"
    end
  end

  def install
    bin.install Dir["ks-*"].first => "ks"
  end

  test do
    assert_match "ks v", shell_output("#{bin}/ks version")
  end
end
