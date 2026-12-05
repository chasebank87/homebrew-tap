cask "nura" do
  version "0.1.0-beta.5"
  sha256 "11f37df0f5a9674098a7fbea26cd751986ee604046f358f9892f34ac84355e23"

  url "https://github.com/chasebank87/nura/releases/download/v#{version}/Nura-#{version}-universal.dmg"
  name "Nura"
  desc "Private, encrypted customer book for insurance agents"
  homepage "https://github.com/chasebank87/nura"

  depends_on macos: :ventura

  app "Nura.app"

  uninstall quit: "com.chasebank87.nura"

  # The vault stays on uninstall, and on zap too. Deleting it must be the user's own choice.
end
