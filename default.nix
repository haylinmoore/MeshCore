{ pkgs ? import <nixpkgs> {} }:
let
in
  pkgs.mkShell {
    buildInputs = [
      pkgs.platformio
      pkgs.python3
      # optional: needed as a programmer i.e. for esp32
      pkgs.avrdude
    ];

  shellHook = ''
    alias flash-uf2='f(){ dev=$1; img=$2; tmp=$(mktemp -d /tmp/uf2-XXXXXX); sudo mount "$dev" "$tmp" && sudo cp .pio/build/"$img"/firmware.uf2 "$tmp"/ && sudo umount "$tmp" && rmdir "$tmp"; }; f'
  '';
}
