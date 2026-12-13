class HypeMac < Formula
  desc "Visual Markdown slide editor with PDF and PowerPoint export"
  homepage "https://github.com/leo-dias/hype"
  url "https://github.com/leo-dias/hype/archive/refs/tags/v0.7.1.3.tar.gz"
  sha256 "9ab9b6c9160ab5ff85906a7c6f0fd16b76e2f5a0b71e02fb286f9c809ddb5c2f"
  license "MIT"

  depends_on "cmake" => :build
  depends_on "pkgconf" => :build
  depends_on "ffmpeg"
  depends_on :macos
  depends_on "qtbase"
  depends_on "qtdeclarative"
  depends_on "qtimageformats"
  depends_on "qtmultimedia"
  depends_on "qtsvg"
  depends_on "source-highlight"
  depends_on "webp"

  def install
    system "cmake", "-S", ".", "-B", "build", *std_cmake_args
    system "cmake", "--build", "build", "--target", "hype"
    prefix.install "build/Hype.app"
    bin.install_symlink prefix/"Hype.app/Contents/MacOS/Hype" => "hype-mac"
  end

  def caveats
    <<~EOS
      Launch with: hype-mac open
      To add Hype to Finder:
        mkdir -p ~/Applications
        ln -s "#{opt_prefix}/Hype.app" ~/Applications/Hype.app
    EOS
  end

  test do
    (testpath/"slides.md").write("# Hello\n\n---\n\n# World\n")
    system bin/"hype-mac", "slides.md", "--pdf", "slides.pdf"
    assert_equal "%PDF", (testpath/"slides.pdf").binread(4)
    assert_match "paper-light", shell_output("#{bin}/hype-mac themes --json")
  end
end
