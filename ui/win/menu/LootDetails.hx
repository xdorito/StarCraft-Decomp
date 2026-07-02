// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.LootDetails extends ui.comp.Element {
  static var ref: domkit.CompLootDetails;

  static function __constructor__(loot: ui.win.menu.LootDetails, parent: other, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("loot-details", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("loot-details", null);
    }
    while (loot.items.length > 0) {
      reg12++;
      if (loot.items.length <= 0) {
        var item = null;
      }
      item = loot.items.array[0];
      // get_item@2207
      if (get_item(item).id == null) {
      }
    }
    // hasRandomContents@22084
    if (hasRandomContents(loot)) {
      // toItem@22681
      if (toItem("RandomLoot") == null) {
      }
    }
  }
}

