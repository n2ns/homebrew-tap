class N2nNexusHost < Formula
  desc "Host of n2n-nexus: lets Claude Code, Codex, pi and Antigravity conversations find and message each other"
  homepage "https://github.com/n2ns/n2n-nexus"
  url "https://github.com/n2ns/n2n-nexus/archive/refs/tags/host-v0.19.1.tar.gz"
  version "0.19.1"
  sha256 "0387a125ee967236ccd3230b0c8836b1cf44dce0ced7b32626b2b9d6c2298c1b"
  license "Apache-2.0"

  option "with-nexus-recipe-23cee1aec2da233ffc4520546994a3677091fb9de06dbc312c1c90720321b7ef", "Require this release recipe during an automatic update"
  depends_on "go" => :build

  def install
    expected = ENV["N2N_NEXUS_BREW_RECIPE"]
    raise "The formula changed during the update" if expected && expected != "23cee1aec2da233ffc4520546994a3677091fb9de06dbc312c1c90720321b7ef"
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}"), "./host/cmd/n2n-nexus-host"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/n2n-nexus-host version").strip
  end
end
