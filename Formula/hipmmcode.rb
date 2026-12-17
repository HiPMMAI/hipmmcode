class Hipmmcode < Formula
  desc "Provider-agnostic AI coding agent for your terminal"
  homepage "https://github.com/HiPMMAI/hipmmcode"
  version "1.3.19"
  url "https://www.hipmmai.com/hipmmcode/releases/v1.3.19/hipmmcode-v1.3.19-darwin-universal.tar.gz"
  sha256 "2c66cbbb4b6371a4b1bd4ba4ae160d2a0dad0706e719ba884f9ba4b8dbf62ca6"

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
