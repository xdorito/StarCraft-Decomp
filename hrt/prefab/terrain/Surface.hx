// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.terrain.$Surface extends hl.Class {

  dynamic function __constructor__(normal: h3d.mat.Texture, pbr: h3d.mat.Texture, _: h3d.mat.Texture) {
    this.maxHeight = 1;
    this.minHeight = 0;
    this.angle = 0;
    this.tilling = 1;
    this.albedo = albedo;
    this.normal = normal;
    this.pbr = pbr;
    this.offset = new h3d.VectorImpl@664(0, 0, 0);
  }
}

class hrt.prefab.terrain.$SurfaceArray extends hl.Class {

  dynamic function __constructor__(res: Int, mipMaps: Int, _: other) {
    mipMaps = if (mipMaps == null) {
      false;
    } else {
      mipMaps;
    };
    // alloc_array@333
    // <none>@334
    this.secondParams = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.params = <none>(alloc_array([missing expr], 0));
    this.surfaceCount = count;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    var flags = <none>(alloc_array([missing expr], 1));
    if (mipMaps) {
      // push@64
      // push@64
    }
    if (count > 0) {
      if (res > 0) {
        this.albedo = new h3d.mat.TextureArray@958(res, res, count, flags, [unknown enum variant]);
        this.normal = new h3d.mat.TextureArray@958(res, res, count, flags, [unknown enum variant]);
        this.pbr = new h3d.mat.TextureArray@958(res, res, count, flags, [unknown enum variant]);
        // preventAutoDispose@2605
        this.normal.preventAutoDispose();
        // set_wrap@2624
        // preventAutoDispose@2605
        this.pbr.preventAutoDispose();
      }
    }
  }
}

class hrt.prefab.terrain.SurfaceArray {
  var albedo: h3d.mat.TextureArray;
  var normal: h3d.mat.TextureArray;
  var pbr: h3d.mat.TextureArray;
  var surfaceCount: Int;
  var params: hl.types.ArrayObj;
  var secondParams: hl.types.ArrayObj;

  static function __constructor__(count: hrt.prefab.terrain.SurfaceArray, res: Int, mipMaps: Int, _: other) {
    mipMaps = if (mipMaps == null) {
      false;
    } else {
      mipMaps;
    };
    // alloc_array@333
    // <none>@334
    this.secondParams = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.params = <none>(alloc_array([missing expr], 0));
    this.surfaceCount = count;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    var flags = <none>(alloc_array([missing expr], 1));
    if (mipMaps) {
      // push@64
      // push@64
    }
    if (count > 0) {
      if (res > 0) {
        this.albedo = new h3d.mat.TextureArray@958(res, res, count, flags, [unknown enum variant]);
        this.normal = new h3d.mat.TextureArray@958(res, res, count, flags, [unknown enum variant]);
        this.pbr = new h3d.mat.TextureArray@958(res, res, count, flags, [unknown enum variant]);
        // preventAutoDispose@2605
        this.normal.preventAutoDispose();
        // set_wrap@2624
        // preventAutoDispose@2605
        this.pbr.preventAutoDispose();
      }
    }
  }

  function clone(): hrt.prefab.terrain.SurfaceArray {
    var o = new hrt.prefab.terrain.SurfaceArray@6613([missing expr], this.albedo.width, null);
    return o;
  }

  function dispose() {
    if (this.albedo != null) {
      // dispose@2617
      this.albedo.dispose();
    }
    if (this.normal != null) {
      // dispose@2617
      this.normal.dispose();
    }
    if (this.pbr != null) {
      // dispose@2617
      this.pbr.dispose();
    }
  }
}

class hrt.prefab.terrain.Surface {
  var albedo: h3d.mat.Texture;
  var normal: h3d.mat.Texture;
  var pbr: h3d.mat.Texture;
  var tilling: Float;
  var offset: h3d.VectorImpl;
  var angle: Float;
  var minHeight: Float;
  var maxHeight: Float;

  static function __constructor__(albedo: hrt.prefab.terrain.Surface, normal: h3d.mat.Texture, pbr: h3d.mat.Texture, _: h3d.mat.Texture) {
    this.maxHeight = 1;
    this.minHeight = 0;
    this.angle = 0;
    this.tilling = 1;
    this.albedo = albedo;
    this.normal = normal;
    this.pbr = pbr;
    this.offset = new h3d.VectorImpl@664(0, 0, 0);
  }

  function clone(): hrt.prefab.terrain.Surface {
    var o = new hrt.prefab.terrain.Surface@28890(this.albedo, this.normal, this.pbr);
    o.tilling = this.tilling;
    o.offset.x = this.offset.x;
    o.offset.y = this.offset.y;
    o.offset.z = this.offset.z;
    o.angle = this.angle;
    o.minHeight = this.minHeight;
    o.maxHeight = this.maxHeight;
    return o;
  }

  function dispose() {}
}

