////////////////////////////////////////////////////////////////////////////////////////////////
//
// ドットスクリーン 共通設定/関数
//  dot_screen_common.fx
//  作成: GAJ
//  
//
////////////////////////////////////////////////////////////////////////////////////////////////
#define PI 3.1415927

// ----------------------------------------------------------------------------
// コントローラー
bool isExistController : CONTROLOBJECT < string name = CONTROLLER_NAME; >;
float mSizeP : CONTROLOBJECT < string name = CONTROLLER_NAME; string item = "Size+"; >;
float mSizeM : CONTROLOBJECT < string name = CONTROLLER_NAME; string item = "Size-"; >;
float mWidthP : CONTROLOBJECT < string name = CONTROLLER_NAME; string item = "DotCountX+"; >;
float mWidthM : CONTROLOBJECT < string name = CONTROLLER_NAME; string item = "DotCountX-"; >;
float mAngleP : CONTROLOBJECT < string name = CONTROLLER_NAME; string item = "Angle+"; >;
float mAngleM : CONTROLOBJECT < string name = CONTROLLER_NAME; string item = "Angle-"; >;
float mBlackOffsetP : CONTROLOBJECT < string name = CONTROLLER_NAME; string item = "MaskBlack+"; >;
float mBlackOffsetM : CONTROLOBJECT < string name = CONTROLLER_NAME; string item = "MaskBlack-"; >;
float mBlackLevelP : CONTROLOBJECT < string name = CONTROLLER_NAME; string item = "BlackLevel+"; >;
float mBlackLevelM : CONTROLOBJECT < string name = CONTROLLER_NAME; string item = "BlackLevel-"; >;

// ----------------------------------------------------------------------------
// 指定した大きさの円を描く (外側：0.0、内側：白1.0)
float circle(float2 uv, float size)
{
	size = size * 0.5;
	float d = distance(float2(0.5, 0.5), uv);
	d = 1.0 - step(size,d);
	return d;
}


