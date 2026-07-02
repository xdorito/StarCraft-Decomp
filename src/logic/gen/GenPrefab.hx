// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.gen.$GenPrefab extends hl.Class {
  var GEN_ENTRY: logic.gen._GenPrefab.GeneratedEntry;

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.hotReloadRes = <none>(alloc_array([missing expr], 0));
    // __constructor__@4857
    __constructor__(this, logic.gen.$GenPrefab.GEN_ENTRY);
  }
}

class logic.gen._GenPrefab.GeneratedEntry extends hxd.fs.FileEntry {

  static function __constructor__(name: logic.gen._GenPrefab.GeneratedEntry, _: <none>) {
    this.name = name;
  }

  function get_path(): <none> {
    return this.name;
  }
}

class logic.gen._GenPrefab.$GeneratedEntry extends hl.Class {

  dynamic function __constructor__(_: <none>) {
    this.name = name;
  }
}

class logic.gen.GenPrefab extends hrt.prefab.Resource {
  var hotReloadRes: hl.types.ArrayObj;
  static var GEN_ENTRY: logic.gen._GenPrefab.GeneratedEntry;

  static function __constructor__(_: logic.gen.GenPrefab) {
    // alloc_array@333
    // <none>@334
    this.hotReloadRes = <none>(alloc_array([missing expr], 0));
    // __constructor__@4857
    __constructor__(this, logic.gen.$GenPrefab.GEN_ENTRY);
  }

  function setName(_: <none>) {
    this.entry = new logic.gen._GenPrefab.GeneratedEntry@4389(name);
  }
}

