cask "nura" do
  version "0.1.0-beta.12"
  sha256 "672f823a6b90b11b9681552bc5c0eb2d4b75b418db4e46f2d78ab8601c662e89"

  url "https://github.com/chasebank87/nura/releases/download/v#{version}/Nura-#{version}-universal.dmg"
  name "Nura"
  desc "Private, encrypted customer book for insurance agents"
  homepage "https://github.com/chasebank87/nura"

  depends_on macos: :ventura

  app "Nura.app"

  uninstall quit: "com.chasebank87.nura"

  # The vault stays on uninstall, and on zap too. Deleting it must be the user's own choice.
end
