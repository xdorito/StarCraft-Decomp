// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene._Object.ObjectFlags_Impl_ {
  static var FPosChanged: Int;
  static var FVisible: Int;
  static var FCulled: Int;
  static var FFollowPositionOnly: Int;
  static var FLightCameraCenter: Int;
  static var FAllocated: Int;
  static var FAlwaysSyncAnimation: Int;
  static var FInheritCulled: Int;
  static var FModelRoot: Int;
  static var FIgnoreBounds: Int;
  static var FIgnoreCollide: Int;
  static var FIgnoreParentTransform: Int;
  static var FCullingColliderInherited: Int;
  static var FFixedPosition: Int;
  static var FFixedPositionSynced: Int;
  static var FAlwaysSync: Int;
  static var FDrawn: Int;
  static var FInSync: Int;
  static var FPosChangedInSync: Int;
  static var FForceBounds: Int;

  static function _hx_new(value: Int): Int {
    return value;
  }

  static function has(this: Int, f: Int): Bool {
    if (this && f != 0) {
    }
    return false;
  }

  static function toInt(this: Int): Int {
    return this;
  }

  static function toString(this: Int): <none> {
    var s = "";
    if (this && 1 != 0) {
      // __add__@21
      s = s + " | PosChanged";
    }
    if (this && 2 != 0) {
      // __add__@21
      s = s + " | Visible";
    }
    if (this && 4 != 0) {
      // __add__@21
      s = s + " | Culled";
    }
    if (this && 8 != 0) {
      // __add__@21
      s = s + " | FollowPositionOnly";
    }
    if (this && 16 != 0) {
      // __add__@21
      s = s + " | LightCameraCenter";
    }
    if (this && 32 != 0) {
      // __add__@21
      s = s + " | Allocated";
    }
    if (this && 64 != 0) {
      // __add__@21
      s = s + " | AlwaysSyncAnimation";
    }
    if (this && 128 != 0) {
      // __add__@21
      s = s + " | InheritCulled";
    }
    if (this && 256 != 0) {
      // __add__@21
      s = s + " | ModelRoot";
    }
    if (this && 512 != 0) {
      // __add__@21
      s = s + " | IgnoreBounds";
    }
    if (this && 1024 != 0) {
      // __add__@21
      s = s + " | IgnoreCollide";
    }
    if (this && 2048 != 0) {
      // __add__@21
      s = s + " | IgnoreParentTransform";
    }
    if (this && 4096 != 0) {
      // __add__@21
      s = s + " | CullingColliderInherited";
    }
    if (this && 8192 != 0) {
      // __add__@21
      s = s + " | FixedPosition";
    }
    if (this && 16384 != 0) {
      // __add__@21
      s = s + " | FixedPositionSynced";
    }
    if (this && 32768 != 0) {
      // __add__@21
      s = s + " | AlwaysSync";
    }
    if (this && 65536 != 0) {
      // __add__@21
      s = s + " | Drawn";
    }
    if (this && 131072 != 0) {
      // __add__@21
      s = s + " | InSync";
    }
    if (this && 262144 != 0) {
      // __add__@21
      s = s + " | PosChangedInSync";
    }
    if (this && 524288 != 0) {
      // __add__@21
      s = s + " | FForceBounds";
    }
    if (s.length > 0) {
      // substr@8
      s = s.substr(3, null);
    }
    return s;
  }

  static function set(this: Int, f: Int, b: Bool): Bool {
    if (b) {
    }
    return b;
  }
}

