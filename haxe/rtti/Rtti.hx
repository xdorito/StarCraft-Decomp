// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.rtti.$Rtti extends hl.Class {

  dynamic function hasRtti(): Bool {
    // getClassFields@16375
    // has@15954
    return has(getClassFields(c), "__rtti");
  }

  dynamic function getRtti(): other {
    // field@15987
    var rtti = field(c, "__rtti");
    if (rtti == null) {
      // getClassName@15770
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("Class " + getClassName(c) + " has no RTTI information, consider adding @:rtti")
    }
    // parse@2465
    // firstElement@2459
    var x = parse(rtti).firstElement();
    // processElement@30977
    var infos = new haxe.rtti.XmlParser@24760().processElement(x);
    if (infos.constructorIndex == 1) {
      c = infos.0;
      return c;
    }
    // string@388
    // __add__@21
    // thrown@23
    throw thrown("Enum mismatch: expected TClassDecl but found " + string(infos))
  }
}

class haxe.rtti.Rtti {

  static function hasRtti(c: hl.Class): Bool {
    // getClassFields@16375
    // has@15954
    return has(getClassFields(c), "__rtti");
  }

  static function getRtti(c: hl.Class): other {
    // field@15987
    var rtti = field(c, "__rtti");
    if (rtti == null) {
      // getClassName@15770
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("Class " + getClassName(c) + " has no RTTI information, consider adding @:rtti")
    }
    // parse@2465
    // firstElement@2459
    var x = parse(rtti).firstElement();
    // processElement@30977
    var infos = new haxe.rtti.XmlParser@24760().processElement(x);
    if (infos.constructorIndex == 1) {
      c = infos.0;
      return c;
    }
    // string@388
    // __add__@21
    // thrown@23
    throw thrown("Enum mismatch: expected TClassDecl but found " + string(infos))
  }
}

