class Hipmmcode < Formula
  desc "Provider-agnostic AI coding agent for your terminal"
  homepage "https://github.com/HiPMMAI/hipmmcode"
  version "1.3.18"
  url "https://www.hipmmai.com/hipmmcode/releases/v1.3.18/hipmmcode-v1.3.18-darwin-universal.tar.gz"
  sha256 "c5379f2ff756f050987452bb0cfd21fe27e5ffe65df81289c621abbdb0851f14"

  def install
    bin.install "hipmmcode"
    # Short launcher name.
    bin.install_symlink "hipmmcode" => "hm"
    # L1 default skills (docx/pptx/design/…) for first-launch sync.
    if File.directory?("default-skills")
      (share/"hipmmcode").install "default-skills"
    end
  end

  test do
    assert_match "hipmmcode", shell_output("#{bin}/hipmmcode --version")
  end
end
