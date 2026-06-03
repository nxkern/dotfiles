{ pkgs, ... }:
let
  containerDir = builtins.readDir ./.;
  scripts = pkgs.lib.filterAttrs (
    name: type: type == "regular" && pkgs.lib.hasSuffix ".go" name
  ) containerDir;
  packageScripts = map (
    name:
    let
      progName = pkgs.lib.removeSuffix ".go" name;
    in
    pkgs.buildGoModule {
      pname = progName;
      version = "1.0.0";

      src = pkgs.writeTextDir "main.go" (builtins.readFile ./${name});

      vendorHash = null;

      subPackages = [ "." ];

      preBuild = ''
        go mod init scripts/${progName}
      '';
    }
  ) (builtins.attrNames scripts);
  myScriptsGo = pkgs.symlinkJoin {
    name = "go-scripts";
    paths = packageScripts;
  };
in
{
  home.packages = [ myScriptsGo ];
}
