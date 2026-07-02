// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.elt.SelectedScienceRecipe extends ui.comp.Element {
  var tfDesc: ui.comp.FmtText;
  var itemInfoCont: h2d.Flow;
  var itemInfo: ui.comp.ItemInfo;
  static var ref: domkit.CompSelectedScienceRecipe;

  static function __constructor__(recipe: ui.win.elt.SelectedScienceRecipe, parent: other, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    var unlocks = null;
    var permit = null;
    var item = if (recipe.item == null) {
      null;
    } else {
      // getCache@17608
      getCache(recipe.item);
    };
    if (recipe.permit != null) {
      // getUnlocks@16552
      unlocks = getUnlocks(recipe.permit, null);
    } else {
      // get@532
      var inf = $Data.attribute.byId.get("Science");
      if (recipe.craft.props.scienceLevels.length <= recipe.level) {
      }
      var xp = if (recipe.craft.props.scienceLevels.array[recipe.level] != null) {
        recipe.craft.props.scienceLevels.array[recipe.level].xp;
      } else {
        null;
      };
      if (xp != null) {
        if (xp > 0) {
          // alloc_array@333
          new dynobj@10325()["name"] = inf.name;
          new dynobj@10325()["attr"] = inf.id;
          new dynobj@10325()["value"] = xp;
          if (inf.props.descModifier != null) {
          }
          new dynobj@10325()["desc"] = inf.props.desc;
          new dynobj@10325()["attr"] = new dynobj@10325();
          alloc_array([missing expr], 1)[0] = new dynobj@10325();
          // <none>@334
          unlocks = <none>(alloc_array([missing expr], 1));
        }
      }
    }
    this.tfDesc = null;
    this.itemInfoCont = null;
    this.itemInfo = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("selected-science-recipe", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("selected-science-recipe", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2 title_flow"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwindow"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = item;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-scene-viewer", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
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
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "tf-desc"});
    this.tfDesc = tmp.obj;
    // getDesc@6671
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gh3";
    new dynobj@10325()["id"] = "item-info-cont";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.itemInfoCont = tmp.obj;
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
    alloc_array([missing expr], 1)[0] = item;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-info", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "itemInfo"});
    this.itemInfo = tmp.obj;
    if (unlocks != null) {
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
    if (permit != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "permit"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // formatPermit@20772
      // set_text@8414
    }
    if (unlocks != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "unlocks gbiglist"});
      while (unlocks.length > 0) {
        if (unlocks.length <= 0) {
          var u = null;
        }
        u = unlocks.array[0];
        0++;
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = u;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("permit-unlock", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        tmp.obj.showTip = true;
      }
    }
    // hasClass@3791
  }
}

