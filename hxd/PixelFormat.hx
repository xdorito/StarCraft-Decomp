// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.$PixelFormat extends hl.Enum {
  var ARGB: other;
  var BGRA: other;
  var Depth16: other;
  var Depth24: other;
  var Depth24Stencil8: other;
  var Depth32: other;
  var Depth32Stencil8: other;
  var R16F: other;
  var R16U: other;
  var R32F: other;
  var R8: other;
  var RG11B10UF: other;
  var RG16F: other;
  var RG16U: other;
  var RG32F: other;
  var RG8: other;
  var RGB10A2: other;
  var RGB16F: other;
  var RGB16U: other;
  var RGB32F: other;
  var RGB8: other;
  var RGBA: other;
  var RGBA16F: other;
  var RGBA16U: other;
  var RGBA32F: other;
  var SRGB: other;
  var SRGB_ALPHA: other;

  dynamic function S3TC(): other {
    return S3TC(reg0);
  }
}

