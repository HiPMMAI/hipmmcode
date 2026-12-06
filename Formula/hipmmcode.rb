class Hipmmcode < Formula
  desc "Provider-agnostic AI coding agent for your terminal"
  homepage "https://github.com/HiPMMAI/hipmmcode"
  version "1.3.16"
  url "https://www.hipmmai.com/hipmmcode/releases/v1.3.16/hipmmcode-v1.3.16-darwin-universal.tar.gz"
  sha256 "473353901bd2a5e8148fa2822a1a4a8606fc0fe1b4e7d3711a5ef0f770d50324"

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
