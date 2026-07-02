// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit.EnumFlagsData extends hxbit.BaseProxy {
  var value: Int;

  static function __constructor__(i: hxbit.EnumFlagsData, _: other) {
    i = if (i == null) {
      0;
    } else {
      i;
    };
    this.value = i;
  }
}

