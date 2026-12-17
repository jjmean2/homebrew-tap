class Inkover < Formula
  desc "Annotate screenshots from the clipboard"
  homepage "https://github.com/jjmean2/inkover"
  url "https://github.com/jjmean2/inkover.git",
      tag:      "v0.1.0",
      revision: "82781cfe4c488a1335aff8d341effb6d5befbeb9"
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

  service do
    run opt_prefix/"Inkover.app/Contents/MacOS/Inkover"
    process_type :interactive
  end

  def caveats
    <<~EOS
      Show the app in Finder's Applications folder (once):
        ln -s #{opt_prefix}/Inkover.app /Applications/
    EOS
  end

  test do
    system "codesign", "--verify", "--strict", prefix/"Inkover.app"
  end
end
