class Aiwk < Formula
  desc "Plain English text processing for the Unix pipeline"
  homepage "https://github.com/gehadelrobey/aiwk"
  version "0.1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gehadelrobey/aiwk/releases/download/v0.1.0/aiwk_0.1.0_Darwin_arm64.tar.gz"
      sha256 "2eb443fcabcc63ccb9f8f34eafe0f0214f12a341759d10e692c7f6d25ce92017"
    else
      url "https://github.com/gehadelrobey/aiwk/releases/download/v0.1.0/aiwk_0.1.0_Darwin_x86_64.tar.gz"
      sha256 "33a03f9357911912a4a707b14a618cceb5114bb46b75f25ad8845ed3271e8531"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gehadelrobey/aiwk/releases/download/v0.1.0/aiwk_0.1.0_Linux_arm64.tar.gz"
      sha256 "9b049dfb9175906868be31b62a2f89542d8b10281cf1d86ac87426d40ab52fc6"
    else
      url "https://github.com/gehadelrobey/aiwk/releases/download/v0.1.0/aiwk_0.1.0_Linux_x86_64.tar.gz"
      sha256 "5a672da21244b2a1e46637cd9a5c63504de56d630d0cf54fb8730843c4c781fe"
    end
  end

  def install
    bin.install "aiwk"
  end

  test do
    output = shell_output("#{bin}/aiwk --help")
    assert_match "aiwk", output
  end
end
