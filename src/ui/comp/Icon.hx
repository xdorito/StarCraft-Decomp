// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.Icon extends ui.comp.Element {
  var tipType: other;
  var inf: other;
  var image: h2d.Bitmap;
  static var ref: domkit.CompIcon;

  dynamic function getTipContent(): h2d.Object {
    if (this.tipType != [unknown enum variant]) {
    }
    if (this.inf == null) {
      return null;
    }
    if (this.tipType != [unknown enum variant]) {
    }
    if (this.inf.text == null) {
      // text@13708
      return ui.$BaseUI.current.text(this.inf.desc, null);
    }
    return new ui.comp.tip.TitleTip@2945([missing expr], this.inf.text, this.inf.desc, null);
  }

  static function __constructor__(icon: ui.comp.Icon, tile: <none>, parent: h2d.Tile, _: h2d.Object) {
    if (this.getTipContent == null) {
      // closure : getTipContent@10262
      this.getTipContent = this.getTipContent;
    }
    this.tipType = [unknown enum variant];
    // __constructor__@8666
    __constructor__(this, parent);
    this.image = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("icon", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("icon", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "image"});
    this.image = tmp1.obj;
    if (icon != null) {
      // set@10261
      this.set(icon);
    }
    if (tile != null) {
      // set_tile@10266
    }
  }

  function set(_: <none>) {
    if (this.inf != null) {
      if (this.inf.id == icon) {
        return;
      }
    }
    if (this.inf != null) {
      // toLowerCase@1
      // removeClass@3796
      this.dom.removeClass(this.inf.id.toLowerCase());
    }
    // get@532
    this.inf = $Data.icon.byId.get(icon);
    if (this.inf.desc != "") {
    }
    if (this.inf.desc != null) {
    }
    // set_enableInteractive@8338
    // getTile@13707
    // set_tile@10266
    // toLowerCase@1
    // addClass@3794
    this.dom.addClass(icon.toLowerCase());
  }
}

class ui.comp.$Icon extends hl.Class {
  var ref: domkit.CompIcon;

  dynamic function __constructor__(tile: <none>, parent: h2d.Tile, _: h2d.Object) {
    if (this.getTipContent == null) {
      // closure : getTipContent@10262
      this.getTipContent = this.getTipContent;
    }
    this.tipType = [unknown enum variant];
    // __constructor__@8666
    __constructor__(this, parent);
    this.image = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("icon", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("icon", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "image"});
    this.image = tmp1.obj;
    if (icon != null) {
      // set@10261
      this.set(icon);
    }
    if (tile != null) {
      // set_tile@10266
    }
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.Icon {
  return new ui.comp.Icon@1164(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

