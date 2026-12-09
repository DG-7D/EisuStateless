# EisuStateless

通常IMEトグルに用いられる英数キーを、単押しと二度押しで使い分けることで、ステートレスにIME切り替えができるようにします。

## 操作

- 英数キー単押し: IMEをONにする
- 英数キー二度押し: IMEをOFFにする
- 英数キー三度押し以降: 交互に遷移する

ここで、英数キーとは通常のJISキーボードの「A」の左にあり「Caps Lock (改行) 英数」などと印字されているキーです。Apple製キーボードのスベースキーの左にあるものとは異なります。

「IME ON」「IME OFF」キーでON/OFFを切り替えられるIMEならなんでも動作するはずです。Microsoft IMEやCorvusSKKは標準設定で動作します。

## 動作

USキーボードのCaps LockキーもJISキーボードの英数キーも同じHID Usage IDを送信しますが、JISキーボードに設定されているWindowsでは、これを単押しでは仮想キー`VK_OEM_ATTN`として処理し、Shiftキーと組み合わせたときのみ`VK_CAPITAL`として処理します。`VK_OEM_ATTN`は、少なくともMicrosoft IMEではIMEのトグルとして扱われます。Linux環境でも`Eisu_toggle`と名前がつくくらいにはこの扱いが一般的のようです。

このスクリプトでは、`VK_OEM_ATTN`の単押しと二度押し(前回から500 ms以内の入力)を区別し、一度目を`VK_IME_OFF`、二度目を`VK_IME_ON`に置き換えることで、最初の状態によらず押した回数でIMEのON/OFFが決定されるようにしています。

また、`EisuStateless.ahk`は`VK_CAPITAL`を握り潰しており、Caps Lockとしての機能は失われます。`EisuStatelessCaps.ahk`では触れていないので、別途リマップなどしたい場合はこちらを利用してください。

## 導入

AutoHotkeyをインストールする。

```powershell
winget install AutoHotkey.AutoHotkey
```

`EisuStateless.ahk`をダウンロードして実行する。

OS起動時に自動起動するには`shell:startup`にショートカットを作成する。
