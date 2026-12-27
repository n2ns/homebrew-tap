class N2nNexusHost < Formula
  desc "Host of n2n-nexus: lets Claude Code, Codex, pi and Antigravity conversations find and message each other"
  homepage "https://github.com/n2ns/n2n-nexus"
  url "https://github.com/n2ns/n2n-nexus/archive/refs/tags/host-v0.22.2.tar.gz"
  version "0.22.2"
  sha256 "6ff8e2d647918067c5f2f225ab16d2f61402194bd19ca92e23353f87deaa1b0b"
  license "Apache-2.0"

  option "with-nexus-recipe-7da2eb84d8aa72bfc4f5706ea9cd020efc249f913da37f4e5f89c55d4e0a8825", "Require this release recipe during an automatic update"
  depends_on "go" => :build

  def install
    expected = ENV["N2N_NEXUS_BREW_RECIPE"]
    raise "The formula changed during the update" if expected && expected != "7da2eb84d8aa72bfc4f5706ea9cd020efc249f913da37f4e5f89c55d4e0a8825"
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}"), "./host/cmd/n2n-nexus-host"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/n2n-nexus-host version").strip
  end
end
