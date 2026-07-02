// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.$Dropdown extends hl.Class {
  var ref: domkit.CompDropdown;

  dynamic function __constructor__(parent: <none>, _: h2d.Object) {
    // __constructor__@8366
    __constructor__(this, parent);
    this.titleText = title;
    this.title = null;
    this.content = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("dropdown", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("dropdown", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "title gh3";
    new dynobj@10325()["id"] = "title";
    // createNew@3842
    tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.title = tmp.obj;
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
    alloc_array([missing expr], 1)[0] = "DropDown";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "content";
    new dynobj@10325()["id"] = "content";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    var __contentRoot = tmp;
    this.content = __contentRoot.obj;
    this.dom.contentRoot = __contentRoot.contentRoot;
    // closure : <none>@22697
    this.title.onClick = this.<none>;
  }
}

class ui.comp.Dropdown extends ui.comp.BaseElement {
  var titleText: <none>;
  var title: ui.comp.Element;
  var content: h2d.Flow;
  static var ref: domkit.CompDropdown;

  static function __constructor__(title: ui.comp.Dropdown, parent: <none>, _: h2d.Object) {
    // __constructor__@8366
    __constructor__(this, parent);
    this.titleText = title;
    this.title = null;
    this.content = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("dropdown", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("dropdown", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "title gh3";
    new dynobj@10325()["id"] = "title";
    // createNew@3842
    tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.title = tmp.obj;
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
    alloc_array([missing expr], 1)[0] = "DropDown";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "content";
    new dynobj@10325()["id"] = "content";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    var __contentRoot = tmp;
    this.content = __contentRoot.obj;
    this.dom.contentRoot = __contentRoot.contentRoot;
    // closure : <none>@22697
    this.title.onClick = this.<none>;
  }

  function get_collapsed(): Bool {
    // hasClass@3791
    return this.dom.hasClass("collapsed");
  }

  function set_collapsed(_: Bool): Bool {
    // toggleClass@3797
    this.dom.toggleClass("collapsed", b);
    return b;
  }

  function getContent(): h2d.Flow {
    return this.content;
  }
}

static function <none>(_: ui.comp.Dropdown) {
  // get_collapsed@20220
  // set_collapsed@20221
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.Dropdown {
  return new ui.comp.Dropdown@12678(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

