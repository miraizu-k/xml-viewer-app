# プライバシーポリシー

XML Viewer for e-Gov（以下「このアプリ」）が扱う情報について説明します。GitHub Releases で配る zip 版と、Microsoft Store 版の両方に当てはまります。

## 集める情報と送る先

このアプリは、利用者の情報を集めません。開発者やほかの会社のサーバーに、情報を送ることもありません。

- このアプリには、ネットワークで通信する機能がありません。利用状況の送信（テレメトリ）、広告、更新の確認もしません
- 開いた文書の中のスクリプトは実行しません。文書から外部への通信（画像や CSS の読み込みなど）も止めます

## 端末に保存するもの

次のものを、利用者の端末の中だけに保存します。

| 内容 | 場所 | 消し方 |
|---|---|---|
| 最近開いたファイルの履歴（ファイルのパスと開いた日時、最大 20 件）。文書の中身は保存しません | `%APPDATA%\xml-viewer\recent.json` | 画面の「履歴をすべて消す」か、ファイルを削除 |
| 設定（ウィンドウを 1 つにまとめるか） | `%APPDATA%\xml-viewer\settings.json` | ファイルを削除 |
| 画面の表示に使う WebView2 のデータ（文書の拡大率を含む） | `%LOCALAPPDATA%\xml-viewer\webview` | フォルダを削除 |
| zip を展開したファイル | `%TEMP%\xml-viewer` | 閉じたときと、アプリを終了したときに削除します。異常終了などで残ったものは、次に起動したときに削除します |

- zip 版で「設定」からエクスプローラー連携を入れると、このアプリを起動するための項目を、レジストリ（`HKEY_CURRENT_USER`）と「送る」フォルダに書きます。切ると削除します
- Store 版では、Windows の仕組みにより、履歴・設定・WebView2 のデータがアプリ専用の場所（`%LOCALAPPDATA%\Packages` の下）に保存されることがあります。その場合は、アプリをアンインストールすると削除されます。zip 版を先に使っていた場合は、上の表の場所を zip 版と共有し、アンインストールしても残ります

## 利用者の操作で外に出るもの

- 文書の中の `http://` / `https://` のリンクをクリックしたときは、既定のブラウザで開きます。その先での情報の扱いは、開いたサイトによります
- 「その他のファイル」（PDF など）を選んだときは、既定のアプリで開きます
- 印刷には Windows の印刷の画面を使います。PDF に保存するときの保存先は、利用者が選びます

## Microsoft の機能

このアプリは、Windows の次の機能を使います。これらの機能が Microsoft に送る診断データなどの扱いは、[Microsoft のプライバシーに関する声明](https://privacy.microsoft.com/privacystatement)によります。

- Microsoft Edge WebView2 ランタイム（画面の表示）
- MSXML 6（XSL の変換）
- Microsoft Store（Store 版の配布と更新）

## 問い合わせ

[GitHub の Issues](https://github.com/miraizu-k/xml-viewer-app/issues) で受け付けます。Issue は誰でも見られるので、実物の公文書や個人情報は書かないでください。脆弱性は [SECURITY.md](https://github.com/miraizu-k/xml-viewer-app/blob/main/SECURITY.md) の方法で知らせてください。

## 変更

このポリシーを変えるときは、このファイルを更新します。変更の履歴は、GitHub のコミットの履歴に残ります。

制定: 2026 年 11 月 30 日

## Privacy policy (English)

XML Viewer for e-Gov does not collect any information about you, and does not send any information to the developer or to third parties. The app has no network features: no telemetry, no ads, and no update checks. Scripts in opened documents are not run, and documents cannot load anything from the network.

The app stores the following only on your device: the list of recently opened files (file paths and times, up to 20 entries; not the document contents), settings, WebView2 data (including the zoom level), and files extracted from zip archives. Extracted files are deleted when you close them or quit the app. In the Microsoft Store version, Windows may keep this data in an app-specific location, which is removed when you uninstall the app.

Links in documents are opened in your default browser only when you click them. The app uses Microsoft Edge WebView2, MSXML 6, and the Microsoft Store, which are covered by the [Microsoft Privacy Statement](https://privacy.microsoft.com/privacystatement).

Questions: [GitHub Issues](https://github.com/miraizu-k/xml-viewer-app/issues). Do not post real documents or personal information there.
