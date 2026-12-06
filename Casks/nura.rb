cask "nura" do
  version "0.1.0-beta.11"
  sha256 "a978699bcde9513f3ab1d912795de1aa9be4c8aa2fd539979d1f367e2d1c6167"

  url "https://github.com/chasebank87/nura/releases/download/v#{version}/Nura-#{version}-universal.dmg"
  name "Nura"
  desc "Private, encrypted customer book for insurance agents"
  homepage "https://github.com/chasebank87/nura"

  depends_on macos: :ventura

  app "Nura.app"

  uninstall quit: "com.chasebank87.nura"

  # The vault stays on uninstall, and on zap too. Deleting it must be the user's own choice.
end
