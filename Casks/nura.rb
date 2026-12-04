cask "nura" do
  version "0.1.0-beta.1"
  sha256 "660a3976a6b72b18ddaaa7c2c513db50caa2c7b3336a4be282af3a742af93068"

  url "https://github.com/chasebank87/nura/releases/download/v#{version}/Nura-#{version}-universal.dmg"
  name "Nura"
  desc "Private, encrypted customer book for insurance agents"
  homepage "https://github.com/chasebank87/nura"

  depends_on macos: ">= :ventura"

  app "Nura.app"

  uninstall quit: "com.chasebank87.nura"

  # The vault stays on uninstall, and on zap too. Deleting it must be the user's own choice.
end
