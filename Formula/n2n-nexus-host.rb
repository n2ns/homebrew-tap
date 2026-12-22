class N2nNexusHost < Formula
  desc "Host of n2n-nexus: lets Claude Code, Codex, pi and Antigravity conversations find and message each other"
  homepage "https://github.com/n2ns/n2n-nexus"
  url "https://github.com/n2ns/n2n-nexus/archive/refs/tags/host-v0.20.0.tar.gz"
  version "0.20.0"
  sha256 "d7da271740915988f5570e96e976d3fe6ff903c10f06838abe0bad11b7e77e2e"
  license "Apache-2.0"

  option "with-nexus-recipe-dfa3026b400b5c06139234eb7a73f4a570415782fd2944baf3d7f5b1a190532d", "Require this release recipe during an automatic update"
  depends_on "go" => :build

  def install
    expected = ENV["N2N_NEXUS_BREW_RECIPE"]
    raise "The formula changed during the update" if expected && expected != "dfa3026b400b5c06139234eb7a73f4a570415782fd2944baf3d7f5b1a190532d"
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}"), "./host/cmd/n2n-nexus-host"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/n2n-nexus-host version").strip
  end
end
