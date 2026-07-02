// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hide.kit.$File extends hl.Class {
  var types: haxe.ds.StringMap;

  dynamic function __constructor__(id: hide.kit.Element, _: <none>) {
    if (this.onView == null) {
      // closure : onView@24867
      this.onView = this.onView;
    }
    this.exts = null;
    this.type = "file";
    // __constructor__@24738
    __constructor__(this, parent, id);
  }
}

class hide.kit.File extends hide.kit.Widget {
  var type: <none>;
  var exts: hl.types.ArrayObj;
  static var types: haxe.ds.StringMap;

  dynamic function onView() {}

  static function __constructor__(parent: hide.kit.File, id: hide.kit.Element, _: <none>) {
    if (this.onView == null) {
      // closure : onView@24867
      this.onView = this.onView;
    }
    this.exts = null;
    this.type = "file";
    // __constructor__@24738
    __constructor__(this, parent, id);
  }

  function makeInput(): h2d.Object {
    return null;
  }

  function syncValueUI() {}

  function getDefaultFallback(): Dynamic {
    return null;
  }

  function stringToValue(_: <none>): Dynamic {
    // split@7
    // pop@63
    var ext = obj.split(".").pop();
    // get@532
    // contains@73
    if (hide.kit.$File.types.get(this.type).contains(ext)) {
      return obj;
    }
    return null;
  }
}

static function <none>(): haxe.ds.StringMap {
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = "*";
  // <none>@334
  // set@533
  new haxe.ds.StringMap@137().set("file", <none>(alloc_array([missing expr], 1)));
  // alloc_array@333
  alloc_array([missing expr], 3)[0] = "prefab";
  alloc_array([missing expr], 3)[1] = "l3d";
  alloc_array([missing expr], 3)[2] = "fx";
  // <none>@334
  // set@533
  new haxe.ds.StringMap@137().set("prefab", <none>(alloc_array([missing expr], 3)));
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = "fx";
  // <none>@334
  // set@533
  new haxe.ds.StringMap@137().set("fx", <none>(alloc_array([missing expr], 1)));
  // alloc_array@333
  alloc_array([missing expr], 7)[0] = "png";
  alloc_array([missing expr], 7)[1] = "dds";
  alloc_array([missing expr], 7)[2] = "jpeg";
  alloc_array([missing expr], 7)[3] = "jpg";
  alloc_array([missing expr], 7)[4] = "hdr";
  alloc_array([missing expr], 7)[5] = "envd";
  alloc_array([missing expr], 7)[6] = "envs";
  // <none>@334
  // set@533
  new haxe.ds.StringMap@137().set("texture", <none>(alloc_array([missing expr], 7)));
  // alloc_array@333
  alloc_array([missing expr], 2)[0] = "fbx";
  alloc_array([missing expr], 2)[1] = "hmd";
  // <none>@334
  // set@533
  new haxe.ds.StringMap@137().set("model", <none>(alloc_array([missing expr], 2)));
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = "atlas";
  // <none>@334
  // set@533
  new haxe.ds.StringMap@137().set("atlas", <none>(alloc_array([missing expr], 1)));
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = "fnt";
  // <none>@334
  // set@533
  new haxe.ds.StringMap@137().set("font", <none>(alloc_array([missing expr], 1)));
  return new haxe.ds.StringMap@137();
}

