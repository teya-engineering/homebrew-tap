cask "station-engine" do
  version "1.21.4"
  sha256 "79d09692e39d97f9f4cdfa87fa626efb33d6c7804b444e4bd3567c312e25152b"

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
