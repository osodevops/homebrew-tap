class TeamsCli < Formula
  desc "Microsoft Teams CLI for AI agents and automation"
  homepage "http://msteamscli.com/"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/osodevops/ms-teams-cli/releases/download/v0.14.0/teams-v0.14.0-aarch64-apple-darwin.tar.gz"
      sha256 "3a787dfd37dadf386f7138f3104c407a833e4ba0523b17552804846cff23cb5f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/osodevops/ms-teams-cli/releases/download/v0.14.0/teams-v0.14.0-x86_64-apple-darwin.tar.gz"
      sha256 "1c7ed9b57e6414aaa158444823037a3cfd1fb55424ea80ab90a41f9bfe50b6a4"
    end
  end

  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/osodevops/ms-teams-cli/releases/download/v0.14.0/teams-v0.14.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3418fc90296bf5f660468ecd952b84700f4e99f8e54442f86d2c65401dde140f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/osodevops/ms-teams-cli/releases/download/v0.14.0/teams-v0.14.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "25813da8902d10f17a41f3f69923c03654ffd62d9bf9df6ff02c424584044d20"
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
