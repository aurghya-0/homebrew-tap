class MarksEntryVit < Formula
  desc "Terminal marks entry and review for VIT"
  homepage "https://github.com/aurghya-0/marks-entry-vit"
  version "0.3.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aurghya-0/marks-entry-vit/releases/download/v0.3.0/marks-entry-vit-macos-arm64.tar.gz"
      sha256 "9a246786fcce08306765c49aa3b37b610261a405273439218f34b3e52a201265"
    else
      url "https://github.com/aurghya-0/marks-entry-vit/releases/download/v0.3.0/marks-entry-vit-macos-x64.tar.gz"
      sha256 "e8d95f4f7bb0883daa245663ce8624c039818000ac5274847567c3ecbf55630c"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/aurghya-0/marks-entry-vit/releases/download/v0.3.0/marks-entry-vit-linux-x64.tar.gz"
      sha256 "c441b5d5081cc5d3699d946cac6e8d181ed40110f704ec05eaf9716ac2d02160"
    end
  end

  def install
    bin.install "marks-entry-vit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/marks-entry-vit version")
  end
end
