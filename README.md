# gaj-dotscreen-for-ray
gaj-dotscreen-for-ray は、ray-mmd 用のスクリーンキャプチャONで表示されるスクリーンにドットのマスクを描画します。  
ray-mmd ではスクリーンキャプチャを表示するのは Rectangle Light の LED Light と DummyScreen を使用します。gaj-dotscreen-for-ray では、それらの代わりに同梱のファイルを使用します。

- サンプル画像　左：LED Light 表示。右：LED-Dot 表示。  
![gaj-dotscreen サンプル画像](./images/gaj-dot_screen_for-ray-sample.png "gaj-dotscreen サンプル画像")

## 動作確認環境
Windows11 26H2 , MikuMikuDance Ver.9.32 , MikuMikuEffect Ver.0.37

## 同梱ファイル一覧
注意： .fx ファイルは、Shift-JISでエンコードされています。
| ファイル名 | 用途 |
| --- | --- |
| LED-Dot.pmx | 映像を映すスクリーン用のモデル |
| material_LED-Dot.fx | LED-Dot.pmx 用のマテリアル |
| material_LED-Dot-woCTRL.fx | LED-Dot.pmx 以外に使用するマテリアル |
| DummyScreen-Dot.x | MikuMikuDanceのスクリーンキャプチャを受け取るモデル。（DummyScreen.x との併用は出来ません。） |
| DummyScreen-Dot.fx | DummyScreen-Dot.x 用のエフェクトファイル。自動で割り当てられます |
| dot_screen_settings.fx | ユーザー設定用ファイル |
| dot_screen_common.fx | 共通設定/関数 |
| README.md | このファイル |
| gaj-dotscreen-for-ray-sample.png | サンプル画像 |
| gaj-dotscreen-for-ray-sample2.png | サンプル画像 |
| gaj-dotscreen-for-ray-sample3.png | サンプル画像 |
| LICENSE | ライセンスが記載されているテキストファイル |

## インストール
Releases からダウンロードし展開したフォルダを、ray-mmd の Extension フォルダにコピーします。

## 使用方法
下記の手順で配置やファイルの割り当てを行います。  
※ MikuMikuDanceには既に ray-mmd やモデルが設定済みと仮定します。  
1. DummyScreen-Dot.x を MikuMikuDance に追加します。  
SSAOMap タブに SSAO visibility 1.0.fx が割り当てられますが、これは必要ないので割り当てを解除し、チェックマークを外して無効にします。
2. LED-Dot.pmx を MikuMikuDance に追加します。
3. LED-Dot.pmx の位置や向き、大きさ（Width+、Height+）を調整します。
4. LED-Dot.pmx の LightMap タブにLighting/RectangleLight/Default LED フォルダ内の fxファイルを割り当てます。  
    > [!NOTE]  
    > 割り当てるファイルの詳細に関しては、以前公開した ”ray-mmd の(非公式)日本語ドキュメント” 内の [9-6.Rectangle Light](https://github.com/gaj-cg/ray-mmd-docs-ja/wiki/9_6_Rectangle_Light) を参照してください。
5. LED-Dot.pmx の Main タブに Main.fx を割り当てます。
6. LED-Dot.pmx の MaterialMap タブに material_LED-Dot.fx を割り当てます。
7. MikuMikuDanceの背景メニューからONモード１を選択します。
8. LED-Dot.pmx のモーフ R+/G+/B+ の値を上げます。（値を上げないと表示されません。）

その他、必要に応じてモーフを設定してください。モーフの内容については、後述のコントローラーを参照してください。

### ファイルの割り当てについて
正しくファイルが割り当てられると、下記のようになっているはずです。  
- LED-Dot.pmx の割り当て  
  | タブ | 割当先 | 割り当てファイル |  
  | -- | -- | -- |  
  | Main | LED-Dot.pmx | Main.fx |
  | LightMap | LED-Dot.pmx | Lighting/RectangleLight/Default LED フォルダ内の fxファイル |
  | MaterialMap | LED-Dot.pmx | material_LED-Dot.fx |

- DummyScreen-Dot.x の割り当て  
  | タブ | 割当先 | 割り当てファイル |  
  | -- | -- | -- |  
  | Main | DummyScreen-Dot.x | DummyScreen-Dot.fx |
  | SSAOMap | (none) | 自動で SSAO visibility 1.0.fx が割り当てられますが、必要無いので割り当てられたファイルを解除し、チェックボックスをオフにします。 |

### デフォルト設定
gaj-dotscreen-for-ray 用のデフォルト設定は、 dot_screen_settings.fx で設定します。MikuMikuDance起動中にこのファイルを変更した場合は自動で適用されないので、"MMEffect" メニューから"全て更新"を行って適用します。  

ユーザーが設定出来る値は以下です。
```glsl
// x方向のDot数（DotAngle=0の時を基準にしています）
float	DotX = 128.0;
// ドット描画時の角度。スクリーン左上を基準に、正の数で反時計回り、負の数で時計回りの角度を示す
float   DotAngle = -45.0;
// Dotサイズ（0.0 ～ 1.0 ～ 1.4142135）正方形内に描画される最大の円の大きさ
float	DotSize = 0.5;
// 黒オフセット（0.0～1.0）黒色で描画するマスクの色。スクリーンの色に乗算される
float   BlackOffset = 0.0;
// 映像の黒レベル（±1.0）黒レベルを上げることで、真っ黒な画面でもドットを認識することが出来る。
float   BlackLevel = 0.0;
// スクリーン比率。使用するスクリーンの比率（X:Y）を設定します
float2  AspectRatio = float2(16.0, 9.0); // or (4.0, 3.0)
```

### コントローラー
LED-Dot.pmx のモーフで以下の変更が出来ます。  

#### 表情操作パネル 左上
- R+/G+/B+  
ライトの明るさをRGBそれぞれで調整します。
#### 表情操作パネル 右下
- Width+ / Height+  
LED-Dot.pmx の大きさを調整します。
- Range+ / Range-  
「光源位置」から光の届く範囲を調整します。
- Intensity+ /Intensity-  
ライトの強度を調整します。
- AttenuationBulb+ / AttenuationBulb-  
光の減衰量を調整します。(Rectangle Lightでは動作してない気がする)
- Blink  
ライトの点滅を調整します。0で点滅無し、大きくなるほど早く点滅します。
- Hardness  
光があたっている所とあたっていない所の境界部分のぼかし具合の調整。値を大きくすると境界がくっきりします。
影ありのfxをLightMapタブに設定した場合に有効です。
#### 表情操作パネル 左下
- Size+/-  
ドットのサイズを変更します。設定の DotSize を初期値として モーフの値をを加減算します。結果として0.0～1.4142135(2の平方根)の値になります。
- DotCountX+/-  
スクリーンのx方向のドットの数を変更します。設定の DotX を初期値として DotX 分を加算、減算します。最小値は1、最大値は DotX の2倍。
- Angle+/-  
ドット描画時の角度。設定の DotAngle を初期値として 90°分を加算、減算します。
- MaskBlack +/-  
マスクの黒部分のオフセット値を設定します。+のモーフ値を上げるとマスク部分が薄くなります。
- BlackLevel+/-  
スクリーンに表示される映像の黒レベルを調整します。black level+ 値を上げると真っ黒な画面でも明るくなり、ドットを認識することが出来ます。逆に値を下げると黒つぶれした画像になります。  

## 付録
### 複数の LED-Dot.pmx を使う場合
LED-Dot.pmx を追加し、必要な３つのファイルの割り当てを行います。  
設定は、ライトに関するもの（表情操作パネル 左上、表情操作パネル 右下）はそれぞれの LED-Dot.pmx で調整できます。  
ドットマスクに関するもの（表情操作パネル 左下）は、全ての LED-Dot.pmx で共通の設定になるので、最後に追加した（描画順が最後の） LED-Dot.pmx で操作します。
- サンプル画像　２つの LED-Dot.pmx に、それぞれ赤と青のライト設定。  
![gaj-dotscreen サンプル画像2](./images/gaj-dotscreen-for-ray-sample2.png "gaj-dotscreen サンプル画像2")

### LED-Dot.pmx 以外の場所に表示させる場合
（ライトの機能は無く、マテリアルの１使用例として記載しています。）

DummyScreen-Dot.x が追加されている状態で、任意の材質の MaterialMap タブに material_LED-Dot-woCTRL.fx を割り当てます。  
MikuMikuDanceの背景メニューからONモード１を選択すると表示されます。ただし、ライトの機能は無く Emissive マテリアルとして表示されます。 LED-Dot.pmx を見えない位置に配置することで、ドットマスクに関するもの（表情操作パネル 左下）のモーフは使用できます。  
表示の調整は material_LED-Dot-woCTRL.fx 内の Emissive 関連のパラメータで行います。  
- サンプル画像　壁に material_LED-Dot-woCTRL.fx を設定。  
![gaj-dotscreen サンプル画像3](./images/gaj-dotscreen-for-ray-sample3.png "gaj-dotscreen サンプル画像3")

## ライセンス
本プロジェクトはMITライセンスの下でライセンスされています。詳細は LICENSE.txt ファイルを参照してください。  
This project is licensed under the MIT License, see the LICENSE.txt file for details.  
