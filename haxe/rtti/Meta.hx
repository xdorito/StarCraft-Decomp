// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.rtti.$Meta extends hl.Class {

  dynamic function getType(): Dynamic {
    // getMeta@30975
    var meta = getMeta(t);
    if (meta != null) {
    }
    if (meta.obj == null) {
      return new dynobj@10325();
    }
    return meta.obj;
  }

  dynamic function getFields(): Dynamic {
    // getMeta@30975
    var meta = getMeta(t);
    if (meta != null) {
    }
    if (meta.fields == null) {
      return new dynobj@10325();
    }
    return meta.fields;
  }

  dynamic function getMeta(): other {
    t = t;
    return t.__meta__;
  }
}

class haxe.rtti.Meta {

  static function getType(t: Dynamic): Dynamic {
    // getMeta@30975
    var meta = getMeta(t);
    if (meta != null) {
    }
    if (meta.obj == null) {
      return new dynobj@10325();
    }
    return meta.obj;
  }

  static function getFields(t: Dynamic): Dynamic {
    // getMeta@30975
    var meta = getMeta(t);
    if (meta != null) {
    }
    if (meta.fields == null) {
      return new dynobj@10325();
    }
    return meta.fields;
  }

  static function getMeta(t: Dynamic): other {
    t = t;
    return t.__meta__;
  }
}

