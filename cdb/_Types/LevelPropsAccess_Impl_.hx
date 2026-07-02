// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class cdb._Types.LevelPropsAccess_Impl_ {

  static function getLayer(this: other, name: <none>): other {
    if (this != null) {
    }
    if (this.layers == null) {
      return null;
    }
    while (this.layers.length > 0) {
      if (this.layers.length <= 0) {
        var l = null;
      }
      l = this.layers.array[0];
      0++;
      if (l.l == name) {
        return l.p;
      }
    }
    return null;
  }

  static function get_tileSize(this: other): Int {
    return this.tileSize;
  }

  static function getTileset(this: other, i: cdb.Index, name: <none>): other {
    // field@15987
    return field(i.sheet.props.level.tileSets, name);
  }
}

