// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent._Anim.$Anim_Impl_ extends hl.Class {
  var Default: <none>;
  var Locomotion: <none>;
  var Crouch: <none>;
  var CrouchWalk: <none>;
  var Jump: <none>;
  var JumpEnd: <none>;
  var FallLoop: <none>;
  var Climb: <none>;
  var SitCockpit: <none>;
  var Tool_Equip: <none>;
  var Tool_Idle: <none>;
  var Tool_Unequip: <none>;
  var Carry_Take: <none>;
  var Carry_Hold: <none>;
  var Carry_Insert: <none>;
  var Carry_Drop: <none>;
  var Punch: <none>;
  var Watch: <none>;
  var Idle: <none>;
  var IdleBreak: <none>;
  var Walk: <none>;
  var Run: <none>;
  var Attack: <none>;
  var JumpAttack: <none>;
  var Hurt: <none>;
  var Death: <none>;

  dynamic function _hx_new(): <none> {
    return str;
  }

  dynamic function toString(): <none> {
    return this;
  }

  dynamic function getBlendBone(): <none> {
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

  dynamic function ofString(): <none> {
    return s;
  }
}

