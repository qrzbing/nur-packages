{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
}:

stdenvNoCC.mkDerivation {
  pname = "mattpocock-skills";
  version = "1.3.2-unstable-2026-12-16";

  src = fetchFromGitHub {
    owner = "mattpocock";
    repo = "skills";
    rev = "0cf239c83ccd814b53e8d526dd7bef0e9a49aca3";
    hash = "sha256-V1gRjNynwS7h9vvNZFKvV4q9OqxQ4WM87QyYiLeGOP8=";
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
