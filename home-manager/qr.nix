{ pkgs, inputs, ... }:

# QR utilities

let
  qrscan = inputs.qrscan.packages.${pkgs.stdenv.hostPlatform.system}.qrscan;
in

{
  home.packages = with pkgs; [
    qrtool # Decode QR codes, even from image files
    qrscan # Scan QR codes from command line using system camera
  ];

  home.shellAliases = {
    qr = "qrscan";
    qrd = "qrscan | tee /dev/tty | xargs ddgr -x --np";
    qrw = "qrtool encode -t terminal";
  };
}
