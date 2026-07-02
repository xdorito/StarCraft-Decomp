// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.$Property extends hl.Class {
  var ALL: hl.types.ArrayObj;
  var MAP: haxe.ds.StringMap;

  dynamic function get(create: other): domkit.Property {
    create = if (create == null) {
      true;
    } else {
      create;
    };
    if (domkit.$Property.MAP == null) {
      domkit.$Property.MAP = new haxe.ds.StringMap@137();
      // alloc_array@333
      // <none>@334
      domkit.$Property.ALL = <none>(alloc_array([missing expr], 0));
    }
    // get@532
    var p = domkit.$Property.MAP.get(name);
    if (p == null) {
      if (create) {
        p = new domkit.Property@637(name);
      }
    }
    return p;
  }

  dynamic function __constructor__(_: <none>) {
    this.transTag = 0;
    this.tag = 0;
    this.id = domkit.$Property.ALL.length;
    this.name = name;
    // push@64
    // set@533
    domkit.$Property.MAP.set(name, this);
  }
}

class domkit.Property {
  var name: <none>;
  var id: Int;
  var tag: Int;
  var transTag: Int;
  var hasTransition: Bool;
  static var ALL: hl.types.ArrayObj;
  static var MAP: haxe.ds.StringMap;

  static function get(name: <none>, create: other): domkit.Property {
    create = if (create == null) {
      true;
    } else {
      create;
    };
    if (domkit.$Property.MAP == null) {
      domkit.$Property.MAP = new haxe.ds.StringMap@137();
      // alloc_array@333
      // <none>@334
      domkit.$Property.ALL = <none>(alloc_array([missing expr], 0));
    }
    // get@532
    var p = domkit.$Property.MAP.get(name);
    if (p == null) {
      if (create) {
        p = new domkit.Property@637(name);
      }
    }
    return p;
  }

  static function __constructor__(name: domkit.Property, _: <none>) {
    this.transTag = 0;
    this.tag = 0;
    this.id = domkit.$Property.ALL.length;
    this.name = name;
    // push@64
    // set@533
    domkit.$Property.MAP.set(name, this);
  }
}

class domkit.$InvalidProperty extends hl.Class {

  dynamic function __constructor__(_: <none>) {
    this.message = msg;
  }
}

class domkit.InvalidProperty {
  var message: <none>;

  static function __constructor__(msg: domkit.InvalidProperty, _: <none>) {
    this.message = msg;
  }

  function toString(): <none> {
    // __add__@21
    // __add__@21
    return "InvalidProperty(" + this.message + ")";
  }

  function __string(): hl.Bytes {
    // toString@18091
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

