{
  description = "nullpo RTA";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, ... }:
    let
      system = "aarch64-darwin";
      pkgs = nixpkgs.legacyPackages.${system};

      nullpo = pkgs.writeShellApplication {
        name = "nullpo";
        runtimeInputs = [ pkgs.coreutils pkgs.jq ];
        text = ''
          echo "start"
          java --version
          readlink -f "$(command -v java)"
          echo 'class N{static String s;public static void main(String[] a){s.length();}}' > N.java
          echo "done"
        '';
      };
      ga = pkgs.writeShellApplication {
        name = "ga";
        runtimeInputs = [ pkgs.coreutils pkgs.jq ];
        text = ''
          cat ${./nullpo.aa}
        '';
      };


      
    in {
      packages.${system}.default = nullpo;


      homeConfigurations."admin" =
        home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          modules = [{
              home.username = "admin";
              home.homeDirectory = "/Users/admin";
              home.stateVersion = "24.11";
              home.packages = [ pkgs.jdk21 nullpo ];
            }];

        };
    };
}
