{ pkgs, self }:

pkgs.mkShell {
  inputsFrom = [ self.devshells.typescript ];
  packages = with pkgs; [
    nest-cli
  ];
}
