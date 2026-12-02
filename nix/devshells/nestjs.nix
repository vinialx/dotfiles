{ pkgs, self }:

pkgs.mkShell {
  inputsFrom = [
    self.devShells.${pkgs.stdenv.hostPlatform.system}.typescript
  ];

  packages = with pkgs; [
    nest-cli
  ];
}
