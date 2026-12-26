# The version and the checksums are written by `.github/workflows/update-formula.yml`, for a
# release of git-reflector; the rest is written by hand.
class GitReflector < Formula
  desc "Git proxy for git over SSH that lets through only what you allow"
  homepage "https://github.com/MOZGIII/git-reflector"
  license "GPL-3.0-only"
  version "0.3.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/MOZGIII/git-reflector/releases/download/v#{version}/git-reflector-aarch64-apple-darwin.tar.gz"
      sha256 "3a86b4c4ce9f52839f9877b3372e14fcd3877e71c1a263196233a938e4e7a3a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MOZGIII/git-reflector/releases/download/v#{version}/git-reflector-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2858caafba9c72ff6b73f5b2dbd681ab416133c31ef92ebfd894924aeaaf668e"
    end

    on_intel do
      url "https://github.com/MOZGIII/git-reflector/releases/download/v#{version}/git-reflector-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "007b0fc50d8ee1a3c1c7e4c0769866338f5e64b773696cff7819843441165198"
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
