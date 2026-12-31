class TeamsCli < Formula
  desc "Microsoft Teams CLI for AI agents and automation"
  homepage "http://msteamscli.com/"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/osodevops/ms-teams-cli/releases/download/v0.15.0/teams-v0.15.0-aarch64-apple-darwin.tar.gz"
      sha256 "42162c9e6be5071f5f720043f4959b4d449c6ff247bba743e2aa8605daf4ee0d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/osodevops/ms-teams-cli/releases/download/v0.15.0/teams-v0.15.0-x86_64-apple-darwin.tar.gz"
      sha256 "5137df33036fd0e68ae3d2f1bac4e5a5d67700374ebe9e5042ffd5cd8a3f408c"
    end
  end

  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/osodevops/ms-teams-cli/releases/download/v0.15.0/teams-v0.15.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d149eae2c955c289a1a3902aff9efcafb20bb804c270d3f132e495de5abbf11c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/osodevops/ms-teams-cli/releases/download/v0.15.0/teams-v0.15.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b947d6b6e3b7ce9f830085f2be9569de5e03dac3287d255672c7802fcb111d6a"
    end
  end

  def install
    bin.install "bin/teams"
    man1.install "share/man/man1/teams.1"
    man5.install "share/man/man5/teams-config.5"
    man7.install Dir["share/man/man7/*.7"]
    doc.install Dir["share/doc/teams/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/teams --version")
    assert_match "Microsoft Teams CLI", shell_output("#{bin}/teams --help")
  end
end
