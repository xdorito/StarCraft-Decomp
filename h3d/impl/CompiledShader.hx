// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.impl.CompiledShader {
  var vertexRegisters: h3d.impl.ShaderRegisters;
  var fragmentRegisters: h3d.impl.ShaderRegisters;
  var format: hxd.BufferFormat;
  var pipeline: other;
  var pipelines: haxe.ds.IntMap;
  var rootSignature: other;
  var inputLayout: other;
  var inputCount: Int;
  var shader: hxsl.RuntimeShader;
  var isCompute: Bool;
  var computePipeline: other;

  static function __constructor__(_: h3d.impl.CompiledShader) {
    this.pipelines = _hx_new();
  }
}

