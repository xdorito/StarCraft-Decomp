// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.$SoftShop extends hl.Class {
  var ref: domkit.CompSoftShop;

  dynamic function __constructor__() {
    // __constructor__@15824
    __constructor__(this);
  }
}

class ui.win.menu.$CategoryBanner extends hl.Class {
  var ref: domkit.CompCategoryBanner;

  dynamic function __constructor__(parent: other, _: h2d.Object) {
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

class ui.win.menu.$ItemDetail extends hl.Class {
  var ref: domkit.CompItemDetail;

  dynamic function __constructor__(content: <none>, isUnlocked: other, parent: Bool, _: h2d.Object) {
    if (this.onLeave == null) {
      // closure : onLeave@24336
      this.onLeave = this.onLeave;
    }
    if (this.onPurchased == null) {
      // closure : onPurchased@24337
      this.onPurchased = this.onPurchased;
    }
    this.content = content;
    // __constructor__@8666
    __constructor__(this, parent);
    this.topContent = null;
    this.itemContent = null;
    this.itemName = null;
    this.backButton = null;
    this.buyButton = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("item-detail", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("item-detail", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "top-content";
    new dynobj@10325()["id"] = "top-content";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.topContent = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "item-content";
    new dynobj@10325()["id"] = "item-content";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.itemContent = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "item-name"});
    this.itemName = tmp.obj;
    // getName@24334
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "bottom-content"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // get_custo@2153
    // get_itemType@2129
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "buttons"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ghash"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Back";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "back-button"});
    this.backButton = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "ShopItemBuy";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "buy-button"});
    this.buyButton = tmp.obj;
    // formatBuyText@24333
    // set_text@10293
    tmp.obj.confirmText = $Texts.shop_item_confirm({cost: content.price});
    if (isUnlocked) {
      // addClass@3794
      this.dom.addClass("sold");
    }
    // hasEnoughMoney@24332
    if (!this.hasEnoughMoney()) {
      // addClass@3794
      this.dom.addClass("no-money");
    }
    // closure capture
    <construct0>().0 = categoryId;
    // closure capture
    <construct0>().1 = content;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@24339
    this.buyButton.onClick = (_: other) -> {
      // hasEnoughMoney@24332
      if (!reg0.2.hasEnoughMoney()) {
        return;
      }
      // get_game@8357
      // closure : <none>@24340
      // shopPurchase@11523
      reg0.2.get_game().me.progress.shopPurchase(reg0.0, reg0.1.custo, (success: other, _: Bool) -> {
        if (reg1) {
          // get_game@8357
          // message@13689
          success.2.onPurchased();
        }
      });
    };
    // closure : <none>@24341
    this.backButton.onClick = this.<none>;
    // closure : <none>@24342
    this.onAfterReflow = this.<none>;
  }
}

class ui.win.menu.$PackSlot extends hl.Class {
  var ref: domkit.CompPackSlot;

  dynamic function __constructor__(isUnlocked: other, parent: Bool, _: h2d.Object) {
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

class ui.win.menu.$PackDetail extends hl.Class {
  var ref: domkit.CompPackDetail;

  dynamic function __constructor__(_: h2d.Object) {
    if (this.onLeave == null) {
      // closure : onLeave@25222
      this.onLeave = this.onLeave;
    }
    this.category = null;
    this.selectedSlot = null;
    // __constructor__@8666
    __constructor__(this, parent);
    this.itemsContent = null;
    this.itemsObject = null;
    this.packRightPanel = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("pack-detail", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("pack-detail", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "pack-left-panel"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gscroll";
    new dynobj@10325()["id"] = "items-content";
    // createNew@3842
    var tmp2 = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.itemsContent = tmp2.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("object", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "items-object"});
    this.itemsObject = tmp3.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "pack-right-panel";
    new dynobj@10325()["id"] = "pack-right-panel";
    // createNew@3842
    var tmp4 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.packRightPanel = tmp4.obj;
  }
}

class ui.win.menu.$ShopCategories extends hl.Class {
  var ref: domkit.CompShopCategories;

  dynamic function __constructor__(_: h2d.Object) {
    if (this.onCategoryChanged == null) {
      // closure : onCategoryChanged@26866
      this.onCategoryChanged = this.onCategoryChanged;
    }
    this.lastHoveredBanner = null;
    // __constructor__@8666
    __constructor__(reg4, parent);
    try {
      // load@14468
      // toTile@11786
      var illuTile = load($Const.ShopTopIllustration).toTile();
    }
    if (true) {
      illuTile = null;
    } else {
      throw [missing expr]
    }
    // alloc_array@333
    // <none>@334
    while ($Data.custo.all.length > 0) {
      if ($Data.custo.all.length <= 0) {
      }
      0++;
      if ($Data.custo.all.array[0].group == 6) {
        if ($Data.custo.all.array[0].props.disabled) {
        }
        if (get_isAdmin()) {
          // push@64
        }
      }
    }
    var categories = <none>(alloc_array([missing expr], 0));
    this.topIllu = null;
    this.categoryContent = null;
    this.illu = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("shop-categories", reg4, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("shop-categories", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "left-panel"});
    if (illuTile != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("bitmap", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "top-illu"});
      this.topIllu = tmp.obj;
      // set_tile@10266
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "glist gscroll";
    new dynobj@10325()["id"] = "category-content";
    // createNew@3842
    var tmp2 = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.categoryContent = tmp2.obj;
    while (categories.length > 0) {
      if (categories.length <= 0) {
        var c = null;
      }
      c = categories.array[0];
      0++;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = c;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("category-banner", tmp2, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure capture
      <construct0>().0 = c;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@26868
      tmp.obj.onClick = (_: other) -> {
        // onCategoryClick@26865
        reg0.1.onCategoryClick(reg0.0);
      };
      // closure capture
      <construct0>().0 = tmp;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@26869
      tmp.obj.onOver = (_: other) -> {
        // onCategoryOver@26864
        reg0.1.onCategoryOver(reg0.0.obj);
      };
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "right-panel"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("bitmap", tmp3, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "illu"});
    this.illu = tmp4.obj;
    while (this.categoryContent.children.length > 0) {
      var i = 0;
      i++;
      // getChildAt@3137
      // check@14
      if (ui.win.menu.$CategoryBanner.check(this.categoryContent.getChildAt(i))) {
        var banner = this.categoryContent.getChildAt(i);
      }
      banner = null;
      if (banner != null) {
        // onCategoryOver@26864
        reg4.onCategoryOver(banner);
        break;
      }
    }
  }
}

class ui.win.menu.$ShopCredits extends hl.Class {
  var ref: domkit.CompShopCredits;

  dynamic function __constructor__() {
    // __constructor__@15824
    __constructor__(this);
  }
}

class ui.win.menu.$ShopTabs extends hl.Class {
  var ref: domkit.CompShopTabs;

  dynamic function __constructor__(_: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    // getWindow@8358
    var win = this.getWindow(null);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("shop-tabs", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("shop-tabs", null);
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "ShopPagePacks";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // isOfType@387
    // set_selected@10289
    // open@26879
    tmp.obj.onClick = this.open(ui.win.menu.$SoftShop, null);
    if (get_isAdmin()) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "ShopPageCredits";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // isOfType@387
      // set_selected@10289
      // open@26879
      tmp.obj.onClick = this.open(ui.win.menu.$ShopCredits, null);
    }
  }
}

// <failed to decompile class ui.win.menu.ItemDetail>

class ui.win.menu.PackDetail extends ui.comp.Element {
  var selectedSlot: ui.win.menu.PackSlot;
  var category: other;
  var itemsContent: h2d.Flow;
  var itemsObject: h2d.Object;
  var packRightPanel: h2d.Flow;
  static var ref: domkit.CompPackDetail;

  dynamic function onLeave() {}

  static function __constructor__(parent: ui.win.menu.PackDetail, _: h2d.Object) {
    if (this.onLeave == null) {
      // closure : onLeave@25222
      this.onLeave = this.onLeave;
    }
    this.category = null;
    this.selectedSlot = null;
    // __constructor__@8666
    __constructor__(this, parent);
    this.itemsContent = null;
    this.itemsObject = null;
    this.packRightPanel = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("pack-detail", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("pack-detail", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "pack-left-panel"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gscroll";
    new dynobj@10325()["id"] = "items-content";
    // createNew@3842
    var tmp2 = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.itemsContent = tmp2.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("object", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "items-object"});
    this.itemsObject = tmp3.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "pack-right-panel";
    new dynobj@10325()["id"] = "pack-right-panel";
    // createNew@3842
    var tmp4 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.packRightPanel = tmp4.obj;
  }

  function onSlotClick(_: ui.win.menu.PackSlot) {
    if (this.selectedSlot != null) {
      // removeClass@3796
      this.selectedSlot.dom.removeClass("selected");
    }
    // addClass@3794
    slot.dom.addClass("selected");
    this.selectedSlot = slot;
    // removeChildren@8328
    this.packRightPanel.removeChildren();
    var itemDetail = new ui.win.menu.ItemDetail@16034(this.category.id, slot.content, slot.isUnlocked, this.packRightPanel);
    // closure : onPurchased@25221
  }

  function setPack(_: other) {
    this.category = category;
    this.selectedSlot = null;
    this.itemsObject.blendMode();
    while (category.content.length > 0) {
      reg8++;
      if (category.content.length <= 0) {
        var c = null;
      }
      c = category.content.array[0];
      var slot = new ui.win.menu.PackSlot@16805(c, [missing expr], null);
      // closure capture
      <construct0>().0 = slot;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@25226
      slot.onClick = (_: other) -> {
        // onSlotClick@25219
        reg0.1.onSlotClick(reg0.0);
      };
      this.itemsObject.x(slot);
    }
    // getChildAt@3137
    // onSlotClick@25219
    reg2.onSlotClick(this.itemsObject.getChildAt(0));
  }

  function onPurchased() {
    var selectedContent = if (this.selectedSlot != null) {
      this.selectedSlot.content;
    } else {
      null;
    };
    // setPack@25220
    this.setPack(this.category);
    if (selectedContent != null) {
      // closure : <none>@25227
      // find@3093
      var slot = this.itemsObject.find(selectedContent.<none>);
      if (slot != null) {
        // onSlotClick@25219
        this.onSlotClick(slot);
      }
    }
  }
}

class ui.win.menu.ShopCategories extends ui.comp.Element {
  var lastHoveredBanner: ui.win.menu.CategoryBanner;
  var topIllu: h2d.Bitmap;
  var categoryContent: h2d.Flow;
  var illu: h2d.Bitmap;
  static var ref: domkit.CompShopCategories;

  dynamic function onCategoryChanged(_: other) {}

  static function __constructor__(parent: ui.win.menu.ShopCategories, _: h2d.Object) {
    if (this.onCategoryChanged == null) {
      // closure : onCategoryChanged@26866
      this.onCategoryChanged = this.onCategoryChanged;
    }
    this.lastHoveredBanner = null;
    // __constructor__@8666
    __constructor__(reg4, parent);
    try {
      // load@14468
      // toTile@11786
      var illuTile = load($Const.ShopTopIllustration).toTile();
    }
    if (true) {
      illuTile = null;
    } else {
      throw [missing expr]
    }
    // alloc_array@333
    // <none>@334
    while ($Data.custo.all.length > 0) {
      if ($Data.custo.all.length <= 0) {
      }
      0++;
      if ($Data.custo.all.array[0].group == 6) {
        if ($Data.custo.all.array[0].props.disabled) {
        }
        if (get_isAdmin()) {
          // push@64
        }
      }
    }
    var categories = <none>(alloc_array([missing expr], 0));
    this.topIllu = null;
    this.categoryContent = null;
    this.illu = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("shop-categories", reg4, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("shop-categories", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "left-panel"});
    if (illuTile != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("bitmap", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "top-illu"});
      this.topIllu = tmp.obj;
      // set_tile@10266
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "glist gscroll";
    new dynobj@10325()["id"] = "category-content";
    // createNew@3842
    var tmp2 = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.categoryContent = tmp2.obj;
    while (categories.length > 0) {
      if (categories.length <= 0) {
        var c = null;
      }
      c = categories.array[0];
      0++;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = c;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("category-banner", tmp2, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure capture
      <construct0>().0 = c;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@26868
      tmp.obj.onClick = (_: other) -> {
        // onCategoryClick@26865
        reg0.1.onCategoryClick(reg0.0);
      };
      // closure capture
      <construct0>().0 = tmp;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@26869
      tmp.obj.onOver = (_: other) -> {
        // onCategoryOver@26864
        reg0.1.onCategoryOver(reg0.0.obj);
      };
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "right-panel"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("bitmap", tmp3, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "illu"});
    this.illu = tmp4.obj;
    while (this.categoryContent.children.length > 0) {
      var i = 0;
      i++;
      // getChildAt@3137
      // check@14
      if (ui.win.menu.$CategoryBanner.check(this.categoryContent.getChildAt(i))) {
        var banner = this.categoryContent.getChildAt(i);
      }
      banner = null;
      if (banner != null) {
        // onCategoryOver@26864
        reg4.onCategoryOver(banner);
        break;
      }
    }
  }

  function onCategoryOver(_: ui.win.menu.CategoryBanner) {
    if (this.lastHoveredBanner != null) {
      // removeClass@3796
      this.lastHoveredBanner.dom.removeClass("hovered");
    }
    this.lastHoveredBanner = banner;
    // addClass@3794
    banner.dom.addClass("hovered");
    try {
      // load@14468
      // toTile@11786
      // set_tile@10266
    }
    if (true) {
      // fromColor@8485
      // set_tile@10266
    } else {
      throw [missing expr]
    }
    // getSize@3090
    var size = this.illu.parent.getSize(null);
    var ratio = size.yMax - size.yMin / this.illu.tile.height;
    // scaleToSize@8471
    this.illu.tile.scaleToSize(ratio * this.illu.tile.width, size.yMax - size.yMin);
    this.illu.posChanged = true;
    this.illu.x = size.xMax - size.xMin - this.illu.tile.width * 0.5;
  }

  function onCategoryClick(_: other) {
    this.onCategoryChanged(c);
  }
}

class ui.win.menu.ShopCredits extends ui.win.menu.MenuWindow {
  static var ref: domkit.CompShopCredits;

  static function __constructor__(_: ui.win.menu.ShopCredits) {
    // __constructor__@15824
    __constructor__(this);
  }

  function init() {
    // init@15827
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("shop-credits", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("shop-credits", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("shop-tabs", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "content"});
  }

  function getBaseWindow(): hl.Class {
    return ui.win.menu.$SoftShop;
  }
}

class ui.win.menu.ShopTabs extends ui.comp.Element {
  static var ref: domkit.CompShopTabs;

  static function __constructor__(parent: ui.win.menu.ShopTabs, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    // getWindow@8358
    var win = this.getWindow(null);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("shop-tabs", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("shop-tabs", null);
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "ShopPagePacks";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // isOfType@387
    // set_selected@10289
    // open@26879
    tmp.obj.onClick = this.open(ui.win.menu.$SoftShop, null);
    if (get_isAdmin()) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "ShopPageCredits";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // isOfType@387
      // set_selected@10289
      // open@26879
      tmp.obj.onClick = this.open(ui.win.menu.$ShopCredits, null);
    }
  }

  function open(flag: hl.Class, _: other): Function {
    // closure capture
    <construct0>().0 = cl;
    // closure capture
    <construct0>().1 = flag;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@26881
    return (_: other) -> {
      // getWindow@8358
      if (reg0.2.getWindow(null) != null) {
        if (reg0.2.getWindow(null).parent != null) {
          reg0.2.getWindow(null).parent.visible(reg0.2.getWindow(null));
        }
      }
      // alloc_array@333
      // <none>@334
      // alloc@626
      var args = alloc(<none>(alloc_array([missing expr], 0)), true);
      if (reg0.1 != null) {
        // push@559
      }
      // createInstance@16368
    };
  }
}

class ui.win.menu.SoftShop extends ui.win.menu.MenuWindow {
  var categoryContent: ui.win.menu.ShopCategories;
  var packContent: ui.win.menu.PackDetail;
  var softMoney: ui.comp.FmtText;
  static var ref: domkit.CompSoftShop;

  static function __constructor__(_: ui.win.menu.SoftShop) {
    // __constructor__@15824
    __constructor__(this);
  }

  function init() {
    // init@15827
    this.init();
    this.categoryContent = null;
    this.packContent = null;
    this.softMoney = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("soft-shop", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("soft-shop", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("shop-tabs", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("shop-categories", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "category-content"});
    this.categoryContent = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("pack-detail", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "pack-content"});
    this.packContent = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "price-content"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "soft"});
    // closure : <none>@26887
    tmp.obj.getTipContent = () -> {
      // toItem@22681
      if (toItem("SoftMoney") == null) {
      }
      return new ui.comp.tip.ItemTip@12389(null, null);
    };
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "softMoney"});
    this.softMoney = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "SoftMoney";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "help"});
    // closure : <none>@26888
    tmp.obj.getTipContent = () -> {
      return new ui.comp.tip.TitleTip@2945(null, [missing expr].text, $Texts.shop_info, null);
    };
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "ShopInfo";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // set_visible@3102
    // closure : onPackExit@26884
    this.packContent.onLeave = this.onPackExit;
    // closure : onCategoryChanged@26883
    this.categoryContent.onCategoryChanged = this.onCategoryChanged;
  }

  function onCategoryChanged(_: other) {
    if (c.content.length == 0) {
      return;
    }
    // set_visible@3102
    // set_visible@3102
    // setPack@25220
    this.packContent.setPack(c);
  }

  function onPackExit() {
    // set_visible@3102
    // set_visible@3102
  }

  function update(_: Float) {
    // update@10251
    this.update(dt);
    // get_game@8357
    // itos@24
    // __alloc__@16
    // __add__@21
    // set_text@8414
  }

  function tryClose(): Bool {
    if (this.packContent.visible) {
      // onPackExit@26884
      this.onPackExit();
      return true;
    }
    // tryClose@10240
    return this.tryClose();
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.CategoryBanner {
  return new ui.win.menu.CategoryBanner@12487(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(success: other, _: Bool) {
  if (reg1) {
    // get_game@8357
    // message@13689
    success.2.onPurchased();
  }
}

static function <none>(_: other) {
  // hasEnoughMoney@24332
  if (!reg0.2.hasEnoughMoney()) {
    return;
  }
  // get_game@8357
  // closure : <none>@24340
  // shopPurchase@11523
  reg0.2.get_game().me.progress.shopPurchase(reg0.0, reg0.1.custo, (success: other, _: Bool) -> {
    if (reg1) {
      // get_game@8357
      // message@13689
      success.2.onPurchased();
    }
  });
}

static function <none>(_: ui.win.menu.ItemDetail) {
  reg0.onLeave();
}

static function <none>() {}

static function <none>(_: ui.win.menu.ItemDetail) {
  // setContent@24335
  reg0.setContent();
  // closure : <none>@24343
  reg0.onAfterReflow = () -> {
  };
}

static function <none>(_: Function, _: hrt.prefab.Prefab): Bool {
  return reg0(reg1);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.ItemDetail {
  return new ui.win.menu.ItemDetail@16034(args.array(0), args.array(1), args.array(2), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: other) {
  // onSlotClick@25219
  reg0.1.onSlotClick(reg0.0);
}

static function <none>(s: other, _: h2d.Object): ui.win.menu.PackSlot {
  // check@14
  s = if (ui.win.menu.$PackSlot.check(reg1)) {
    reg1;
  } else {
    null;
  };
  if (s != null) {
    if (s.content == s) {
      return s;
    }
  }
  return null;
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.PackDetail {
  return new ui.win.menu.PackDetail@16804(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.PackSlot {
  return new ui.win.menu.PackSlot@16805(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(o: ui.win.menu.PackSlot, v: Int) {
  o.cellSize = v;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: ui.win.menu.PackSlot, v: Int) {
  o.cellSpacing = v;
}

static function <none>(_: other) {
  // onCategoryClick@26865
  reg0.1.onCategoryClick(reg0.0);
}

static function <none>(_: other) {
  // onCategoryOver@26864
  reg0.1.onCategoryOver(reg0.0.obj);
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.ShopCategories {
  return new ui.win.menu.ShopCategories@18923(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: other) {
  // getWindow@8358
  if (reg0.2.getWindow(null) != null) {
    if (reg0.2.getWindow(null).parent != null) {
      reg0.2.getWindow(null).parent.visible(reg0.2.getWindow(null));
    }
  }
  // alloc_array@333
  // <none>@334
  // alloc@626
  var args = alloc(<none>(alloc_array([missing expr], 0)), true);
  if (reg0.1 != null) {
    // push@559
  }
  // createInstance@16368
}

static function <none>(): h2d.Object {
  // toItem@22681
  if (toItem("SoftMoney") == null) {
  }
  return new ui.comp.tip.ItemTip@12389(null, null);
}

static function <none>(): h2d.Object {
  return new ui.comp.tip.TitleTip@2945(null, [missing expr].text, $Texts.shop_info, null);
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.ShopTabs {
  return new ui.win.menu.ShopTabs@18939(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

