// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.pass.$OutputShader extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayObj) {
    this.shaderCache = get();
    this.currentOutput = new hxsl.ShaderList@433(null, null);
    // setOutput@3570
    this.setOutput(output, null);
  }
}

class h3d.pass.OutputShader {
  var shaderCache: hxsl.Cache;
  var currentOutput: hxsl.ShaderList;

  static function __constructor__(output: h3d.pass.OutputShader, _: hl.types.ArrayObj) {
    this.shaderCache = get();
    this.currentOutput = new hxsl.ShaderList@433(null, null);
    // setOutput@3570
    this.setOutput(output, null);
  }

  function setOutput(vertexOutputName: hl.types.ArrayObj, _: <none>) {
    if (output == null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = Value("output.color", null);
      // <none>@334
      output = <none>(alloc_array([missing expr], 1));
    }
    // getLinkShader@3572
    this.currentOutput.s = this.shaderCache.getLinkShader(output, vertexOutputName);
  }

  function compileShaders(shaders: hxsl.Globals, mode: hxsl.ShaderList, _: other): hxsl.RuntimeShader {
    if (mode == null) {
    }
    globals.maxChannels = 0;
    while (shaders != null) {
      var s = shaders.s;
      s.<field5>(globals);
    }
    this.currentOutput.next = reg6;
    // link@3574
    s = this.shaderCache.link(this.currentOutput, [unknown enum variant]);
    this.currentOutput.next = null;
    return s;
  }
}

