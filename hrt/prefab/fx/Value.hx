// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.fx.$Value extends hl.Enum {
  var VOne: other;
  var VZero: other;

  dynamic function VHsl(_: other, _: other, _: other): other {
    return VHsl(reg0, reg1, reg2, reg3);
  }

  dynamic function VAddRandCurve(_: Int, _: Float, _: hrt.prefab.Curve): other {
    return VAddRandCurve(reg0, reg1, reg2, reg3);
  }

  dynamic function VValueRemap(_: other): other {
    return VValueRemap(reg0, reg1);
  }

  dynamic function VConst(): other {
    return VConst(reg0);
  }

  dynamic function VRandomScale(_: Float): other {
    return VRandomScale(reg0, reg1);
  }

  dynamic function VInt(): other {
    return VInt(reg0);
  }

  dynamic function VRandomBetweenCurves(_: hrt.prefab.Curve): other {
    return VRandomBetweenCurves(reg0, reg1);
  }

  dynamic function VBlend(_: other, _: <none>): other {
    return VBlend(reg0, reg1, reg2);
  }

  dynamic function VParamRemap(_: <none>): other {
    return VParamRemap(reg0, reg1);
  }

  dynamic function VMult(_: other): other {
    return VMult(reg0, reg1);
  }

  dynamic function VCurve(): other {
    return VCurve(reg0);
  }

  dynamic function VRandom(_: other): other {
    return VRandom(reg0, reg1);
  }

  dynamic function VAdd(_: other): other {
    return VAdd(reg0, reg1);
  }

  dynamic function VBool(): other {
    return VBool(reg0);
  }

  dynamic function VVector(_: other, _: other, _: other): other {
    return VVector(reg0, reg1, reg2, reg3);
  }
}

