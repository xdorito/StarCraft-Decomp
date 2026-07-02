// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Sector_generation_asteroidResGen_Impl_ {

  static function fromDef(v: other): other {
    return v;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_resGen(this: other): other {
    if (this.resGen == null) {
      return null;
    }
    // resolve@551
    return $Data.resGen.resolve(this.resGen, null, null);
  }

  static function get_resGenId(this: other): <none> {
    return this.resGen;
  }
}

