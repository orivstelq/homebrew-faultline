class Faultline < Formula
  desc "Bounded loopback business-state verification"
  homepage "https://faultline.sidbajoji.dev/"
  version "0.3.0"
  license "Apache-2.0"
  on_macos do
    url "https://github.com/orivstelq/Faultline/archive/d16c1ccbaa768b9c07e7dedaf43daadcac9b9ec5.tar.gz"
    sha256 "6846c5b6c518953de13c662a8a018a0a51e0e07f73390f5f3e838f8ac5b86c57"
    depends_on "go" => :build
  end
  on_linux do
    on_arm do
      url "https://github.com/orivstelq/Faultline/releases/download/v0.3.0/faultline_0.3.0_linux_arm64.tar.gz"
      sha256 "435968092ac3fa775f84e7c1ff665d94a34593798b0dce7509c2603478650c70"
    end
    on_intel do
      url "https://github.com/orivstelq/Faultline/releases/download/v0.3.0/faultline_0.3.0_linux_amd64.tar.gz"
      sha256 "41471b29ad4f8dd96916fa891b603fc0618b9486f30718eb6c8f4c772fa37919"
    end
  end

  def fetch
    if OS.mac?
      ENV["GOTOOLCHAIN"] = "local"
      system "go", "mod", "download"
    end
  end

  def install
    if OS.mac?
      ENV["CGO_ENABLED"] = "0"
      ENV["GOTOOLCHAIN"] = "local"
      ENV["GOPROXY"] = "off"
      system "go", "build", "-mod=readonly", "-trimpath", "-buildvcs=false", "-o", bin/"faultline", "./cmd/faultline"
    else
      bin.install "faultline"
    end
    pkgshare.install "examples", "docs", "licenses"
  end

  test do
    require "shellwords"
    assert_match "faultline 0.3.0", shell_output((bin/"faultline").to_s.shellescape + " version")
    system bin/"faultline", "plan", pkgshare/"examples/seeded-delays.yaml"
  end
end
