class Hipmmcode < Formula
  desc "Provider-agnostic AI coding agent for your terminal"
  homepage "https://github.com/HiPMMAI/hipmmcode"
  version "1.3.15"
  url "https://github.com/HiPMMAI/hipmmcode/releases/download/v1.3.15/hipmmcode-v1.3.15-darwin-universal.tar.gz"
  sha256 "2721205a2f527cfbcdc8cb42de5f0b875817a26780186277aaf731a5848e6f5a"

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
