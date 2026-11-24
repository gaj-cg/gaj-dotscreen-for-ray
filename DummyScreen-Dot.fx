#define CONTROLLER_NAME "LED-Dot.pmx"
#include "dot_screen_settings.fx"
#include "dot_screen.common.fx"

float2 ViewportSize : VIEWPORTPIXELSIZE;

static float2 ViewportOffset  = 0.5 / ViewportSize;
static float2 ViewportOffset2 = 1.0 / ViewportSize;
static float  ViewportAspect  = ViewportSize.x / ViewportSize.y;

shared texture2D DummyScreenTex : RenderColorTarget<
	float2 ViewportRatio = {1.0, 1.0};
	int Miplevels = 0;
	string Format= "A2B10G10R10";
>;

texture ScreenMap : MATERIALTEXTURE;
sampler ScreenMapSamp = sampler_state
{
	texture = <ScreenMap>;
	MINFILTER = POINT; MAGFILTER = POINT; MIPFILTER = NONE;
	ADDRESSU = CLAMP; ADDRESSV = CLAMP;
};

void DummyScreenVS(
	in float4 Position : POSITION,
	in float4 Texcoord : TEXCOORD0,
	out float4 oTexcoord : TEXCOORD0,
	out float4 oPosition : POSITION)
{
	oTexcoord = Texcoord.xyxy + ViewportOffset.xyxy;
	oPosition = Position;
}

float4 DummyScreenPS(in float2 coord : TEXCOORD0) : COLOR 
{
//	return tex2Dlod(ScreenMapSamp, float4(coord, 0, 0));
	float4 Color = tex2Dlod(ScreenMapSamp, float4(coord, 0, 0));
	float2 uv = coord;

    // ---------------------------------------------------------
    // ドットのマスクを作成
    // スクリーンの解像度を算出
    float res_x = isExistController ? max(1.0,DotX+(mWidthP-mWidthM)*DotX) : DotX;
    float2 resolution = AspectRatio * (res_x / AspectRatio.x);

    // 角度補正
    float dot_angle = isExistController ? DotAngle+(mAngleP-mAngleM)*90.0 : DotAngle;
    // radに変換
    dot_angle = dot_angle * PI / 180.0;

    // スクリーンの縦横比の補正
    uv *= resolution;

    // 座標の回転
    float s = sin(dot_angle);
    float c = cos(dot_angle);
    float2 rotated = float2(
        uv.x * c - uv.y * s,
        uv.x * s + uv.y * c
    );

    // ドットに分割
    rotated = frac(rotated);

    // ドット内の円のサイズ（0.0~1.4142135）
    float circle_size = isExistController ? min(1.4142135,max(0.0,DotSize+(mSizeP-mSizeM))) : DotSize;

    // ドットのマスク
    float dot_mask = circle(rotated, circle_size);

    // マスク黒オフセット
//    dot_mask = clamp(dot_mask, BlackOffset, 1.0);
    dot_mask = clamp(dot_mask, isExistController ? min(1.0,max(0.0, BlackOffset+(mBlackOffsetP-mBlackOffsetM))) : BlackOffset, 1.0);

    // 表示画像の黒レベル(±1.0)
    float b_level = isExistController ? min(1.0,max(-1.0,BlackLevel+(mBlackLevelP-mBlackLevelM))) : BlackLevel;
    if(b_level > 0.0)
        Color.rgb = Color.rgb * (1.0-b_level) + (float3)b_level;
    else if(b_level < 0.0)
        Color.rgb = Color.rgb * (-b_level+1.0) + (float3)b_level;
    Color.rgb = saturate(Color.rgb);

    // マスクの適用
    Color.rgb *= dot_mask;
    // ---------------------------------------------------------

    return Color;
}

float Script : STANDARDSGLOBAL <
	string ScriptOutput = "color";
	string ScriptClass  = "scene";
	string ScriptOrder  = "standard";
> = 0.8;

technique MainTec0 <
	string Script = 
	"RenderColorTarget=DummyScreenTex;"
	"Pass=CopyDummyScreenTex;"
;> {
	pass CopyDummyScreenTex < string Script= "Draw=Buffer;"; > {
		AlphaBlendEnable = false; AlphaTestEnable = false;
		ZEnable = false; ZWriteEnable = false;
		VertexShader = compile vs_3_0 DummyScreenVS();
		PixelShader  = compile ps_3_0 DummyScreenPS();
	}
}