# https://github.com/neovim/neovim/releases
# Sample package link: https://github.com/neovim/neovim/releases/download/v0.12.7/nvim-linux-x86_64.tar.gz
{ pkgs }:
let
  name = "neovim";
  release_version = "0.12.7";
  arch = pkgs.lib.removeSuffix "-linux" pkgs.stdenv.hostPlatform.system;
  # Exact SHA-256 from the GitHub release page
  checksums = {
    x86_64 = "bb488a65a18b75c4bf35f128ac91b962eab845ba0e89685f33609b70f6090a12";
  };

in
pkgs.stdenv.mkDerivation rec {
  pname = name;
  version = release_version;

  src = pkgs.fetchurl {
    url = "https://github.com/neovim/neovim/releases/download/v${release_version}/nvim-linux-${arch}.tar.gz";
    sha256 = checksums.${arch};
  };

  # The download works natively with Ubuntu
  dontPatchELF = true;
  dontStrip = true;

  installPhase = ''
    runHook preInstall

    mkdir -p $out
    cp -r bin lib share $out/

    runHook postInstall
  '';

  meta = {
    description = "Hyperextensible Vim-based text editor (v${version} prebuilt binary)";
    homepage = "https://neovim.io";
    mainProgram = "nvim";
    platforms = [ "x86_64-linux" ];
  };
}
