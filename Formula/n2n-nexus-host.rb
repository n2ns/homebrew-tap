class N2nNexusHost < Formula
  desc "Host of n2n-nexus: lets Claude Code, Codex, pi and Antigravity conversations find and message each other"
  homepage "https://github.com/n2ns/n2n-nexus"
  url "https://github.com/n2ns/n2n-nexus/archive/refs/tags/host-v0.22.1.tar.gz"
  version "0.22.1"
  sha256 "7b70e3b82793501250dfe22c3578e122ad4607e7f1c7248f5bb65be6e4577153"
  license "Apache-2.0"

  option "with-nexus-recipe-0eaef7c33dc162d56998470c615d35f037572fbfdfe253125dad16ca92c0450f", "Require this release recipe during an automatic update"
  depends_on "go" => :build

  def install
    expected = ENV["N2N_NEXUS_BREW_RECIPE"]
    raise "The formula changed during the update" if expected && expected != "0eaef7c33dc162d56998470c615d35f037572fbfdfe253125dad16ca92c0450f"
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}"), "./host/cmd/n2n-nexus-host"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/n2n-nexus-host version").strip
  end
end
