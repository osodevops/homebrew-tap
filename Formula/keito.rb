class Keito < Formula
  desc "CLI for AI agents and humans to track billable time against Keito"
  homepage "https://github.com/osodevops/keito-cli"
  version "0.1.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/osodevops/keito-cli/releases/download/v0.1.10/keito-aarch64-apple-darwin.tar.gz"
      sha256 "5751fdd75aa00dcede07124dc03827e6f4cf73e83ac1b64e0f3c5ff2e3ae54ed"
    else
      url "https://github.com/osodevops/keito-cli/releases/download/v0.1.10/keito-x86_64-apple-darwin.tar.gz"
      sha256 "d77833bc97935ede225ee304f952e6258af62b26752d6c0bfcdf4738752f7197"
    end
  end

  on_linux do
    url "https://github.com/osodevops/keito-cli/releases/download/v0.1.10/keito-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "2ab0de96e9fa86d741bf8f00b7d3bb404e299741d1e7b8bcf0730112151c85d8"
  end

  def install
    bin.install "keito"
  end

  test do
    assert_match "keito #{version}", shell_output("#{bin}/keito --version")
  end
end
