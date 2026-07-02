// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.CssParser extends shiro.ui.CssParser {

  static function __constructor__(_: lib.CssParser) {
    // __constructor__@8634
    __constructor__(this);
  }

  static function getTile(tilePos: other): h2d.Tile {
    if (tilePos == null) {
      // fromColor@8485
      return fromColor(16711935, 16, 16, null);
    }
    // load@14468
    // toTile@11786
    var t = load(tilePos.file).toTile();
    var sz = tilePos.size;
    if (tilePos.width == null) {
    }
    if (tilePos.height == null) {
    }
    // sub@8464
    return sub(t, tilePos.x * sz, tilePos.y * sz, tilePos.width * sz, tilePos.height * sz, null, null);
  }

  function parseTile(_: other): h2d.Tile {
    if (v.constructorIndex == 8) {
      if (v.0 == "cdb-icon") {
        if (v.1.length == 1) {
          if (v.1.length <= 0) {
          }
          if (v.1.array[0].constructorIndex == 1) {
            var id = v.1.array[0].0;
            // resolve@551
            var iconInf = $Data.icon.resolve(id, true, null);
            if (iconInf == null) {
              // __add__@21
              // invalidProp@8574
            }
            // getTile@8636
            return getTile(iconInf.icon);
          }
        }
      }
    }
    // parseTile@8602
    return this.parseTile(v);
  }
}

class lib.$CssParser extends hl.Class {

  dynamic function __constructor__() {
    // __constructor__@8634
    __constructor__(this);
  }

  dynamic function getTile(): h2d.Tile {
    if (tilePos == null) {
      // fromColor@8485
      return fromColor(16711935, 16, 16, null);
    }
    // load@14468
    // toTile@11786
    var t = load(tilePos.file).toTile();
    var sz = tilePos.size;
    if (tilePos.width == null) {
    }
    if (tilePos.height == null) {
    }
    // sub@8464
    return sub(t, tilePos.x * sz, tilePos.y * sz, tilePos.width * sz, tilePos.height * sz, null, null);
  }
}

