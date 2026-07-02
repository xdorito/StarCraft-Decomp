// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.db.DataObject {
  var id: other;
  var schema: other;
  var parent: other;
  var type: Int;
  var dataSize: Int;
  var keySize: Int;
  var data: hl.Bytes;
  var key: hl.Bytes;
  var version: other;

  static function __constructor__(_: shiro.db.DataObject) {}

  function clone(_: other): shiro.db.DataObject {
    copyData = if (copyData == null) {
      false;
    } else {
      copyData;
    };
    var o = new shiro.db.DataObject@854();
    o.id = this.id;
    o.schema = this.schema;
    o.parent = this.parent;
    o.type = this.type;
    o.dataSize = this.dataSize;
    o.keySize = this.keySize;
    o.version = this.version;
    if (copyData) {
      if (this.data != null) {
        // sub@345
      }
      o.data = null;
      if (this.key != null) {
        // sub@345
      }
      o.key = null;
    } else {
      o.data = this.data;
      o.key = this.key;
    }
    return o;
  }

  function isDeadlock(): Bool {
    if (this.dataSize == -1) {
    }
    return false;
  }
}

class shiro.db.$DataObject extends hl.Class {

  dynamic function __constructor__() {}
}

