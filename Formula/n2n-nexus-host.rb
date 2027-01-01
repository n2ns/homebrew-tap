class N2nNexusHost < Formula
  desc "Host of n2n-nexus: lets Claude Code, Codex, pi and Antigravity conversations find and message each other"
  homepage "https://github.com/n2ns/n2n-nexus"
  url "https://github.com/n2ns/n2n-nexus/archive/refs/tags/host-v0.25.1.tar.gz"
  version "0.25.1"
  sha256 "8a4af2511b413e46db5704452ae6bb867391d0fb5919478c4f0b00001c6513c5"
  license "Apache-2.0"

  option "with-nexus-recipe-5646decd09d1fdeba8182a2b6f9b979f0777adbcf553bc2f1df929c43c6455f6", "Require this release recipe during an automatic update"
  depends_on "go" => :build

  def install
    expected = ENV["N2N_NEXUS_BREW_RECIPE"]
    raise "The formula changed during the update" if expected && expected != "5646decd09d1fdeba8182a2b6f9b979f0777adbcf553bc2f1df929c43c6455f6"
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}"), "./host/cmd/n2n-nexus-host"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/n2n-nexus-host version").strip
  end
end
