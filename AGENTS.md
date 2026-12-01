<!-- personal-hub:begin -->
## Personal Hub

このディレクトリは `project/dotfiles`（hub-config.toml）。知識・作業・やり取りはPersonal Hubのツールで扱う。

- 作業の最初に `hub_context` を呼ぶ。環境や過去の判断は、ユーザーに聞く前に `hub_search` / `hub_get` で探す。
- 調べた事実・手順・アイデア・タスク・自分の判断は `hub_record`（根拠と理由が必須）、進捗は `hub_set_status`、報告や確認は `hub_post`。ユーザーに個別に決めてほしい点は items に分ける。
- 承認の要否は適用規約 `rule/global/approval-levels` に従う。規約・好み・目標の確定と規約の採用はツールではできないので、必要ならユーザーに確認する。
- MCPが使えない環境では同じ操作をCLIで行う：`hub context`、`hub index --search`、`hub get`、`hub record`、`hub status`、`hub post`、`hub thread`。詳細は `hub --format markdown guide`。
- 秘密値・認証情報を読み取ったりHubへ保存したりしない。

この入口は既存のプロジェクト固有指示を置き換えない。
<!-- personal-hub:end -->
