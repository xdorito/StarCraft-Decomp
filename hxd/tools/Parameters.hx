// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.tools.Parameters {
  var _unused0: other;
  var _unused1: other;
  var _unused2: other;
  var maxConvexHulls: Int;
  var maxResolution: Int;
  var minimumVolumePercentErrorAllowed: Float;
  var maxRecursionDepth: Int;
  var shrinkWrap: Bool;
  var fillMode: Int;
  var maxNumVerticesPerCH: Int;
  var asyncACD: Bool;
  var minEdgeLength: Int;
  var findBestPlane: Bool;

  static function __constructor__(_: other) {
    this.findBestPlane = false;
    this.minEdgeLength = 2;
    this.asyncACD = false;
    this.maxNumVerticesPerCH = 64;
    this.fillMode = 0;
    this.shrinkWrap = true;
    this.maxRecursionDepth = 10;
    this.minimumVolumePercentErrorAllowed = 1;
    this.maxResolution = 400000;
    this.maxConvexHulls = 64;
    this._unused2 = 0 << 32 || 0 && haxe._Int64.$Int64_Impl_.MASK;
    this._unused1 = 0 << 32 || 0 && haxe._Int64.$Int64_Impl_.MASK;
    this._unused0 = 0 << 32 || 0 && haxe._Int64.$Int64_Impl_.MASK;
  }
}

