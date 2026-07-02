// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.SpecialProps_kind_Impl_ {
  static var Door: Int;
  static var DockingPoint: Int;
  static var EnterBuilding: Int;
  static var Hangar: Int;
  static var Seat: Int;
  static var Navmesh: Int;
  static var FoundationFloor: Int;
  static var Resource: Int;
  static var ControlMenu: Int;
  static var Level: Int;
  static var LevelTarget: Int;
  static var Anchor: Int;
  static var Docking: Int;
  static var ConnectorSlot: Int;
  static var FoundationTop: Int;
  static var FoundationBottom: Int;
  static var DroneEntry: Int;
  static var SpaceObject: Int;
  static var WallHole: Int;
  static var Ladder: Int;
  static var Elevator: Int;
  static var Roaming: Int;
  static var PlacementCollider: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function ofInt(v: Int): Int {
    return v;
  }

  static function toString(this: Int): <none> {
    if (_Data.$SpecialProps_kind_Impl_.NAMES.length <= this) {
    }
    return _Data.$SpecialProps_kind_Impl_.NAMES.array[this];
  }

  static function getName(this: Int): <none> {
    if (_Data.$SpecialProps_kind_Impl_.NAMES.length <= this) {
    }
    return _Data.$SpecialProps_kind_Impl_.NAMES.array[this];
  }

  static function toInt(this: Int): Int {
    return this;
  }
}

