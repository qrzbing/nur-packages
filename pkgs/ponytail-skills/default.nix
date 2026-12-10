{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
}:

stdenvNoCC.mkDerivation {
  pname = "ponytail-skills";
  version = "5.3.3-unstable-2026-12-10";

  src = fetchFromGitHub {
    owner = "DietrichGebert";
    repo = "ponytail";
    rev = "0e510e54ef677f9e5e4619f5264d20d9b107b297";
    hash = "sha256-uACy9q/jlJfUiFj6BU2hFAo+x7ZeQ4dMzu7a9zlmx7M=";
  };

  dontBuild = true;

  installPhase = ''
    runHook preInstall
    mkdir -p "$out/share/agent-skills"
    for dir in skills/*; do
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
    description = "Ponytail lazy senior dev agent skills";
    homepage = "https://github.com/DietrichGebert/ponytail";
    license = lib.licenses.mit;
    platforms = lib.platforms.all;
  };
}
