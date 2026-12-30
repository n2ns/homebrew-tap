class N2nNexusHost < Formula
  desc "Host of n2n-nexus: lets Claude Code, Codex, pi and Antigravity conversations find and message each other"
  homepage "https://github.com/n2ns/n2n-nexus"
  url "https://github.com/n2ns/n2n-nexus/archive/refs/tags/host-v0.25.0.tar.gz"
  version "0.25.0"
  sha256 "49f4ca8ae812765392201e805ad1ddc7701db3a6f5728873c447a450d58e8085"
  license "Apache-2.0"

  option "with-nexus-recipe-6cf4fd7531cbe77138e78aca6f5a1129a8bbfc7cc8e716e3b4236555dddba25a", "Require this release recipe during an automatic update"
  depends_on "go" => :build

  def install
    expected = ENV["N2N_NEXUS_BREW_RECIPE"]
    raise "The formula changed during the update" if expected && expected != "6cf4fd7531cbe77138e78aca6f5a1129a8bbfc7cc8e716e3b4236555dddba25a"
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}"), "./host/cmd/n2n-nexus-host"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/n2n-nexus-host version").strip
  end
end
