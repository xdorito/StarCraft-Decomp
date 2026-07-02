// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.tip.TipContent extends ui.comp.BaseElement {
  var anchor: h2d.Object;
  var position: other;
  var tipContent: h2d.Object;
  var keepIfOutside: Bool;
  static var ref: domkit.CompTipContent;

  static function __constructor__(tipContent: ui.comp.tip.TipContent, parent: h2d.Object, _: h2d.Object) {
    this.keepIfOutside = true;
    this.position = [unknown enum variant];
    // __constructor__@8366
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("tip-content", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("tip-content", null);
    }
    if (tipContent != null) {
      this.tipContent = tipContent;
      // addChild@3103
      this.addChild(tipContent);
      if (tipContent.dom != null) {
        // hasClass@3791
      }
      if (!tipContent.dom.hasClass("custom")) {
        // addClass@3794
        this.dom.addClass("default");
      }
    }
  }

  function sync(_: h2d.RenderContext) {
    if (this.anchor != null) {
      // getScene@3101
      if (this.anchor.getScene() == null) {
        if (this.parent != null) {
          this.parent.visible(this);
        }
        return;
      }
      // getSize@3090
      var b = this.anchor.getSize(null);
    }
    // localToGlobal@3099
    var p = this.anchor.localToGlobal(new h2d.col.PointImpl@447(0, 0));
    var pr = this.anchor.parent;
    var sc = 1;
    while (pr != null) {
      sc = sc * pr.scaleX;
      pr = pr.parent;
    }
    // getSize@3090
    var mb = this.getSize(null);
    switch (this.position.constructorIndex) {
      case 1:
        var px = p.x - mb.xMax - mb.xMin - 5;
        var py = p.y;
      case 2:
        px = p.x + b.xMax - b.xMin * sc + 5;
        py = p.y;
      case 0:
        px = p.x + b.xMax - b.xMin * sc * 0.5 - mb.xMax - mb.xMin * 0.5;
        if (this.position == [unknown enum variant]) {
        } else {
          // localToGlobal@3099
        }
        py = this.anchor.localToGlobal(new h2d.col.PointImpl@447(0, b.yMax)).y;
    }
    // getScene@3101
    var scene = this.getScene();
    if (this.keepIfOutside) {
      py = scene.height - 50 - mb.yMax - mb.yMin;
      px = px - mb.xMax - mb.xMin * 0.65;
      px = px + mb.xMax - mb.xMin * 1.3;
      py = p.y - mb.yMax - mb.yMin * 0.5;
      px = 5;
      py = 40;
    }
    // globalToLocal@3100
    p = this.parent.globalToLocal(new h2d.col.PointImpl@447(px, py));
    if (this.keepIfOutside) {
      p.x = 0;
      p.y = 0;
    }
    this.posChanged = true;
    this.x = p.x;
    this.posChanged = true;
    this.y = p.y;
    if (this.keepIfOutside) {
      this.posChanged = true;
      this.x = scene.width - mb.xMax - mb.xMin;
    }
    // sync@8362
    this.sync(ctx);
  }

  function addError(_: other) {
    var tmp = this.dom;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "error"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // formatError@19029
    // set_text@8414
  }
}

class ui.comp.tip.$TipContent extends hl.Class {
  var ref: domkit.CompTipContent;

  dynamic function __constructor__(parent: h2d.Object, _: h2d.Object) {
    this.keepIfOutside = true;
    this.position = [unknown enum variant];
    // __constructor__@8366
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("tip-content", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("tip-content", null);
    }
    if (tipContent != null) {
      this.tipContent = tipContent;
      // addChild@3103
      this.addChild(tipContent);
      if (tipContent.dom != null) {
        // hasClass@3791
      }
      if (!tipContent.dom.hasClass("custom")) {
        // addClass@3794
        this.dom.addClass("default");
      }
    }
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.tip.TipContent {
  return new ui.comp.tip.TipContent@2222(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

