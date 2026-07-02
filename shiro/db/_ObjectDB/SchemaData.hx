// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.db._ObjectDB.SchemaData {
  var id: other;
  var name: <none>;
  var targetId: other;
  var type: Dynamic;
  var schema: hxbit.Schema;
  var convert: hxbit.Convert;
  var typeConverts: haxe.ds.StringMap;
  static var EMPTY_MAP: haxe.ds.StringMap;

  static function __constructor__(type: shiro.db._ObjectDB.SchemaData, _: Dynamic) {
    this.type = type;
    this.typeConverts = shiro.db._ObjectDB.$SchemaData.EMPTY_MAP;
  }
}

