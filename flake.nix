# SPDX-License-Identifier: AGPL-3.0-or-later
{
  description = "anki-desktop-ftl: Anki's desktop strings, AnkiQuest-Anki's ftl/qt-repo";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    # The dev shells, formatter and pinned toolchains of every AnkiQuest
    # repository.
    ankiquest-dev = {
      url = "github:AnkiQuest/Infra";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    self,
    nixpkgs,
    ankiquest-dev,
  }: let
    forAllSystems = nixpkgs.lib.genAttrs ankiquest-dev.lib.systems;
  in {
    inherit (ankiquest-dev) formatter;

    # Strings only: AnkiQuest/Infra's default shell is enough.
    devShells = forAllSystems (system: {
      default = ankiquest-dev.devShells.${system}.default;
    });

    checks = forAllSystems (system: {
      format = ankiquest-dev.lib.formatCheck nixpkgs.legacyPackages.${system} self;
    });
  };
}
