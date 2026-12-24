class Inkover < Formula
  desc "Annotate screenshots from the clipboard"
  homepage "https://github.com/jjmean2/inkover"
  url "https://github.com/jjmean2/inkover.git",
      tag:      "v0.3.2",
      revision: "74a45f36124ea8815dacf606e2e2949bb34ecfa7"
  license "MIT"
  head "https://github.com/jjmean2/inkover.git", branch: "main"

  depends_on macos: :ventura
  uses_from_macos "swift" => :build

  def install
    # Homebrew already sandboxes the build, and SwiftPM's sandbox cannot nest inside it.
    system "./scripts/bundle.sh", "--disable-sandbox"
    prefix.install "build/Inkover.app"
    (bin/"inkover").write <<~SH
      #!/bin/bash
      exec /usr/bin/open -a "#{opt_prefix}/Inkover.app" "$@"
    SH
  end

  def caveats
    <<~EOS
      Start the app with `inkover`. To open it at login, turn on
      "로그인 시 자동 시작" in its menu bar menu (turn it off before uninstalling).

      Show the app in Finder's Applications folder (once):
        ln -s #{opt_prefix}/Inkover.app /Applications/
    EOS
  end

  test do
    system "codesign", "--verify", "--strict", prefix/"Inkover.app"
  end
end
