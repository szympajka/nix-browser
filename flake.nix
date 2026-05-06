{
  description = "A nix-darwin module to declaratively set the default web browser on macOS";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    darwin.url = "github:LnL7/nix-darwin";
    flake-utils.url = "github:numtide/flake-utils";
    systems.url = "github:nix-systems/default";
  };

  outputs = { self, nixpkgs, darwin, flake-utils, systems, ... }:
    {
      # The main darwin module
      darwinModules.default-browser = import ./modules/default-browser.nix;
      
      # Alias for convenience
      darwinModules.default = self.darwinModules.default-browser;
      
      # Helper for cross-platform support (future-proofing)
      default = flake-utils.lib.eachSystem [systems] (system: {
        # Package exports can be added here when needed
      });
    };
}