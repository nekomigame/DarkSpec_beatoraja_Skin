# DarkSpec 残タスク一覧 (TODO)

[SKIN_SPEC.md](./SKIN_SPEC.md) に基づく、これから実装・検証する作業のまとめ。

---

## 1. 共通基盤・アセット準備
- [x] 数字表示用の画像フォント（bitmap number sheet: `DarkSpec/common/parts/num.png`）を Python (`scripts/generate_num_font.py`) で生成・配置する（`ipaexg.ttf` で再生成済み）
- [x] 現在の `select.luaskin` を beatoraja 実機に配置し、読み込み・LuaJ互換性・日本語フォント描画を確認する
- [x] 共通アセット（`lamp.png`, `diff_badge.png`, `panel_grad.png`）を Python (`scripts/generate_common_assets.py`) で生成し、`common/assets.lua` で一元管理する
- [x] `common/theme.lua` にクリアランプ色・難易度色を追加し、全画面共通の参照基盤を整える

---

## 2. 選曲画面 (`select.luaskin`) — 実データ連動・仕上げ
レイアウト骨格・ON/OFF 切替・共通アセット（`lamp.png` / `diff_badge.png` / `panel_grad.png` / `num.png`）・`refs.lua` 参照接続まで実装済み。

- [x] **曲リスト (`songlist`)**: クリアランプ11状態（`lamp.png`）・難易度・レベル・`folder_lamp_bar` 接続済み
- [x] **フォルダ内クリアランプ集計グラフ**: `songlist.graph` / `folder_lamp_bar` 接続済み
- [x] **楽曲・譜面情報**: BPM（min/main/max）、ノーツ数、曲長、レベル、難易度バッジ（`diff_badge.png`）、判定ランク（`op` 切替）接続済み
- [x] **密度グラフ (Notes Graph)**: `judgegraph` / `bpmgraph` 接続済み
- [x] **特殊ノーツ内訳**: SCR / CN / BSS / MINE を `refs.lua` 経由で接続済み
- [x] **自己ベスト詳細**: ランク（`AAA〜F`、`op` 切替）、EXスコア、理論値、スコアレート（%）、ミス数、最大コンボ接続済み
- [x] **判定内訳表示**: PG / GR / GD / BD / PR を `refs.lua` 経由で接続済み
- [x] **統計表示**: プレイ回数・クリア回数接続済み
- [x] **オンラインランキング / ライバル比較パネル**: `#1〜#5` スロットおよびスコア `value` 接続済み
- [x] **トップバー**: 検索・プレイヤー名・IR状態（`ONLINE`/`OFFLINE`、`op` 切替）・時計（`HH:MM:SS`）接続済み
- [x] **ボトムバー**: プレイオプション確認パネル（`RANDOM`〜`AUTO` + グラデーション質感）配置済み
- [ ] 実機最終確認・文字切れ / 余白 / 実環境 `ref` ID の微調整（必要に応じて反映）

---

## 3. 7keys (SP) プレイスキン (`play7.luaskin`)
- [ ] `play7/config.lua` 作成（固有 `property` ID・ON/OFF定義・`offset` 定義）
- [ ] **レーン・ノーツ周り**
  - [ ] レーン位置切替（1P / 2P / 中央 / オフセット微調整）
  - [ ] レーンカバー・リフト・HID+（画像切替・透過度・数値表示）
  - [ ] ノーツ・スクラッチ配色 / サイズ変更
  - [ ] ボム / キービーム（ON/OFF）
  - [ ] BPM・緑数字・白数字・ハイスピード表示（ON/OFF）
- [ ] **判定・タイミング周り**
  - [ ] 判定文字・コンボ表示（位置 / サイズ調整・ON/OFF）
  - [ ] FAST / SLOW 表示（文字表示・±ms表示・タイミングバー、ON/OFF）
  - [ ] 判定内訳カウンター（PG / GR / GD / BD / PR / MS、ON/OFF）
- [ ] **スコア・グラフ・ゲージ周り**
  - [ ] リアルタイムEXスコア / スコアレート（%）表示
  - [ ] ターゲット差分表示（自己ベスト / AAA / ライバル等、ON/OFF）
  - [ ] リアルタイムスコアグラフ（バー型、ON/OFF・幅 / 位置調整）
  - [ ] グルーヴゲージ（種類切替・パーセント表示・危険域演出）
- [ ] **背景・情報・見た目**
  - [ ] BGA表示（ON/OFF・輝度 / マスク調整・配置切替）
  - [ ] 楽曲情報・難易度・進行度バー（プログレスバー）表示
  - [ ] フルコンボ / ノーミス / リセット等のステータス表示・簡易リスタート情報
  - [ ] テーマカラー / 背景 / アクセントカラーのプリセット適用
- [ ] `luac55` / `lua55` チェックおよび beatoraja 実機プレイ検証

---

## 4. 決定画面 (`decide.luaskin`)
- [ ] `decide/config.lua` 作成（固有設定・レイアウト定数）
- [ ] ステージファイル / バナー / ジャンル / 曲名 / アーティスト / BPM表示
- [ ] 選択中の譜面レベル・難易度タグ・ノーツ数表示
- [ ] `helper.resolve_font()` によるフォント設定
- [ ] テーマカラー / 背景暗さプリセット適用
- [ ] `luac55` / `lua55` チェックおよび beatoraja 実機確認

---

## 5. リザルト画面 (`result.luaskin`)
- [ ] `result/config.lua` 作成（固有 `property` ID・ON/OFF定義）
- [ ] **スコア・解析情報**
  - [ ] クリアランプ / ランク / EXスコア / 自己ベスト差分 / ミス数差分表示
  - [ ] 判定内訳詳細（PG / GR / GD / BD / PR / MS）＆ FAST / SLOW 比率表示
  - [ ] タイミング分布ヒストグラム / 平均・標準偏差 (ms) 表示
  - [ ] グルーヴゲージ推移グラフ / 密度グラフ重ね合わせ表示
- [ ] **演出・比較・見た目**
  - [ ] 自己ベスト更新・フルコンボ・ランク更新時の演出切替（ON/OFF）
  - [ ] 使用オプション表示（RANDOM配置の鍵盤図含む、ON/OFF）
  - [ ] オンラインランキング / ライバル順位比較パネル（ON/OFF）
- [ ] `helper.resolve_font()` によるフォント設定
- [ ] `luac55` / `lua55` チェックおよび beatoraja 実機確認

---

## 6. 仕上げ・品質確認・リリース準備
- [ ] 全画面で全 `property` の ON/OFF 切替・レイアウト崩れ（要素重なり / はみ出し）を確認
- [ ] 5色のアクセントカラープリセットと背景暗さ切替の視認性確認
- [ ] `SKIN_SPEC.md` と実装内容の最終整合性チェック・差分反映
- [ ] 必要に応じて `release/*` ブランチを作成し最終調整
  - ※ ユーザーの明示的な指示があるまで、`main` ブランチへのマージおよびリリースタグ作成は行わない
