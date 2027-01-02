cask "station-engine" do
  version "1.24.0"
  sha256 "b6e5002a6d2208671a1a73c340c5d55d442847d49fa6f97c50f516c8bb6a581e"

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
