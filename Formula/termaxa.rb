class Termaxa < Formula
  desc "Stops destructive commands from AI coding agents, with backups you can undo"
  homepage "https://termaxa.com"
  version "0.30.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/termaxa/termaxa/releases/download/v0.30.4/termaxa-macos-arm64"
      sha256 "32b42c24013878e27e31511c0829996726425d3f9910ee64976a1cd56a3cb989"
    else
      url "https://github.com/termaxa/termaxa/releases/download/v0.30.4/termaxa-macos-x86_64"
      sha256 "2e6bd7411cf26fb5f83cf525d09d0057c70b0cdb46341c737f70f7f397cdec5f"
    end
  end

  on_linux do
    url "https://github.com/termaxa/termaxa/releases/download/v0.30.4/termaxa-linux-x86_64"
    sha256 "bfe4254672d682856cf2297bca2cea547ae1278b2a8ea5f222d502d881aa0199"
  end

  def install
    binary = Dir["termaxa*"].first
    bin.install binary => "termaxa"
  end

  test do
    assert_match "termaxa #{version}", shell_output("#{bin}/termaxa --version")
  end
end
