cask "nura" do
  version "0.1.0-beta.4"
  sha256 "e4a2f9e16433b29aa20a43f68d15e0e9ba4bd79eb498dd0d21e3063119e518c0"

  url "https://github.com/chasebank87/nura/releases/download/v#{version}/Nura-#{version}-universal.dmg"
  name "Nura"
  desc "Private, encrypted customer book for insurance agents"
  homepage "https://github.com/chasebank87/nura"

  depends_on macos: :ventura

  app "Nura.app"

  uninstall quit: "com.chasebank87.nura"

  # The vault stays on uninstall, and on zap too. Deleting it must be the user's own choice.
end
