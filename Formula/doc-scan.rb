class DocScan < Formula
  desc "Turn photos of documents into clean scans (perspective fix, shadow removal, PDF)"
  homepage "https://github.com/jjmean2/doc-scan"
  url "https://github.com/jjmean2/doc-scan.git",
      tag:      "v0.1.0",
      revision: "ff09a67b1e8d05d9b529b4479d922bdc5a9b0cc2"
  head "https://github.com/jjmean2/doc-scan.git", branch: "main"

  depends_on macos: :ventura # CIDocumentEnhancer needs macOS 13+
  uses_from_macos "swift" => :build

  def install
    system "swift", "build", *std_swift_args
    bin.install ".build/release/scan"
  end

  test do
    assert_match "scan #{version}", shell_output("#{bin}/scan --version")
    assert_match "usage", shell_output("#{bin}/scan 2>&1", 2)
  end
end
