// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.io.$Error extends hl.Enum {
  var Blocked: other;
  var OutsideBounds: other;
  var Overflow: other;

  dynamic function Custom(): other {
    return Custom(reg0);
  }
}

