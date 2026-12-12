class N2nNexusHost < Formula
  desc "Host of n2n-nexus: lets Claude Code, Codex, pi and Antigravity conversations find and message each other"
  homepage "https://github.com/n2ns/n2n-nexus"
  url "https://github.com/n2ns/n2n-nexus/archive/refs/tags/host-v0.17.0.tar.gz"
  version "0.17.0"
  sha256 "25c8351f49d9d6ab70746841064e5070acede43570b6292095d87af713349dc7"
  license "Apache-2.0"

  option "with-nexus-recipe-4d1d0dc3e1f67c6aed43bde2cbd0d3da09e835a1cae3bea1caff8837a1ffc761", "Require this release recipe during an automatic update"
  depends_on "go" => :build

  def install
    expected = ENV["N2N_NEXUS_BREW_RECIPE"]
    raise "The formula changed during the update" if expected && expected != "4d1d0dc3e1f67c6aed43bde2cbd0d3da09e835a1cae3bea1caff8837a1ffc761"
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}"), "./host/cmd/n2n-nexus-host"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/n2n-nexus-host version").strip
  end
end
