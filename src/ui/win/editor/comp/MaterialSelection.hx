// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.editor.comp.MaterialSelection extends ui.comp.Element {
  var items: hl.types.ArrayObj;
  var materialContent: h2d.Flow;
  static var ref: domkit.CompMaterialSelection;

  dynamic function onMaterialOver(_: <none>) {}

  dynamic function onMaterialChanged(_: <none>) {}

  dynamic function onMaterialOut() {}

  static function __constructor__(parent: ui.win.editor.comp.MaterialSelection, _: h2d.Object) {
    if (this.onMaterialChanged == null) {
      // closure : onMaterialChanged@15569
      this.onMaterialChanged = this.onMaterialChanged;
    }
    if (this.onMaterialOver == null) {
      // closure : onMaterialOver@15570
      this.onMaterialOver = this.onMaterialOver;
    }
    if (this.onMaterialOut == null) {
      // closure : onMaterialOut@15571
      this.onMaterialOut = this.onMaterialOut;
    }
    // alloc_array@333
    // <none>@334
    this.items = <none>(alloc_array([missing expr], 0));
    // __constructor__@8666
    __constructor__(reg9, parent);
    this.materialContent = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("material-selection", reg9, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("material-selection", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "sep"});
    // fromColor@8485
    // set_tile@10266
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "material-content";
    new dynobj@10325()["id"] = "material-content";
    // createNew@3842
    var tmp3 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.materialContent = tmp3.obj;
    // load@14468
    // toPrefab@11790
    var materialLibrary = load($Const.ShipMaterialsPrefab).toPrefab();
    // get_game@8357
    // getCustos@11425
    var materials = reg9.get_game().me.progress.getCustos(3);
    while (materials.length > 0) {
      if (materials.length <= 0) {
        var material = null;
      }
      material = materials.array[0];
      0++;
      try {
        // get@4782
        var mat = materialLibrary.reloadedVersion().get(hrt.prefab.$Material, material.props.materialName);
        // load@14468
        // toTexture@11785
        var tex = load(mat.diffuseMap).toTexture();
        alloc_array([missing expr], 0)[0] = [unknown enum variant];
        tmp = new h3d.mat.Texture@340(tex.width, tex.height, [missing expr], [unknown enum variant]);
        var bt = new ui.win.editor.comp.MaterialItem@16375(tmp, this.materialContent);
        // closure capture
        <construct0>().0 = material;
        // closure capture
        <construct0>().1 = this;
        // closure : <none>@24679
        // closure : <none>@24680
        // closure capture
        <construct0>().0 = material;
        // closure capture
        <construct0>().1 = this;
        // closure : <none>@24681
        break;
      }
      new dynobj@10325()["fileName"] = "src/ui/win/editor/comp/MaterialSelection.hx";
      new dynobj@10325()["lineNumber"] = 56;
      new dynobj@10325()["className"] = "ui.win.editor.comp.MaterialSelection";
      new dynobj@10325()["methodName"] = "new";
      trace("Material ");
      continue;
    }
  }

  function hasMaterials(): Bool {
    if (this.items.length > 0) {
    }
    return false;
  }
}

class ui.win.editor.comp.$MaterialItem extends hl.Class {
  var ref: domkit.CompMaterialItem;

  dynamic function __constructor__(parent: h3d.mat.Texture, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.texture = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("material-item", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("material-item", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "texture"});
    this.texture = tmp.obj;
    // fromTexture@8488
    // set_tile@10266
  }
}

class ui.win.editor.comp.$MaterialSelection extends hl.Class {
  var ref: domkit.CompMaterialSelection;

  dynamic function __constructor__(_: h2d.Object) {
    if (this.onMaterialChanged == null) {
      // closure : onMaterialChanged@15569
      this.onMaterialChanged = this.onMaterialChanged;
    }
    if (this.onMaterialOver == null) {
      // closure : onMaterialOver@15570
      this.onMaterialOver = this.onMaterialOver;
    }
    if (this.onMaterialOut == null) {
      // closure : onMaterialOut@15571
      this.onMaterialOut = this.onMaterialOut;
    }
    // alloc_array@333
    // <none>@334
    this.items = <none>(alloc_array([missing expr], 0));
    // __constructor__@8666
    __constructor__(reg9, parent);
    this.materialContent = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("material-selection", reg9, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("material-selection", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "sep"});
    // fromColor@8485
    // set_tile@10266
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "material-content";
    new dynobj@10325()["id"] = "material-content";
    // createNew@3842
    var tmp3 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.materialContent = tmp3.obj;
    // load@14468
    // toPrefab@11790
    var materialLibrary = load($Const.ShipMaterialsPrefab).toPrefab();
    // get_game@8357
    // getCustos@11425
    var materials = reg9.get_game().me.progress.getCustos(3);
    while (materials.length > 0) {
      if (materials.length <= 0) {
        var material = null;
      }
      material = materials.array[0];
      0++;
      try {
        // get@4782
        var mat = materialLibrary.reloadedVersion().get(hrt.prefab.$Material, material.props.materialName);
        // load@14468
        // toTexture@11785
        var tex = load(mat.diffuseMap).toTexture();
        alloc_array([missing expr], 0)[0] = [unknown enum variant];
        tmp = new h3d.mat.Texture@340(tex.width, tex.height, [missing expr], [unknown enum variant]);
        var bt = new ui.win.editor.comp.MaterialItem@16375(tmp, this.materialContent);
        // closure capture
        <construct0>().0 = material;
        // closure capture
        <construct0>().1 = this;
        // closure : <none>@24679
        // closure : <none>@24680
        // closure capture
        <construct0>().0 = material;
        // closure capture
        <construct0>().1 = this;
        // closure : <none>@24681
        break;
      }
      new dynobj@10325()["fileName"] = "src/ui/win/editor/comp/MaterialSelection.hx";
      new dynobj@10325()["lineNumber"] = 56;
      new dynobj@10325()["className"] = "ui.win.editor.comp.MaterialSelection";
      new dynobj@10325()["methodName"] = "new";
      trace("Material ");
      continue;
    }
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.editor.comp.MaterialItem {
  return new ui.win.editor.comp.MaterialItem@16375(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: other) {
  reg0.1.onMaterialOver(reg0.0.id);
}

static function <none>(_: ui.win.editor.comp.MaterialSelection) {
  reg0.onMaterialOut();
}

static function <none>(_: other) {
  reg0.1.onMaterialChanged(reg0.0.id);
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.win.editor.comp.MaterialSelection {
  return new ui.win.editor.comp.MaterialSelection@2927(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

