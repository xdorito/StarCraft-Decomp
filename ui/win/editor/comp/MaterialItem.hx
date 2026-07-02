// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.editor.comp.MaterialItem extends ui.comp.Element {
  var texture: h2d.Bitmap;
  static var ref: domkit.CompMaterialItem;

  static function __constructor__(tex: ui.win.editor.comp.MaterialItem, parent: h3d.mat.Texture, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.texture = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("material-item", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("material-item", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "texture"});
    this.texture = tmp.obj;
    // fromTexture@8488
    // set_tile@10266
  }
}

