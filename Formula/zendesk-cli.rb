class ZendeskCli < Formula
  desc "OAuth-first CLI for Zendesk support operations, scripts and AI agents"
  homepage "https://github.com/osodevops/zendesk-cli"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/osodevops/zendesk-cli/releases/download/v0.1.3/zdk-v0.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "9ca0f8384376e58484a45fd0edc840bc59b7c886ec9956d7d6e6cbe33ccaf9c0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/osodevops/zendesk-cli/releases/download/v0.1.3/zdk-v0.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "a663875d79cd37ee38ae6727750fc8c169f9308203d5fff0c2b5af1860c1f3e5"
    end
  end

  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/osodevops/zendesk-cli/releases/download/v0.1.3/zdk-v0.1.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "269a8db597f3b7139bf41c050cebae7f65653b433a2822fab7cc82d8f4661423"
    end
    if Hardware::CPU.intel?
      url "https://github.com/osodevops/zendesk-cli/releases/download/v0.1.3/zdk-v0.1.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d6221baae2167c04398430f8fe943589848e1376fa4172284d17e4ea04d5da93"
    end
  end

  def install
    bin.install "bin/zdk"
    man1.install Dir["share/man/man1/*.1"]
    bash_completion.install "share/completions/zdk.bash" => "zdk"
    zsh_completion.install "share/completions/_zdk"
    fish_completion.install "share/completions/zdk.fish"
    doc.install Dir["share/doc/zendesk-cli/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zdk --version")
    assert_match "Zendesk", shell_output("#{bin}/zdk --help")
  end
end
