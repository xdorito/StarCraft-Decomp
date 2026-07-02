// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.impl.$MouseMode extends hl.Enum {
  var Absolute: other;

  dynamic function Relative(_: Bool): other {
    return Relative(reg0, reg1);
  }

  dynamic function AbsoluteUnbound(): other {
    return AbsoluteUnbound(reg0);
  }
}

