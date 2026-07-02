// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.$ItemPopup extends hl.Class {
  var ref: domkit.CompItemPopup;

  dynamic function __constructor__(parent: hl.types.ArrayObj, _: h2d.Object) {
    // __constructor__@8366
    __constructor__(this, parent);
    // alloc_array@333
    // <none>@334
    this.flows = <none>(alloc_array([missing expr], 0));
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("item-popup", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("item-popup", null);
    }
    var i = new haxe.iterators.ArrayIterator@8845(items);
    while (i.hasNext()) {
      i = i.next();
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "cont";
      new dynobj@10325()["id"] = "flows";
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      // push@64
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = i.it;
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
      if (i.count != 0) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "qty"});
        if (0 <= i.count) {
        }
        // itos@24
        // __alloc__@16
        // __add__@21
        // set_text@8414
      }
    }
    // applyStyle@8359
    this.applyStyle(this);
    while (this.flows.length > 0) {
      if (this.flows.length <= 0) {
        var e = null;
      }
      e = this.flows.array[0];
      i = 0;
      i++;
      e.alpha = 1 - i * 0.5;
    }
  }
}

class ui.comp.ItemPopup extends ui.comp.BaseElement {
  var flows: hl.types.ArrayObj;
  static var ref: domkit.CompItemPopup;

  static function __constructor__(items: ui.comp.ItemPopup, parent: hl.types.ArrayObj, _: h2d.Object) {
    // __constructor__@8366
    __constructor__(this, parent);
    // alloc_array@333
    // <none>@334
    this.flows = <none>(alloc_array([missing expr], 0));
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("item-popup", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("item-popup", null);
    }
    var i = new haxe.iterators.ArrayIterator@8845(items);
    while (i.hasNext()) {
      i = i.next();
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "cont";
      new dynobj@10325()["id"] = "flows";
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      // push@64
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = i.it;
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
      if (i.count != 0) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "qty"});
        if (0 <= i.count) {
        }
        // itos@24
        // __alloc__@16
        // __add__@21
        // set_text@8414
      }
    }
    // applyStyle@8359
    this.applyStyle(this);
    while (this.flows.length > 0) {
      if (this.flows.length <= 0) {
        var e = null;
      }
      e = this.flows.array[0];
      i = 0;
      i++;
      e.alpha = 1 - i * 0.5;
    }
  }

  function sync(_: h2d.RenderContext) {
    // sync@8362
    this.sync(ctx);
    while (this.flows.length > 0) {
      if (this.flows.length <= 0) {
        var e = null;
      }
      e = this.flows.array[0];
      0++;
      e.alpha = e.alpha + ctx.elapsedTime;
      e.alpha = 1;
    }
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.ItemPopup {
  return new ui.comp.ItemPopup@16067(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

