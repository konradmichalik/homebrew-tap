cask "ava" do
  version "0.2.0,v0.2.0"
  sha256 "f611985d7bb25e01a413f290fd09e4768eee4fa316e9474560cabdc7edcd9c6f"

  url "https://github.com/konradmichalik/ava/releases/download/#{version.csv.second}/Ava-aarch64-apple-darwin.dmg"
  name "Ava"
  desc "Turn videos into animated AVIF, WebP and GIF and compare their sizes"
  homepage "https://github.com/konradmichalik/ava"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Ava.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Ava.app"]
  end

  zap trash: "~/Library/Preferences/com.konradmichalik.ava.plist"
end
