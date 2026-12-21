# typed: false
# frozen_string_literal: true

class Sldr < Formula
  desc "A Byteowlz tool"
  homepage "https://github.com/byteowlz/sldr"
  version "0.12.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/byteowlz/sldr/releases/download/v0.12.1/sldr-v0.12.1-x86_64-apple-darwin.tar.gz"
      sha256 "e99cc6a76ad9e4dc5256d20337eabe018bc22dc8e6c46ac1d70d14d61489bcd3"
    end
    if Hardware::CPU.arm?
      url "https://github.com/byteowlz/sldr/releases/download/v0.12.1/sldr-v0.12.1-aarch64-apple-darwin.tar.gz"
      sha256 "394562f96147aae6f8561aa8011ade544eddbdacf5b477449e8451c4c45f2997"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/byteowlz/sldr/releases/download/v0.12.1/sldr-v0.12.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "834dc5990126b35d2b9db499440d3f48a973eff91d3cae9e00daed47cff356a4"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/byteowlz/sldr/releases/download/v0.12.1/sldr-v0.12.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5f9d3ce92049abfd868d12878fdbbf72da5163760624e9e908dcf77e4dcad88a"
    end
  end

  def install
    # byt-packaged tarballs stage executables under bin/; older flat
    # tarballs keep them at the archive root. Support both.
    if Dir.exist?("bin")
      bin.install Dir["bin/*"]
    else
      Dir.glob("*").each do |file|
        next if File.directory?(file)
        next unless File.executable?(file)
        bin.install file
      end
    end
  end

  test do
    system "#{bin}/sldr", "--version"
  end
end
