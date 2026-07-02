// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.tip.TitleTip extends ui.comp.tip.TipContent {
  var initDone: Bool;
  var titleProps: h2d.Flow;
  static var ref: domkit.CompTitleTip;

  dynamic function onBeforeReflow() {
    if (this.initDone) {
      return;
    }
    this.initDone = false;
    // alloc_array@333
    // <none>@334
    var toRem = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var findRec = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = toRem;
    // closure capture
    <construct0>().1 = findRec;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@19030
    if (findRec.length <= 0) {
      // __expand@84
      findRec.__expand(0);
    }
    findRec.array[0] = (o: other, _: h2d.Object) -> {
      if (reg1.dom == null) {
        return;
      }
      // isOfType@387
      if (isOfType(reg1, ui.comp.tip.$TitleTip)) {
        if (reg1 != o.2) {
          return;
        }
      }
      // hasClass@3791
      if (reg1.dom.hasClass("titleProps")) {
        if (reg1 != o.2.titleProps) {
          while (reg1.children.length > 0) {
            // getChildAt@3137
            // addChild@3103
            o.2.titleProps.addChild(reg1.getChildAt(0));
          }
          // push@64
          return;
        }
      }
      while (reg1.children.length > 0) {
        reg15++;
        if (reg1.children.length <= 0) {
          o = null;
        }
        o = reg1.children.array[0];
        if (o.1.length <= 0) {
        }
        o.1.array[0](o);
      }
    };
    if (findRec.length <= 0) {
    }
    findRec.array[0](this);
    while (toRem.length > 0) {
      if (toRem.length <= 0) {
        var m = null;
      }
      m = toRem.array[0];
      0++;
      if (m != null) {
        if (m.parent != null) {
          m.parent.visible(m);
        }
      }
    }
  }

  static function __constructor__(ico: ui.comp.tip.TitleTip, title: h2d.Tile, desc: <none>, parent: <none>, _: h2d.Object) {
    if (this.onBeforeReflow == null) {
      // closure : onBeforeReflow@15399
      this.onBeforeReflow = this.onBeforeReflow;
    }
    this.initDone = false;
    // __constructor__@14182
    __constructor__(this, null, parent);
    this.titleProps = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("title-tip", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("title-tip", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2 title"});
    if (ico != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("bitmap", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ico"});
      // set_src@18779
      set_src(tmp.obj, ico);
      // initStyle@3802
      tmp.initStyle("src", ico);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("fmt-text", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "titleProps";
    new dynobj@10325()["id"] = "titleProps";
    // createNew@3842
    var tmp3 = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.titleProps = tmp3.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "tipContent"});
    var __contentRoot = tmp4;
    if (desc != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", __contentRoot, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "desc"});
      // set_text@8414
    }
    this.dom.contentRoot = __contentRoot.contentRoot;
  }

  function prependTitle(_: h2d.Object) {
    // getChildAt@3137
    this.getChildAt(0).y(e, 0);
  }

  function addAction(text: other, enabled: <none>, _: other) {
    if (enabled == null) {
    }
    switch (button.constructorIndex) {
      case 0:
        var icon = "LeftClick";
      case 1:
        icon = "RightClick";
    }
    var tmp = this.dom;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // appendClasses@3805
    tmp.appendClasses(null, {action: true, disabled: !true});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = icon;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {class: "key"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
  }
}

class ui.comp.tip.$TitleTip extends hl.Class {
  var ref: domkit.CompTitleTip;

  dynamic function __constructor__(title: h2d.Tile, desc: <none>, parent: <none>, _: h2d.Object) {
    if (this.onBeforeReflow == null) {
      // closure : onBeforeReflow@15399
      this.onBeforeReflow = this.onBeforeReflow;
    }
    this.initDone = false;
    // __constructor__@14182
    __constructor__(this, null, parent);
    this.titleProps = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("title-tip", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("title-tip", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2 title"});
    if (ico != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("bitmap", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ico"});
      // set_src@18779
      set_src(tmp.obj, ico);
      // initStyle@3802
      tmp.initStyle("src", ico);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp2 = createNew("fmt-text", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "titleProps";
    new dynobj@10325()["id"] = "titleProps";
    // createNew@3842
    var tmp3 = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.titleProps = tmp3.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "tipContent"});
    var __contentRoot = tmp4;
    if (desc != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", __contentRoot, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "desc"});
      // set_text@8414
    }
    this.dom.contentRoot = __contentRoot.contentRoot;
  }
}

static function <none>(o: other, _: h2d.Object) {
  if (reg1.dom == null) {
    return;
  }
  // isOfType@387
  if (isOfType(reg1, ui.comp.tip.$TitleTip)) {
    if (reg1 != o.2) {
      return;
    }
  }
  // hasClass@3791
  if (reg1.dom.hasClass("titleProps")) {
    if (reg1 != o.2.titleProps) {
      while (reg1.children.length > 0) {
        // getChildAt@3137
        // addChild@3103
        o.2.titleProps.addChild(reg1.getChildAt(0));
      }
      // push@64
      return;
    }
  }
  while (reg1.children.length > 0) {
    reg15++;
    if (reg1.children.length <= 0) {
      o = null;
    }
    o = reg1.children.array[0];
    if (o.1.length <= 0) {
    }
    o.1.array[0](o);
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.tip.TitleTip {
  return new ui.comp.tip.TitleTip@2945(args.array(0), args.array(1), args.array(2), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

