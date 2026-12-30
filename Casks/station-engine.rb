cask "station-engine" do
  version "1.23.2"
  sha256 "bc3f31e22550349331498c0240b85c8ce95903125cb1730ac090aa504fa2a354"

  url "https://github.com/teya-engineering/code-station/releases/download/v#{version}/station-engine-#{version}-macos-arm64.zip"
  name "Code Station engine"
  desc "Session engine for Code Station that runs agents with no window"
  homepage "https://teya-engineering.github.io/code-station/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  # The engine finds its resource bundle beside the real file, so the link on the PATH
  # can point into the Caskroom.
  binary "station-engine-#{version}-macos-arm64/station-engine"

  # No zap: on a Mac the engine keeps its data in the same folders as the app.
end
