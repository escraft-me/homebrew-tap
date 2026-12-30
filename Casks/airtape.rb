cask "airtape" do
  version "1.0.1"
  sha256 "f708c2753188125cd60295de4e209793c349870f0b53ec82398c93a79b299e4c"

  url "https://github.com/escraft-me/AirTape/releases/download/v#{version}/AirTape-#{version}.dmg"
  name "AirTape"
  desc "Record system and microphone audio with optional local transcription"
  homepage "https://github.com/escraft-me/AirTape"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"
  app "AirTape.app"

  caveats <<~EOS
    AirTape v#{version} is ad-hoc signed and has not been notarized by Apple.
    Verify the download before using --no-quarantine or running:
      xattr -dr com.apple.quarantine /Applications/AirTape.app
  EOS
end
