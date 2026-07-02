// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.CorpoAssets extends ui.comp.Element {
  static var ref: domkit.CompCorpoAssets;

  static function __constructor__(c: ui.win.menu.CorpoAssets, parent: st.Corpo, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    var storages = c.storages;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("corpo-assets", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("corpo-assets", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gscroll"});
    if (c.currentDebt > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    }
    if (c.currentDebt > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist content"});
      if (c.singlePlayer != null) {
      }
      // alloc_array@333
      if ("CorpoCredits" == null) {
      } else {
        // getCache@17608
      }
      alloc_array([missing expr], 2)[0] = getCache("CorpoCredits");
      alloc_array([missing expr], 2)[1] = c.currentDebt;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "count"});
    // itos@24
    // __alloc__@16
    // __add__@21
    // getAttribute@6720
    // ftos@618
    // __alloc__@16
    // __add__@21
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "labels"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "glabel name"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "glabel location"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist content"});
    if (c.ownedShips == null) {
    }
    while (c.ownedShips.array.length > 0) {
      reg20++;
      if (c.ownedShips.array.length <= 0) {
        var s = null;
      }
      s = c.ownedShips.array.array[0];
      if (s != null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "asset"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "name"});
        // getName@10768
        // set_text@8414
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = s;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("space-location", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      }
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "count"});
    // itos@24
    // __alloc__@16
    // __add__@21
    // getAttribute@6720
    // ftos@618
    // __alloc__@16
    // __add__@21
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "labels"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "glabel name"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "glabel location"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist content"});
    if (c.ownedBases == null) {
    }
    while (c.ownedBases.array.length > 0) {
      reg20++;
      if (c.ownedBases.array.length <= 0) {
        var b = null;
      }
      b = c.ownedBases.array.array[0];
      if (b != null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "asset"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "name"});
        // getName@17154
        // set_text@8414
        // alloc_array@333
        // get_mainBuilding@17123
        alloc_array([missing expr], 1)[0] = b.get_mainBuilding();
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("space-location", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      }
    }
    if (storages.array.length > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    }
    if (storages.array.length > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "labels"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "glabel name"});
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "glabel location"});
      // set_text@8414
    }
    if (storages.array.length > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist content"});
      if (storages == null) {
      }
      while (storages.array.length > 0) {
        reg20++;
        if (storages.array.length <= 0) {
          s = null;
        }
        s = storages.array.array[0];
        // getCapacities@7136
        var cap = s.getCapacities();
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "asset storage"});
        // alloc_array@333
        // check@14
        if (ent.b.$Station.check(s.parentState)) {
        }
        alloc_array([missing expr], 1)[0] = null;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("space-location", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "tot"});
        // itos@24
        // __alloc__@16
        // __add__@21
        // ftos@618
        // __alloc__@16
        // __add__@21
        // set_text@8414
      }
    }
  }
}

