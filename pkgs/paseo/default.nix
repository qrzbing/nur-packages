{
  lib,
  buildNpmPackage,
  nodejs_22,
  python3,
  libuv,
  stdenv,
  makeWrapper,
  autoPatchelfHook,
}:
let
  manifest = builtins.fromJSON (builtins.readFile ./package.json);
in
buildNpmPackage {
  pname = "paseo";
  version = manifest.dependencies."@getpaseo/cli";
  src = lib.fileset.toSource {
    root = ./.;
    fileset = lib.fileset.unions [
      ./package.json
      ./package-lock.json
    ];
  };

  nodejs = nodejs_22;
  npmDepsHash = "sha256-y6zXklTkhmKu/E4ko75aJNxh3A1HQHx5OhTEj8jyMFA=";
  npmInstallFlags = [ "--omit=dev" ];
  npmRebuildFlags = [ "--ignore-scripts" ];
  dontNpmBuild = true;

  nativeBuildInputs = [
    python3
    makeWrapper
    autoPatchelfHook
  ];
  buildInputs = [
    libuv
    stdenv.cc.cc.lib
  ];

  buildPhase = ''
    runHook preBuild
    # Published JS and Web UI are ready to use. Only a missing native prebuild
    # may fall back to compilation; Paseo itself is never rebuilt here.
    if [ ! -f node_modules/node-pty/prebuilds/linux-x64/pty.node ]; then
      npm --ignore-scripts=false rebuild node-pty
    fi
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    mkdir -p $out/lib/paseo $out/bin
    cp -r node_modules package.json $out/lib/paseo/
    patchShebangs --build $out/lib/paseo
    makeWrapper ${nodejs_22}/bin/node $out/bin/paseo \
      --add-flags "$out/lib/paseo/node_modules/@getpaseo/cli/bin/paseo" \
      --set NODE_PATH "$out/lib/paseo/node_modules"
    makeWrapper ${nodejs_22}/bin/node $out/bin/paseo-server \
      --add-flags "$out/lib/paseo/node_modules/@getpaseo/server/dist/scripts/supervisor-entrypoint.js" \
      --set PASEO_NODE_ENV production
    runHook postInstall
  '';

  meta = {
    description = "Paseo CLI and daemon from the official npm release";
    homepage = "https://paseo.sh";
    license = lib.licenses.asl20;
    mainProgram = "paseo";
    platforms = [ "x86_64-linux" ];
  };
}
