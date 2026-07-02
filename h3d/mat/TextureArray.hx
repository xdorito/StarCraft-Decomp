// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.mat.TextureArray extends h3d.mat.Texture {
  var layers: Int;

  static function defaultArrayTexture(): h3d.mat.TextureArray {
    var engine = h3d.$Engine.CURRENT;
    // get@2568
    var t = engine.resCache.get(h3d.mat.$TextureArray);
    if (t != null) {
      return t;
    }
    t = new h3d.mat.TextureArray@958(1, 1, 1, null, null);
    t = new h3d.mat.TextureArray@958(2105376, null, null);
    // closure : <none>@29967
    t.realloc = t.<none>;
    // setName@2608
    t.setName("defaultArrayTexture");
    // set@2567
    engine.resCache.set(h3d.mat.$TextureArray, t);
    return t;
  }

  static function __constructor__(w: h3d.mat.TextureArray, h: Int, layers: Int, flags: Int, format: hl.types.ArrayObj, _: other) {
    this.layers = layers;
    if (flags == null) {
      // alloc_array@333
      // <none>@334
      flags = <none>(alloc_array([missing expr], 0));
    }
    // push@64
    // __constructor__@2899
    __constructor__(this, w, h, flags, format);
  }

  function get_layerCount(): Int {
    return this.layers;
  }

  function clone(): h3d.mat.Texture {
    var old = this.lastFrame;
    // preventAutoDispose@2605
    this.preventAutoDispose();
    var t = new h3d.mat.TextureArray@958(this.width, this.height, this.layers, null, this.format);
    return t;
  }

  function toString(): <none> {
    // toString@2607
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    return this.toString() + "[" + this.layers + "]";
  }
}

class h3d.mat.$TextureArray extends hl.Class {

  dynamic function defaultArrayTexture(): h3d.mat.TextureArray {
    var engine = h3d.$Engine.CURRENT;
    // get@2568
    var t = engine.resCache.get(h3d.mat.$TextureArray);
    if (t != null) {
      return t;
    }
    t = new h3d.mat.TextureArray@958(1, 1, 1, null, null);
    t = new h3d.mat.TextureArray@958(2105376, null, null);
    // closure : <none>@29967
    t.realloc = t.<none>;
    // setName@2608
    t.setName("defaultArrayTexture");
    // set@2567
    engine.resCache.set(h3d.mat.$TextureArray, t);
    return t;
  }

  dynamic function __constructor__(h: Int, layers: Int, flags: Int, format: hl.types.ArrayObj, _: other) {
    this.layers = layers;
    if (flags == null) {
      // alloc_array@333
      // <none>@334
      flags = <none>(alloc_array([missing expr], 0));
    }
    // push@64
    // __constructor__@2899
    __constructor__(this, w, h, flags, format);
  }
}

static function <none>(_: h3d.mat.TextureArray) {
  // clear@2612
  reg0.clear(2105376, null, null);
}

