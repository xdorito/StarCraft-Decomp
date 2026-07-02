// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.elt.$PatchView extends hl.Class {
  var ref: domkit.CompPatchView;

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.patches = <none>(alloc_array([missing expr], 0));
    // toItem@22681
    if (toItem("EmptySlot") == null) {
    } else {
      // getCache@17608
    }
    this.targetItem = getCache(toItem("EmptySlot"));
    // __constructor__@10257
    __constructor__(this);
    // set_enableModal@10234
    // set_enableClose@10232
  }
}

class ui.win.elt.PatchView extends ui.Window {
  var targetItem: st.ItemBase;
  var patches: hl.types.ArrayObj;
  var itemContent: h2d.Flow;
  var itemButton: ui.comp.Button;
  var itemView: ui.comp.ItemView;
  var patchList: h2d.Flow;
  var patchSlot: hl.types.ArrayObj;
  var bottomContent: h2d.Flow;
  var applyButton: ui.comp.Button;
  static var ref: domkit.CompPatchView;

  static function __constructor__(_: ui.win.elt.PatchView) {
    // alloc_array@333
    // <none>@334
    this.patches = <none>(alloc_array([missing expr], 0));
    // toItem@22681
    if (toItem("EmptySlot") == null) {
    } else {
      // getCache@17608
    }
    this.targetItem = getCache(toItem("EmptySlot"));
    // __constructor__@10257
    __constructor__(this);
    // set_enableModal@10234
    // set_enableClose@10232
  }

  function init() {
    // init@10236
    reg1.init();
    if (this.targetItem != null) {
      var emptyCount = this.targetItem.<field9>("PatchSlots", null, null) - this.patches.length;
      var i = 0;
      while (emptyCount > i) {
        i++;
        // toItem@22681
        var it = toItem("EmptyPatch");
        if (it == null) {
        }
        // getCache@17608
        // push@64
      }
    }
    this.itemContent = null;
    this.itemButton = null;
    this.itemView = null;
    this.patchList = null;
    // alloc_array@333
    // <none>@334
    this.patchSlot = <none>(alloc_array([missing expr], 0));
    this.bottomContent = null;
    this.applyButton = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("patch-view", reg1, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("patch-view", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gtitle gh1"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh4"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "item-content"});
    this.itemContent = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ghash"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "big";
    new dynobj@10325()["id"] = "itemButton";
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.itemButton = tmp.obj;
    // alloc_array@333
    // getTargetItem@25731
    alloc_array([missing expr], 1)[0] = reg1.getTargetItem();
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "itemView"});
    this.itemView = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh4"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gbiglist";
    new dynobj@10325()["id"] = "patchList";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.patchList = tmp.obj;
    while (this.patches.length > 0) {
      if (this.patches.length <= 0) {
        var p = null;
      }
      p = this.patches.array[0];
      0++;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = p;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "patchSlot"});
      // push@64
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "bottom-content"});
    this.bottomContent = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ghash"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "applyButton"});
    this.applyButton = tmp.obj;
    // set_text@10293
    // closure : <none>@25733
    this.itemButton.onClick = this.<none>;
    if (this.itemView != null) {
      // closure : <none>@25736
      this.itemView.getTipContent = this.<none>;
    }
    while (this.patchSlot.length > 0) {
      i = 0;
      i++;
      if (this.patchSlot.length <= i) {
        var slot = null;
      }
      slot = this.patchSlot.array[i];
      // getKind@6667
      if (slot.it.getKind() == "EmptyPatch") {
        var empty = true;
      }
      empty = false;
      slot.showTip = !empty;
      // hasPatchInstalled@25730
      if (reg1.hasPatchInstalled(slot.it)) {
        continue;
      }
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = i;
      // closure capture
      <construct0>().2 = slot;
      // closure : <none>@25737
      slot.onClick = (_: other) -> {
        // closure : <none>@25738
        // closure : <none>@25739
        new dynobj@10325()["filter"] = (item: other, _: st.ItemBase) -> {
          if (reg1.inf.type != "Patch") {
            return false;
          }
          // getKind@6667
          var ik = reg1.getKind();
          while (item.0.patchSlot.length > 0) {
            if (item.0.patchSlot.length <= 0) {
              var s = null;
            }
            s = item.0.patchSlot.array[0];
            0++;
            if (s == item.2) {
              continue;
            }
            // getKind@6667
            var sk = s.it.getKind();
            // split@7
            if (ik.split("_").length <= 1) {
            }
            // split@7
            if (sk.split("_").length <= 1) {
            }
            if (ik.split("_").array[1] == sk.split("_").array[1]) {
              return false;
            }
          }
          // getKind@6667
          // canAddPatch@10517
          if (item.0.targetItem.<field15>().canAddPatch(reg1.getKind()) == [unknown enum variant]) {
          }
          return false;
        };
      };
      if (!empty) {
        tmp = null;
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = "Delete";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        var deleteButton = tmp.obj;
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = slot;
        // closure : <none>@25740
        deleteButton.onClick = (_: other) -> {
          // remove@74
          // rebuild@10243
          reg0.0.rebuild();
        };
        // addChild@3103
        slot.addChild(deleteButton);
      }
    }
    // closure : <none>@25741
    this.applyButton.onClick = this.<none>;
  }

  function hasPatchInstalled(_: st.ItemBase): Bool {
    // getPatches@10502
    var itemPatches = this.targetItem.<field15>().getPatches();
    while (itemPatches.length > 0) {
      if (itemPatches.length <= 0) {
        var p = 0;
      }
      p = itemPatches.bytes[0 << 3];
      0++;
      // get@1423
      // getKind@6667
      if (get(p).id == patch.getKind()) {
        return true;
      }
    }
    return false;
  }

  function getTargetItem(): st.ItemBase {
    return this.targetItem;
  }
}

static function <none>(selectedItem: ui.win.elt.PatchView, _: st.ItemBase) {
  selectedItem.targetItem = reg1;
  // alloc_array@333
  // <none>@334
  selectedItem.patches = <none>(alloc_array([missing expr], 0));
  // getPatches@10502
  while (selectedItem.targetItem.<field15>().getPatches().length > 0) {
    if (selectedItem.targetItem.<field15>().getPatches().length <= 0) {
      var p = 0;
    }
    p = selectedItem.targetItem.<field15>().getPatches().bytes[0 << 3];
    0++;
    // get@1423
    // toItem@22681
    if (toItem(get(p).id) == null) {
    }
    // getCache@17608
    // push@64
  }
  // rebuild@10243
  selectedItem.rebuild();
}

static function <none>(item: st.ItemBase): Bool {
  return false;
}

static function <none>(_: ui.win.elt.PatchView) {
  // closure : <none>@25734
  // closure : <none>@25735
  new dynobj@10325()["filter"] = (item: st.ItemBase) -> {
    return false;
  };
}

static function <none>(_: ui.win.elt.PatchView): h2d.Object {
  // alloc_array@333
  // <none>@334
  var patches = <none>(alloc_array([missing expr], 0));
  while (reg0.patches.length > 0) {
    if (reg0.patches.length <= 0) {
      var p = null;
    }
    p = reg0.patches.array[0];
    0++;
    // getKind@6667
    if (p.getKind() == "EmptyPatch") {
      continue;
    }
    // getKind@6667
    // push@64
  }
  // getKind@6667
  if (reg0.targetItem.getKind() == null) {
  } else {
    // getCache@17608
  }
  // create@10533
  // addPatches@10510
  var result = create(getCache(reg0.targetItem.getKind()), null, null).addPatches(patches);
  if (result.res == [unknown enum variant]) {
    return new ui.comp.tip.ItemTip@12389(result.it, null);
  }
  return new ui.comp.tip.ItemTip@12389(reg0.targetItem, null);
}

static function <none>(selectedItem: other, _: st.ItemBase) {
  if (selectedItem.0.patches.length <= selectedItem.1) {
    // __expand@84
    selectedItem.0.patches.__expand(selectedItem.1);
  }
  selectedItem.0.patches.array[selectedItem.1] = reg1;
  // rebuild@10243
  selectedItem.0.rebuild();
}

static function <none>(item: other, _: st.ItemBase): Bool {
  if (reg1.inf.type != "Patch") {
    return false;
  }
  // getKind@6667
  var ik = reg1.getKind();
  while (item.0.patchSlot.length > 0) {
    if (item.0.patchSlot.length <= 0) {
      var s = null;
    }
    s = item.0.patchSlot.array[0];
    0++;
    if (s == item.2) {
      continue;
    }
    // getKind@6667
    var sk = s.it.getKind();
    // split@7
    if (ik.split("_").length <= 1) {
    }
    // split@7
    if (sk.split("_").length <= 1) {
    }
    if (ik.split("_").array[1] == sk.split("_").array[1]) {
      return false;
    }
  }
  // getKind@6667
  // canAddPatch@10517
  if (item.0.targetItem.<field15>().canAddPatch(reg1.getKind()) == [unknown enum variant]) {
  }
  return false;
}

static function <none>(_: other) {
  // closure : <none>@25738
  // closure : <none>@25739
  new dynobj@10325()["filter"] = (item: other, _: st.ItemBase) -> {
    if (reg1.inf.type != "Patch") {
      return false;
    }
    // getKind@6667
    var ik = reg1.getKind();
    while (item.0.patchSlot.length > 0) {
      if (item.0.patchSlot.length <= 0) {
        var s = null;
      }
      s = item.0.patchSlot.array[0];
      0++;
      if (s == item.2) {
        continue;
      }
      // getKind@6667
      var sk = s.it.getKind();
      // split@7
      if (ik.split("_").length <= 1) {
      }
      // split@7
      if (sk.split("_").length <= 1) {
      }
      if (ik.split("_").array[1] == sk.split("_").array[1]) {
        return false;
      }
    }
    // getKind@6667
    // canAddPatch@10517
    if (item.0.targetItem.<field15>().canAddPatch(reg1.getKind()) == [unknown enum variant]) {
    }
    return false;
  };
}

static function <none>(_: other) {
  // remove@74
  // rebuild@10243
  reg0.0.rebuild();
}

static function <none>(output: ui.win.elt.PatchView, _: other) {
  if (reg1.res == [unknown enum variant]) {
    output.targetItem = reg1.it;
    // rebuild@10243
    output.rebuild();
  } else {
    // get_game@8357
    // string@388
    // __add__@21
    // alertCustom@13737
    // string@388
    // __add__@21
    new dynobj@10325()["fileName"] = "src/ui/win/elt/PatchView.hx";
    new dynobj@10325()["lineNumber"] = 140;
    new dynobj@10325()["className"] = "ui.win.elt.PatchView";
    new dynobj@10325()["methodName"] = "init";
    trace("Failed to patch item: " + string(reg1.res));
  }
  // rebuild@10243
  output.rebuild();
}

static function <none>(_: ui.win.elt.PatchView) {
  // alloc_array@333
  // <none>@334
  var kinds = <none>(alloc_array([missing expr], 0));
  while (reg0.patches.length > 0) {
    if (reg0.patches.length <= 0) {
      var patch = null;
    }
    patch = reg0.patches.array[0];
    0++;
    // hasPatchInstalled@25730
    if (reg0.hasPatchInstalled(patch)) {
      continue;
    }
    // getKind@6667
    var k = patch.getKind();
    if (k != "EmptyPatch") {
      // getKind@6667
      // push@64
    }
  }
  if (kinds.length == 0) {
    return;
  }
  // get_game@8357
  // closure : <none>@25742
  // rpcPatchItem@7116
  reg0.get_game().me.rpcPatchItem(reg0.targetItem, kinds, reg0.<none>);
}

