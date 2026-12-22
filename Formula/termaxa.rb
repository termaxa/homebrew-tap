class Termaxa < Formula
  desc "Stops destructive commands from AI coding agents, with backups you can undo"
  homepage "https://termaxa.com"
  version "0.30.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/termaxa/termaxa/releases/download/v0.30.0/termaxa-macos-arm64"
      sha256 "a043ebb2a7ab941b7a8a91d08994dc9de42808192d9694c402792692010d37eb"
    else
      url "https://github.com/termaxa/termaxa/releases/download/v0.30.0/termaxa-macos-x86_64"
      sha256 "55a5153de1c72abdfab2878193ac480475989c610db125d2988630ed2ab86c5d"
    end
  end

  on_linux do
    url "https://github.com/termaxa/termaxa/releases/download/v0.30.0/termaxa-linux-x86_64"
    sha256 "80b739912ed3830d1956819caa6945ff86a18ff46fd059ece07e164bdb2bb4e6"
  end

  def install
    binary = Dir["termaxa*"].first
    bin.install binary => "termaxa"
  end

  test do
    assert_match "termaxa #{version}", shell_output("#{bin}/termaxa --version")
  end
end
