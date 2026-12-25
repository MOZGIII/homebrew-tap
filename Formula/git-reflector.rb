# The version and the checksums are written by `.github/workflows/update-formula.yml`, for a
# release of git-reflector; the rest is written by hand.
class GitReflector < Formula
  desc "Git proxy for git over SSH that lets through only what you allow"
  homepage "https://github.com/MOZGIII/git-reflector"
  license "GPL-3.0-only"
  version "0.2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/MOZGIII/git-reflector/releases/download/v#{version}/git-reflector-aarch64-apple-darwin.tar.gz"
      sha256 "36bffe7ad1cd91651c5503ac8135b496376f4110d628df41cc7e040b2cd082ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MOZGIII/git-reflector/releases/download/v#{version}/git-reflector-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c635e23a64ac7700488b9a65c24a48e887d4029bb3b72902c42f287a3c595c39"
    end

    on_intel do
      url "https://github.com/MOZGIII/git-reflector/releases/download/v#{version}/git-reflector-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "783d47b30bca711ac3e3a5c31bec43a88be82b8e7faaa95c30195672a7268513"
    end
  end

  def install
    bin.install "git-reflector"
  end

  def caveats
    <<~EOS
      To make a configuration and the reflector's host keys:
        git-reflector init
      To run it as a service of your user, which Homebrew's own services don't do:
        git-reflector service install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/git-reflector --version")
  end
end
