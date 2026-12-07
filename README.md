# XML Viewer for e-Gov

e-Gov などで受け取る電子公文書（XML + XSL）を、Windows でそのまま見るためのビューアです。
zip をウィンドウにドロップすると、中の表示できるページが一覧に並び、選んだページを表示します。
デジタル庁や e-Gov とは関係のないアプリです。

A viewer for Japanese electronic official documents (XML + XSL, e.g. from e-Gov) on Windows.
Drop a zip and it lists the pages that have an XSL stylesheet, then shows the selected page transformed by the MSXML 6 built into Windows.
This is an independent app, not affiliated with the Digital Agency of Japan or e-Gov.
Get it from the Microsoft Store, or download the zip from Releases.

<a href="https://apps.microsoft.com/detail/9nzh4xslnlf5"><img src="https://get.microsoft.com/images/ja%20dark.svg" width="200" alt="Microsoft Store から入手"></a>

Microsoft Store: https://apps.microsoft.com/detail/9nzh4xslnlf5

## 動作環境

- Windows 10 / 11（64 ビット）
- Microsoft Edge WebView2 ランタイム（Windows 11 と、更新済みの Windows 10 には入っています）

Visual C++ ランタイムは exe に含めているので、別に入れる必要はありません。

## 入手と起動

Microsoft Store 版と zip 版があります。どちらも同じアプリで、違うのは入れ方、更新のしかた、エクスプローラーへの登録のしかたです。
Store を使える PC では、Store 版をおすすめします。

### Microsoft Store 版

1. [Microsoft Store のページ](https://apps.microsoft.com/detail/9nzh4xslnlf5) からインストールします
2. スタートメニューの「XML Viewer for e-Gov」から起動します

SmartScreen の警告は出ません。

### zip 版（Store を使えない PC 向け）

インストールは要りません。

1. [Releases](https://github.com/miraizu-k/xml-viewer-app/releases) から `xml-viewer-v<バージョン>.zip` をダウンロードします
2. zip を右クリックし、「すべて展開」で展開します
3. 展開したフォルダの `xml-viewer.exe` を起動します

zip を開いた中から直接起動しないでください。exe が一時フォルダにコピーされて動くため、「設定」でエクスプローラーに登録すると、登録がその一時フォルダの exe を指してしまいます。

exe に署名をしていないので、初めて起動するときに SmartScreen の警告（「Windows によって PC が保護されました」）が出ることがあります。
「詳細情報」をクリックし、表示された「実行」をクリックすると起動できます。

## 使い方

- 開き方: ウィンドウにドロップ、「開く」ボタン、コマンドライン（`xml-viewer.exe パス...`）。zip 版は、exe のアイコンへのドロップでも開けます
- 開けるもの: zip、XML（`xml-stylesheet` で指定された同じフォルダの XSL を読む）、フォルダ
- 文書の中のリンクで、ほかのページに移れます。PDF などアプリで表示しないファイルは、既定のアプリで開きます
- 文書だけを拡大・縮小できます（ツールバーの − / +、Ctrl + ホイール、Ctrl + + / Ctrl + −、Ctrl + 0 で 100%）。印刷は 100% のままです
- 印刷は Ctrl + P。PDF は印刷ダイアログの「PDF として保存」で作ります
- 何も開いていないときの画面に、最近開いたファイルが出ます
- 「設定」の「ウィンドウを 1 つにまとめる」を入れると、エクスプローラーや exe へのドロップから開いたときに、新しいウィンドウを出さず、開いているウィンドウで開きます

### エクスプローラーから開く

Store 版:

- zip と XML の「プログラムから開く」の一覧に、インストールしたときから出ます。設定は要りません
- XML をダブルクリックで開くようにするには、XML を右クリックして「プログラムから開く」→「別のプログラムを選択」→「XML Viewer for e-Gov」を選んで「常に使う」にします

zip 版:

- 「設定」から、エクスプローラーの「送る」・右クリックメニュー・「プログラムから開く」に登録できます。今のユーザーだけの設定で、管理者権限は要りません。切ると登録を消します
- exe を別の場所に移したときは、「設定」の「登録し直す」で登録を今の場所に合わせます。アプリの名前が「XML Viewer」だったころ（v0.3.1 まで）に登録した項目も、「登録し直す」で今の名前になります

## 新しいバージョンへの更新

Store 版は、Microsoft Store が自動で更新します。

zip 版は、次の手順で更新します。

1. アプリを閉じます
2. 新しい zip をダウンロードして展開します
3. 中の `xml-viewer.exe` で今の exe を置き換えます

設定と、最近開いたファイルの記録はそのまま残ります。

## アプリの削除

Store 版は、Windows の「設定」→「アプリ」→「インストールされているアプリ」からアンインストールします。

zip 版は、次の手順で削除します。

1. 「設定」でエクスプローラーへの登録をすべて切ります
2. exe を置いたフォルダごと削除します

先にフォルダを削除すると、エクスプローラーに登録した項目が残ります。

削除したあとに端末に残るものは、[プライバシーポリシー](https://github.com/miraizu-k/xml-viewer-app/blob/main/PRIVACY.md) の「端末に保存するもの」を見てください。

## zip 版から Store 版への乗り換え

1. zip 版の「設定」で、エクスプローラーへの登録をすべて切ります
2. zip 版の exe を置いたフォルダを削除します
3. Store 版をインストールします

最近開いたファイルと設定は、Store 版に引き継がれます。

zip 版で登録した項目は、Store 版からは消せません。登録を切らずにフォルダを削除してしまったときは、zip 版をもう一度展開して起動し、「設定」で切ってください。

## プライバシーと安全性

- このアプリは、利用者が求めた場合を除き、ほかのネットワーク上のシステムに情報を送りません。文書の中の `http://` / `https://` のリンクは、クリックしたときだけ既定のブラウザで開きます
- 文書の中のスクリプトは実行しません。文書から外部への通信（画像や CSS の読み込みなど）も止めます
- XSL の変換には Windows の MSXML 6 を、スクリプトや外部ファイルを使えない既定の設定で使います
- zip は一時フォルダ（`%TEMP%\xml-viewer`）に展開し、閉じたときとアプリの終了時に削除します。展開先の外を指すエントリは展開しません
- 最近開いたファイルとして記録するのはパスと日時だけで、文書の中身は保存しません

詳しくは [プライバシーポリシー](https://github.com/miraizu-k/xml-viewer-app/blob/main/PRIVACY.md) を見てください。

## 不具合の報告

[Issues](https://github.com/miraizu-k/xml-viewer-app/issues) で受け付けています。

**実物の公文書（氏名・住所・番号などを含むもの）は、添付も貼り付けもしないでください。**
Issue は誰でも見られます。再現に文書が必要なときは、個人情報を架空のものに置き換えたデータを使ってください。

脆弱性は公開の Issue ではなく [SECURITY.md](https://github.com/miraizu-k/xml-viewer-app/blob/main/SECURITY.md) の方法で知らせてください。

## ライセンス

[MIT](https://github.com/miraizu-k/xml-viewer-app/blob/main/LICENSE)。zip 版と Store 版のどちらにも、`LICENSE.txt` として入れています。
exe に含まれるサードパーティのソフトウェアのライセンスは、同じく `THIRD-PARTY-LICENSES.txt` にまとめています。
