class DocScan < Formula
  desc "Turn photos of documents into clean scans (perspective fix, shadow removal, PDF)"
  homepage "https://github.com/jjmean2/doc-scan"
  url "https://github.com/jjmean2/doc-scan.git",
      tag:      "v0.2.0",
      revision: "121bb2135bd4bfd44d4dbf26f92bc8c31caad4f4"
  head "https://github.com/jjmean2/doc-scan.git", branch: "main"

  depends_on macos: :ventura # CIDocumentEnhancer needs macOS 13+
  uses_from_macos "swift" => :build

  def install
    system "swift", "build", *std_swift_args
    bin.install ".build/release/doc-scan"
  end

  test do
    assert_match "doc-scan #{version}", shell_output("#{bin}/doc-scan --version")
    assert_match "usage", shell_output("#{bin}/doc-scan 2>&1", 2)
  end
end
