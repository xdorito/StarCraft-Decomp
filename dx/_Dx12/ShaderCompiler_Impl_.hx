// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class dx._Dx12.ShaderCompiler_Impl_ {

  static function _hx_new(): other {
    return compiler_create();
  }

  static function compile(this: other, source: <none>, profile: <none>, args: hl.types.ArrayObj): haxe.io.Bytes {
    var outLen = 0;
    // alloc_array@333
    var nargs = alloc_array([missing expr], args.length);
    while (args.length > 0) {
      var i = 0;
      i++;
      if (args.length <= i) {
      }
      nargs[i] = args.array[i].bytes;
    }
    // compiler_compile@27785
    var bytes = compiler_compile(this, source.bytes, profile.bytes, nargs, outLen);
    return new haxe.io.Bytes@51(bytes, outLen);
  }
}

