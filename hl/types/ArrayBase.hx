// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hl.types.$ArrayBase extends hl.Class {

  dynamic function allocUI16(length: Int): hl.types.ArrayBytes_hl_UI16 {
    return [missing expr];
  }

  dynamic function allocGUID(length: Int): hl.types.ArrayBytes_hl_GUID {
    return [missing expr];
  }

  dynamic function allocF64(length: Int): hl.types.ArrayBytes_Float {
    return [missing expr];
  }

  dynamic function allocI32(length: Int): hl.types.ArrayBytes_Int {
    return [missing expr];
  }

  dynamic function allocUI8(length: Int): hl.types.ArrayBytes_hl_UI8 {
    return [missing expr];
  }

  dynamic function allocI64(length: Int): hl.types.ArrayBytes_hl_I64 {
    return [missing expr];
  }

  dynamic function allocF32(length: Int): hl.types.ArrayBytes_hl_F32 {
    return [missing expr];
  }
}

class hl.types.ArrayAccess {

  function getDyn(_: Int): Dynamic {
    new dynobj@10325()["fileName"] = "hl/types/ArrayBase.hx";
    new dynobj@10325()["lineNumber"] = 28;
    new dynobj@10325()["className"] = "hl.types.ArrayAccess";
    new dynobj@10325()["methodName"] = "getDyn";
    throw new haxe.exceptions.NotImplementedException@10324(null, null, new dynobj@10325())
  }

  function setDyn(v: Int, _: Dynamic) {
    new dynobj@10325()["fileName"] = "hl/types/ArrayBase.hx";
    new dynobj@10325()["lineNumber"] = 33;
    new dynobj@10325()["className"] = "hl.types.ArrayAccess";
    new dynobj@10325()["methodName"] = "setDyn";
    throw new haxe.exceptions.NotImplementedException@10324(null, null, new dynobj@10325())
  }

  function blit(src: Int, srcpos: hl.types.ArrayAccess, len: Int, _: Int) {
    new dynobj@10325()["fileName"] = "hl/types/ArrayBase.hx";
    new dynobj@10325()["lineNumber"] = 37;
    new dynobj@10325()["className"] = "hl.types.ArrayAccess";
    new dynobj@10325()["methodName"] = "blit";
    throw new haxe.exceptions.NotImplementedException@10324(null, null, new dynobj@10325())
  }
}

class hl.types.ArrayBase extends hl.types.ArrayAccess {
  var length: Int;

  static function allocUI16(bytes: hl.Bytes, length: Int): hl.types.ArrayBytes_hl_UI16 {
    return [missing expr];
  }

  static function allocGUID(bytes: hl.Bytes, length: Int): hl.types.ArrayBytes_hl_GUID {
    return [missing expr];
  }

  static function allocF64(bytes: hl.Bytes, length: Int): hl.types.ArrayBytes_Float {
    return [missing expr];
  }

  static function allocI32(bytes: hl.Bytes, length: Int): hl.types.ArrayBytes_Int {
    return [missing expr];
  }

  static function allocUI8(bytes: hl.Bytes, length: Int): hl.types.ArrayBytes_hl_UI8 {
    return [missing expr];
  }

  static function allocI64(bytes: hl.Bytes, length: Int): hl.types.ArrayBytes_hl_I64 {
    return [missing expr];
  }

  static function allocF32(bytes: hl.Bytes, length: Int): hl.types.ArrayBytes_hl_F32 {
    return [missing expr];
  }

  function pushDyn(_: Dynamic): Int {
    new dynobj@10325()["fileName"] = "hl/types/ArrayBase.hx";
    new dynobj@10325()["lineNumber"] = 46;
    new dynobj@10325()["className"] = "hl.types.ArrayBase";
    new dynobj@10325()["methodName"] = "pushDyn";
    throw new haxe.exceptions.NotImplementedException@10324(null, null, new dynobj@10325())
  }

  function popDyn(): Dynamic {
    new dynobj@10325()["fileName"] = "hl/types/ArrayBase.hx";
    new dynobj@10325()["lineNumber"] = 51;
    new dynobj@10325()["className"] = "hl.types.ArrayBase";
    new dynobj@10325()["methodName"] = "popDyn";
    throw new haxe.exceptions.NotImplementedException@10324(null, null, new dynobj@10325())
  }

  function shiftDyn(): Dynamic {
    new dynobj@10325()["fileName"] = "hl/types/ArrayBase.hx";
    new dynobj@10325()["lineNumber"] = 56;
    new dynobj@10325()["className"] = "hl.types.ArrayBase";
    new dynobj@10325()["methodName"] = "shiftDyn";
    throw new haxe.exceptions.NotImplementedException@10324(null, null, new dynobj@10325())
  }

  function unshiftDyn(_: Dynamic) {
    new dynobj@10325()["fileName"] = "hl/types/ArrayBase.hx";
    new dynobj@10325()["lineNumber"] = 61;
    new dynobj@10325()["className"] = "hl.types.ArrayBase";
    new dynobj@10325()["methodName"] = "unshiftDyn";
    throw new haxe.exceptions.NotImplementedException@10324(null, null, new dynobj@10325())
  }

  function insertDyn(v: Int, _: Dynamic) {
    new dynobj@10325()["fileName"] = "hl/types/ArrayBase.hx";
    new dynobj@10325()["lineNumber"] = 65;
    new dynobj@10325()["className"] = "hl.types.ArrayBase";
    new dynobj@10325()["methodName"] = "insertDyn";
    throw new haxe.exceptions.NotImplementedException@10324(null, null, new dynobj@10325())
  }

  function containsDyn(_: Dynamic): Bool {
    new dynobj@10325()["fileName"] = "hl/types/ArrayBase.hx";
    new dynobj@10325()["lineNumber"] = 69;
    new dynobj@10325()["className"] = "hl.types.ArrayBase";
    new dynobj@10325()["methodName"] = "containsDyn";
    throw new haxe.exceptions.NotImplementedException@10324(null, null, new dynobj@10325())
  }

  function removeDyn(_: Dynamic): Bool {
    new dynobj@10325()["fileName"] = "hl/types/ArrayBase.hx";
    new dynobj@10325()["lineNumber"] = 74;
    new dynobj@10325()["className"] = "hl.types.ArrayBase";
    new dynobj@10325()["methodName"] = "removeDyn";
    throw new haxe.exceptions.NotImplementedException@10324(null, null, new dynobj@10325())
  }

  function sortDyn(_: Function) {
    new dynobj@10325()["fileName"] = "hl/types/ArrayBase.hx";
    new dynobj@10325()["lineNumber"] = 79;
    new dynobj@10325()["className"] = "hl.types.ArrayBase";
    new dynobj@10325()["methodName"] = "sortDyn";
    throw new haxe.exceptions.NotImplementedException@10324(null, null, new dynobj@10325())
  }

  function slice(end: Int, _: other): hl.types.ArrayBase {
    new dynobj@10325()["fileName"] = "hl/types/ArrayBase.hx";
    new dynobj@10325()["lineNumber"] = 83;
    new dynobj@10325()["className"] = "hl.types.ArrayBase";
    new dynobj@10325()["methodName"] = "slice";
    throw new haxe.exceptions.NotImplementedException@10324(null, null, new dynobj@10325())
  }

  function splice(len: Int, _: Int): hl.types.ArrayBase {
    new dynobj@10325()["fileName"] = "hl/types/ArrayBase.hx";
    new dynobj@10325()["lineNumber"] = 88;
    new dynobj@10325()["className"] = "hl.types.ArrayBase";
    new dynobj@10325()["methodName"] = "splice";
    throw new haxe.exceptions.NotImplementedException@10324(null, null, new dynobj@10325())
  }

  function join(_: <none>): <none> {
    new dynobj@10325()["fileName"] = "hl/types/ArrayBase.hx";
    new dynobj@10325()["lineNumber"] = 93;
    new dynobj@10325()["className"] = "hl.types.ArrayBase";
    new dynobj@10325()["methodName"] = "join";
    throw new haxe.exceptions.NotImplementedException@10324(null, null, new dynobj@10325())
  }

  function reverse() {
    new dynobj@10325()["fileName"] = "hl/types/ArrayBase.hx";
    new dynobj@10325()["lineNumber"] = 98;
    new dynobj@10325()["className"] = "hl.types.ArrayBase";
    new dynobj@10325()["methodName"] = "reverse";
    throw new haxe.exceptions.NotImplementedException@10324(null, null, new dynobj@10325())
  }

  function resize(_: Int) {
    new dynobj@10325()["fileName"] = "hl/types/ArrayBase.hx";
    new dynobj@10325()["lineNumber"] = 102;
    new dynobj@10325()["className"] = "hl.types.ArrayBase";
    new dynobj@10325()["methodName"] = "resize";
    throw new haxe.exceptions.NotImplementedException@10324(null, null, new dynobj@10325())
  }

  function toString(): <none> {
    new dynobj@10325()["fileName"] = "hl/types/ArrayBase.hx";
    new dynobj@10325()["lineNumber"] = 106;
    new dynobj@10325()["className"] = "hl.types.ArrayBase";
    new dynobj@10325()["methodName"] = "toString";
    throw new haxe.exceptions.NotImplementedException@10324(null, null, new dynobj@10325())
  }

  function __cast(_: other): Dynamic {
    if (t == [missing expr]) {
      // alloc@626
      return alloc(this, false);
    }
    return null;
  }

  function isArrayObj(): Bool {
    return false;
  }

  function __string(): hl.Bytes {
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

