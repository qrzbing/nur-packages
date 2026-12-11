# This file describes your repository contents.
# It should return a set of nix derivations
# and optionally the special attributes `lib`, `nixosModules` and `overlays`.
# It should NOT import <nixpkgs>. Instead, you should take pkgs as an argument.
# Having pkgs default to <nixpkgs> is fine though, and it lets you use short
# commands such as:
#     nix-build -A mypackage

{
  pkgs ? import <nixpkgs> { },
}:

let
  sources = pkgs.callPackage ./_sources/generated.nix { };
in
{
  # The `lib`, `nixosModules`, and `overlays` names are special
  lib = import ./lib { inherit pkgs; }; # functions
  nixosModules = import ./nixos-modules; # NixOS modules
  overlays = import ./overlays; # nixpkgs overlays

  ast-grep-skills = pkgs.callPackage ./pkgs/ast-grep-skills { };
  audiveris = pkgs.callPackage ./pkgs/audiveris { };
  burpsuite-mcp-proxy = pkgs.callPackage ./pkgs/burpsuite-mcp-proxy { };
  ida-no-mcp = pkgs.callPackage ./pkgs/ida-no-mcp { };
  lanxin = pkgs.callPackage ./pkgs/lanxin { };
  mattpocock-skills = pkgs.callPackage ./pkgs/mattpocock-skills { };
  musescore = pkgs.callPackage ./pkgs/musescore { };
  opentrace = pkgs.callPackage ./pkgs/opentrace {
    source = sources.opentrace;
  };
  paseo = pkgs.callPackage ./pkgs/paseo { };
  ponytail-skills = pkgs.callPackage ./pkgs/ponytail-skills { };
  quartz = pkgs.callPackage ./pkgs/quartz { };
  qylock = pkgs.callPackage ./pkgs/qylock { };
  reverse-skills = pkgs.callPackage ./pkgs/reverse-skills { };
  sam-toki-mouse-cursors = pkgs.callPackage ./pkgs/sam-toki-mouse-cursors {
    source = sources.sam-toki-mouse-cursors;
  };
  star-rail-grub-theme-firefly-cn = pkgs.callPackage ./pkgs/star-rail-grub-theme-firefly-cn {
    source = sources.star-rail-grub-theme-firefly-cn;
  };
  tiny-dlna = pkgs.callPackage ./pkgs/tiny-dlna { };
  vmware-mcp = pkgs.callPackage ./pkgs/vmware-mcp { };
  winc = pkgs.callPackage ./pkgs/winc {
    source = sources.winc;
  };
  # ...
}
