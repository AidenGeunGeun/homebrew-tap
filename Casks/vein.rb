cask "vein" do
  version "0.2.1"
  sha256 "4bcf2ccd12df78d9cad99cb7b8f8ffe01abc38a0c63e44fb222c038eb798723e"

  url "https://github.com/AidenGeunGeun/Vein/releases/download/v#{version}/Vein.dmg"
  name "Vein"
  desc "Transcribes long recordings on Apple silicon"
  homepage "https://github.com/AidenGeunGeun/Vein"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Vein.app"
  binary "#{appdir}/Vein.app/Contents/Helpers/vein"

  # Vein refuses while it records.
  uninstall quit: "io.github.aidengeungeun.vein"

  # Not the transcripts in ~/Vein, and not recordings that have no transcript yet.
  zap trash: [
        "~/Library/Application Support/Vein/.unfinished",
        "~/Library/Application Support/Vein/chips.blood",
        "~/Library/Application Support/Vein/encoder",
        "~/Library/Application Support/Vein/encoder-fp16",
        "~/Library/Application Support/Vein/model",
        "~/Library/Application Support/Vein/running",
        "~/Library/Application Support/Vein/socket",
        "~/Library/Application Support/Vein/starting",
        "~/Library/Application Support/Vein/tuning.json",
        "~/Library/Caches/io.github.aidengeungeun.vein",
        "~/Library/HTTPStorages/io.github.aidengeungeun.vein",
        "~/Library/Preferences/io.github.aidengeungeun.vein.plist",
      ],
      rmdir: "~/Library/Application Support/Vein"
end
