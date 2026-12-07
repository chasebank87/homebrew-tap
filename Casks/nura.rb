cask "nura" do
  version "0.1.0-beta.13"
  sha256 "089f0c9ac2bd6c2154f89812833dfb3fef7f875401cb010637cd5aa6536ec4e2"

  url "https://github.com/chasebank87/nura/releases/download/v#{version}/Nura-#{version}-universal.dmg"
  name "Nura"
  desc "Private, encrypted customer book for insurance agents"
  homepage "https://github.com/chasebank87/nura"

  depends_on macos: :ventura

  app "Nura.app"

  uninstall quit: "com.chasebank87.nura"

  # The vault stays on uninstall, and on zap too. Deleting it must be the user's own choice.
end
