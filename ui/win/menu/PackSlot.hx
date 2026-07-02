// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.PackSlot extends ui.comp.Element {
  var cellSize: Int;
  var cellSpacing: Int;
  var content: other;
  var isUnlocked: Bool;
  var bg: h2d.Bitmap;
  var image: h2d.Bitmap;
  var priceContent: h2d.Flow;
  var icoSold: ui.comp.Icon;
  static var ref: domkit.CompPackSlot;

  static function __constructor__(content: ui.win.menu.PackSlot, isUnlocked: other, parent: Bool, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.content = content;
    this.isUnlocked = isUnlocked;
    this.bg = null;
    this.image = null;
    this.priceContent = null;
    this.icoSold = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("pack-slot", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("pack-slot", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "bg"});
    this.bg = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "image"});
    this.image = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "price-content";
    new dynobj@10325()["id"] = "price-content";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.priceContent = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // itos@24
    // __alloc__@16
    // __add__@21
    // set_text@8414
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "SoftMoney";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "ShopItemSold";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "ico-sold"});
    this.icoSold = tmp.obj;
    // applyStyle@8359
    this.applyStyle(null);
    if (isUnlocked) {
      // addClass@3794
      this.dom.addClass("sold");
    }
    this.posChanged = true;
    this.x = content.col * this.cellSize + this.cellSpacing;
    this.posChanged = true;
    this.y = content.row * this.cellSize + this.cellSpacing;
    var w = content.width * this.cellSize + content.width - 1 * this.cellSpacing;
    var h = content.height * this.cellSize + content.height - 1 * this.cellSpacing;
    // loadCache@11798
    // toTile@7803
    // set_tile@10266
    // scaleToSize@8471
    this.bg.tile.scaleToSize(w, h);
    var minSize = if (w > h) {
      h;
    } else {
      w;
    };
    // get_custo@2153
    switch (get_custo(content).group) {
      case 0:
        // get_custo@2153
        // load@14468
        var p = load(get_custo(content).prefab);
        // toPrefab@11790
        if (null == null) {
        } else {
          // closure : <none>@24344
        }
        // find@4788
        var npc = find(p.toPrefab().reloadedVersion(), prefab.$Npc, null.<none>, null, null);
        alloc_array([missing expr], 1)[0] = [unknown enum variant];
        var tex = new h3d.mat.Texture@340(512, 1024, <none>(alloc_array([missing expr], 1)), null);
        var dx = tex.width - w * 0.5;
        var dy = tex.height - h * 0.5;
        tex = new h3d.mat.Texture@340();
        // sub@8464
        // set_tile@10266
      case 1:
        // loadTexture@15158
        tex = loadTexture(content.custo, 0);
        minSize = minSize - 40;
        // fromTexture@8488
        // set_tile@10266
        // scaleToSize@8471
        this.image.tile.scaleToSize(minSize, minSize);
      case 2:
        // get_custo@2153
        if (get_custo(content).props.refBuilding == null) {
        } else {
          // getCache@17608
        }
        new dynobj@10325()["item"] = getCache(get_custo(content).props.refBuilding);
        new dynobj@10325()["keepFx"] = true;
        // getTile@15699
        // set_tile@10266
        // scaleToSize@8471
        this.image.tile.scaleToSize(minSize, minSize);
      case 3:
        if ("HullMK1_001" == null) {
        } else {
          // getCache@17608
        }
        new dynobj@10325()["item"] = getCache("HullMK1_001");
        new dynobj@10325()["customMaterial"] = content.custo;
        var data = new dynobj@10325();
        // getTile@15699
        // set_tile@10266
        // scaleToSize@8471
        this.image.tile.scaleToSize(minSize, minSize);
      case 4:
        // get_custo@2153
        if (get_custo(content).item == null) {
        } else {
          // getCache@17608
        }
        new dynobj@10325()["item"] = getCache(get_custo(content).item);
        new dynobj@10325()["keepFx"] = true;
        // getTile@15699
        // set_tile@10266
        // scaleToSize@8471
        this.image.tile.scaleToSize(minSize, minSize);
      case 5:
        if ("Thruster1" == null) {
        } else {
          // getCache@17608
        }
        new dynobj@10325()["item"] = getCache("Thruster1");
        new dynobj@10325()["trailKind"] = content.custo;
        new dynobj@10325()["yaw"] = -110;
        new dynobj@10325()["camTargetOffset"] = new h3d.VectorImpl@664(0, 2, 0);
        new dynobj@10325()["objectOffset"] = new h3d.VectorImpl@664(9, 0, 0);
        new dynobj@10325()["keepFx"] = true;
        new dynobj@10325()["rotationMode"] = [unknown enum variant];
        data = new dynobj@10325();
        // getTile@15699
        // set_tile@10266
        var maxSize = if (h > w) {
          h;
        } else {
          w;
        };
        // scaleToSize@8471
        this.image.tile.scaleToSize(maxSize, maxSize);
        dx = maxSize - w * 0.5;
        dy = maxSize - h * 0.5;
        if (dx == 0) {
        }
        if (dy != 0) {
          // sub@8464
          // set_tile@10266
        }
    }
  }
}

