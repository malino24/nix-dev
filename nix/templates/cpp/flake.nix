{
    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    };

    outputs = { self, nixpkgs, ... }:
    let
        systems = [ "x86_64-linux" ];
        forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f system nixpkgs.legacyPackages.${system});
    in
    {
        devShells = forAllSystems (system: pkgs: {
            default = pkgs.mkShell {
                nativeBuildInputs = with pkgs; [
                    pkg-config
                    ccache
                    gcc
                    llvmPackages.clang
                    gnumake
                    cmake
                    ninja
                    meson
                ];

                buildInputs = with pkgs; [

                ];

                packages = with pkgs; [
                    gdb
                    llvmPackages.clang-tools
                    valgrind
                ];
            };
        });
    };
}
