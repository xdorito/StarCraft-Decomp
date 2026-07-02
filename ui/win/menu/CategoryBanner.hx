// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.CategoryBanner extends ui.comp.Element {
  var tile: h2d.Tile;
  var category: other;
  static var ref: domkit.CompCategoryBanner;

  static function __constructor__(category: ui.win.menu.CategoryBanner, parent: other, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.category = category;
    try {
      // load@14468
      // toTile@11786
      this.tile = load(category.props.banner).toTile();
    }
    if (true) {
      // fromColor@8485
      this.tile = fromColor(0, null, null, null);
    } else {
      throw [missing expr]
    }
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("category-banner", this, {class: "ggroup"});
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("category-banner", null);
      // initAttributes@3803
      tmp.initAttributes({class: "ggroup"});
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    var __attrib = this.tile;
    // set_src@18779
    set_src(tmp.obj, __attrib);
    // initStyle@3802
    tmp.initStyle("src", __attrib);
    if (category.props.disabled) {
      // addClass@3794
      this.dom.addClass("admin");
    }
  }
}

