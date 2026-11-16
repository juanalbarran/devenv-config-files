# devenv.nix
{pkgs, ...}: let
  application_name = "";
in {
  # https://devenv.sh/basics/
  env.GREET = "";
  env.application_name = application_name;

  languages.java = {
    enable = true;
    jdk.package = pkgs.jdk21;
    maven.enable = true;
    lsp.enable = false;
  };

  enterShell = ''
    echo "--- $GREET ---"
    java -version
    mvn -version
  '';
}
