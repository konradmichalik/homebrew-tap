cask "ava" do
  version "0.1.0,v0.1.0"
  sha256 "81e68f9986650266207dc1a51ac58a874ede31434e9209a083e2681804422206"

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
