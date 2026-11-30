class Devcap < Formula
  desc "Aggregate git commits across repos for standups and time tracking"
  homepage "https://github.com/konradmichalik/devcap"
  version "0.7.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/konradmichalik/devcap/releases/download/v#{version}/devcap-arm64-apple-darwin.tar.gz"
      sha256 "442d4998eb9a83fbc6f98dc7ab6872ecca01223a999f78d12cecc61b2647d899"
    end

    on_intel do
      url "https://github.com/konradmichalik/devcap/releases/download/v#{version}/devcap-x86_64-apple-darwin.tar.gz"
      sha256 "331edbced08c86ad91b7eba8fd363b6ea6fa4f6bd911f2a1c4ade6ccc24b1945"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/konradmichalik/devcap/releases/download/v#{version}/devcap-arm64-unknown-linux-musl.tar.gz"
      sha256 "52c436e8b14a06c7b9f1bf6fb889b8a29be220b3864d9ef2cfa0b49a7b8fc709"
    end

    on_intel do
      url "https://github.com/konradmichalik/devcap/releases/download/v#{version}/devcap-x86_64-unknown-linux-musl.tar.gz"
      sha256 "31343959df1abfc987c10f3568981a9543b81ea91726ec8944122096c53ddc09"
    end
  end

  def install
    bin.install "devcap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/devcap --version")
  end
end
