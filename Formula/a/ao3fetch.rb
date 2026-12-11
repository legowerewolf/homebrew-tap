class Ao3fetch < Formula
  desc "Tool for collecting work URLs from AO3 list views"
  homepage "https://github.com/legowerewolf/AO3fetch"
  url "https://github.com/legowerewolf/AO3fetch.git", tag: "v2.1.11", revision: "7e5607bcbaf5173b1c9737d962943289cd664c86"
  license "MIT"

  bottle do
    root_url "https://github.com/legowerewolf/homebrew-tap/releases/download/ao3fetch-2.1.11"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "baf598c220dedfe728ed1b742b2006a557eeb18aa393a60c2e085829816e5200"
    sha256 cellar: :any,                 x86_64_linux: "2980fee803ca7b2c4ee1df9dfb690a215bd0ad3e0e4a76beaa431ff23e1f0852"
  end

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X 'github.com/legowerewolf/AO3fetch/buildinfo.RefName=v#{version}'")
  end

  test do
    assert_includes shell_output("#{bin}/ao3fetch -version"), version
  end
end
