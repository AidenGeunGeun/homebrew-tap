cask "vein" do
  # Vein updates itself, so this always installs the latest release.
  version :latest
  sha256 :no_check

  url "https://github.com/AidenGeunGeun/Vein/releases/latest/download/Vein.dmg"
  name "Vein"
  desc "Transcribes long recordings on Apple silicon"
  homepage "https://github.com/AidenGeunGeun/Vein"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Vein.app"
  binary "#{appdir}/Vein.app/Contents/Helpers/vein"

  # Not the transcripts in ~/Vein, and not recordings that have no transcript yet.
  zap trash: [
    "~/Library/Application Support/Vein/encoder",
    "~/Library/Application Support/Vein/encoder-fp16",
    "~/Library/Application Support/Vein/model",
    "~/Library/Caches/io.github.aidengeungeun.vein",
    "~/Library/HTTPStorages/io.github.aidengeungeun.vein",
    "~/Library/Preferences/io.github.aidengeungeun.vein.plist",
  ]
end
