class N2nNexusHost < Formula
  desc "Host of n2n-nexus: lets Claude Code, Codex, pi and Antigravity conversations find and message each other"
  homepage "https://github.com/n2ns/n2n-nexus"
  url "https://github.com/n2ns/n2n-nexus/archive/refs/tags/host-v0.16.1.tar.gz"
  version "0.16.1"
  sha256 "722dda7c300668311181cd92d11ff4c2daf7fadb18f6c8e429f9b8cd341f23c8"
  license "Apache-2.0"

  option "with-nexus-recipe-e1b86ddaedd563e19eb77fe77b1fe8dc94d16e59039cfd1ee3efcb37523d40d9", "Require this release recipe during an automatic update"
  depends_on "go" => :build

  def install
    expected = ENV["N2N_NEXUS_BREW_RECIPE"]
    raise "The formula changed during the update" if expected && expected != "e1b86ddaedd563e19eb77fe77b1fe8dc94d16e59039cfd1ee3efcb37523d40d9"
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}"), "./host/cmd/n2n-nexus-host"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/n2n-nexus-host version").strip
  end
end
