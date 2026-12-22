# Formula for finmgmt (macOS and Linuxbrew), pinned to v0.1.0.
#
# For a new version, update `version`, every `url`, and recompute each digest:
#   curl -L -s https://github.com/aurghya-0/finmgmt/releases/download/<tag>/<asset> | shasum -a 256

class Finmgmt < Formula
  desc "Personal finance manager in the terminal"
  homepage "https://github.com/aurghya-0/finmgmt"
  version "0.1.0"
  head "https://github.com/aurghya-0/finmgmt.git", branch: "main"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aurghya-0/finmgmt/releases/download/v0.1.0/finmgmt_0.1.0_darwin_arm64.tar.gz"
      sha256 "351c4b7239e8216cd9d85ae610064b7a6e59c85681b3f8a8ada126382b1cc8cf"
    else
      url "https://github.com/aurghya-0/finmgmt/releases/download/v0.1.0/finmgmt_0.1.0_darwin_amd64.tar.gz"
      sha256 "f780bee4a36ca4a11ab7ba145ae201d646ee545a396207a743b4a1e0047c65ef"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aurghya-0/finmgmt/releases/download/v0.1.0/finmgmt_0.1.0_linux_arm64.tar.gz"
      sha256 "d22807d606e3fba834fa8c8f6104072bf9611197c4a0af133507207bf5ec1115"
    else
      url "https://github.com/aurghya-0/finmgmt/releases/download/v0.1.0/finmgmt_0.1.0_linux_amd64.tar.gz"
      sha256 "71a3495823fb290bc3ff121d73df2f7919b8fd70be38453f7ee03fe57438b4ea"
    end
  end

  def install
    bin.install "finmgmt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/finmgmt version")
  end
end
