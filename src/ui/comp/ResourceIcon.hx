// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.ResourceIcon extends ui.comp.BaseElement {
  var hasTip: Bool;
  var resourceKind: <none>;
  var ico: h2d.Bitmap;
  static var ref: domkit.CompResourceIcon;

  static function __constructor__(kind: ui.comp.ResourceIcon, poiIndex: <none>, parent: other, _: h2d.Object) {
    this.hasTip = false;
    // __constructor__@8366
    __constructor__(this, parent);
    this.resourceKind = kind;
    // get@532
    var inf = $Data.resource.byId.get(kind);
    this.ico = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("resource-icon", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("resource-icon", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "ico";
    new dynobj@10325()["id"] = "ico";
    // createNew@3842
    var tmp1 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.ico = tmp1.obj;
    // getTile@13707
    // set_tile@10266
    if (inf.color != null) {
      // addShader@3336
    }
    // setBackground@13840
    this.setBackground(kind);
    if (poiIndex != null) {
      if (poiIndex != null) {
      }
      if (0 <= poiIndex) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // resolve@551
        // addBackgroundIcon@13841
        this.addBackgroundIcon($Data.resource.resolve("BackgroundPOI" + poiIndex % 5 + 1, null, null).id);
      } else {
        if (poiIndex != null) {
          if (poiIndex == -1) {
            // addBackgroundIcon@13841
            this.addBackgroundIcon("BackgroundPOIAny");
          }
        }
      }
    }
  }

  function setBackground(_: <none>) {
    // get@532
    var inf = $Data.resource.byId.get(kind);
    if (inf.bgIcon != null) {
      // getTile@13707
      // set_backgroundTile@8342
    }
  }

  function addBackgroundIcon(_: <none>) {
    // get@532
    var inf = $Data.resource.byId.get(kind);
    var tmp = null;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "bg"});
    // getTile@13707
    // set_tile@10266
    var bg = tmp.obj;
    // addChildAt@8323
    this.addChildAt(bg, 0);
    if (inf.color != null) {
      // addShader@3336
    }
  }

  function setIconTile(gradient: h2d.Tile, _: other) {
    // set_tile@10266
    if (gradient != null) {
      // textureFromCDB@21120
      var tex = textureFromCDB(gradient, 64);
      // getShader@3334
      var sh = this.ico.getShader(shaders.$ColorRemap);
      if (sh != null) {
        sh.gradient__ = tex;
      } else {
        // addShader@3336
      }
    }
  }
}

class ui.comp.$ResourceIcon extends hl.Class {
  var ref: domkit.CompResourceIcon;

  dynamic function __constructor__(poiIndex: <none>, parent: other, _: h2d.Object) {
    this.hasTip = false;
    // __constructor__@8366
    __constructor__(this, parent);
    this.resourceKind = kind;
    // get@532
    var inf = $Data.resource.byId.get(kind);
    this.ico = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("resource-icon", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("resource-icon", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "ico";
    new dynobj@10325()["id"] = "ico";
    // createNew@3842
    var tmp1 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.ico = tmp1.obj;
    // getTile@13707
    // set_tile@10266
    if (inf.color != null) {
      // addShader@3336
    }
    // setBackground@13840
    this.setBackground(kind);
    if (poiIndex != null) {
      if (poiIndex != null) {
      }
      if (0 <= poiIndex) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // resolve@551
        // addBackgroundIcon@13841
        this.addBackgroundIcon($Data.resource.resolve("BackgroundPOI" + poiIndex % 5 + 1, null, null).id);
      } else {
        if (poiIndex != null) {
          if (poiIndex == -1) {
            // addBackgroundIcon@13841
            this.addBackgroundIcon("BackgroundPOIAny");
          }
        }
      }
    }
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.ResourceIcon {
  return new ui.comp.ResourceIcon@2268(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

