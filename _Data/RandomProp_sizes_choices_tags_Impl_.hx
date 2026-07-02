// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.RandomProp_sizes_choices_tags_Impl_ {
  static var Moon: Int;
  static var Desert: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function getName(this: Int): <none> {
    if (_Data.$RandomProp_sizes_choices_tags_Impl_.NAMES.length <= this) {
    }
    return _Data.$RandomProp_sizes_choices_tags_Impl_.NAMES.array[this];
  }

  static function ofInt(v: Int): Int {
    return v;
  }

  static function toString(this: Int): <none> {
    if (_Data.$RandomProp_sizes_choices_tags_Impl_.NAMES.length <= this) {
    }
    return _Data.$RandomProp_sizes_choices_tags_Impl_.NAMES.array[this];
  }

  static function toInt(this: Int): Int {
    return this;
  }
}

