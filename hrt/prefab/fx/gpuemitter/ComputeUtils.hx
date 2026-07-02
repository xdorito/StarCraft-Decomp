// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.fx.gpuemitter.$ComputeUtils extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    // __constructor__@3459
    __constructor__(this);
  }
}

class hrt.prefab.fx.gpuemitter.ComputeUtils extends hxsl.Shader {
  static var SRC: <none>;
  static var _SHADER: hxsl.SharedShader;
  static var _MODULE: <none>;

  static function __constructor__(_: hrt.prefab.fx.gpuemitter.ComputeUtils) {
    // __constructor__@3459
    __constructor__(this);
  }

  function onDispatch(_: hrt.prefab.fx.gpuemitter.GPUEmitterObject) {}

  function onRemove(_: hrt.prefab.fx.gpuemitter.GPUEmitterObject) {}

  function updateConstants(_: hxsl.Globals) {
    this.constBits = 0;
    // updateConstantsFinal@3350
    this.updateConstantsFinal(globals);
  }

  function getParamValue(_: Int): Dynamic {
    return null;
  }

  function getParamFloatValue(_: Int): Float {
    return 0;
  }

  function setParamIndexValue(val: Int, _: Dynamic) {}

  function setParamIndexFloatValue(val: Int, _: Float) {}

  function writeParam(type: Int, out: other, pos: hl.Bytes, _: Int) {
    // writeParam@3348
    writeParam(this, index, type, out, pos);
  }
}

