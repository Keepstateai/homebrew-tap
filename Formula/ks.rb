# ks — the KeepState CLI. Checksums pin the public-CI release artifacts.
class Ks < Formula
  desc "KeepState CLI: durable agent sessions (checkpoint, kill, wake, resume)"
  homepage "https://keepstate.ai"
  version "0.1.56"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keepstateai/cli/releases/download/v0.1.56/ks-darwin-arm64"
      sha256 "870ba44fc09ea6c732fa65ec8efc303cdeec2c41c6f0d7d544d374a7b7e39cc2"
    else
      url "https://github.com/keepstateai/cli/releases/download/v0.1.56/ks-darwin-amd64"
      sha256 "23decfb7e786c30a17c9791358bfcd1db253a581793399183d518b8c2c121570"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keepstateai/cli/releases/download/v0.1.56/ks-linux-arm64"
      sha256 "c22d582fabac267b558cea7a11c57b6b48d4c76f447922ea8e49b28bb7b4a385"
    else
      url "https://github.com/keepstateai/cli/releases/download/v0.1.56/ks-linux-amd64"
      sha256 "240748cc038fe5c94be05c2fd03bee0ecce8ae7feef789db493f610697b20036"
    end
  end

  def install
    bin.install Dir["ks-*"].first => "ks"
  end

  test do
    assert_match "ks v", shell_output("#{bin}/ks version")
  end
end
