class N2nNexusHost < Formula
  desc "Host of n2n-nexus: lets Claude Code, Codex, pi and Antigravity conversations find and message each other"
  homepage "https://github.com/n2ns/n2n-nexus"
  url "https://github.com/n2ns/n2n-nexus/archive/refs/tags/host-v0.24.0.tar.gz"
  version "0.24.0"
  sha256 "cb55af6c1871dc7c2d08022103b35c99defea63efacbc2c2a46648a33ec90fcc"
  license "Apache-2.0"

  option "with-nexus-recipe-72a4164c8c2112210ab08d7a1e44b661af600b925cb53f1826ea40bb7987e77d", "Require this release recipe during an automatic update"
  depends_on "go" => :build

  def install
    expected = ENV["N2N_NEXUS_BREW_RECIPE"]
    raise "The formula changed during the update" if expected && expected != "72a4164c8c2112210ab08d7a1e44b661af600b925cb53f1826ea40bb7987e77d"
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}"), "./host/cmd/n2n-nexus-host"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/n2n-nexus-host version").strip
  end
end
