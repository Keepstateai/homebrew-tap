# ks — the KeepState CLI. Checksums pin the public-CI release artifacts.
class Ks < Formula
  desc "KeepState CLI: durable agent sessions (checkpoint, kill, wake, resume)"
  homepage "https://keepstate.ai"
  version "0.1.59"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keepstateai/cli/releases/download/v0.1.59/ks-darwin-arm64"
      sha256 "4fc8f455d32cc4524d9a9cf2de5679d7ea5a3afaf711f81b6573424d70cff488"
    else
      url "https://github.com/keepstateai/cli/releases/download/v0.1.59/ks-darwin-amd64"
      sha256 "d06590cf5283806d24859a3ba16f850696bca5f762f0423d927db5c6a13c7bb8"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keepstateai/cli/releases/download/v0.1.59/ks-linux-arm64"
      sha256 "bce18b3be7e747bf1d8318c7409f8deb7e8a50627f99710a3d293b70e90cbdaa"
    else
      url "https://github.com/keepstateai/cli/releases/download/v0.1.59/ks-linux-amd64"
      sha256 "fa6f6f04c8e9278cca046b767cc6cb3f0e0f5f0faba86f34f9586950916e822c"
    end
  end

  def install
    bin.install Dir["ks-*"].first => "ks"
  end

  test do
    assert_match "ks v", shell_output("#{bin}/ks version")
  end
end
