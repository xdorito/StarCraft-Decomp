// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.$FixedSizeCost extends hl.Class {
  var ref: domkit.CompFixedSizeCost;

  dynamic function __constructor__(parent: other, _: h2d.Object) {
    // __constructor__@8366
    __constructor__(this, parent);
    this.flCostLeft = null;
    this.txtCostLeft = null;
    this.flSep = null;
    this.txtSep = null;
    this.flCostRight = null;
    this.txtCostRight = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("fixed-size-cost", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("fixed-size-cost", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "fl-cost-left"});
    this.flCostLeft = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "txt-cost-left"});
    this.txtCostLeft = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "fl-sep"});
    this.flSep = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "txt-sep"});
    this.txtSep = tmp.obj;
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "fl-cost-right"});
    this.flCostRight = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "txt-cost-right"});
    this.txtCostRight = tmp.obj;
    if (cost != null) {
    }
    // set_cost@19825
    // update@19826
    this.update();
  }
}

class ui.comp.FixedSizeCost extends ui.comp.BaseElement {
  var cost: Float;
  var flCostLeft: h2d.Flow;
  var txtCostLeft: ui.comp.FmtText;
  var flSep: h2d.Flow;
  var txtSep: ui.comp.FmtText;
  var flCostRight: h2d.Flow;
  var txtCostRight: ui.comp.FmtText;
  static var ref: domkit.CompFixedSizeCost;

  static function __constructor__(cost: ui.comp.FixedSizeCost, parent: other, _: h2d.Object) {
    // __constructor__@8366
    __constructor__(this, parent);
    this.flCostLeft = null;
    this.txtCostLeft = null;
    this.flSep = null;
    this.txtSep = null;
    this.flCostRight = null;
    this.txtCostRight = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("fixed-size-cost", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("fixed-size-cost", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "fl-cost-left"});
    this.flCostLeft = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "txt-cost-left"});
    this.txtCostLeft = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "fl-sep"});
    this.flSep = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "txt-sep"});
    this.txtSep = tmp.obj;
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "fl-cost-right"});
    this.flCostRight = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "txt-cost-right"});
    this.txtCostRight = tmp.obj;
    if (cost != null) {
    }
    // set_cost@19825
    // update@19826
    this.update();
  }

  function set_cost(_: Float): Float {
    if (this.cost == c) {
      return c;
    }
    this.cost = c;
    // update@19826
    this.update();
    return c;
  }

  function update() {
    var leftVal = this.cost;
    var rightVal = this.cost * 100 % 100;
    // itos@24
    // __alloc__@16
    // __add__@21
    // set_text@8414
    if (rightVal == 0) {
    }
    // toggleClass@3797
    this.dom.toggleClass("round", false);
    // itos@24
    // __alloc__@16
    // __add__@21
    var rightStr = "" + rightVal;
    if (10 > reg7) {
      // __add__@21
      rightStr = rightStr + "0";
    }
    // set_text@8414
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.FixedSizeCost {
  return new ui.comp.FixedSizeCost@12371(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

