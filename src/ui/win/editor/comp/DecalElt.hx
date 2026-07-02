// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.editor.comp.$DecalElt extends hl.Class {
  var ref: domkit.CompDecalElt;

  dynamic function __constructor__(color: h2d.Tile, parent: other, _: h2d.Object) {
    this.index = -1;
    // __constructor__@8666
    __constructor__(this, parent);
    this.icon = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("decal-elt", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("decal-elt", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "icon"});
    this.icon = tmp1.obj;
    // set_tile@10266
    if (color != null) {
      this.icon.color.x = -16777216 || color >> 16 && 255 / 255;
      this.icon.color.y = -16777216 || color >> 8 && 255 / 255;
      this.icon.color.z = -16777216 || color && 255 / 255;
      this.icon.color.w = -16777216 || color >> 24 / 255;
    }
  }
}

class ui.win.editor.comp.DecalElt extends ui.comp.Element {
  var index: Int;
  var icon: h2d.Bitmap;
  static var ref: domkit.CompDecalElt;

  static function __constructor__(tile: ui.win.editor.comp.DecalElt, color: h2d.Tile, parent: other, _: h2d.Object) {
    this.index = -1;
    // __constructor__@8666
    __constructor__(this, parent);
    this.icon = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("decal-elt", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("decal-elt", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "icon"});
    this.icon = tmp1.obj;
    // set_tile@10266
    if (color != null) {
      this.icon.color.x = -16777216 || color >> 16 && 255 / 255;
      this.icon.color.y = -16777216 || color >> 8 && 255 / 255;
      this.icon.color.z = -16777216 || color && 255 / 255;
      this.icon.color.w = -16777216 || color >> 24 / 255;
    }
  }

  function set_hideBackground(_: Bool): Bool {
    // toggleClass@3797
    this.dom.toggleClass("hide-background", b);
    return b;
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.editor.comp.DecalElt {
  return new ui.win.editor.comp.DecalElt@12676(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

