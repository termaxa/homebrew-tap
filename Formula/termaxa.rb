class Termaxa < Formula
  desc "Cooperative gate for the shell commands AI coding agents run"
  homepage "https://termaxa.com"
  version "0.26.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/termaxa/termaxa/releases/download/v0.26.3/termaxa-macos-arm64"
      sha256 "91bef9f94592601b725e06beaf4cdf5dd326d2251fc4b4c8333f2908ebcbacca"
    else
      url "https://github.com/termaxa/termaxa/releases/download/v0.26.3/termaxa-macos-x86_64"
      sha256 "40cc9c478902ed7e8dc1d84d5453ebfad944b0bc9387e721ffe4e23d18d07696"
    end
  end

  on_linux do
    url "https://github.com/termaxa/termaxa/releases/download/v0.26.3/termaxa-linux-x86_64"
    sha256 "50af6f5c9df37bdb8f247435b04aae3ec46d94269139995c69571f95b916f994"
  end

  def install
    binary = Dir["termaxa*"].first
    bin.install binary => "termaxa"
  end

  test do
    assert_match "termaxa #{version}", shell_output("#{bin}/termaxa --version")
  end
end
