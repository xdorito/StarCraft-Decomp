// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxsl._Globals.GlobalSlot_Impl_ {

  static function set(this: Int, globals: hxsl.Globals, v: Dynamic) {
    // set@2579
    globals.map.set(this, v);
  }

  static function _hx_new(name: <none>): Int {
    // allocID@3732
    return allocID(name);
  }

  static function get(this: Int, globals: hxsl.Globals): Dynamic {
    // get@2580
    return globals.map.get(this);
  }

  static function toInt(this: Int): Int {
    return this;
  }
}

