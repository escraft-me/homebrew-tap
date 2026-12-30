cask "airtape" do
  version "1.0.0"
  sha256 "af3acfbdf5303adb12aa6bacc48c826e1d202067ad59931a9314f20601c2a34c"

  url "https://github.com/escraft-me/AirTape/releases/download/v#{version}/AirTape-#{version}.dmg"
  name "AirTape"
  desc "Record system and microphone audio with optional local transcription"
  homepage "https://github.com/escraft-me/AirTape"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"
  app "AirTape.app"

  caveats <<~EOS
    AirTape v1.0.0 is ad-hoc signed and has not been notarized by Apple.
    Verify the download before using --no-quarantine or running:
      xattr -dr com.apple.quarantine /Applications/AirTape.app
  EOS
end
