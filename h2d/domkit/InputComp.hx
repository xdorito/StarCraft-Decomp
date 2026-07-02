// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.domkit.InputComp extends h2d.domkit.TextComp {
  var width: other;
  var cursor: h2d.Tile;
  var selection: h2d.Tile;
  var edit: Bool;
  var backgroundColor: other;
  var multiline: Bool;
  var : other;
  static var ref: domkit.CompInput;

  static function set_cursor(o: h2d.TextInput, t: h2d.Tile) {
    o.cursorTile = t;
  }

  static function set_width(o: h2d.TextInput, v: other) {
    o.inputWidth = v;
  }

  static function __constructor__(_: h2d.domkit.InputComp) {
    // __constructor__@20287
    __constructor__(this);
  }

  static function set_edit(o: h2d.TextInput, b: Bool) {
    o.canEdit = b;
  }

  static function set_backgroundColor(o: h2d.TextInput, col: other) {
    // set_backgroundColor@12361
  }

  static function set_selection(o: h2d.TextInput, t: h2d.Tile) {
    o.selectionTile = t;
  }

  static function create(parent: h2d.Object): h2d.TextInput {
    return new h2d.TextInput@2054(get(), parent);
  }

  static function set_multiline(o: h2d.TextInput, b: Bool) {
    o.multiline = b;
  }
}

