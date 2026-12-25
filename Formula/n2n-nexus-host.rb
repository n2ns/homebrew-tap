class N2nNexusHost < Formula
  desc "Host of n2n-nexus: lets Claude Code, Codex, pi and Antigravity conversations find and message each other"
  homepage "https://github.com/n2ns/n2n-nexus"
  url "https://github.com/n2ns/n2n-nexus/archive/refs/tags/host-v0.22.0.tar.gz"
  version "0.22.0"
  sha256 "d7b82c069892bb1bcb7f8bef96613ad15e5afc3c6f428415eeb15a18872a96ac"
  license "Apache-2.0"

  option "with-nexus-recipe-2b3ca3cc93b8753ed6b644146d688ea934aef2ad847240c1b94aee803438ac56", "Require this release recipe during an automatic update"
  depends_on "go" => :build

  def install
    expected = ENV["N2N_NEXUS_BREW_RECIPE"]
    raise "The formula changed during the update" if expected && expected != "2b3ca3cc93b8753ed6b644146d688ea934aef2ad847240c1b94aee803438ac56"
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}"), "./host/cmd/n2n-nexus-host"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/n2n-nexus-host version").strip
  end
end
