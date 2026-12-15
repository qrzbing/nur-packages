{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
}:

stdenvNoCC.mkDerivation {
  pname = "mattpocock-skills";
  version = "1.3.2-unstable-2026-12-15";

  src = fetchFromGitHub {
    owner = "mattpocock";
    repo = "skills";
    rev = "4cf254eb8ad1036500595515332f8b3030c25cce";
    hash = "sha256-RnswR7dGj+dhw03kHQPl9uui7PN6b7phwArxdFLxOe4=";
  };

  dontBuild = true;

  installPhase = ''
    runHook preInstall
    mkdir -p "$out/share/agent-skills"
    while IFS= read -r skillFile; do
      skillDir="$(dirname "$skillFile")"
      name="$(basename "$skillDir")"
      dest="$out/share/agent-skills/$name"
      if [ -e "$dest" ]; then
        echo "Duplicate skill name '$name' from $skillDir" >&2
        exit 1
      fi
      cp -r "$skillDir" "$dest"
    done < <(find skills -mindepth 2 -maxdepth 3 -type f -name 'SKILL.md' | sort)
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
    description = "Matt Pocock's agent skills collection";
    homepage = "https://github.com/mattpocock/skills";
    license = lib.licenses.mit;
    platforms = lib.platforms.all;
  };
}
