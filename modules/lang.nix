{ pkgs, ...} : { # programming languages thingy idk
  home.packages = with pkgs; [
    beamPackages.elixir
    bison
    bun
    cargo
    cmake
    dotnet-sdk
    flex
    gcc
    gnumake
    go
    gradle
    kotlin
    lua
    meson
    nil
    nim
    ninja
    nodejs
    openjdk25
    perl
    perl
    php
    R
    ruby
    ruff
    shellcheck
    statix
    swift
    typescript
    yarn
  ];
}






