// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hide.kit.$Matlib extends hl.Class {

  dynamic function __constructor__(id: hide.kit.Element, path: <none>, _: <none>) {
    // __constructor__@24738
    __constructor__(this, parent, id);
    this.path = path;
    var cat = null;
    var libSelect = null;
    var matSelect = null;
    cat = new hide.kit.Category@16470(this, "cat", "Material Library");
    libSelect = new hide.kit.Select@16446(cat, "libSelect", [missing expr]);
    // set_value@24714
    // set_label@24711
    matSelect = new hide.kit.Select@16446(cat, "matSelect", [missing expr]);
    // set_value@24714
    // set_label@24711
    var element = new hide.kit.Button@16460(cat, "#Button:2", "Go to library");
    // closure : goToLibrary@24751
    element.onClick = this.goToLibrary;
    var _ = true;
    this.category = cat;
    this.libSelect = libSelect;
    this.matSelect = matSelect;
    // closure capture
    <construct0>().0 = libSelect;
    // closure capture
    <construct0>().1 = matSelect;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@31183
    libSelect.onValueChange = (_: other, _: Bool) -> {
      // get_value@24713
      var newValue = _.0.get_value();
      if (newValue == null) {
        // set_value@24714
        // broadcastValueChange@24723
        _.2.broadcastValueChange(false);
        // alloc_array@333
        // <none>@334
        // setEntries@24759
        _.1.setEntries(<none>(alloc_array([missing expr], 0)));
      } else {
        // get_value@24713
        if (newValue != _.2.get_value()) {
          // set_value@24714
          // broadcastValueChange@24723
          _.2.broadcastValueChange(false);
          // getMaterialList@24753
          // setEntries@24759
          _.1.setEntries(_.2.getMaterialList(newValue));
        }
      }
    };
    // closure capture
    <construct0>().0 = libSelect;
    // closure capture
    <construct0>().1 = matSelect;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@31184
    matSelect.onValueChange = (_: other, _: Bool) -> {
      // get_value@24713
      if (_.0.get_value() != null) {
        // get_value@24713
      }
      if (_.1.get_value() != null) {
        // get_value@24713
        // string@388
        // __add__@21
        // get_value@24713
        // string@388
        // __add__@21
        // set_value@24714
      } else {
        // set_value@24714
      }
      // broadcastValueChange@24723
      _.2.broadcastValueChange(false);
      // syncValueUI@24755
      _.2.syncValueUI();
    };
  }
}

class hide.kit.Matlib extends hide.kit.Widget {
  var path: <none>;
  var libSelect: hide.kit.Select;
  var matSelect: hide.kit.Select;
  var category: hide.kit.Element;

  static function __constructor__(parent: hide.kit.Matlib, id: hide.kit.Element, path: <none>, _: <none>) {
    // __constructor__@24738
    __constructor__(this, parent, id);
    this.path = path;
    var cat = null;
    var libSelect = null;
    var matSelect = null;
    cat = new hide.kit.Category@16470(this, "cat", "Material Library");
    libSelect = new hide.kit.Select@16446(cat, "libSelect", [missing expr]);
    // set_value@24714
    // set_label@24711
    matSelect = new hide.kit.Select@16446(cat, "matSelect", [missing expr]);
    // set_value@24714
    // set_label@24711
    var element = new hide.kit.Button@16460(cat, "#Button:2", "Go to library");
    // closure : goToLibrary@24751
    element.onClick = this.goToLibrary;
    var _ = true;
    this.category = cat;
    this.libSelect = libSelect;
    this.matSelect = matSelect;
    // closure capture
    <construct0>().0 = libSelect;
    // closure capture
    <construct0>().1 = matSelect;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@31183
    libSelect.onValueChange = (_: other, _: Bool) -> {
      // get_value@24713
      var newValue = _.0.get_value();
      if (newValue == null) {
        // set_value@24714
        // broadcastValueChange@24723
        _.2.broadcastValueChange(false);
        // alloc_array@333
        // <none>@334
        // setEntries@24759
        _.1.setEntries(<none>(alloc_array([missing expr], 0)));
      } else {
        // get_value@24713
        if (newValue != _.2.get_value()) {
          // set_value@24714
          // broadcastValueChange@24723
          _.2.broadcastValueChange(false);
          // getMaterialList@24753
          // setEntries@24759
          _.1.setEntries(_.2.getMaterialList(newValue));
        }
      }
    };
    // closure capture
    <construct0>().0 = libSelect;
    // closure capture
    <construct0>().1 = matSelect;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@31184
    matSelect.onValueChange = (_: other, _: Bool) -> {
      // get_value@24713
      if (_.0.get_value() != null) {
        // get_value@24713
      }
      if (_.1.get_value() != null) {
        // get_value@24713
        // string@388
        // __add__@21
        // get_value@24713
        // string@388
        // __add__@21
        // set_value@24714
      } else {
        // set_value@24714
      }
      // broadcastValueChange@24723
      _.2.broadcastValueChange(false);
      // syncValueUI@24755
      _.2.syncValueUI();
    };
  }

  function goToLibrary() {
    // get_value@24713
    if (this.libSelect.get_value() != null) {
      // get_value@24713
      // closure : <none>@31185
      // openPrefab@13393
      this.root.editor.openPrefab(this.libSelect.get_value(), this.<none>);
    }
  }

  function makeSelf() {
    // syncValueUI@24755
    this.syncValueUI();
  }

  function getMaterialList(_: <none>): hl.types.ArrayObj {
    new dynobj@10325()["value"] = null;
    new dynobj@10325()["label"] = "None";
    var none = new dynobj@10325();
    // alloc_array@333
    // <none>@334
    var entries = <none>(alloc_array([missing expr], 0));
    try {
      // load@11797
      // toPrefab@11790
      var prefab = hxd.res.$Loader.currentInstance.load(library).toPrefab().reloadedVersion();
    }
    if (true) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = none;
      // <none>@334
      return <none>(alloc_array([missing expr], 1));
    }
    throw [missing expr]
    if (null == null) {
    } else {
      // closure : <none>@31186
    }
    // findAll@4790
    var mats = findAll(prefab, hrt.prefab.$Material, null.<none>, null, null);
    while (mats.length > 0) {
      if (mats.length <= 0) {
        var m = null;
      }
      m = mats.array[0];
      0++;
      new dynobj@10325()["value"] = m.name;
      new dynobj@10325()["label"] = m.name;
      // push@64
    }
    // closure : <none>@31187
    if ((a: other, b: other) -> {
      // dyn_compare@16406
      return dyn_compare(a.label, b.label);
    } == null) {
    } else {
      // closure : <none>@31188
    }
    // sort@68
    entries.sort((a: other, b: other) -> {
      // dyn_compare@16406
      return dyn_compare(a.label, b.label);
    }.<none>);
    // unshift@71
    entries.unshift(none);
    return entries;
  }

  function getLibraryList(): hl.types.ArrayObj {
    // listMaterialLibraries@13395
    var matLibs = this.root.editor.listMaterialLibraries(this.path);
    // alloc_array@333
    new dynobj@10325()["value"] = null;
    new dynobj@10325()["label"] = "None";
    alloc_array([missing expr], 1)[0] = new dynobj@10325();
    // <none>@334
    var libEntries = <none>(alloc_array([missing expr], 1));
    while (matLibs.length > 0) {
      if (matLibs.length <= 0) {
        var lib = null;
      }
      lib = matLibs.array[0];
      0++;
      // push@64
    }
    return libEntries;
  }

  function syncValueUI() {
    if (this.libSelect != null) {
      // get_value@24713
      var lib = if (this.get_value() == null) {
        null;
      } else {
        // get_value@24713
        // get_value@24713
        // lastIndexOf@6
        // substring@9
        this.get_value().substring(0, this.get_value().lastIndexOf("/", null));
      };
      // get_value@24713
      var mat = if (this.get_value() == null) {
        null;
      } else {
        // get_value@24713
        // get_value@24713
        // lastIndexOf@6
        // substring@9
        this.get_value().substring(this.get_value().lastIndexOf("/", null) + 1, null);
      };
      // getLibraryList@24754
      // setEntries@24759
      this.libSelect.setEntries(this.getLibraryList());
      // getMaterialList@24753
      // setEntries@24759
      this.matSelect.setEntries(this.getMaterialList(lib));
      // set_value@24714
      // set_value@24714
    }
  }

  function makeInput(): h2d.Object {
    return this.native;
  }

  function stringToValue(_: <none>): Dynamic {
    return str;
  }

  function getDefaultFallback(): Dynamic {
    return null;
  }
}

static function <none>(_: other, _: Bool) {
  // get_value@24713
  var newValue = _.0.get_value();
  if (newValue == null) {
    // set_value@24714
    // broadcastValueChange@24723
    _.2.broadcastValueChange(false);
    // alloc_array@333
    // <none>@334
    // setEntries@24759
    _.1.setEntries(<none>(alloc_array([missing expr], 0)));
  } else {
    // get_value@24713
    if (newValue != _.2.get_value()) {
      // set_value@24714
      // broadcastValueChange@24723
      _.2.broadcastValueChange(false);
      // getMaterialList@24753
      // setEntries@24759
      _.1.setEntries(_.2.getMaterialList(newValue));
    }
  }
}

static function <none>(_: other, _: Bool) {
  // get_value@24713
  if (_.0.get_value() != null) {
    // get_value@24713
  }
  if (_.1.get_value() != null) {
    // get_value@24713
    // string@388
    // __add__@21
    // get_value@24713
    // string@388
    // __add__@21
    // set_value@24714
  } else {
    // set_value@24714
  }
  // broadcastValueChange@24723
  _.2.broadcastValueChange(false);
  // syncValueUI@24755
  _.2.syncValueUI();
}

static function <none>(api: hide.kit.Matlib, _: other) {
  var root = reg1.getRootPrefab();
  while (root.<field12>(hrt.prefab.$Material, null).length > 0) {
    if (root.<field12>(hrt.prefab.$Material, null).length <= 0) {
      var p = null;
    }
    p = root.<field12>(hrt.prefab.$Material, null).array[0];
    0++;
    // get_value@24713
    if (p.name == api.matSelect.get_value()) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = p;
      // <none>@334
    }
  }
}

static function <none>(_: Function, _: hrt.prefab.Prefab): Bool {
  return reg0(reg1);
}

static function <none>(a: other, b: other): Int {
  // dyn_compare@16406
  return dyn_compare(a.label, b.label);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

