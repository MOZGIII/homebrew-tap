# The version and the checksums are written by `.github/workflows/update-formula.yml`, for a
# release of github-reflector; the rest is written by hand.
class GithubReflector < Formula
  desc "Gateway for the gh CLI that lets through only what you allow"
  homepage "https://github.com/MOZGIII/github-reflector"
  license "GPL-3.0-only"
  version "0.0.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/MOZGIII/github-reflector/releases/download/v#{version}/github-reflector-aarch64-apple-darwin.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MOZGIII/github-reflector/releases/download/v#{version}/github-reflector-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end

    on_intel do
      url "https://github.com/MOZGIII/github-reflector/releases/download/v#{version}/github-reflector-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  def install
    bin.install "github-reflector"
  end

  def caveats
    <<~EOS
      To make a configuration and the route sets that go with it:
        github-reflector init
      To run it as a service of your user, which Homebrew's own services don't do:
        github-reflector service install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/github-reflector --version")
  end
end
