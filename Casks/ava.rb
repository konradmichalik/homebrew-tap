cask "ava" do
  version "0.1.1,v0.1.1"
  sha256 "a4ed72cf35bee0194d5352c83f1de506a743781732ea3b853957c9d8242fc1ca"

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
