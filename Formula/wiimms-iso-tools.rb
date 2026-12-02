class WiimmsIsoTools < Formula
  desc "Manage Wii and GameCube disc images: ISO, WBFS, WDF, WIA, RVZ, CISO, GCZ"
  homepage "https://github.com/travisreed-dfw/wiimms-iso-tools"
  url "https://github.com/travisreed-dfw/wiimms-iso-tools/archive/refs/tags/v3.06-fork.3.tar.gz"
  version "3.06-fork.3"
  sha256 "0b7a59cc1abf22737cc096b868b4224e9302643b7d13efe98fe69c8d19e7b397"
  license "GPL-2.0-or-later"
  head "https://github.com/travisreed-dfw/wiimms-iso-tools.git", branch: "master"

  uses_from_macos "ncurses"
  uses_from_macos "zlib"

  def install
    cd "project" do
      # The share path is compiled in, so the build needs the prefix too.
      system "make", "PREFIX=#{prefix}"
      system "make", "install", "PREFIX=#{prefix}"
    end
  end

  def caveats
    <<~EOS
      The tools are wit, wwt and wdf. wfuse is not built on macOS.
      `wit GETTITLES` downloads current game titles into
        #{opt_share}/wit
      Run it again after each upgrade.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wit --version")
    assert_match version.to_s, shell_output("#{bin}/wwt --version")
    assert_match version.to_s, shell_output("#{bin}/wdf --version")
    assert_match "--rvz", shell_output("#{bin}/wit HELP COPY")
  end
end
