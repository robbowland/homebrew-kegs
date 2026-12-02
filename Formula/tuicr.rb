class Tuicr < Formula
  desc "Code review TUI with vim keybindings"
  homepage "https://github.com/robbowland/tuicr"
  url "https://github.com/robbowland/tuicr.git",
      branch:   "rb",
      revision: "3241e45911c313c0e776308b9f1841f159ebde2a"
  version "0.30.0-rb1"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuicr --version")
  end
end
