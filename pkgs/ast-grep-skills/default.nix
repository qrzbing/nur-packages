{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
}:

stdenvNoCC.mkDerivation {
  pname = "ast-grep-skills";
  version = "0-unstable-2026-11-04";

  src = fetchFromGitHub {
    owner = "ast-grep";
    repo = "agent-skill";
    rev = "0613dc7f82bbfb3b557380b54726b92f73358460";
    hash = "sha256-HFZVX/UYsct8EMtkczBGJNr9RjjDz77zY6SHS1WlKkc=";
  };

  dontBuild = true;

  installPhase = ''
    runHook preInstall
    mkdir -p "$out/share/agent-skills"
    for dir in ast-grep/skills/*; do
      if [ -d "$dir" ] && [ -f "$dir/SKILL.md" ]; then
        cp -r "$dir" "$out/share/agent-skills/$(basename "$dir")"
      fi
    done
    runHook postInstall
  '';

  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck
    found=0
    for dir in "$out/share/agent-skills"/*; do
      [ -d "$dir" ] || continue
      test -f "$dir/SKILL.md"
      found=$((found + 1))
    done
    test "$found" -gt 0
    runHook postInstallCheck
  '';

  passthru.nixUpdateArgs = [ "--version=branch" ];

  meta = {
    description = "Agent skills for ast-grep";
    homepage = "https://github.com/ast-grep/agent-skill";
    platforms = lib.platforms.all;
  };
}
