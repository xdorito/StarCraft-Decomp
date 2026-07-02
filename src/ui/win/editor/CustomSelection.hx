// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.editor.CustomSelection extends ui.win.editor.UIElement {
  var groupData: ui.input.editor.GroupData;
  var savedMaterials: haxe.ds.IntMap;
  var savedPieces: hl.types.ArrayObj;
  var ignoreGroupSync: Bool;
  var colorIndex: Int;
  var tabs: ui.comp.Tabs;
  var shipContent: h2d.Flow;
  var shipColors: h2d.Flow;
  var groupContent: h2d.Flow;
  var groupColors: h2d.Flow;
  var palette: ui.win.editor.comp.ColorPalette;
  var material: ui.win.editor.comp.MaterialSelection;
  static var ref: domkit.CompCustomSelection;

  static function __constructor__(parent: ui.win.editor.CustomSelection, _: h2d.Object) {
    this.colorIndex = 0;
    // alloc_array@333
    // <none>@334
    this.savedPieces = <none>(alloc_array([missing expr], 0));
    this.savedMaterials = new haxe.ds.IntMap@344();
    // __constructor__@15450
    __constructor__(this, parent);
    this.groupData = this.ui.currGroup;
    this.tabs = null;
    this.shipContent = null;
    this.shipColors = null;
    this.groupContent = null;
    this.groupColors = null;
    this.palette = null;
    this.material = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("custom-selection", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("custom-selection", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("tabs", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "tabs"});
    this.tabs = tmp1.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "header";
    new dynobj@10325()["id"] = "ship-content";
    // createNew@3842
    var tmp2 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.shipContent = tmp2.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("flow", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("fmt-text", tmp3, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "color-group";
    new dynobj@10325()["id"] = "ship-colors";
    // createNew@3842
    var tmp5 = createNew("flow", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.shipColors = tmp5.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "header";
    new dynobj@10325()["id"] = "group-content";
    // createNew@3842
    var tmp6 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.groupContent = tmp6.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp7 = createNew("flow", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp8 = createNew("fmt-text", tmp7, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "color-group";
    new dynobj@10325()["id"] = "group-colors";
    // createNew@3842
    var tmp9 = createNew("flow", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.groupColors = tmp9.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp10 = createNew("color-palette", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "palette"});
    this.palette = tmp10.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp11 = createNew("material-selection", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "material"});
    this.material = tmp11.obj;
    // initUI@15551
    this.initUI();
    var primaryButton = new ui.comp.Button@1105("PrimaryColor", null, null, null);
    // closure : <none>@21723
    var secondaryButton = new ui.comp.Button@1105("SecondaryColor", null, null, null);
    // closure : <none>@21724
    if (this.colorIndex == 0) {
    }
    if (this.colorIndex == 1) {
    }
  }

  function clear() {
    this.groupData = null;
    this.ignoreGroupSync = false;
    this.savedMaterials = new haxe.ds.IntMap@344();
    // alloc_array@333
    // <none>@334
    this.savedPieces = <none>(alloc_array([missing expr], 0));
  }

  function initUI() {
    // clear@15550
    this.clear();
    // closure : onColorChanged@15554
    if (this.onColorChanged == null) {
    } else {
      // closure : <none>@20175
    }
    this.palette.onColorChanged = this.onColorChanged.<none>;
    // closure : onColorOver@15555
    if (this.onColorOver == null) {
    } else {
      // closure : <none>@20175
    }
    this.palette.onColorOver = this.onColorOver.<none>;
    // closure : onElementOut@15556
    this.palette.onColorOut = this.onElementOut;
    // init@15577
    this.palette.init(this.colorIndex);
    // closure : onMaterialChanged@15552
    this.material.onMaterialChanged = this.onMaterialChanged;
    // closure : onMaterialOver@15553
    this.material.onMaterialOver = this.onMaterialOver;
    // closure : onElementOut@15556
    this.material.onMaterialOut = this.onElementOut;
    // synColors@15563
    this.synColors();
    // syncVisibility@15561
    this.syncVisibility();
  }

  function onMaterialChanged(_: <none>) {
    // onMaterialOver@15553
    this.onMaterialOver(k);
    // syncColors@15327
    this.ui.syncColors(null);
  }

  function onMaterialOver(_: <none>) {
    if (this.groupData == null) {
      return;
    }
    while (this.groupData.pieces.length > 0) {
      if (this.groupData.pieces.length <= 0) {
        var p = null;
      }
      p = this.groupData.pieces.array[0];
      0++;
      // getDefaultMaterialColor@14928
      // set_primaryColor@14963
      // setCustomMaterial@14931
      p.setCustomMaterial(k, true);
    }
  }

  function onColorChanged(_: Int) {
    // onColorOver@15555
    this.onColorOver(c);
    // syncColors@15327
    this.ui.syncColors(null);
  }

  function onColorOver(_: Int) {
    if (this.groupData == null) {
      return;
    }
    while (this.groupData.pieces.length > 0) {
      if (this.groupData.pieces.length <= 0) {
        var p = null;
      }
      p = this.groupData.pieces.array[0];
      0++;
      if (this.colorIndex == 1) {
        if (c == 0) {
          // getDefaultMaterialColor@14928
        }
        // set_secondaryColor@14964
      }
      // setCustomMaterial@14931
      p.setCustomMaterial(null, null);
      if (reg7 == 0) {
        // getDefaultMaterialColor@14928
      }
      // set_primaryColor@14963
    }
  }

  function onElementOut() {
    if (this.savedMaterials == null) {
    } else {
      if (this.savedMaterials. == null) {
        this.savedMaterials. = this.savedMaterials;
      }
    }
    while (reg4.keys().hasNext()) {
      var id = reg4.keys().next();
      var m = this.savedMaterials.get(id);
      // get_editor@15445
      // getPieceById@14885
      var p = this.get_editor().getPieceById(id);
      // setCustomMaterial@14931
      p.setCustomMaterial(m.customMaterial, null);
      if (this.colorIndex == 1) {
        if (m.secondaryColor != null) {
          // set_secondaryColor@14964
        }
      }
      if (m.primaryColor != null) {
        // set_primaryColor@14963
      }
    }
  }

  function onColorGroupSelect(color: hl.types.ArrayObj, _: Int) {
    // onColorGroupOver@15558
    this.onColorGroupOver(pieces, color);
    // get_editor@15445
    // copy@78
    this.savedPieces = this.get_editor().selectedGroup.pieces.copy();
    this.ignoreGroupSync = false;
  }

  function onColorGroupOver(color: hl.types.ArrayObj, _: Int) {
    this.ignoreGroupSync = true;
    // get_editor@15445
    // getGroupWithColor@15566
    // set_selectedGroup@14827
  }

  function onColorGroupOut() {
    this.ignoreGroupSync = false;
    // get_editor@15445
    // get_editor@15445
    // newGroup@14844
    // set_selectedGroup@14827
  }

  function update(_: Float) {
    // update@15583
    this.palette.update(dt);
    if (!this.ignoreGroupSync) {
      // syncGroup@15562
      if (this.syncGroup()) {
        if (this.groupData == null) {
          // alloc_array@333
          // <none>@334
        } else {
          // copy@78
        }
        this.savedPieces = this.groupData.pieces.copy();
        // synColors@15563
        this.synColors();
        // syncVisibility@15561
        this.syncVisibility();
      }
    }
  }

  function syncVisibility() {
    if (this.groupData != null) {
    }
    if (this.groupData.pieces.length != 0) {
    }
    if (this.groupData != null) {
    }
    if (this.groupData.pieces.length != 0) {
    }
    // set_visible@3102
    if (this.colorIndex == 0) {
      if (this.groupContent.visible) {
        // hasMaterials@15568
      }
    }
    if (this.material.hasMaterials()) {
    }
    // set_visible@3102
  }

  function syncGroup(): Bool {
    if (this.groupData != this.ui.currGroup) {
      this.groupData = this.ui.currGroup;
      return true;
    }
    return false;
  }

  function synColors() {
    // alloc_array@333
    // <none>@334
    // get_editor@15445
    // getPieces@14867
    // iterator@2584
    var p = this.get_editor().getPieces(null).iterator();
    while (p.hasNext()) {
      p = p.next();
      // canInteract@14993
      if (p.canInteract()) {
        // push@64
      }
    }
    var shipPieces = <none>(alloc_array([missing expr], 0));
    // removeChildren@8328
    this.shipColors.removeChildren();
    // hasDefaultColor@15565
    if (this.hasDefaultColor(shipPieces)) {
      // addGroupColorBox@15564
      addGroupColorBox(this, shipPieces, 0, null, this.shipColors);
    }
    // getColorsFrom@15567
    while (this.getColorsFrom(shipPieces).length > 0) {
      if (this.getColorsFrom(shipPieces).length <= 0) {
        var c = 0;
      }
      c = this.getColorsFrom(shipPieces).bytes[0 << 2];
      0++;
      // addGroupColorBox@15564
      addGroupColorBox(this, shipPieces, c, true, this.shipColors);
    }
    // removeChildren@8328
    this.groupColors.removeChildren();
    if (this.groupData != null) {
    }
    // hasDefaultColor@15565
    if (this.hasDefaultColor(null)) {
      // addGroupColorBox@15564
      addGroupColorBox(this, this.groupData.pieces, 0, null, this.groupColors);
    }
    if (this.groupData != null) {
    }
    // getColorsFrom@15567
    while (this.getColorsFrom(null).length > 0) {
      if (this.getColorsFrom(null).length <= 0) {
        c = 0;
      }
      c = this.getColorsFrom(null).bytes[0 << 2];
      0++;
      // addGroupColorBox@15564
      addGroupColorBox(this, this.groupData.pieces, c, true, this.groupColors);
    }
    this.savedMaterials = new haxe.ds.IntMap@344();
    if (this.groupData != null) {
      while (this.groupData.pieces.length > 0) {
        if (this.groupData.pieces.length <= 0) {
          p = null;
        }
        p = this.groupData.pieces.array[0];
        0++;
        var mat = {customMaterial: null, primaryColor: null, secondaryColor: null};
        if (p.customMaterial != null) {
          mat.customMaterial = p.customMaterial;
        }
        mat.primaryColor = p.primaryColor;
        mat.secondaryColor = p.secondaryColor;
        // set@2579
        this.savedMaterials.set(p.id, mat);
      }
    }
  }

  function addGroupColorBox(color: hl.types.ArrayObj, selected: Int, parent: other, _: h2d.Object) {
    var box = new ui.comp.ColorBox@2922(color, selected, parent);
    // closure capture
    <construct0>().0 = pieces;
    // closure capture
    <construct0>().1 = color;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@21725
    box.onClick = (_: other) -> {
      // onColorGroupSelect@15557
      reg0.2.onColorGroupSelect(reg0.0, reg0.1);
    };
    // closure capture
    <construct0>().0 = pieces;
    // closure capture
    <construct0>().1 = color;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@21726
    box.onOver = (_: other) -> {
      // onColorGroupOver@15558
      reg0.2.onColorGroupOver(reg0.0, reg0.1);
    };
    // closure : onColorGroupOut@15559
    box.onOut = this.onColorGroupOut;
  }

  function hasDefaultColor(_: hl.types.ArrayObj): Bool {
    if (pieces != null) {
      while (pieces.length > 0) {
        if (pieces.length <= 0) {
          var p = null;
        }
        p = pieces.array[0];
        0++;
        if (this.colorIndex == 1) {
        }
        // getCustomColor@14930
        if (p.getCustomColor(false) == 0) {
          return true;
        }
      }
    }
    return false;
  }

  function getGroupWithColor(c: hl.types.ArrayObj, _: Int): ui.input.editor.GroupData {
    // alloc_array@333
    // <none>@334
    var list = <none>(alloc_array([missing expr], 0));
    while (pieces.length > 0) {
      if (pieces.length <= 0) {
        var p = null;
      }
      p = pieces.array[0];
      0++;
      if (this.colorIndex == 1) {
      }
      // getCustomColor@14930
      if (p.getCustomColor(false) == c) {
        // push@64
      }
    }
    // get_editor@15445
    // newGroup@14844
    return this.get_editor().newGroup(null, list);
  }

  function getColorsFrom(_: hl.types.ArrayObj): hl.types.ArrayBytes_Int {
    // alloc_bytes@14396
    // allocI32@53
    var colors = allocI32(alloc_bytes(0), 0);
    if (pieces != null) {
      while (pieces.length > 0) {
        if (pieces.length <= 0) {
          var p = null;
        }
        p = pieces.array[0];
        0++;
        if (this.colorIndex == 1) {
        }
        // getCustomColor@14930
        var c = p.getCustomColor(false);
        if (c != 0) {
          // indexOf@314
          if (0 > colors.indexOf(c, null)) {
            // push@302
          }
        }
      }
    }
    // closure : <none>@21727
    // sort@307
    colors.sort((a: Int, b: Int) -> {
      return a - b;
    });
    return colors;
  }
}

class ui.win.editor.$CustomSelection extends hl.Class {
  var ref: domkit.CompCustomSelection;

  dynamic function __constructor__(_: h2d.Object) {
    this.colorIndex = 0;
    // alloc_array@333
    // <none>@334
    this.savedPieces = <none>(alloc_array([missing expr], 0));
    this.savedMaterials = new haxe.ds.IntMap@344();
    // __constructor__@15450
    __constructor__(this, parent);
    this.groupData = this.ui.currGroup;
    this.tabs = null;
    this.shipContent = null;
    this.shipColors = null;
    this.groupContent = null;
    this.groupColors = null;
    this.palette = null;
    this.material = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("custom-selection", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("custom-selection", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("tabs", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "tabs"});
    this.tabs = tmp1.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "header";
    new dynobj@10325()["id"] = "ship-content";
    // createNew@3842
    var tmp2 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.shipContent = tmp2.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("flow", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("fmt-text", tmp3, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "color-group";
    new dynobj@10325()["id"] = "ship-colors";
    // createNew@3842
    var tmp5 = createNew("flow", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.shipColors = tmp5.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "header";
    new dynobj@10325()["id"] = "group-content";
    // createNew@3842
    var tmp6 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.groupContent = tmp6.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp7 = createNew("flow", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp8 = createNew("fmt-text", tmp7, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "color-group";
    new dynobj@10325()["id"] = "group-colors";
    // createNew@3842
    var tmp9 = createNew("flow", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.groupColors = tmp9.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp10 = createNew("color-palette", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "palette"});
    this.palette = tmp10.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp11 = createNew("material-selection", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "material"});
    this.material = tmp11.obj;
    // initUI@15551
    this.initUI();
    var primaryButton = new ui.comp.Button@1105("PrimaryColor", null, null, null);
    // closure : <none>@21723
    var secondaryButton = new ui.comp.Button@1105("SecondaryColor", null, null, null);
    // closure : <none>@21724
    if (this.colorIndex == 0) {
    }
    if (this.colorIndex == 1) {
    }
  }
}

static function <none>(_: ui.win.editor.CustomSelection) {
  reg0.colorIndex = 0;
  // initUI@15551
  reg0.initUI();
}

static function <none>(_: ui.win.editor.CustomSelection) {
  reg0.colorIndex = 1;
  // initUI@15551
  reg0.initUI();
}

static function <none>(_: other) {
  // onColorGroupSelect@15557
  reg0.2.onColorGroupSelect(reg0.0, reg0.1);
}

static function <none>(_: other) {
  // onColorGroupOver@15558
  reg0.2.onColorGroupOver(reg0.0, reg0.1);
}

static function <none>(a: Int, b: Int): Int {
  return a - b;
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.win.editor.CustomSelection {
  return new ui.win.editor.CustomSelection@2925(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

