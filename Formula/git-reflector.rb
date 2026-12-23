# The version and the checksums are written by `.github/workflows/update-formula.yml`, for a
# release of git-reflector; the rest is written by hand.
class GitReflector < Formula
  desc "Git proxy for git over SSH that lets through only what you allow"
  homepage "https://github.com/MOZGIII/git-reflector"
  license "GPL-3.0-only"
  version "0.0.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/MOZGIII/git-reflector/releases/download/v#{version}/git-reflector-aarch64-apple-darwin.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MOZGIII/git-reflector/releases/download/v#{version}/git-reflector-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end

    on_intel do
      url "https://github.com/MOZGIII/git-reflector/releases/download/v#{version}/git-reflector-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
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
