class N2nNexusHost < Formula
  desc "Host of n2n-nexus: lets Claude Code, Codex, pi and Antigravity conversations find and message each other"
  homepage "https://github.com/n2ns/n2n-nexus"
  url "https://github.com/n2ns/n2n-nexus/archive/refs/tags/host-v0.21.0.tar.gz"
  version "0.21.0"
  sha256 "d9e1f0f9f4ffe6a2f067cdfa6c176ad4bd788a87e4cd799b4c87980e0ab13645"
  license "Apache-2.0"

  option "with-nexus-recipe-5099c1f75987c1406364afb4e4c359ed72f37ab4de9e04379cc86a4d103efc6c", "Require this release recipe during an automatic update"
  depends_on "go" => :build

  def install
    expected = ENV["N2N_NEXUS_BREW_RECIPE"]
    raise "The formula changed during the update" if expected && expected != "5099c1f75987c1406364afb4e4c359ed72f37ab4de9e04379cc86a4d103efc6c"
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}"), "./host/cmd/n2n-nexus-host"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/n2n-nexus-host version").strip
  end
end
