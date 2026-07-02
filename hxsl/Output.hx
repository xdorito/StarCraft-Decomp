// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxsl.$Output extends hl.Enum {

  dynamic function Vec3(): other {
    return Vec3(reg0);
  }

  dynamic function Const(): other {
    return Const(reg0);
  }

  dynamic function PackFloat(): other {
    return PackFloat(reg0);
  }

  dynamic function Value(_: other): other {
    return Value(reg0, reg1);
  }

  dynamic function Vec2(): other {
    return Vec2(reg0);
  }

  dynamic function PackNormal(): other {
    return PackNormal(reg0);
  }

  dynamic function Swiz(_: hl.types.ArrayObj): other {
    return Swiz(reg0, reg1);
  }

  dynamic function Vec4(): other {
    return Vec4(reg0);
  }
}

