// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.$Select extends hl.Class {
  var ref: domkit.CompSelect;

  dynamic function __constructor__(_: h2d.Object) {
    if (this.onChange == null) {
      // closure : onChange@18924
      this.onChange = this.onChange;
    }
    this.syncIndex = -1;
    // __constructor__@8666
    __constructor__(this, parent);
    this.values = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("select", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("select", null);
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "OptionLeft";
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // closure : <none>@26750
    tmp1.obj.onClick = this.<none>;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "values";
    new dynobj@10325()["id"] = "values";
    // createNew@3842
    var tmp2 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    var __contentRoot = tmp2;
    this.values = __contentRoot.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "OptionRight";
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // closure : <none>@26751
    tmp3.obj.onClick = this.<none>;
    this.dom.contentRoot = __contentRoot.contentRoot;
  }
}

class ui.comp.Select extends ui.comp.Element {
  var index: Int;
  var syncIndex: Int;
  var values: h2d.Flow;
  static var ref: domkit.CompSelect;

  dynamic function onChange(_: Int) {}

  static function __constructor__(parent: ui.comp.Select, _: h2d.Object) {
    if (this.onChange == null) {
      // closure : onChange@18924
      this.onChange = this.onChange;
    }
    this.syncIndex = -1;
    // __constructor__@8666
    __constructor__(this, parent);
    this.values = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("select", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("select", null);
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "OptionLeft";
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // closure : <none>@26750
    tmp1.obj.onClick = this.<none>;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "values";
    new dynobj@10325()["id"] = "values";
    // createNew@3842
    var tmp2 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    var __contentRoot = tmp2;
    this.values = __contentRoot.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "OptionRight";
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // closure : <none>@26751
    tmp3.obj.onClick = this.<none>;
    this.dom.contentRoot = __contentRoot.contentRoot;
  }

  function add(_: h2d.Object) {
    // addChild@3103
    this.values.addChild(v);
  }

  function getObject(_: Int): h2d.Object {
    // getChildAt@3137
    return this.values.getChildAt(index);
  }

  function sync(_: h2d.RenderContext) {
    // update@18922
    this.update();
    // sync@8661
    this.sync(ctx);
  }

  function getBoundsRec(out: h2d.Object, forSize: h2d.col.Bounds, _: Bool) {
    // update@18922
    this.update();
    // getBoundsRec@8321
    this.getBoundsRec(relativeTo, out, forSize);
  }

  function set_index(_: Int): Int {
    var count = this.values.children.length;
    if (count == 0) {
      v = 0;
    } else {
      v = v % count;
      if (0 > v) {
        v = v + count;
      }
    }
    this.index = v;
    return v;
  }

  function update() {
    if (this.syncIndex == this.index) {
      return;
    }
    this.syncIndex = this.index;
    while (this.values.children.length > 0) {
      if (this.values.children.length <= 0) {
        var c = null;
      }
      c = this.values.children.array[0];
      var i = 0;
      i++;
      if (i == this.index) {
      }
    }
  }

  function change(_: Int) {
    // set_index@18921
    this.onChange(this.index);
  }
}

static function <none>(_: ui.comp.Select) {
  // change@18923
  reg0.change(-1);
}

static function <none>(_: ui.comp.Select) {
  // change@18923
  reg0.change(1);
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.Select {
  return new ui.comp.Select@11635(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

