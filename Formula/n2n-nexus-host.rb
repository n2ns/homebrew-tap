class N2nNexusHost < Formula
  desc "Host of n2n-nexus: lets Claude Code, Codex, pi and Antigravity conversations find and message each other"
  homepage "https://github.com/n2ns/n2n-nexus"
  url "https://github.com/n2ns/n2n-nexus/archive/refs/tags/host-v0.23.0.tar.gz"
  version "0.23.0"
  sha256 "b8a54a3528dd9c6ce146d36a4570adf1a0328ea6618f35e0a954e4218040b7a6"
  license "Apache-2.0"

  option "with-nexus-recipe-22b990afa4d0e3f612b11da144309afdcc73074ac369e8a494d586a466a1bbc2", "Require this release recipe during an automatic update"
  depends_on "go" => :build

  def install
    expected = ENV["N2N_NEXUS_BREW_RECIPE"]
    raise "The formula changed during the update" if expected && expected != "22b990afa4d0e3f612b11da144309afdcc73074ac369e8a494d586a466a1bbc2"
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}"), "./host/cmd/n2n-nexus-host"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/n2n-nexus-host version").strip
  end
end
