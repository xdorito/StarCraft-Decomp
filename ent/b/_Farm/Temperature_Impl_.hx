// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.b._Farm.Temperature_Impl_ {
  static var Cold: Int;
  static var Temperate: Int;
  static var Warm: Int;
  static var Hot: Int;

  static function toString(this: Int): <none> {
    switch (this) {
      default:
        return "Unknown";
        return "Cold";
        return "Temperate";
        return "Warm";
        return "Hot";
    }
  }
}

