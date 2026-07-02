// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.editor.SingleSelection extends ui.win.editor.UIElement {
  var piece: ui.input.editor.ShipPiece;
  var content: h2d.Flow;
  var pieceTitle: ui.comp.FmtText;
  var btDelete: ui.comp.Button;
  var piecePath: ui.comp.FmtText;
  var topContent: h2d.Flow;
  var leftContent: h2d.Flow;
  var flips: h2d.Flow;
  var flipContainer: h2d.Flow;
  var btFlip: hl.types.ArrayObj;
  var translates: h2d.Flow;
  var rowTranslate: hl.types.ArrayObj;
  var sliderTranslate: hl.types.ArrayObj;
  var inclination: h2d.Flow;
  var btVertical: ui.comp.Button;
  var btHorizontal: ui.comp.Button;
  var rotates: h2d.Flow;
  var sliderRotate: hl.types.ArrayObj;
  var variants: h2d.Flow;
  var variantContent: h2d.Flow;
  var scene: ui.comp.ItemSceneViewer;
  var bottomContent: h2d.Flow;
  var statsContent: h2d.Flow;
  var itemDesc: ui.comp.FmtText;
  static var ref: domkit.CompSingleSelection;

  static function __constructor__(p: ui.win.editor.SingleSelection, parent: ui.input.editor.ShipPiece, _: h2d.Object) {
    // __constructor__@15450
    __constructor__(this, parent);
    this.piece = p;
    this.content = null;
    this.pieceTitle = null;
    this.btDelete = null;
    this.piecePath = null;
    this.topContent = null;
    this.leftContent = null;
    this.flips = null;
    this.flipContainer = null;
    // alloc_array@333
    // <none>@334
    this.btFlip = <none>(alloc_array([missing expr], 0));
    this.translates = null;
    // alloc_array@333
    // <none>@334
    this.rowTranslate = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.sliderTranslate = <none>(alloc_array([missing expr], 0));
    this.inclination = null;
    this.btVertical = null;
    this.btHorizontal = null;
    this.rotates = null;
    // alloc_array@333
    // <none>@334
    this.sliderRotate = <none>(alloc_array([missing expr], 0));
    this.variants = null;
    this.variantContent = null;
    this.scene = null;
    this.bottomContent = null;
    this.statsContent = null;
    this.itemDesc = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("single-selection", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("single-selection", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gwindow subwin";
    new dynobj@10325()["id"] = "content";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.content = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "title";
    new dynobj@10325()["id"] = "piece-title";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.pieceTitle = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Delete";
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "bt-delete";
    new dynobj@10325()["id"] = "bt-delete";
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), new dynobj@10325());
    this.btDelete = tmp.obj;
    // closure : removePiece@15713
    tmp.obj.onClick = this.removePiece;
    tmp.obj.confirmText = null;
    if (get_isAdmin()) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "piece-path"});
      this.piecePath = tmp.obj;
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "top-content"});
    this.topContent = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "left-content"});
    this.leftContent = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "flips";
    new dynobj@10325()["id"] = "flips";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.flips = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "container";
    new dynobj@10325()["id"] = "flip-container";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.flipContainer = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = 0;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flip-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "btFlip"});
    // push@64
    // closure capture
    <construct0>().0 = 0;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@26991
    tmp.obj.onClick = (_: other) -> {
      // flipPiece@15714
      reg0.1.flipPiece(reg0.0);
    };
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = 1;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flip-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "btFlip"});
    // push@64
    // closure capture
    <construct0>().0 = 1;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@26992
    tmp.obj.onClick = (_: other) -> {
      // flipPiece@15714
      reg0.1.flipPiece(reg0.0);
    };
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = 2;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flip-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "btFlip"});
    // push@64
    // closure capture
    <construct0>().0 = 2;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@26993
    tmp.obj.onClick = (_: other) -> {
      // flipPiece@15714
      reg0.1.flipPiece(reg0.0);
    };
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "translates";
    new dynobj@10325()["id"] = "translates";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.translates = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "container"});
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = "X";
    alloc_array([missing expr], 3)[1] = "Y";
    alloc_array([missing expr], 3)[2] = "Z";
    // <none>@334
    var axis = <none>(alloc_array([missing expr], 3));
    while (axis.length > 0) {
      var i = 0;
      i++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "row";
      new dynobj@10325()["id"] = "rowTranslate";
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      // push@64
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      if (axis.length <= i) {
      }
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("slider", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "sliderTranslate"});
      // push@64
      // closure capture
      <construct0>().0 = i;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@26994
      tmp.obj.onChange = (_: other) -> {
        // subTranslatePiece@15716
        reg0.1.subTranslatePiece(reg0.0);
      };
      // get_editor@15445
      // closure : update@15168
      tmp.obj.onRelease = this.get_editor().history.update;
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "inclination";
    new dynobj@10325()["id"] = "inclination";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.inclination = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "container"});
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = "HorizontalInclination";
    alloc_array([missing expr], 2)[1] = null;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "bt-vertical"});
    this.btVertical = tmp.obj;
    // closure capture
    <construct0>().0 = false;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@26995
    tmp.obj.onClick = (_: other) -> {
      // setHorizontal@15717
      reg0.1.setHorizontal(reg0.0);
    };
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = "VerticalInclination";
    alloc_array([missing expr], 2)[1] = null;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "bt-horizontal"});
    this.btHorizontal = tmp.obj;
    // closure capture
    <construct0>().0 = true;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@26996
    tmp.obj.onClick = (_: other) -> {
      // setHorizontal@15717
      reg0.1.setHorizontal(reg0.0);
    };
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "rotates";
    new dynobj@10325()["id"] = "rotates";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.rotates = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "container"});
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = "X";
    alloc_array([missing expr], 3)[1] = "Y";
    alloc_array([missing expr], 3)[2] = "Z";
    // <none>@334
    axis = <none>(alloc_array([missing expr], 3));
    while (axis.length > 0) {
      i = 0;
      i++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "row"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      if (axis.length <= i) {
      }
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("slider", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "sliderRotate"});
      // push@64
      // closure capture
      <construct0>().0 = i;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@26997
      tmp.obj.onChange = (_: other) -> {
        // subRotatePiece@15715
        reg0.1.subRotatePiece(reg0.0);
      };
      // get_editor@15445
      // closure : update@15168
      tmp.obj.onRelease = this.get_editor().history.update;
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "variants";
    new dynobj@10325()["id"] = "variants";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.variants = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "variant-content";
    new dynobj@10325()["id"] = "variant-content";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.variantContent = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-scene-viewer", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "scene"});
    this.scene = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "bottom-content"});
    this.bottomContent = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "stats-content"});
    this.statsContent = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "item-desc"});
    this.itemDesc = tmp.obj;
    var it = p.item;
    if (it != null) {
      // isModulePiece@15712
      if (this.isModulePiece(p)) {
        it = p.module;
      }
      // getDesc@6671
      // set_text@8414
      // set_item@15675
      // setDiffWith@15455
      this.ui.shipStats.setDiffWith(it);
    }
    if (it != null) {
    }
    // set_visible@3102
    if (it != null) {
      // getInfo@6670
    }
    if (null != null) {
    }
    // set_text@8414
    // canTranslate@14996
    var canTranslate = p.canTranslate();
    var row = if (this.rowTranslate.length <= 0) {
      null;
    } else {
      this.rowTranslate.array[0];
    };
    if (canTranslate) {
      if (p.translationBounds.xMax - p.translationBounds.xMin != 0) {
      }
      if (row.visible) {
        var s = if (this.sliderTranslate.length <= 0) {
          null;
        } else {
          this.sliderTranslate.array[0];
        };
        // set_minValue@15635
        // set_maxValue@15636
        // set_value@15640
      }
    }
    row = if (this.rowTranslate.length <= 1) {
      null;
    } else {
      this.rowTranslate.array[1];
    };
    if (canTranslate) {
      if (p.translationBounds.yMax - p.translationBounds.yMin != 0) {
      }
      if (row.visible) {
        s = if (this.sliderTranslate.length <= 1) {
          null;
        } else {
          this.sliderTranslate.array[1];
        };
        // set_minValue@15635
        // set_maxValue@15636
        // set_value@15640
      }
    }
    row = if (this.rowTranslate.length <= 2) {
      null;
    } else {
      this.rowTranslate.array[2];
    };
    if (canTranslate) {
      if (p.translationBounds.zMax - p.translationBounds.zMin != 0) {
      }
      if (row.visible) {
        s = if (this.sliderTranslate.length <= 2) {
          null;
        } else {
          this.sliderTranslate.array[2];
        };
        // set_minValue@15635
        // set_maxValue@15636
        // set_value@15640
      }
    }
    while (this.sliderRotate.length > 0) {
      i = 0;
      i++;
      if (this.sliderRotate.length <= i) {
        s = null;
      }
      s = this.sliderRotate.array[i];
      // set_minValue@15635
      // set_maxValue@15636
      // alloc_bytes@14396
      alloc_bytes(24)[0 << 3] = p.subRotation.x;
      0++;
      alloc_bytes(24)[0 << 3] = p.subRotation.y;
      0++;
      alloc_bytes(24)[0 << 3] = p.subRotation.z;
      0++;
      // allocF64@57
      if (allocF64(alloc_bytes(24), 3).length <= i) {
      }
      // set_value@15640
    }
    if (this.btFlip.length <= 0) {
    }
    // canFlip@15000
    // set_enable@8663
    if (this.btFlip.length <= 1) {
    }
    // canFlip@15000
    // set_enable@8663
    if (this.btFlip.length <= 2) {
    }
    // canFlip@15000
    // set_enable@8663
    // toggleClass@3797
    this.btHorizontal.dom.toggleClass("pressed", p.horizontalInclination);
    // toggleClass@3797
    this.btVertical.dom.toggleClass("pressed", !p.horizontalInclination);
    // addVariantButtons@15711
    this.addVariantButtons(p);
    // getVariantsCount@14932
    if (p.getVariantsCount() > 1) {
    }
    // canFlip@15000
    // canTranslate@14996
    // canRotate@14997
    // canInclinate@14998
    // isModulePiece@15712
    if (!this.isModulePiece(p)) {
      // hasVisibleOptions@15709
    }
    if (this.hasVisibleOptions()) {
    }
    // toggleClass@3797
    this.topContent.dom.toggleClass("hide-options", true);
    // syncItemViewer@15710
    this.syncItemViewer();
    if (this.piecePath != null) {
      // set_visible@3102
    }
  }

  function hasVisibleOptions(): Bool {
    if (!this.variants.visible) {
      if (!this.flips.visible) {
        if (!this.translates.visible) {
          if (!this.rotates.visible) {
          }
        }
      }
    }
    if (!this.inclination.visible) {
    }
    return true;
  }

  function syncItemViewer() {
    if (this.scene.visible) {
    }
    if (this.scene.obj == null) {
      return;
    }
    // isModulePiece@15712
    if (this.isModulePiece(this.piece)) {
      return;
    }
    var obj = new h3d.scene.Object@653(null);
    // clone@15448
    // addChild@3909
    obj.addChild(this.clone(this.piece));
    // getBounds@3903
    var c.x = obj.getBounds(null, null).xMin + obj.getBounds(null, null).xMax * 0.5;
    var c.y = obj.getBounds(null, null).yMin + obj.getBounds(null, null).yMax * 0.5;
    var c.z = obj.getBounds(null, null).zMin + obj.getBounds(null, null).zMax * 0.5;
    while (obj.children.length > 0) {
      if (obj.children.length <= 0) {
        var o = null;
      }
      o = obj.children.array[0];
      0++;
      if (o.x != o.x - c.x) {
        if (true) {
          o.flags = o.flags || 1;
        }
        o.flags = o.flags && 1 ^ -1;
        if (true) {
          if (o.flags && 131072 != 0) {
            o.flags = o.flags || 262144;
          }
        }
      }
      o.x = o.x - c.x;
      if (o.y != o.y - c.y) {
        if (true) {
          o.flags = o.flags || 1;
        }
        o.flags = o.flags && 1 ^ -1;
        if (true) {
          if (o.flags && 131072 != 0) {
            o.flags = o.flags || 262144;
          }
        }
      }
      o.y = o.y - c.y;
      if (o.z != o.z - c.z) {
        if (true) {
          o.flags = o.flags || 1;
        }
        o.flags = o.flags && 1 ^ -1;
        if (true) {
          if (o.flags && 131072 != 0) {
            o.flags = o.flags || 262144;
          }
        }
      }
      o.z = o.z - c.z;
    }
    // setObject@15676
    this.scene.setObject(obj);
  }

  function addVariantButtons(_: ui.input.editor.ShipPiece) {
    var rows = 0;
    var cols = 0;
    // getVariantsCount@14932
    while (p.getVariantsCount() > 0) {
      var i = 0;
      i++;
      // getVariantIcon@14936
      if (p.getVariantIcon(i) != null) {
        var icon = p.getVariantIcon(i).id;
      }
      icon = null;
      if (icon == null) {
        // fromCharCode@15
        var text = fromCharCode(65 + i);
      }
      text = "";
      var bt = new ui.comp.Button@1105(icon, text, null, this.variantContent);
      if (p.variant == i) {
      }
      // closure capture
      <construct0>().0 = p;
      // closure capture
      <construct0>().1 = i;
      // closure capture
      <construct0>().2 = this;
      // closure : <none>@26998
    }
  }

  function isModulePiece(_: ui.input.editor.ShipPiece): Bool {
    // get_editor@15445
    if (this.get_editor().editMode == [unknown enum variant]) {
    }
    if (p.module != null) {
    }
    return false;
  }

  function removePiece() {
    // isModulePiece@15712
    if (this.isModulePiece(this.piece)) {
      // get_editor@15445
      // setModuleSlot@14874
      this.get_editor().setModuleSlot(this.piece, null);
      // get_editor@15445
      // selectPiece@14829
      this.get_editor().selectPiece(this.piece, false);
    } else {
      // get_editor@15445
      // removePiece@14866
      this.get_editor().removePiece(this.piece);
    }
    // get_editor@15445
    // update@15168
    this.get_editor().history.update();
    // get_game@8357
    // playSfx@13683
  }

  function flipPiece(_: Int) {
    // get_editor@15445
    // flipPiece@14868
    this.get_editor().flipPiece(this.piece, axis);
    // get_editor@15445
    // update@15168
    this.get_editor().history.update();
    // get_game@8357
    // playSfx@13683
    // syncItemViewer@15710
    this.syncItemViewer();
  }

  function subRotatePiece(_: Int) {
    var k = 0.08726646259971647;
    if (this.sliderRotate.length <= index) {
    }
    // get_value@15639
    var v = 1.5707963267948966 * this.sliderRotate.array[index].get_value();
    // math_round@16697
    v = math_round(v / k) * k;
    // get_editor@15445
    // subRotatePiece@14870
    this.get_editor().subRotatePiece(this.piece, index, v);
    // get_editor@15445
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = this.piece;
    // <none>@334
    // checkValidPos@14881
    this.get_editor().checkValidPos(<none>(alloc_array([missing expr], 1)), null);
  }

  function subTranslatePiece(_: Int) {
    if (this.sliderTranslate.length <= index) {
    }
    // get_value@15639
    var v = this.sliderTranslate.array[index].get_value();
    // get_editor@15445
    // subTranslatePiece@14871
    this.get_editor().subTranslatePiece(this.piece, index, v);
    // get_editor@15445
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = this.piece;
    // <none>@334
    // checkValidPos@14881
    this.get_editor().checkValidPos(<none>(alloc_array([missing expr], 1)), null);
  }

  function setHorizontal(_: Bool) {
    // get_editor@15445
    // setHorizontal@14872
    this.get_editor().setHorizontal(this.piece, b);
    // get_editor@15445
    // update@15168
    this.get_editor().history.update();
    // toggleClass@3797
    this.btHorizontal.dom.toggleClass("pressed", b);
    // toggleClass@3797
    this.btVertical.dom.toggleClass("pressed", !b);
  }

  function updateFlipButtons(arrows: hl.types.ArrayObj, _: hl.types.ArrayObj) {
    while (this.btFlip.length > 0) {
      var i = 0;
      i++;
      if (this.btFlip.length <= i) {
        var bt = null;
      }
      bt = this.btFlip.array[i];
      // isGlobalAxisFlipped@15026
      bt.flipped = this.piece.isGlobalAxisFlipped(i);
      // redrawIcon@15704
      bt.redrawIcon(corners, arrows);
    }
  }
}

class ui.win.editor.$SingleSelection extends hl.Class {
  var ref: domkit.CompSingleSelection;

  dynamic function __constructor__(parent: ui.input.editor.ShipPiece, _: h2d.Object) {
    // __constructor__@15450
    __constructor__(this, parent);
    this.piece = p;
    this.content = null;
    this.pieceTitle = null;
    this.btDelete = null;
    this.piecePath = null;
    this.topContent = null;
    this.leftContent = null;
    this.flips = null;
    this.flipContainer = null;
    // alloc_array@333
    // <none>@334
    this.btFlip = <none>(alloc_array([missing expr], 0));
    this.translates = null;
    // alloc_array@333
    // <none>@334
    this.rowTranslate = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.sliderTranslate = <none>(alloc_array([missing expr], 0));
    this.inclination = null;
    this.btVertical = null;
    this.btHorizontal = null;
    this.rotates = null;
    // alloc_array@333
    // <none>@334
    this.sliderRotate = <none>(alloc_array([missing expr], 0));
    this.variants = null;
    this.variantContent = null;
    this.scene = null;
    this.bottomContent = null;
    this.statsContent = null;
    this.itemDesc = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("single-selection", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("single-selection", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gwindow subwin";
    new dynobj@10325()["id"] = "content";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.content = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "title";
    new dynobj@10325()["id"] = "piece-title";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.pieceTitle = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Delete";
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "bt-delete";
    new dynobj@10325()["id"] = "bt-delete";
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), new dynobj@10325());
    this.btDelete = tmp.obj;
    // closure : removePiece@15713
    tmp.obj.onClick = this.removePiece;
    tmp.obj.confirmText = null;
    if (get_isAdmin()) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "piece-path"});
      this.piecePath = tmp.obj;
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "top-content"});
    this.topContent = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "left-content"});
    this.leftContent = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "flips";
    new dynobj@10325()["id"] = "flips";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.flips = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "container";
    new dynobj@10325()["id"] = "flip-container";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.flipContainer = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = 0;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flip-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "btFlip"});
    // push@64
    // closure capture
    <construct0>().0 = 0;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@26991
    tmp.obj.onClick = (_: other) -> {
      // flipPiece@15714
      reg0.1.flipPiece(reg0.0);
    };
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = 1;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flip-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "btFlip"});
    // push@64
    // closure capture
    <construct0>().0 = 1;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@26992
    tmp.obj.onClick = (_: other) -> {
      // flipPiece@15714
      reg0.1.flipPiece(reg0.0);
    };
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = 2;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flip-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "btFlip"});
    // push@64
    // closure capture
    <construct0>().0 = 2;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@26993
    tmp.obj.onClick = (_: other) -> {
      // flipPiece@15714
      reg0.1.flipPiece(reg0.0);
    };
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "translates";
    new dynobj@10325()["id"] = "translates";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.translates = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "container"});
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = "X";
    alloc_array([missing expr], 3)[1] = "Y";
    alloc_array([missing expr], 3)[2] = "Z";
    // <none>@334
    var axis = <none>(alloc_array([missing expr], 3));
    while (axis.length > 0) {
      var i = 0;
      i++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "row";
      new dynobj@10325()["id"] = "rowTranslate";
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      // push@64
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      if (axis.length <= i) {
      }
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("slider", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "sliderTranslate"});
      // push@64
      // closure capture
      <construct0>().0 = i;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@26994
      tmp.obj.onChange = (_: other) -> {
        // subTranslatePiece@15716
        reg0.1.subTranslatePiece(reg0.0);
      };
      // get_editor@15445
      // closure : update@15168
      tmp.obj.onRelease = this.get_editor().history.update;
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "inclination";
    new dynobj@10325()["id"] = "inclination";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.inclination = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "container"});
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = "HorizontalInclination";
    alloc_array([missing expr], 2)[1] = null;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "bt-vertical"});
    this.btVertical = tmp.obj;
    // closure capture
    <construct0>().0 = false;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@26995
    tmp.obj.onClick = (_: other) -> {
      // setHorizontal@15717
      reg0.1.setHorizontal(reg0.0);
    };
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = "VerticalInclination";
    alloc_array([missing expr], 2)[1] = null;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "bt-horizontal"});
    this.btHorizontal = tmp.obj;
    // closure capture
    <construct0>().0 = true;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@26996
    tmp.obj.onClick = (_: other) -> {
      // setHorizontal@15717
      reg0.1.setHorizontal(reg0.0);
    };
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "rotates";
    new dynobj@10325()["id"] = "rotates";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.rotates = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "container"});
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = "X";
    alloc_array([missing expr], 3)[1] = "Y";
    alloc_array([missing expr], 3)[2] = "Z";
    // <none>@334
    axis = <none>(alloc_array([missing expr], 3));
    while (axis.length > 0) {
      i = 0;
      i++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "row"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      if (axis.length <= i) {
      }
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("slider", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "sliderRotate"});
      // push@64
      // closure capture
      <construct0>().0 = i;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@26997
      tmp.obj.onChange = (_: other) -> {
        // subRotatePiece@15715
        reg0.1.subRotatePiece(reg0.0);
      };
      // get_editor@15445
      // closure : update@15168
      tmp.obj.onRelease = this.get_editor().history.update;
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "variants";
    new dynobj@10325()["id"] = "variants";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.variants = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "variant-content";
    new dynobj@10325()["id"] = "variant-content";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.variantContent = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-scene-viewer", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "scene"});
    this.scene = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "bottom-content"});
    this.bottomContent = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "stats-content"});
    this.statsContent = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "item-desc"});
    this.itemDesc = tmp.obj;
    var it = p.item;
    if (it != null) {
      // isModulePiece@15712
      if (this.isModulePiece(p)) {
        it = p.module;
      }
      // getDesc@6671
      // set_text@8414
      // set_item@15675
      // setDiffWith@15455
      this.ui.shipStats.setDiffWith(it);
    }
    if (it != null) {
    }
    // set_visible@3102
    if (it != null) {
      // getInfo@6670
    }
    if (null != null) {
    }
    // set_text@8414
    // canTranslate@14996
    var canTranslate = p.canTranslate();
    var row = if (this.rowTranslate.length <= 0) {
      null;
    } else {
      this.rowTranslate.array[0];
    };
    if (canTranslate) {
      if (p.translationBounds.xMax - p.translationBounds.xMin != 0) {
      }
      if (row.visible) {
        var s = if (this.sliderTranslate.length <= 0) {
          null;
        } else {
          this.sliderTranslate.array[0];
        };
        // set_minValue@15635
        // set_maxValue@15636
        // set_value@15640
      }
    }
    row = if (this.rowTranslate.length <= 1) {
      null;
    } else {
      this.rowTranslate.array[1];
    };
    if (canTranslate) {
      if (p.translationBounds.yMax - p.translationBounds.yMin != 0) {
      }
      if (row.visible) {
        s = if (this.sliderTranslate.length <= 1) {
          null;
        } else {
          this.sliderTranslate.array[1];
        };
        // set_minValue@15635
        // set_maxValue@15636
        // set_value@15640
      }
    }
    row = if (this.rowTranslate.length <= 2) {
      null;
    } else {
      this.rowTranslate.array[2];
    };
    if (canTranslate) {
      if (p.translationBounds.zMax - p.translationBounds.zMin != 0) {
      }
      if (row.visible) {
        s = if (this.sliderTranslate.length <= 2) {
          null;
        } else {
          this.sliderTranslate.array[2];
        };
        // set_minValue@15635
        // set_maxValue@15636
        // set_value@15640
      }
    }
    while (this.sliderRotate.length > 0) {
      i = 0;
      i++;
      if (this.sliderRotate.length <= i) {
        s = null;
      }
      s = this.sliderRotate.array[i];
      // set_minValue@15635
      // set_maxValue@15636
      // alloc_bytes@14396
      alloc_bytes(24)[0 << 3] = p.subRotation.x;
      0++;
      alloc_bytes(24)[0 << 3] = p.subRotation.y;
      0++;
      alloc_bytes(24)[0 << 3] = p.subRotation.z;
      0++;
      // allocF64@57
      if (allocF64(alloc_bytes(24), 3).length <= i) {
      }
      // set_value@15640
    }
    if (this.btFlip.length <= 0) {
    }
    // canFlip@15000
    // set_enable@8663
    if (this.btFlip.length <= 1) {
    }
    // canFlip@15000
    // set_enable@8663
    if (this.btFlip.length <= 2) {
    }
    // canFlip@15000
    // set_enable@8663
    // toggleClass@3797
    this.btHorizontal.dom.toggleClass("pressed", p.horizontalInclination);
    // toggleClass@3797
    this.btVertical.dom.toggleClass("pressed", !p.horizontalInclination);
    // addVariantButtons@15711
    this.addVariantButtons(p);
    // getVariantsCount@14932
    if (p.getVariantsCount() > 1) {
    }
    // canFlip@15000
    // canTranslate@14996
    // canRotate@14997
    // canInclinate@14998
    // isModulePiece@15712
    if (!this.isModulePiece(p)) {
      // hasVisibleOptions@15709
    }
    if (this.hasVisibleOptions()) {
    }
    // toggleClass@3797
    this.topContent.dom.toggleClass("hide-options", true);
    // syncItemViewer@15710
    this.syncItemViewer();
    if (this.piecePath != null) {
      // set_visible@3102
    }
  }
}

static function <none>(_: other) {
  // flipPiece@15714
  reg0.1.flipPiece(reg0.0);
}

static function <none>(_: other) {
  // flipPiece@15714
  reg0.1.flipPiece(reg0.0);
}

static function <none>(_: other) {
  // flipPiece@15714
  reg0.1.flipPiece(reg0.0);
}

static function <none>(_: other) {
  // subTranslatePiece@15716
  reg0.1.subTranslatePiece(reg0.0);
}

static function <none>(_: other) {
  // setHorizontal@15717
  reg0.1.setHorizontal(reg0.0);
}

static function <none>(_: other) {
  // setHorizontal@15717
  reg0.1.setHorizontal(reg0.0);
}

static function <none>(_: other) {
  // subRotatePiece@15715
  reg0.1.subRotatePiece(reg0.0);
}

static function <none>(_: other) {
  // get_editor@15445
  // swapVariant@14873
  reg0.2.get_editor().swapVariant(reg0.0, reg0.1);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.editor.SingleSelection {
  return new ui.win.editor.SingleSelection@2914(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

