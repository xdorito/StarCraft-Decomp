// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.$PropType extends hl.Enum {
  var PBool: other;
  var PColor: other;
  var PGradient: other;
  var PTexture: other;
  var PTexturePath: other;

  dynamic function PVec(_: other, _: other): other {
    return PVec(reg0, reg1, reg2);
  }

  dynamic function PEnum(): other {
    return PEnum(reg0);
  }

  dynamic function PInt(_: other): other {
    return PInt(reg0, reg1);
  }

  dynamic function PChoice(): other {
    return PChoice(reg0);
  }

  dynamic function PFile(): other {
    return PFile(reg0);
  }

  dynamic function PString(): other {
    return PString(reg0);
  }

  dynamic function PFloat(_: other): other {
    return PFloat(reg0, reg1);
  }

  dynamic function PUnsupported(): other {
    return PUnsupported(reg0);
  }
}

