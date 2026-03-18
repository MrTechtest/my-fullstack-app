{
  description = "Fullstack Development Environment";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        buildInputs = with pkgs; [
          ruby_3_3
          nodejs_22
          yarn
          terraform
          awscli2
          docker-compose
          # Rails/MySQLのビルドに必須のライブラリ群
          pkg-config
          libmysqlclient
          libyaml
          zlib
          openssl
        ];

        shellHook = ''
          echo "Welcome to the Fullstack Project DevShell!"
          echo "Ruby: $(ruby -v)"
          # Railsをローカルディレクトリにインストールするための設定
          export GEM_HOME=$PWD/.gem
          export PATH=$GEM_HOME/bin:$PATH
        '';
      };
    };
}