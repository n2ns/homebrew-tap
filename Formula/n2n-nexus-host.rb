class N2nNexusHost < Formula
  desc "Host of n2n-nexus: lets Claude Code, Codex, pi and Antigravity conversations find and message each other"
  homepage "https://github.com/n2ns/n2n-nexus"
  url "https://github.com/n2ns/n2n-nexus/archive/refs/tags/host-v0.18.0.tar.gz"
  version "0.18.0"
  sha256 "d6ccba0f0a9e819240a7e70bd75cb8234b9f316ed5fceb3e4a99904f0eb057ea"
  license "Apache-2.0"

  option "with-nexus-recipe-58501a350cf3f38404d8a7f27fe793244f21a99ec260fb2738882abba3eed789", "Require this release recipe during an automatic update"
  depends_on "go" => :build

  def install
    expected = ENV["N2N_NEXUS_BREW_RECIPE"]
    raise "The formula changed during the update" if expected && expected != "58501a350cf3f38404d8a7f27fe793244f21a99ec260fb2738882abba3eed789"
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}"), "./host/cmd/n2n-nexus-host"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/n2n-nexus-host version").strip
  end
end
