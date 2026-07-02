// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.mat.$Texture3D extends hl.Class {

  dynamic function __constructor__(h: Int, d: Int, flags: Int, format: hl.types.ArrayObj, _: other) {
    this.depth = d;
    if (flags == null) {
      // alloc_array@333
      // <none>@334
      flags = <none>(alloc_array([missing expr], 0));
    }
    // push@64
    // __constructor__@2899
    __constructor__(this, w, h, flags, format);
  }

  dynamic function default3DTexture(): h3d.mat.Texture3D {
    var engine = h3d.$Engine.CURRENT;
    // get@2568
    var t = engine.resCache.get(h3d.mat.$Texture3D);
    if (t != null) {
      return t;
    }
    t = new h3d.mat.Texture3D@6005(1, 1, 1, null, [unknown enum variant]);
    t = new h3d.mat.Texture3D@6005("default3DTexture");
    // set@2567
    engine.resCache.set(h3d.mat.$Texture3D, t);
    return t;
  }
}

class h3d.mat.Texture3D extends h3d.mat.Texture {
  var depth: Int;

  static function __constructor__(w: h3d.mat.Texture3D, h: Int, d: Int, flags: Int, format: hl.types.ArrayObj, _: other) {
    this.depth = d;
    if (flags == null) {
      // alloc_array@333
      // <none>@334
      flags = <none>(alloc_array([missing expr], 0));
    }
    // push@64
    // __constructor__@2899
    __constructor__(this, w, h, flags, format);
  }

  static function default3DTexture(): h3d.mat.Texture3D {
    var engine = h3d.$Engine.CURRENT;
    // get@2568
    var t = engine.resCache.get(h3d.mat.$Texture3D);
    if (t != null) {
      return t;
    }
    t = new h3d.mat.Texture3D@6005(1, 1, 1, null, [unknown enum variant]);
    t = new h3d.mat.Texture3D@6005("default3DTexture");
    // set@2567
    engine.resCache.set(h3d.mat.$Texture3D, t);
    return t;
  }

  function get_layerCount(): Int {
    return this.depth;
  }

  function clone(): h3d.mat.Texture {
    var old = this.lastFrame;
    // preventAutoDispose@2605
    this.preventAutoDispose();
    var t = new h3d.mat.Texture3D@6005(this.width, this.height, this.depth, null, this.format);
    return t;
  }

  function toString(): <none> {
    // toString@2607
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    return this.toString() + "x(" + this.depth + ")";
  }
}

