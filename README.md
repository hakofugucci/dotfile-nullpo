#	工程	コマンド
1	Nixのインストール	curl -sSfL https://install.determinate.systems/nix | sh -s -- install --no-confirm
2	シェルの再読込	exec zsh
(optional)	Nixの確認	nix --version
3	取得とビルド	nix run home-manager/master -- switch --flake github:hakofugucci/dotfile-nullpo#ga
5	シェルの再読込	exec zsh
6	nullpoコマンドの実行	nullpo
7	実行	java N.java
8	ゴール	ga
