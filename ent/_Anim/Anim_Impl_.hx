// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent._Anim.Anim_Impl_ {
  static var Default: <none>;
  static var Locomotion: <none>;
  static var Crouch: <none>;
  static var CrouchWalk: <none>;
  static var Jump: <none>;
  static var JumpEnd: <none>;
  static var FallLoop: <none>;
  static var Climb: <none>;
  static var SitCockpit: <none>;
  static var Tool_Equip: <none>;
  static var Tool_Idle: <none>;
  static var Tool_Unequip: <none>;
  static var Carry_Take: <none>;
  static var Carry_Hold: <none>;
  static var Carry_Insert: <none>;
  static var Carry_Drop: <none>;
  static var Punch: <none>;
  static var Watch: <none>;
  static var Idle: <none>;
  static var IdleBreak: <none>;
  static var Walk: <none>;
  static var Run: <none>;
  static var Attack: <none>;
  static var JumpAttack: <none>;
  static var Hurt: <none>;
  static var Death: <none>;

  static function _hx_new(str: <none>): <none> {
    return str;
  }

  static function toString(this: <none>): <none> {
    return this;
  }

  static function getBlendBone(a: <none>): <none> {
    if (a != null) {
      if (a.length == 10) {
        // string_compare@2484
      }
    }
    if (string_compare(a.bytes, "Carry_Drop", a.length) != 0) {
      if (a != null) {
        if (a.length == 10) {
          // string_compare@2484
        }
      }
      if (string_compare(a.bytes, "Carry_Hold", a.length) != 0) {
        if (a != null) {
          if (a.length == 10) {
            // string_compare@2484
          }
        }
        if (string_compare(a.bytes, "Carry_Take", a.length) != 0) {
          if (a != null) {
            if (a.length == 5) {
              // string_compare@2484
            }
          }
        }
      }
    }
    if (string_compare(a.bytes, "Punch", a.length) != 0) {
      if (a != null) {
        if (a.length == 10) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(a.bytes, "Tool_Equip", a.length) != 0) {
      if (a != null) {
        if (a.length == 9) {
          // string_compare@2484
        }
      }
      if (string_compare(a.bytes, "Tool_Idle", a.length) != 0) {
        if (a != null) {
          if (a.length == 12) {
            // string_compare@2484
          }
        }
        if (string_compare(a.bytes, "Tool_Unequip", a.length) != 0) {
          return null;
          return "B_Chest";
          return "B_Chest";
        }
      }
    }
    return "B_Clavicle_R";
  }

  static function ofString(s: <none>): <none> {
    return s;
  }
}

