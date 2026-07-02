// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.editor.UIElement extends ui.comp.Element {
  var ui: ui.win.editor.ShipEditor;
  var currGroup: ui.input.editor.GroupData;
  static var ref: domkit.CompUIElement;

  static function __constructor__(parent: ui.win.editor.UIElement, _: h2d.Object) {
    // get_game@8357
    if (null == null) {
    } else {
      // closure : <none>@20174
    }
    // getWindow@13701
    this.ui = this.get_game().ui.getWindow(ui.win.editor.$ShipEditor, null.<none>);
    // __constructor__@8666
    __constructor__(this, parent);
    // hasClass@3791
    // toggleClass@3797
    this.dom.toggleClass("small-window", this.ui.dom.hasClass("small-window"));
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("u-i-element", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("u-i-element", null);
    }
  }

  function get_editor(): ui.input.editor.EditorController {
    return this.ui.editor;
  }

  function get_currGroup(): ui.input.editor.GroupData {
    return this.ui.currGroup;
  }

  function get_currDecal(): ui.input.editor.Decal {
    return this.ui.currDecal;
  }

  function clone(_: ui.input.editor.ShipPiece): h3d.scene.Object {
    var obj = piece.obj.x(null);
    if (piece.customMaterial != null) {
      // applyCustomMaterial@21710
      applyCustomMaterial(obj, piece.customMaterial);
    } else {
      if (piece.primaryColor != 0) {
        // applyMaterialColor@21711
        applyMaterialColor(obj, piece.primaryColor, null);
      }
    }
    if (piece.secondaryColor != 0) {
      // applyMaterialColor@21711
      applyMaterialColor(obj, piece.secondaryColor, true);
    }
    while (obj.children(null, null).length > 0) {
      if (obj.children(null, null).length <= 0) {
        var m = null;
      }
      m = obj.children(null, null).array[0];
      0++;
      if (m.name == null) {
        continue;
      }
      // get@532
      // set_culling@3494
      // getShader@3478
      var shColor = m.passes.getShader(h3d.shader.$ColorAdd);
      if (shColor != null) {
        // removeShader@3476
      }
      // getShader@3478
      var shAlpha = m.passes.getShader(shaders.$AlphaSet);
      if (shAlpha != null) {
        // removeShader@3476
      }
    }
    return obj;
  }

  function hasFocus(): Bool {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var checkFocusRec = <none>(alloc_array([missing expr], 1));
    // closure : <none>@21722
    if (checkFocusRec.length <= 0) {
      // __expand@84
      checkFocusRec.__expand(0);
    }
    checkFocusRec.array[0] = checkFocusRec.<none>;
    if (checkFocusRec.length <= 0) {
    }
    return checkFocusRec.array[0](this);
  }
}

class ui.win.editor.$UIElement extends hl.Class {
  var ref: domkit.CompUIElement;

  dynamic function __constructor__(_: h2d.Object) {
    // get_game@8357
    if (null == null) {
    } else {
      // closure : <none>@20174
    }
    // getWindow@13701
    this.ui = this.get_game().ui.getWindow(ui.win.editor.$ShipEditor, null.<none>);
    // __constructor__@8666
    __constructor__(this, parent);
    // hasClass@3791
    // toggleClass@3797
    this.dom.toggleClass("small-window", this.ui.dom.hasClass("small-window"));
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("u-i-element", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("u-i-element", null);
    }
  }
}

static function <none>(c: hl.types.ArrayObj, _: h2d.Object): Bool {
  // check@14
  if (ui.comp.$SliderElt.check(reg1)) {
  }
  if (null != null) {
    // hasFocus@15627
  }
  if (null) {
    return true;
  }
  while (reg1.children.length > 0) {
    if (reg1.children.length <= 0) {
      var cc = null;
    }
    cc = reg1.children.array[0];
    0++;
    if (c.length <= 0) {
    }
    if (c.array[0](cc)) {
      return true;
    }
  }
  return false;
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.win.editor.UIElement {
  return new ui.win.editor.UIElement@2913(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

