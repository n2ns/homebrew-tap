class N2nNexusHost < Formula
  desc "Host of n2n-nexus: lets Claude Code, Codex, pi and Antigravity conversations find and message each other"
  homepage "https://github.com/n2ns/n2n-nexus"
  url "https://github.com/n2ns/n2n-nexus/archive/refs/tags/host-v0.26.0.tar.gz"
  version "0.26.0"
  sha256 "39df0ad9ca16bbe188fdf64a7da612a61e5cd3705866e62a5d404b00558f0669"
  license "Apache-2.0"

  option "with-nexus-recipe-df866e09dc59084278bfafb6fbe87f820e74c927d44b3751866cce035bed98c5", "Require this release recipe during an automatic update"
  depends_on "go" => :build

  def install
    expected = ENV["N2N_NEXUS_BREW_RECIPE"]
    raise "The formula changed during the update" if expected && expected != "df866e09dc59084278bfafb6fbe87f820e74c927d44b3751866cce035bed98c5"
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}"), "./host/cmd/n2n-nexus-host"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/n2n-nexus-host version").strip
  end
end
