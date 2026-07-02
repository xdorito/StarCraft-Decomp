// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.$CraftFluxItem extends hl.Class {
  var ref: domkit.CompCraftFluxItem;

  dynamic function __constructor__(qty: st.ItemBase, parent: other, _: h2d.Object) {
    if (qty != null) {
    }
    if (qty != 0) {
    }
    if (qty != null) {
      if (qty == 1) {
        qty = null;
      }
    }
    // __constructor__@8666
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("craft-flux-item", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("craft-flux-item", null);
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = it;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "name"});
    // set_text@8414
    if (qty != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "qty"});
      if (qty == null) {
      } else {
        // string@388
      }
      // __add__@21
      // set_text@8414
    }
  }
}

class ui.comp.$CraftFlux extends hl.Class {
  var ref: domkit.CompCraftFlux;

  dynamic function __constructor__(parent: other, _: h2d.Object) {
    // __constructor__@8366
    __constructor__(this, parent);
    this.craft = craft;
    // alloc_array@333
    // <none>@334
    this.inputs = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.outputs = <none>(alloc_array([missing expr], 0));
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("craft-flux", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("craft-flux", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "input"});
    while (craft.inputs.length > 0) {
      reg20++;
      if (craft.inputs.length <= 0) {
        var r = null;
      }
      r = craft.inputs.array[0];
      // alloc_array@333
      if (r.item == null) {
      }
      // getCache@17608
      alloc_array([missing expr], 2)[0] = getCache(r.item);
      alloc_array([missing expr], 2)[1] = r.qty;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("craft-flux-item", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "inputs"});
      // push@64
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "sep"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "output"});
    while (craft.outputs.length > 0) {
      reg20++;
      if (craft.outputs.length <= 0) {
        var o = null;
      }
      o = craft.outputs.array[0];
      // alloc_array@333
      if (o.item == null) {
      }
      // getCache@17608
      alloc_array([missing expr], 2)[0] = getCache(o.item);
      alloc_array([missing expr], 2)[1] = o.qty;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("craft-flux-item", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "outputs"});
      // push@64
    }
  }
}

class ui.comp.CraftFlux extends ui.comp.BaseElement {
  var craft: other;
  var inputs: hl.types.ArrayObj;
  var outputs: hl.types.ArrayObj;
  static var ref: domkit.CompCraftFlux;

  static function __constructor__(craft: ui.comp.CraftFlux, parent: other, _: h2d.Object) {
    // __constructor__@8366
    __constructor__(this, parent);
    this.craft = craft;
    // alloc_array@333
    // <none>@334
    this.inputs = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.outputs = <none>(alloc_array([missing expr], 0));
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("craft-flux", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("craft-flux", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "input"});
    while (craft.inputs.length > 0) {
      reg20++;
      if (craft.inputs.length <= 0) {
        var r = null;
      }
      r = craft.inputs.array[0];
      // alloc_array@333
      if (r.item == null) {
      }
      // getCache@17608
      alloc_array([missing expr], 2)[0] = getCache(r.item);
      alloc_array([missing expr], 2)[1] = r.qty;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("craft-flux-item", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "inputs"});
      // push@64
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "sep"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "output"});
    while (craft.outputs.length > 0) {
      reg20++;
      if (craft.outputs.length <= 0) {
        var o = null;
      }
      o = craft.outputs.array[0];
      // alloc_array@333
      if (o.item == null) {
      }
      // getCache@17608
      alloc_array([missing expr], 2)[0] = getCache(o.item);
      alloc_array([missing expr], 2)[1] = o.qty;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("craft-flux-item", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "outputs"});
      // push@64
    }
  }

  function checkMissingResources() {
    var missingRes = false;
    // get@532
    var inf = $Data.craft.byId.get(this.craft.id);
    while (inf.inputs.length > 0) {
      var i = 0;
      i++;
      if (inf.inputs.length <= i) {
        var ip = null;
      }
      ip = inf.inputs.array[i];
      // get_game@8357
      if (ip.item == null) {
      }
      // getCache@17608
      // consumableCount@7141
      var itemCount = this.get_game().me.storage.consumableCount(getCache(ip.item));
      if (ip.qty > itemCount) {
        missingRes = true;
        if (this.inputs.length <= i) {
        }
        // addClass@3794
        this.inputs.array[i].dom.addClass("missing");
      }
    }
    if (missingRes) {
      while (this.outputs.length > 0) {
        if (this.outputs.length <= 0) {
          var o = null;
        }
        o = this.outputs.array[0];
        0++;
        // addClass@3794
        o.dom.addClass("missing");
      }
    }
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.CraftFlux {
  return new ui.comp.CraftFlux@13646(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.CraftFluxItem {
  return new ui.comp.CraftFluxItem@13648(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

