// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.galaxy.$List extends hl.Class {
  var ref: domkit.CompList;

  dynamic function __constructor__(parent: <none>, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.tf = null;
    this.content = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("list", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("list", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "tf"});
    this.tf = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gbiglist";
    new dynobj@10325()["id"] = "content";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.content = tmp.obj;
    // set_title@19210
  }
}

class ui.win.menu.galaxy.List extends ui.comp.Element {
  var tf: ui.comp.FmtText;
  var content: h2d.Flow;
  static var ref: domkit.CompList;

  static function __constructor__(title: ui.win.menu.galaxy.List, parent: <none>, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.tf = null;
    this.content = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("list", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("list", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "tf"});
    this.tf = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gbiglist";
    new dynobj@10325()["id"] = "content";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.content = tmp.obj;
    // set_title@19210
  }

  function set_title(_: <none>): <none> {
    // set_text@8414
    return str;
  }

  function fill(_: hl.types.ArrayObj) {
    while (elements.length > 0) {
      if (elements.length <= 0) {
        var e = null;
      }
      e = elements.array[0];
      var idx = 0;
      idx++;
      var t = new ui.win.menu.galaxy.Toast@16174(e.text, e.textColor, e.icon, e.highlightIcon, null, null, null, null, this.content);
      if (e.props != null) {
        t = new ui.win.menu.galaxy.Toast@16174(e.props);
      }
    }
  }

  function fillResources(resources: ent.Planet, _: hl.types.ArrayObj) {
    // closure : <none>@24446
    var getTip = (item: st.ItemBase) -> {
      // isItemKnown@15830
      if (!isItemKnown(item)) {
        return null;
      }
      var tip = new ui.comp.tip.ItemTip@12389(item, null);
      // addAction@15400
      tip.addAction([unknown enum variant], $Texts.encyclopedia_link_to_encyclopedia, null);
      return tip;
    };
    while (resources.length > 0) {
      if (resources.length <= 0) {
      }
      var idx = 0;
      idx++;
      var r = resources.array[0];
      // get@532
      var res = $Data.resource.byId.get(r.r);
      var icon = null;
      if (r.pois != null) {
        // alloc_array@333
        // <none>@334
        var pois = <none>(alloc_array([missing expr], 0));
        while (r.pois.length > 0) {
          if (r.pois.length <= 0) {
            var i = 0;
          }
          i = r.pois.bytes[0 << 2];
          0++;
          // push@64
        }
      }
      pois = null;
      var t = new ui.win.menu.galaxy.Toast@16174(res.name, null, [missing expr], icon, pois, r.q, r.max, r.nightOnly, this.content);
      if (res.color != null) {
      }
      var item = new st.ItemResource@14713([missing expr]);
      // closure capture
      <construct0>().0 = getTip;
      // closure capture
      <construct0>().1 = item;
      // closure : <none>@24447
      // closure capture
      <construct0>().0 = item;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@24448
    }
  }
}

static function <none>(item: st.ItemBase): h2d.Object {
  // isItemKnown@15830
  if (!isItemKnown(item)) {
    return null;
  }
  var tip = new ui.comp.tip.ItemTip@12389(item, null);
  // addAction@15400
  tip.addAction([unknown enum variant], $Texts.encyclopedia_link_to_encyclopedia, null);
  return tip;
}

static function <none>(_: other): h2d.Object {
  return reg0.0(reg0.1);
}

static function <none>(_: other) {
  // get_game@8357
  // openEncyclopedia@13723
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.galaxy.List {
  return new ui.win.menu.galaxy.List@11782(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

