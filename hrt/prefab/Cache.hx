// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.$Cache extends hl.Class {
  var inst: hrt.prefab.Cache;

  dynamic function __constructor__() {
    this.shaderDefCache = new haxe.ds.StringMap@137();
    this.modelCache = new h3d.prim.ModelCache@2279();
  }

  dynamic function get(): hrt.prefab.Cache {
    if (hrt.prefab.$Cache.inst == null) {
      hrt.prefab.$Cache.inst = hrt.prefab.$Cache.init();
    }
    return hrt.prefab.$Cache.inst;
  }

  dynamic function init(): hrt.prefab.Cache {
    var c = new hrt.prefab.Cache@2818();
    c.modelCache = new h3d.prim.ModelCache@2279();
    c.shaderDefCache = new haxe.ds.StringMap@137();
    return c;
  }
}

class hrt.prefab.Cache {
  var modelCache: h3d.prim.ModelCache;
  var shaderDefCache: haxe.ds.StringMap;
  static var inst: hrt.prefab.Cache;

  static function __constructor__(_: hrt.prefab.Cache) {
    this.shaderDefCache = new haxe.ds.StringMap@137();
    this.modelCache = new h3d.prim.ModelCache@2279();
  }

  static function get(): hrt.prefab.Cache {
    if (hrt.prefab.$Cache.inst == null) {
      hrt.prefab.$Cache.inst = hrt.prefab.$Cache.init();
    }
    return hrt.prefab.$Cache.inst;
  }

  static function init(): hrt.prefab.Cache {
    var c = new hrt.prefab.Cache@2818();
    c.modelCache = new h3d.prim.ModelCache@2279();
    c.shaderDefCache = new haxe.ds.StringMap@137();
    return c;
  }
}

