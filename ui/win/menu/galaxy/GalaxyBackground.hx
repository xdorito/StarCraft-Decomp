// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.galaxy.GalaxyBackground extends ui.comp.BaseElement {
  var bmp: h2d.Bitmap;
  static var ref: domkit.CompGalaxyBackground;

  static function __constructor__(tile: ui.win.menu.galaxy.GalaxyBackground, name: h2d.Tile, parent: <none>, _: h2d.Object) {
    // __constructor__@8366
    __constructor__(this, parent);
    this.bmp = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("galaxy-background", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("galaxy-background", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "bmp"});
    this.bmp = tmp.obj;
    // set_tile@10266
    this.bmp.blendMode = [unknown enum variant];
    // getSize@3090
    // getProperties@8284
    this.getProperties(this.bmp).offsetX = -this.bmp.getSize(null).xMax - this.bmp.getSize(null).xMin * 0.5;
    // getSize@3090
    // getProperties@8284
    this.getProperties(this.bmp).offsetY = -this.bmp.getSize(null).yMax - this.bmp.getSize(null).yMin * 0.5;
    this.name = name;
    // setId@3807
    this.dom.setId(name);
  }
}

