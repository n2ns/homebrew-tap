class N2nNexusHost < Formula
  desc "Host of n2n-nexus: lets Claude Code, Codex, pi and Antigravity conversations find and message each other"
  homepage "https://github.com/n2ns/n2n-nexus"
  url "https://github.com/n2ns/n2n-nexus/archive/refs/tags/host-v0.19.0.tar.gz"
  version "0.19.0"
  sha256 "8fd66962c462bedbdfdb50abfc41b3251af76d58abbc7766551da092bc3725da"
  license "Apache-2.0"

  option "with-nexus-recipe-e4270f63eed9da49810ffa2744a9d4c85d4788c71d1d9eab1b0ba7a826719f87", "Require this release recipe during an automatic update"
  depends_on "go" => :build

  def install
    expected = ENV["N2N_NEXUS_BREW_RECIPE"]
    raise "The formula changed during the update" if expected && expected != "e4270f63eed9da49810ffa2744a9d4c85d4788c71d1d9eab1b0ba7a826719f87"
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}"), "./host/cmd/n2n-nexus-host"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/n2n-nexus-host version").strip
  end
end
