class N2nNexusHost < Formula
  desc "Host of n2n-nexus: lets Claude Code, Codex and pi conversations find and message each other"
  homepage "https://github.com/n2ns/n2n-nexus"
  url "https://github.com/n2ns/n2n-nexus/archive/refs/tags/host-v0.16.0.tar.gz"
  version "0.16.0"
  sha256 "e2ec8354e43557dc0a34f0ea59758cb19e9affcedf7e66eced83c7fbfe8238f3"
  license "Apache-2.0"

  option "with-nexus-recipe-1820dcfbf137637ee842908f654e4d48ee3afecc6c108f0ebffcdcd4e64003aa", "Require this release recipe during an automatic update"
  depends_on "go" => :build

  def install
    expected = ENV["N2N_NEXUS_BREW_RECIPE"]
    raise "The formula changed during the update" if expected && expected != "1820dcfbf137637ee842908f654e4d48ee3afecc6c108f0ebffcdcd4e64003aa"
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}"), "./host/cmd/n2n-nexus-host"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/n2n-nexus-host version").strip
  end
end
