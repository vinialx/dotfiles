{ pkgs }:

pkgs.mkShell {
  packages = with pkgs; [
    jdk25
    maven

    jdt-language-server
    lemminx
    yaml-language-server

    google-java-format

    checkstyle
    pmd

    postgresql
    sqlfluff

    jq
    httpie
  ];

  JAVA_HOME = "${pkgs.jdk25}";
}
