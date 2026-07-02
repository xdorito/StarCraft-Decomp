// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.impl._Allocator.BufferFlags_Impl_ {
  static var Dynamic: Int;
  static var Static: Int;
  static var UniformDynamic: Int;
  static var UniformReadWrite: Int;
  static var Uniform: Int;

  static function toInt(this: Int): Int {
    return this;
  }
}

