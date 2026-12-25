class Hipmmcode < Formula
  desc "Provider-agnostic AI coding agent for your terminal"
  homepage "https://github.com/HiPMMAI/hipmmcode"
  version "1.3.20"
  url "https://www.hipmmai.com/hipmmcode/releases/v1.3.20/hipmmcode-v1.3.20-darwin-universal.tar.gz"
  sha256 "3323bf87f1e1a68097f129f41a6f8004983ed9c7a15867243f6cae4794677eb7"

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
