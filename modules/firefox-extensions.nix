{ fetchurl, stdenv, lib, pkgs, ... }:

let
  # Copyright (C) 2019-2022 Robert Helgesson
  buildExtension = { pname, version, id, url, sha256, ... }:
    stdenv.mkDerivation {
      name = "${pname}-${version}";
      src = fetchurl { inherit url sha256; };
      preferLocalBuild = true;
      allowSubstitutes = true;
      buildCommand = ''
        # application id of firefox
        dst="$out/share/mozilla/extensions/{ec8030f7-c20a-464f-9b0e-13a3a9e97384}"
        mkdir -p "$dst"
        install -v -m644 "$src" "$dst/${id}.xpi"
      '';
    };
in {

  # find urls and sha256 by

# for w in darkreader ublock-origin 1password-x-password-manager vimium-ff multi-account-containers firefox-color tree-style-tab sidebery; do
#   u=$(curl -L -s --head https://addons.mozilla.org/firefox/downloads/latest/$w/ | grep location | awk '{print $2}' | tr -d "\r\n")
#   echo "    url = \"$u\";\n    sha256 = \"$(nix-prefetch-url $u 2>/dev/null)\";\n";
# done

  # find ids by installing a plugin manually then going to about:debugging#/runtime/this-firefox
  # remove it then add it here or looking at manifest.json:browser_specific_settings.gecko.id
  #
  # or look at https://gitlab.com/rycee/nur-expressions/-/blob/master/pkgs/firefox-addons/generated-firefox-addons.nix?ref_type=heads

  darkreader = buildExtension rec {
    pname = "darkreader";
    version = "4.9.137";
    id = "addon@darkreader.org";
    url = "https://addons.mozilla.org/firefox/downloads/file/5370005/darkreader-4.9.137.xpi";
    sha256 = "0ggyjz1h2blab5d6g5x58lkjlbb5cddzfsysskqwks7xdx8dl1ip";
  };

  ublock-origin = buildExtension rec {
    pname = "ublock-origin";
    version = "1.77.4";
    id = "uBlock0@raymondhill.net";
    url = "https://addons.mozilla.org/firefox/downloads/file/5316374/ublock_origin-1.77.4.xpi";
    sha256 = "0jmpqkgnj7sd1ybn1qwramn8dy57yx905s93jiijm86mcfw55zaz";
  };

  # ! name has -, filename has _
  onepassword-x-password-manager = buildExtension rec {
    pname = "1password-x-password-manager";
    version = "8.12.48.25";
    id = "{d634138d-c276-4fc8-924b-40a0ea21d284}";
    url = "https://addons.mozilla.org/firefox/downloads/file/5337231/1password_x_password_manager-8.12.48.25.xpi";
    sha256 = "0z93wa557ag2va5iyk6clraf0midlwgvd0inl45l0xbbysm8sj0z";
  };

  vimium-ff = buildExtension rec {
    pname = "vimium-ff";
    version = "2.4.2";
    id = "{d7742d87-e61d-4b78-b8a1-b469842139fa}";
    url = "https://addons.mozilla.org/firefox/downloads/file/4717567/vimium_ff-2.4.2.xpi";
    sha256 = "15nixab67dxah8kzqhdl8yn9yh31kqaq35xib89fjyhfb1kjl7hk";
  };

  multi-account-containers = buildExtension rec {
    pname = "multi-account-containers";
    version = "8.4.1";
    id = "@testpilot-containers";
    url = "https://addons.mozilla.org/firefox/downloads/file/5272233/multi_account_containers-8.4.1.xpi";
    sha256 = "0r4vqxjgk64lilbfl4pm8yg9nj54zkhdwq5l72bc1hjq053rsp89";
  };

  firefox-color = buildExtension rec {
    pname = "firefox-color";
    version = "2.1.7";
    id = "FirefoxColor@mozilla.com";
    url = "https://addons.mozilla.org/firefox/downloads/file/3643624/firefox_color-2.1.7.xpi";
    sha256 = "14lj4j9h80np50y4jh2wq9bbkixli7hq1rr3cbfk6wlgg2v0gyxp";
  };

  tree-style-tab = buildExtension rec {
    pname = "tree-style-tab";
    version = "4.5.1";
    id = "treestyletab@piro.sakura.ne.jp";
    url = "https://addons.mozilla.org/firefox/downloads/file/5379329/tree_style_tab-4.5.1.xpi";
    sha256 = "06wii8vnf5dbs4yiknsk6hr7w5nm2rx4pbg6l3zhxq39vsbjnmxk";
  };

  sidebery = buildExtension rec {
    pname = "sidebery";
    version = "5.7.0";
    id = "{3c078156-979c-498b-8990-85f7987dd929}";
    url = "https://addons.mozilla.org/firefox/downloads/file/5326602/sidebery-5.7.0.xpi";
    sha256 = "19agyh83zhbi8aivnv6lalb4za5fz22f12hl9dcdwzzbh16j6vx0";
  };

}
