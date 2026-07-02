// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxsl.RuntimeShaderData {
  var kind: other;
  var data: other;
  var code: <none>;
  var params: hxsl.AllocParam;
  var paramsSize: Int;
  var globals: hxsl.AllocGlobal;
  var globalsSize: Int;
  var textures: hxsl.AllocParam;
  var texturesCount: Int;
  var buffers: hxsl.AllocParam;
  var bufferCount: Int;
  var globalsTexHandleCount: Int;
  var globalsBufHandleCount: Int;
  var paramsTexHandleCount: Int;
  var paramsBufHandleCount: Int;
  var hasBindless: Bool;

  static function __constructor__(_: hxsl.RuntimeShaderData) {}
}

