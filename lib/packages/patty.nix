{ pkgs, buildGoModule }:
let
  meta = builtins.fromJSON (builtins.readFile ./patty.json);
in
buildGoModule rec {
  pname = "patty";
  version = meta.version;

  src = pkgs.fetchFromGitHub {
    owner = meta.owner;
    repo = meta.repo;
    rev = "v${version}";
    hash = meta.hash;
  };

  vendorHash = meta.vendorHash;

  doCheck = false;

  subPackages = [ "." ];

  env.CGO_ENABLED = 0;

  ldflags = [
    "-s"
    "-w"
    "-X main.version=${version}"
  ];
}
