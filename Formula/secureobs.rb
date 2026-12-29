# Homebrew formula for the SecureObs CLI. Rendered by scripts/render-packaging.py from the
# release's SHA256SUMS; publish it to the tap repository (jasonachkar/homebrew-tap) as
# Formula/secureobs.rb only after the public distribution release assets are verified.
class Secureobs < Formula
  desc "Publish independent security scanner results to SecureObs"
  homepage "https://www.secureobs.com"
  version "0.3.1"

  on_macos do
    on_arm do
      url "https://github.com/jasonachkar/secureobs-cli-releases/releases/download/v0.3.1/secureobs_0.3.1_darwin_arm64.tar.gz"
      sha256 "8e5625908deda6fce850970d6dacb46e7c2f7c2addf8a295dabc78668c457db8"
    end
    on_intel do
      url "https://github.com/jasonachkar/secureobs-cli-releases/releases/download/v0.3.1/secureobs_0.3.1_darwin_amd64.tar.gz"
      sha256 "fd54e76335a4ef727660f1b29438a4e4624a1b0d7f0ad49fabfe955de12a3033"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jasonachkar/secureobs-cli-releases/releases/download/v0.3.1/secureobs_0.3.1_linux_arm64.tar.gz"
      sha256 "d8e6ca301e8bb3222548d0d29fdcf15f361a743898c8b4df032fd42a8c5af232"
    end
    on_intel do
      url "https://github.com/jasonachkar/secureobs-cli-releases/releases/download/v0.3.1/secureobs_0.3.1_linux_amd64.tar.gz"
      sha256 "da499b9e45c804e042133b72b96e6efdc3759ce5f27d53fcc436214ad42d6727"
    end
  end

  def install
    bin.install "secureobs"
    bash_completion.install "completions/secureobs.bash" => "secureobs"
    zsh_completion.install "completions/secureobs.zsh" => "_secureobs"
    fish_completion.install "completions/secureobs.fish"
  end

  test do
    assert_match "secureobs.scan/v1", shell_output("#{bin}/secureobs version")
  end
end
