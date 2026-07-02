// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.SpaceObject_region_patrolType_Impl_ {
  static var Orbital: Int;
  static var Waypoint: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function toInt(this: Int): Int {
    return this;
  }

  static function ofInt(v: Int): Int {
    return v;
  }

  static function toString(this: Int): <none> {
    if (_Data.$SpaceObject_region_patrolType_Impl_.NAMES.length <= this) {
    }
    return _Data.$SpaceObject_region_patrolType_Impl_.NAMES.array[this];
  }

  static function getName(this: Int): <none> {
    if (_Data.$SpaceObject_region_patrolType_Impl_.NAMES.length <= this) {
    }
    return _Data.$SpaceObject_region_patrolType_Impl_.NAMES.array[this];
  }
}

