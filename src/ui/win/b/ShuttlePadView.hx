// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.b.$RouteDestinationFilteredView extends hl.Class {
  var ref: domkit.CompRouteDestinationFilteredView;

  dynamic function getDestinationDisplayName(): <none> {
    // check@14
    var st = if (ent.b.$Station.check(d)) {
      d;
    } else {
      null;
    };
    if (st != null) {
      // getName@5656
      return st.getName();
    }
    // check@14
    var pad = if (ent.b.$ShuttlePad.check(d)) {
      d;
    } else {
      null;
    };
    // check@14
    if (ent.$SpaceBase.check(pad.parentState)) {
    }
    // getName@17154
    // __add__@21
    // __add__@21
    return null.getName() + " > " + pad.padName;
  }

  dynamic function getCategoryOrder(): Int {
    if (cat.id != null) {
      if (cat.id.length == 15) {
        // string_compare@2484
      }
    }
    if (string_compare(cat.id.bytes, "Destination_All", cat.id.length) != 0) {
      if (cat.id != null) {
        if (cat.id.length == 22) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(cat.id.bytes, "Destination_CorpoBases", cat.id.length) != 0) {
      if (cat.id != null) {
        if (cat.id.length == 20) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(cat.id.bytes, "Destination_OwnBases", cat.id.length) != 0) {
      if (cat.id != null) {
        if (cat.id.length == 20) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(cat.id.bytes, "Destination_Stations", cat.id.length) != 0) {
      return 0;
      return 0;
      return 2;
      return 1;
    }
    return 3;
  }

  dynamic function __constructor__(source: hl.types.ArrayObj, parent: ent.Building, _: h2d.Object) {
    this.source = source;
    // __constructor__@15518
    __constructor__(this, items, parent);
    // get@532
    // closure : <none>@26421
    if ((_: ent.Building) -> {
      return true;
    } == null) {
    } else {
      // closure : <none>@26422
    }
    // addCustomCategory@15484
    this.addCustomCategory($Data.icon.byId.get("Destination_All"), (_: ent.Building) -> {
      return true;
    }.<none>);
    // rebuild@15483
    this.rebuild();
  }
}

class ui.win.b.$SelectSpaceRouteDestinationDialog extends hl.Class {
  var ref: domkit.CompSelectSpaceRouteDestinationDialog;

  dynamic function __constructor__(shuttle: ent.b.BaseBuilding, _: st.ItemBase) {
    if (this.onSelectItem == null) {
      // closure : onSelectItem@26799
      this.onSelectItem = this.onSelectItem;
    }
    this.source = source;
    this.title = $Texts.logistics_select_destination;
    this.shuttle = shuttle;
    // __constructor__@10257
    __constructor__(this);
    // set_enableModal@10234
    // set_enableClose@10232
  }
}

class ui.win.b.$SpaceRouteListItem extends hl.Class {
  var ref: domkit.CompSpaceRouteListItem;

  dynamic function getRouteStateText(r: st.SpaceRoute): <none> {
    switch (r.state.constructorIndex) {
      case 0:
        return $Texts.logistics_inactive;
        return $Texts.logistics_returning;
        if (r.src != null) {
        }
        if (null == b) {
          return $Texts.logistics_outgoing;
        }
        return $Texts.logistics_incoming;
    }
    return null;
  }

  dynamic function __constructor__(route: ui.win.b.SpaceRouteListView, parent: st.SpaceRoute, _: h2d.Object) {
    this.listView = lv;
    // get_shuttlePad@26919
    // getSlotIndexForBuilding@26941
    this.slotIndex = route.getSlotIndexForBuilding(this.get_shuttlePad(), null);
    if (0 > this.slotIndex) {
      // thrown@23
      throw thrown("Invalid slot index")
    }
    // __constructor__@15474
    __constructor__(this, parent);
  }
}

class ui.win.b.$SpaceRouteListView extends hl.Class {
  var ref: domkit.CompSpaceRouteListView;

  dynamic function __constructor__(parent: ent.b.ShuttlePad, _: h2d.Object) {
    this.shuttlePad = sp;
    // __constructor__@15474
    __constructor__(this, parent);
  }
}

class ui.win.b.$ShuttlePadView extends hl.Class {
  var ref: domkit.CompShuttlePadView;

  dynamic function __constructor__(_: ent.b.ShuttlePad) {
    this.shuttlePad = sp;
    // __constructor__@26891
    __constructor__(this, sp);
  }
}

class ui.win.b.$SpaceRouteItemField extends hl.Class {
  var ref: domkit.CompSpaceRouteItemField;

  dynamic function __constructor__(parent: <none>, _: h2d.Object) {
    if (this.onOpen == null) {
      // closure : onOpen@27278
      this.onOpen = this.onOpen;
    }
    // __constructor__@8666
    __constructor__(this, parent);
    this.itemBtn = null;
    this.itemView = null;
    this.setCountBtn = null;
    this.itemNumber = null;
    this.weightLabel = null;
    this.remCountBtn = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("space-route-item-field", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("space-route-item-field", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "big";
    new dynobj@10325()["id"] = "itemBtn";
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.itemBtn = tmp.obj;
    // closure : <none>@27297
    tmp.obj.onClick = this.<none>;
    // closure : onClearItem@27279
    tmp.obj.onRightClick = this.onClearItem;
    // toItem@22681
    // alloc_array@333
    if (toItem("EmptySlot") == null) {
    } else {
      // getCache@17608
    }
    alloc_array([missing expr], 1)[0] = getCache(toItem("EmptySlot"));
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "itemView"});
    this.itemView = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = $Texts.logistics_set_max;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "setCountBtn"});
    this.setCountBtn = tmp.obj;
    // closure : onSetCountBtn@27282
    tmp.obj.onClick = this.onSetCountBtn;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("number", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "itemNumber"});
    this.itemNumber = tmp.obj;
    // closure : onNumberChange@27280
    tmp.obj.onChange = this.onNumberChange;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "weightLabel"});
    this.weightLabel = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "CancelIcon";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "remCountBtn"});
    this.remCountBtn = tmp.obj;
    // closure : onRemCountBtn@27283
    tmp.obj.onClick = this.onRemCountBtn;
    // set_countActive@27272
    // set_enable@8663
    // set_minValue@19671
  }

  dynamic function getItemWeight(num: Int): Float {
    if (iv.it != null) {
      // getKind@6667
      if (iv.it.getKind() != "EmptySlot") {
        // get_storage@6660
        var s = iv.it.get_storage();
        return s * num;
      }
    }
    return 0;
  }
}

class ui.win.b.$SpaceRouteConfigDialog extends hl.Class {
  var ref: domkit.CompSpaceRouteConfigDialog;

  dynamic function getItemCap(capSU: Float): other {
    if (it != null) {
      // get_storage@6660
      var s = it.get_storage();
      return capSU / s;
      return null;
    }
    return 0;
  }

  dynamic function __constructor__(slotIndex: ent.b.ShuttlePad, _: Int) {
    if (this.onConfigured == null) {
      // closure : onConfigured@27262
      this.onConfigured = this.onConfigured;
    }
    this.shuttlePad = b;
    this.slotIndex = slotIndex;
    // getRoute@27254
    var route = this.getRoute();
    switch (route.state.constructorIndex) {
      case 0:
      case 2:
      case 1:
        if (route.dst.building == this.shuttlePad) {
        }
    }
    this.selectedDestination = route.dst.building;
    // __constructor__@10257
    __constructor__(this);
    // set_enableModal@10234
    // set_enableClose@10232
  }
}

class ui.win.b.RouteDestinationFilteredView extends ui.comp.FilteredView {
  var source: ent.Building;
  static var ref: domkit.CompRouteDestinationFilteredView;

  static function getDestinationDisplayName(d: ent.Building): <none> {
    // check@14
    var st = if (ent.b.$Station.check(d)) {
      d;
    } else {
      null;
    };
    if (st != null) {
      // getName@5656
      return st.getName();
    }
    // check@14
    var pad = if (ent.b.$ShuttlePad.check(d)) {
      d;
    } else {
      null;
    };
    // check@14
    if (ent.$SpaceBase.check(pad.parentState)) {
    }
    // getName@17154
    // __add__@21
    // __add__@21
    return null.getName() + " > " + pad.padName;
  }

  static function getCategoryOrder(cat: other): Int {
    if (cat.id != null) {
      if (cat.id.length == 15) {
        // string_compare@2484
      }
    }
    if (string_compare(cat.id.bytes, "Destination_All", cat.id.length) != 0) {
      if (cat.id != null) {
        if (cat.id.length == 22) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(cat.id.bytes, "Destination_CorpoBases", cat.id.length) != 0) {
      if (cat.id != null) {
        if (cat.id.length == 20) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(cat.id.bytes, "Destination_OwnBases", cat.id.length) != 0) {
      if (cat.id != null) {
        if (cat.id.length == 20) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(cat.id.bytes, "Destination_Stations", cat.id.length) != 0) {
      return 0;
      return 0;
      return 2;
      return 1;
    }
    return 3;
  }

  static function __constructor__(items: ui.win.b.RouteDestinationFilteredView, source: hl.types.ArrayObj, parent: ent.Building, _: h2d.Object) {
    this.source = source;
    // __constructor__@15518
    __constructor__(this, items, parent);
    // get@532
    // closure : <none>@26421
    if ((_: ent.Building) -> {
      return true;
    } == null) {
    } else {
      // closure : <none>@26422
    }
    // addCustomCategory@15484
    this.addCustomCategory($Data.icon.byId.get("Destination_All"), (_: ent.Building) -> {
      return true;
    }.<none>);
    // rebuild@15483
    this.rebuild();
  }

  function buildItem(_: Dynamic): ui.comp.Element {
    var item = _tmp_item;
    var label = new ui.comp.FmtText@1123(null);
    // getDestinationDisplayName@26315
    // set_text@8414
    // addClass@3794
    label.dom.addClass("destination-name");
    var el = new ui.comp.Element@1100(null);
    // addChild@3103
    el.addChild(label);
    var etaLabel = new ui.comp.FmtText@1123(null);
    // addClass@3794
    etaLabel.dom.addClass("eta");
    // calcRouteDuration@17479
    var roundTripTime = 2 * calcRouteDuration(this.source, item);
    // formatTime@20759
    // set_text@8414
    // addChild@3103
    el.addChild(etaLabel);
    return el;
  }

  function buildFilterButton(_: Dynamic): ui.comp.Button {
    var cat = _tmp_cat;
    var tmp = null;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = cat.id;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // getCategoryName@26416
    // set_tipText@8648
    return tmp.obj;
  }

  function getCategory(_: Dynamic): Dynamic {
    var d = _tmp_d;
    // check@14
    var st = if (ent.b.$Station.check(d)) {
      d;
    } else {
      null;
    };
    if (st != null) {
      // get@532
      return $Data.icon.byId.get("Destination_Stations");
    }
    // check@14
    var bb = if (ent.b.$BaseBuilding.check(d)) {
      d;
    } else {
      null;
    };
    // check@14
    var sb = if (ent.$SpaceBase.check(bb.parentState)) {
      bb.parentState;
    } else {
      null;
    };
    // get_owner@17122
    // get_game@8357
    if (sb.get_owner() == this.get_game().me.selfCorpo) {
    }
    // get@532
    return $Data.icon.byId.get("Destination_CorpoBases");
  }

  function getCategoryName(_: Dynamic): <none> {
    var cat = _tmp_cat;
    return cat.text;
  }

  function getCategoryFilter(_: Dynamic): Function {
    var cat = _tmp_cat;
    // closure capture
    <construct0>().0 = cat;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@26423
    if ((item: other, _: ent.Building) -> {
      // getCategory@26415
      if (item.0.id == item.1.getCategory(reg1).id) {
      }
      return false;
    } == null) {
    } else {
      // closure : <none>@26422
    }
    return (item: other, _: ent.Building) -> {
      // getCategory@26415
      if (item.0.id == item.1.getCategory(reg1).id) {
      }
      return false;
    }.<none>;
  }

  function sortCategory(_tmp_b: Dynamic, _: Dynamic): Int {
    var a = _tmp_a;
    var b = _tmp_b;
    // getCategoryOrder@26411
    var ao = getCategoryOrder(a);
    // getCategoryOrder@26411
    var bo = getCategoryOrder(b);
    return ao - bo;
  }

  function init() {
    // init@15489
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("route-destination-filtered-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("route-destination-filtered-view", null);
    }
  }
}

class ui.win.b.SelectSpaceRouteDestinationDialog extends ui.Window {
  var title: <none>;
  var source: ent.b.BaseBuilding;
  var shuttle: st.ItemBase;
  static var ref: domkit.CompSelectSpaceRouteDestinationDialog;

  dynamic function onSelectItem(_: ent.Building) {}

  static function __constructor__(source: ui.win.b.SelectSpaceRouteDestinationDialog, shuttle: ent.b.BaseBuilding, _: st.ItemBase) {
    if (this.onSelectItem == null) {
      // closure : onSelectItem@26799
      this.onSelectItem = this.onSelectItem;
    }
    this.source = source;
    this.title = $Texts.logistics_select_destination;
    this.shuttle = shuttle;
    // __constructor__@10257
    __constructor__(this);
    // set_enableModal@10234
    // set_enableClose@10232
  }

  function init() {
    // init@10236
    reg1.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("select-space-route-destination-dialog", reg1, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("select-space-route-destination-dialog", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh1 gtitle"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // set_text@8414
    // get_game@8357
    var player = reg1.get_game().me;
    // alloc_array@333
    // <none>@334
    var bases = <none>(alloc_array([missing expr], 0));
    if (player.selfCorpo.ownedBases == null) {
    }
    while (player.selfCorpo.ownedBases.array.length > 0) {
      reg26++;
      if (player.selfCorpo.ownedBases.array.length <= 0) {
        var sb = null;
      }
      sb = player.selfCorpo.ownedBases.array.array[0];
      // push@64
    }
    if (player.nameRef.corpo != null) {
      if (player.nameRef.corpo.ownedBases == null) {
      }
      while (player.nameRef.corpo.ownedBases.array.length > 0) {
        reg26++;
        if (player.nameRef.corpo.ownedBases.array.length <= 0) {
          sb = null;
        }
        sb = player.nameRef.corpo.ownedBases.array.array[0];
        // indexOf@75
        if (0 > bases.indexOf(sb, null)) {
          // push@64
        }
      }
    }
    // alloc_array@333
    // <none>@334
    var items = <none>(alloc_array([missing expr], 0));
    while (bases.length > 0) {
      if (bases.length <= 0) {
        var b = null;
      }
      b = bases.array[0];
      0++;
      // check@14
      if (ent.$SpaceBase.check(this.source.parentState)) {
      }
      if (b != null) {
        if (b.buildings == null) {
        }
        while (b.buildings.array.length > 0) {
          reg27++;
          if (b.buildings.array.length <= 0) {
            var bb = null;
          }
          bb = b.buildings.array.array[0];
          // check@14
          if (ent.b.$ShuttlePad.check(bb)) {
            var pad = bb;
          }
          pad = null;
          if (pad != null) {
            // push@64
          }
        }
      }
    }
    // getKnownStations@11314
    while (player.progress.getKnownStations().length > 0) {
      if (player.progress.getKnownStations().length <= 0) {
        var st = null;
      }
      st = player.progress.getKnownStations().array[0];
      0++;
      // indexOf@75
      if (0 > items.indexOf(st, null)) {
        // push@64
      }
    }
    var list = new ui.win.b.RouteDestinationFilteredView@18189(items, this.source, null);
    // set_selectable@15477
    // closure : <none>@26801
    if (this.<none> == null) {
    } else {
      // closure : <none>@26802
    }
    list.onSelect = this.<none>.<none>;
    var maxDistanceNP = this.shuttle.<field9>("ShuttleRange", null, null);
    // closure capture
    <construct0>().0 = player;
    // closure capture
    <construct0>().1 = this;
    // closure capture
    <construct0>().2 = maxDistanceNP;
    // closure : <none>@26803
    if ((b: other, _: ent.Building) -> {
      // get_system@5483
      // get_system@5483
      if (reg1.get_system() != b.1.source.get_system()) {
        // get_system@5483
        // get_system@5483
        // rawDistance@5420
        return $Texts.logistics_target_too_far;
      }
      // check@14
      var st = if (ent.b.$Station.check(reg1)) {
        reg1;
      } else {
        null;
      };
      if (st != null) {
        if (b.0.nameRef.corpo != null) {
          // getStorage@6714
        }
        if (null == null) {
        }
      }
      if (false) {
        var hasStorage = false;
        while (st.soInf.props.floors.length > 0) {
          reg24++;
          if (st.soInf.props.floors.length <= 0) {
            var f = null;
          }
          f = st.soInf.props.floors.array[0];
          // get_instance@781
          if (get_instance(f).props.flags && 1 << 6 != 0) {
            hasStorage = true;
            break;
          }
        }
        if (!hasStorage) {
          return $Texts.logistics_station_no_storage_possible;
        }
        return $Texts.logistics_station_no_storage;
      }
      return null;
    } == null) {
    } else {
      // closure : <none>@26804
    }
    // addDisableFilter@15513
    list.addDisableFilter((b: other, _: ent.Building) -> {
      // get_system@5483
      // get_system@5483
      if (reg1.get_system() != b.1.source.get_system()) {
        // get_system@5483
        // get_system@5483
        // rawDistance@5420
        return $Texts.logistics_target_too_far;
      }
      // check@14
      var st = if (ent.b.$Station.check(reg1)) {
        reg1;
      } else {
        null;
      };
      if (st != null) {
        if (b.0.nameRef.corpo != null) {
          // getStorage@6714
        }
        if (null == null) {
        }
      }
      if (false) {
        var hasStorage = false;
        while (st.soInf.props.floors.length > 0) {
          reg24++;
          if (st.soInf.props.floors.length <= 0) {
            var f = null;
          }
          f = st.soInf.props.floors.array[0];
          // get_instance@781
          if (get_instance(f).props.flags && 1 << 6 != 0) {
            hasStorage = true;
            break;
          }
        }
        if (!hasStorage) {
          return $Texts.logistics_station_no_storage_possible;
        }
        return $Texts.logistics_station_no_storage;
      }
      return null;
    }.<none>);
    // rebuild@15483
    list.rebuild();
    this.dom.contentRoot.x(list);
  }
}

class ui.win.b.ShuttlePadView extends ui.win.b.WarehouseView {
  var shuttlePad: ent.b.ShuttlePad;
  var shuttlesSubtitleCont: h2d.Flow;
  var shuttlesCapacityInfo: ui.comp.FmtText;
  var shuttlesCont: h2d.Flow;
  var routeListView: ui.win.b.SpaceRouteListView;
  static var ref: domkit.CompShuttlePadView;

  static function __constructor__(sp: ui.win.b.ShuttlePadView, _: ent.b.ShuttlePad) {
    this.shuttlePad = sp;
    // __constructor__@26891
    __constructor__(this, sp);
  }

  function init() {
    // init@26894
    this.init();
    this.shuttlesSubtitleCont = null;
    this.shuttlesCapacityInfo = null;
    this.shuttlesCont = null;
    this.routeListView = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("shuttle-pad-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("shuttle-pad-view", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gh2";
    new dynobj@10325()["id"] = "shuttlesSubtitleCont";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.shuttlesSubtitleCont = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // htmlEscape@16268
    // set_text@8414
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "RenameShuttlePad";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // closure : <none>@26981
    tmp.obj.onClick = this.<none>;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "shuttles-capacity-info";
    new dynobj@10325()["id"] = "shuttles-capacity-info";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.shuttlesCapacityInfo = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "shuttles";
    new dynobj@10325()["id"] = "shuttlesCont";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.shuttlesCont = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = this.shuttlePad;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("space-route-list-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "routeListView"});
    this.routeListView = tmp.obj;
    this.shuttlesCont.parent.y(this.shuttlesCont, 0);
    this.shuttlesSubtitleCont.parent.y(this.shuttlesSubtitleCont, 0);
    // updateShuttlesCapacity@26911
    this.updateShuttlesCapacity();
  }

  function regularUpdate(_: Float) {
    // regularUpdate@26895
    this.regularUpdate(dt);
    // updateShuttlesCapacity@26911
    this.updateShuttlesCapacity();
    // update@26914
    this.routeListView.update();
  }

  function updateShuttlesCapacity() {
    // getMaxSlots@26347
    var slotCount = this.shuttlePad.getMaxSlots();
    // check@14
    if (ent.$SpaceBase.check(this.shuttlePad.parentState)) {
    }
    // getAvailableSlotCount@17437
    var usedSlots = slotCount - null.spaceRoutes.getAvailableSlotCount(this.shuttlePad);
    // itos@24
    // __alloc__@16
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // set_text@8414
  }

  function onOpenEditName() {
    // get_game@8357
    // closure : <none>@26982
    // closure : <none>@26984
    // ask@13691
    ask(this.get_game().ui, "RenameShuttlePadDlg", this.<none>, null, this.<none>, null);
  }
}

class ui.win.b.SpaceRouteListView extends ui.comp.DynElement {
  var shuttlePad: ent.b.ShuttlePad;
  var routeListItems: hl.types.ArrayObj;
  var addShuttleBtn: ui.comp.Button;
  static var ref: domkit.CompSpaceRouteListView;

  static function __constructor__(sp: ui.win.b.SpaceRouteListView, parent: ent.b.ShuttlePad, _: h2d.Object) {
    this.shuttlePad = sp;
    // __constructor__@15474
    __constructor__(this, parent);
  }

  function init() {
    // init@15471
    this.init();
    // getMaxSlots@26347
    var slotCount = this.shuttlePad.getMaxSlots();
    // check@14
    if (ent.$SpaceBase.check(this.shuttlePad.parentState)) {
    }
    // getAvailableSlotCount@17437
    var usedSlots = slotCount - null.spaceRoutes.getAvailableSlotCount(this.shuttlePad);
    var hasFreeSlot = if (slotCount > usedSlots) {
      true;
    } else {
      false;
    };
    // check@14
    if (ent.$SpaceBase.check(this.shuttlePad.parentState)) {
    }
    // getRoutesWithBuilding@17432
    var routes = null.spaceRoutes.getRoutesWithBuilding(this.shuttlePad, true);
    // alloc_array@333
    // <none>@334
    this.routeListItems = <none>(alloc_array([missing expr], 0));
    this.addShuttleBtn = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("space-route-list-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("space-route-list-view", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
    while (routes.length > 0) {
      if (routes.length <= 0) {
        var r = null;
      }
      r = routes.array[0];
      0++;
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = this;
      alloc_array([missing expr], 2)[1] = r;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("space-route-list-item", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "routeListItems"});
      // push@64
    }
    if (hasFreeSlot) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "AddSpaceRoute";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "addShuttleBtn"});
      this.addShuttleBtn = tmp.obj;
      // closure : onAddShuttle@26915
      tmp.obj.onClick = this.onAddShuttle;
    }
  }

  function update() {
    while (this.routeListItems.length > 0) {
      if (this.routeListItems.length <= 0) {
        var r = null;
      }
      r = this.routeListItems.array[0];
      0++;
      // update@26921
      r.update();
    }
    if (this.addShuttleBtn != null) {
      // getDistinctShuttlesInPlayerStorage@26916
      // isEmpty@21686
      if (isEmpty(this.getDistinctShuttlesInPlayerStorage()) == false) {
      }
      // set_enable@8663
      if (!this.addShuttleBtn.enable) {
        // set_tipText@8648
      } else {
        // set_tipText@8648
      }
    }
  }

  function onAddShuttle() {
    // closure : <none>@27307
    var addShuttle = this.<none>;
    // getDistinctShuttlesInPlayerStorage@26916
    var shuttles = this.getDistinctShuttlesInPlayerStorage();
    // getDistinctCount@21678
    if (getDistinctCount(shuttles) == 1) {
      if (shuttles.length <= 0) {
      }
      addShuttle(shuttles.array[0].it);
    } else {
      // closure : <none>@27309
      new dynobj@10325()["filter"] = (item: st.ItemBase) -> {
        // isType@6650
        return item.isType("Shuttle");
      };
    }
  }

  function getDistinctShuttlesInPlayerStorage(): hl.types.ArrayObj {
    // get_game@8357
    var storage = this.get_game().me.storage;
    var s = _hx_new();
    var row = new haxe.iterators.ArrayIterator@8845([missing expr]);
    while (row.hasNext()) {
      row = row.next();
      // isType@6650
      if (row.it.isType("Shuttle")) {
        if (row.count > 0) {
          // add@20254
          add(s, row.it, row.count);
        }
      }
    }
    return s;
  }
}

class ui.win.b.SpaceRouteConfigDialog extends ui.Window {
  var shuttlePad: ent.b.ShuttlePad;
  var slotIndex: Int;
  var selectedDestination: ent.Building;
  var lastPolledDestination: ent.Building;
  var lastPolledState: other;
  var winTitle: ui.comp.FmtText;
  var dstIcon: ui.comp.Icon;
  var dstBtn: ui.comp.Button;
  var statusRow: h2d.Flow;
  var statusLabel: ui.comp.FmtText;
  var progressBar: ui.comp.ProgressBar;
  var etaLabel: ui.comp.FmtText;
  var exportField: ui.win.b.SpaceRouteItemField;
  var importField: ui.win.b.SpaceRouteItemField;
  var cargoCapacity: ui.comp.FmtText;
  var storageComp: ui.comp.Storage;
  var buttons: h2d.Flow;
  var okBtn: ui.comp.Button;
  var sendBtn: ui.comp.Button;
  var returnBtn: ui.comp.Button;
  var abandonBtn: ui.comp.Button;
  static var ref: domkit.CompSpaceRouteConfigDialog;

  dynamic function onConfigured() {}

  static function getItemCap(it: st.ItemBase, capSU: Float): other {
    if (it != null) {
      // get_storage@6660
      var s = it.get_storage();
      return capSU / s;
      return null;
    }
    return 0;
  }

  static function __constructor__(b: ui.win.b.SpaceRouteConfigDialog, slotIndex: ent.b.ShuttlePad, _: Int) {
    if (this.onConfigured == null) {
      // closure : onConfigured@27262
      this.onConfigured = this.onConfigured;
    }
    this.shuttlePad = b;
    this.slotIndex = slotIndex;
    // getRoute@27254
    var route = this.getRoute();
    switch (route.state.constructorIndex) {
      case 0:
      case 2:
      case 1:
        if (route.dst.building == this.shuttlePad) {
        }
    }
    this.selectedDestination = route.dst.building;
    // __constructor__@10257
    __constructor__(this);
    // set_enableModal@10234
    // set_enableClose@10232
  }

  function updateDstButtonText() {
    if (this.selectedDestination != null) {
      // getDestinationDisplayName@26315
    }
    // set_text@10293
  }

  function init() {
    // init@10236
    this.init();
    // getRoute@27254
    var route = this.getRoute();
    // getShuttleCapacity@26940
    var capacitySU = route.getShuttleCapacity();
    var storage = new st.Temporary@12344(Value(capacitySU), null);
    if (storage == null) {
    } else {
      if (storage. == null) {
        storage. = storage;
      }
    }
    // storeAll@22109
    // check@14
    if (ent.$SpaceBase.check(this.shuttlePad.parentState)) {
    }
    // getName@17154
    var localBaseName = null.getName();
    var okIcon = if (route.state == [unknown enum variant]) {
      "Logistics_CreateRoute";
    } else {
      "Logistics_ModifyRoute";
    };
    if (route.state == [unknown enum variant]) {
      // isEmpty@21686
    }
    var showStorage = if (isEmpty(route.cargo)) {
      false;
    } else {
      true;
    };
    this.winTitle = null;
    this.dstIcon = null;
    this.dstBtn = null;
    this.statusRow = null;
    this.statusLabel = null;
    this.progressBar = null;
    this.etaLabel = null;
    this.exportField = null;
    this.importField = null;
    this.cargoCapacity = null;
    this.storageComp = null;
    this.buttons = null;
    this.okBtn = null;
    this.sendBtn = null;
    this.returnBtn = null;
    this.abandonBtn = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("space-route-config-dialog", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("space-route-config-dialog", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh1 gtitle"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "title";
    new dynobj@10325()["id"] = "winTitle";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.winTitle = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "row"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "CorpoTransfer";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "dstIcon"});
    this.dstIcon = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = $Texts.logistics_select_destination;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "dstBtn"});
    this.dstBtn = tmp.obj;
    // closure : onOpenDestinationSelector@27261
    tmp.obj.onClick = this.onOpenDestinationSelector;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "row";
    new dynobj@10325()["id"] = "statusRow";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.statusRow = tmp.obj;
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
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "statusLabel"});
    this.statusLabel = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = [unknown enum variant];
    alloc_array([missing expr], 3)[1] = 0;
    alloc_array([missing expr], 3)[2] = 1;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("progress-bar", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), {id: "progressBar"});
    this.progressBar = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "etaLabel"});
    this.etaLabel = tmp.obj;
    // alloc_array@333
    // __add__@21
    alloc_array([missing expr], 1)[0] = $Texts.logistics_export + ": ";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("space-route-item-field", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "exportField"});
    this.exportField = tmp.obj;
    // closure : onOpenExport@27263
    tmp.obj.onOpen = this.onOpenExport;
    // alloc_array@333
    // __add__@21
    alloc_array([missing expr], 1)[0] = $Texts.logistics_import + ": ";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("space-route-item-field", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "importField"});
    this.importField = tmp.obj;
    // closure : onOpenImport@27264
    tmp.obj.onOpen = this.onOpenImport;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "row"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = route.shuttle;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "cargo-capacity"});
    this.cargoCapacity = tmp.obj;
    if (showStorage) {
      // alloc_array@333
      if (storage == null) {
      } else {
        if (storage. == null) {
          storage. = storage;
        }
      }
      alloc_array([missing expr], 1)[0] = storage;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("storage", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "storageComp"});
      this.storageComp = tmp.obj;
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "buttons"});
    this.buttons = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = okIcon;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "okBtn"});
    this.okBtn = tmp.obj;
    // closure : onOK@27255
    tmp.obj.onClick = this.onOK;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Logistics_RoundWayTrip";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "sendBtn"});
    this.sendBtn = tmp.obj;
    // closure : onSend@27256
    tmp.obj.onClick = this.onSend;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Logistics_ReturnHere";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "returnBtn"});
    this.returnBtn = tmp.obj;
    // closure : onReturn@27257
    tmp.obj.onClick = this.onReturn;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Logistics_AbandonShuttle";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "abandonBtn"});
    this.abandonBtn = tmp.obj;
    // closure : onAbandon@27266
    tmp.obj.onClick = this.onAbandon;
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = $Texts.ui_cancel;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    // closure : onCancel@27260
    tmp.obj.onClick = this.onCancel;
    // updateWindowTitle@27249
    this.updateWindowTitle(route);
    // updateDstButtonText@27247
    this.updateDstButtonText();
    if (route.state == [unknown enum variant]) {
    }
    // set_enable@8663
    if (route.state != [unknown enum variant]) {
    }
    // set_visible@3102
    // set_visible@3102
    this.dstIcon.tipType = [unknown enum variant];
    if (route.state != [unknown enum variant]) {
    }
    // getRouteStateText@26924
    // set_text@8414
    // updateEta@27251
    this.updateEta(route);
    if (route.state != [unknown enum variant]) {
    }
    // set_visible@3102
    if (route.state != [unknown enum variant]) {
    }
    // set_visible@3102
    var src = if (route.dst.building == this.shuttlePad) {
      route.dst;
    } else {
      route.src;
    };
    var dst = if (route.dst.building == this.shuttlePad) {
      route.src;
    } else {
      route.dst;
    };
    if (src != null) {
    }
    // set_item@27268
    if (src != null) {
    }
    // set_count@27270
    if (src != null) {
    }
    if (null != null) {
    }
    if (0 <= null) {
    }
    // set_countActive@27272
    if (dst != null) {
    }
    // set_item@27268
    if (dst != null) {
    }
    // set_count@27270
    if (dst != null) {
    }
    if (null != null) {
    }
    if (0 <= null) {
    }
    // set_countActive@27272
    if (route.state != [unknown enum variant]) {
    }
    // set_enabled@27276
    // updateImportExportCaps@27250
    this.updateImportExportCaps(route);
    if (showStorage) {
      // getWeight@21680
      // ftos@618
      // __alloc__@16
      // __add__@21
      // ftos@618
      // __alloc__@16
      // __add__@21
      // __add__@21
    } else {
      // ftos@618
      // __alloc__@16
      // __add__@21
    }
    // set_text@8414
    // updateButtons@27253
    this.updateButtons(route);
    this.lastPolledDestination = route.dst.building;
  }

  function updateWindowTitle(_: st.SpaceRoute) {
    switch (route.state.constructorIndex) {
      case 0:
      case 2:
      case 1:
    }
    // set_text@8414
  }

  function updateImportExportCaps(_: st.SpaceRoute) {
    // getShuttleCapacity@26940
    var capacitySU = route.getShuttleCapacity();
    // get_item@27267
    // getItemCap@27245
    // set_max@27274
    // get_item@27267
    // getItemCap@27245
    // set_max@27274
  }

  function updateEta(_: st.SpaceRoute) {
    // get_game@8357
    var now = this.get_game().state.time;
    switch (route.state.constructorIndex) {
      case 0:
        // set_text@8414
      case 2:
        // getSingleTripRemainingTime@26934
        var t = route.getSingleTripRemainingTime(now);
        // formatTime@20759
        // set_text@8414
      case 1:
        // getRoundTripProgressTime@26936
        t = route.getRoundTripProgressTime(now, this.shuttlePad);
        // getSingleTripTime@26932
        var d = 2 * route.getSingleTripTime();
        // formatTime@20759
        // __add__@21
        // formatTime@20759
        // __add__@21
        // set_text@8414
    }
    switch (route.state.constructorIndex) {
      case 0:
        // set_visible@3102
      case 1:
        // set_visible@3102
        // getRoundTripProgress@26938
        // set_value@8689
    }
  }

  function regularUpdate(_: Float) {
    // getRoute@27254
    var route = this.getRoute();
    var polledDst = route.dst.building;
    if (polledDst == this.lastPolledDestination) {
    }
    if (this.lastPolledState != route.state) {
      this.lastPolledDestination = polledDst;
      this.lastPolledState = route.state;
      // rebuild@10243
      this.rebuild();
    } else {
      // getRouteStateText@26924
      // set_text@8414
      // updateEta@27251
      this.updateEta(route);
    }
  }

  function updateButtons(_: st.SpaceRoute) {
    switch (route.state.constructorIndex) {
      case 0:
        // check@14
        if (ent.$SpaceBase.check(this.shuttlePad.parentState)) {
        }
        // get_item@27267
        // get_item@27267
        // checkRoute@17442
        var okRes = checkRoute(null.spaceRoutes, this.shuttlePad, this.slotIndex, this.selectedDestination, this.importField.get_item(), this.exportField.get_item(), 0);
        // set_visible@3102
        if (okRes == null) {
        }
        // set_enable@8663
        // set_tipText@8648
        // check@14
        if (ent.$SpaceBase.check(this.shuttlePad.parentState)) {
        }
        // get_item@27267
        // get_item@27267
        // checkRoute@17442
        var sendRes = checkRoute(null.spaceRoutes, this.shuttlePad, this.slotIndex, this.selectedDestination, this.importField.get_item(), this.exportField.get_item(), 2);
        // set_visible@3102
        if (sendRes == null) {
        }
        // set_enable@8663
        // set_tipText@8648
        // set_visible@3102
        // set_visible@3102
      case 2:
        // set_visible@3102
        // set_visible@3102
        // set_visible@3102
        // set_visible@3102
      case 1:
        // check@14
        if (ent.$SpaceBase.check(this.shuttlePad.parentState)) {
        }
        // get_item@27267
        // get_item@27267
        // checkRoute@17442
        okRes = checkRoute(null.spaceRoutes, this.shuttlePad, this.slotIndex, this.selectedDestination, this.importField.get_item(), this.exportField.get_item(), 0);
        // set_visible@3102
        if (okRes == null) {
        }
        // set_enable@8663
        // set_text@10293
        // set_tipText@8648
        // set_visible@3102
        // set_visible@3102
        // set_visible@3102
    }
  }

  function getRoute(): st.SpaceRoute {
    // check@14
    if (ent.$SpaceBase.check(this.shuttlePad.parentState)) {
    }
    // getRouteFromSlot@17434
    return null.spaceRoutes.getRouteFromSlot(this.shuttlePad, this.slotIndex);
  }

  function onOK() {
    // getRoute@27254
    var route = this.getRoute();
    switch (route.state.constructorIndex) {
      case 0:
        // configureInactive@27258
        this.configureInactive(false);
      case 2:
      case 1:
        // configureActive@27259
        this.configureActive(false);
    }
  }

  function onSend() {
    // getRoute@27254
    var route = this.getRoute();
    switch (route.state.constructorIndex) {
      case 0:
        // configureInactive@27258
        this.configureInactive(true);
      case 1:
    }
  }

  function onReturn() {
    // check@14
    if (ent.$SpaceBase.check(this.shuttlePad.parentState)) {
    }
    // closure : <none>@27288
    // cancelRoute@17470
    cancelRoute(null.spaceRoutes, this.shuttlePad, this.slotIndex, null, this.<none>);
  }

  function configureInactive(_: Bool) {
    // check@14
    if (ent.$SpaceBase.check(this.shuttlePad.parentState)) {
    }
    // get_item@27267
    // get_countActive@27271
    if (this.exportField.get_countActive()) {
      // get_count@27269
    }
    // get_item@27267
    // get_countActive@27271
    if (this.importField.get_countActive()) {
      // get_count@27269
    }
    if (oneRoundTrip) {
    }
    // closure : <none>@27289
    // configureInactiveRoute@17468
    configureInactiveRoute(null.spaceRoutes, this.shuttlePad, this.slotIndex, this.selectedDestination, 0, this.exportField.get_item(), -1, this.importField.get_item(), -1, this.<none>);
    if (this.parent != null) {
      this.parent.visible(this);
    }
  }

  function configureActive(_: Bool) {
    // check@14
    if (ent.$SpaceBase.check(this.shuttlePad.parentState)) {
    }
    // get_item@27267
    // get_countActive@27271
    if (this.exportField.get_countActive()) {
      // get_count@27269
    }
    // get_item@27267
    // get_countActive@27271
    if (this.importField.get_countActive()) {
      // get_count@27269
    }
    // closure : <none>@27290
    // configureActiveRoute@17469
    configureActiveRoute(null.spaceRoutes, this.shuttlePad, this.slotIndex, oneWay, this.exportField.get_item(), -1, this.importField.get_item(), -1, this.<none>);
    if (this.parent != null) {
      this.parent.visible(this);
    }
  }

  function onCancel() {
    if (this.parent != null) {
      this.parent.visible(this);
    }
  }

  function onOpenDestinationSelector() {
    // getRoute@27254
    var route = this.getRoute();
    var win = new ui.win.b.SelectSpaceRouteDestinationDialog@18827(this.shuttlePad, route.shuttle);
    // closure : <none>@27291
    win.onSelectItem = this.<none>;
  }

  function onOpenExport() {
    // openItem@27265
    this.openItem($Texts.logistics_select_item_to_export, this.exportField);
  }

  function onOpenImport() {
    // openItem@27265
    this.openItem($Texts.logistics_select_item_to_import, this.importField);
  }

  function openItem(itemField: <none>, _: ui.win.b.SpaceRouteItemField) {
    // get_game@8357
    // check@14
    if (ent.$SpaceBase.check(this.shuttlePad.parentState)) {
    }
    // closure capture
    <construct0>().0 = itemField;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@27293
    // openSelectItemFilterDialog@27292
  }

  function onAbandon() {
    // check@14
    if (ent.$SpaceBase.check(this.shuttlePad.parentState)) {
    }
    // closure : <none>@27294
    // rpcRemoveRoute@17471
    null.spaceRoutes.rpcRemoveRoute(this.shuttlePad, this.slotIndex, this.<none>);
  }
}

class ui.win.b.SpaceRouteItemField extends ui.comp.Element {
  var itemBtn: ui.comp.Button;
  var itemView: ui.comp.ItemView;
  var setCountBtn: ui.comp.Button;
  var itemNumber: ui.comp.Number;
  var weightLabel: ui.comp.FmtText;
  var remCountBtn: ui.comp.Button;
  static var ref: domkit.CompSpaceRouteItemField;

  dynamic function onOpen() {}

  static function __constructor__(label: ui.win.b.SpaceRouteItemField, parent: <none>, _: h2d.Object) {
    if (this.onOpen == null) {
      // closure : onOpen@27278
      this.onOpen = this.onOpen;
    }
    // __constructor__@8666
    __constructor__(this, parent);
    this.itemBtn = null;
    this.itemView = null;
    this.setCountBtn = null;
    this.itemNumber = null;
    this.weightLabel = null;
    this.remCountBtn = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("space-route-item-field", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("space-route-item-field", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "big";
    new dynobj@10325()["id"] = "itemBtn";
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.itemBtn = tmp.obj;
    // closure : <none>@27297
    tmp.obj.onClick = this.<none>;
    // closure : onClearItem@27279
    tmp.obj.onRightClick = this.onClearItem;
    // toItem@22681
    // alloc_array@333
    if (toItem("EmptySlot") == null) {
    } else {
      // getCache@17608
    }
    alloc_array([missing expr], 1)[0] = getCache(toItem("EmptySlot"));
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "itemView"});
    this.itemView = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = $Texts.logistics_set_max;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "setCountBtn"});
    this.setCountBtn = tmp.obj;
    // closure : onSetCountBtn@27282
    tmp.obj.onClick = this.onSetCountBtn;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("number", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "itemNumber"});
    this.itemNumber = tmp.obj;
    // closure : onNumberChange@27280
    tmp.obj.onChange = this.onNumberChange;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "weightLabel"});
    this.weightLabel = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "CancelIcon";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "remCountBtn"});
    this.remCountBtn = tmp.obj;
    // closure : onRemCountBtn@27283
    tmp.obj.onClick = this.onRemCountBtn;
    // set_countActive@27272
    // set_enable@8663
    // set_minValue@19671
  }

  static function getItemWeight(iv: ui.comp.ItemView, num: Int): Float {
    if (iv.it != null) {
      // getKind@6667
      if (iv.it.getKind() != "EmptySlot") {
        // get_storage@6660
        var s = iv.it.get_storage();
        return s * num;
      }
    }
    return 0;
  }

  function get_item(): st.ItemBase {
    // getKind@6667
    if (this.itemView.it.getKind() == "EmptySlot") {
      return null;
    }
    return this.itemView.it;
  }

  function set_item(_: st.ItemBase): st.ItemBase {
    if (it != null) {
    } else {
      if ("EmptySlot" == null) {
      } else {
        // getCache@17608
      }
    }
    // set_it@15885
    // updateWeight@27281
    this.updateWeight();
    // updateCountEnable@27277
    this.updateCountEnable();
    return reg4;
  }

  function get_count(): Int {
    return this.itemNumber.value;
  }

  function set_count(_: Int): Int {
    // set_value@19660
    // updateWeight@27281
    this.updateWeight();
    return i;
  }

  function get_countActive(): Bool {
    return this.itemNumber.visible;
  }

  function set_countActive(_: Bool): Bool {
    // set_visible@3102
    // set_visible@3102
    // set_visible@3102
    // set_visible@3102
    return b;
  }

  function get_max(): Int {
    return this.itemNumber.maxValue;
  }

  function set_max(_: Int): Int {
    // set_maxValue@19670
    return i;
  }

  function get_enabled(): Bool {
    return this.itemBtn.enable;
  }

  function set_enabled(_: Bool): Bool {
    // set_enable@8663
    // updateCountEnable@27277
    this.updateCountEnable();
    return e;
  }

  function updateCountEnable() {
    // get_item@27267
    if (this.get_item() != null) {
    }
    var e = if (this.itemBtn.enable) {
      true;
    } else {
      false;
    };
    // set_enable@19655
    // set_enable@8663
    // set_enable@8663
  }

  function onClearItem() {
    // set_item@27268
    // set_countActive@27272
  }

  function onNumberChange() {
    // updateWeight@27281
    this.updateWeight();
  }

  function updateWeight() {
    // getItemWeight@27284
    // ftos@618
    // __alloc__@16
    // __add__@21
    // set_text@8414
  }

  function onSetCountBtn() {
    // set_countActive@27272
  }

  function onRemCountBtn() {
    // set_countActive@27272
  }
}

class ui.win.b.SpaceRouteListItem extends ui.comp.DynElement {
  var listView: ui.win.b.SpaceRouteListView;
  var slotIndex: Int;
  var lastPolledDestination: ent.Building;
  var lastPolledState: other;
  var titleLabel: ui.comp.FmtText;
  var removeBtn: ui.comp.Button;
  var exportIcon: ui.comp.Icon;
  var exportLabel: ui.comp.FmtText;
  var exportItemView: ui.comp.ItemIcon;
  var importIcon: ui.comp.Icon;
  var importLabel: ui.comp.FmtText;
  var importItemView: ui.comp.ItemIcon;
  var etaLabel: ui.comp.FmtText;
  var capacityLabel: ui.comp.FmtText;
  static var ref: domkit.CompSpaceRouteListItem;

  static function getRouteStateText(b: ent.Building, r: st.SpaceRoute): <none> {
    switch (r.state.constructorIndex) {
      case 0:
        return $Texts.logistics_inactive;
        return $Texts.logistics_returning;
        if (r.src != null) {
        }
        if (null == b) {
          return $Texts.logistics_outgoing;
        }
        return $Texts.logistics_incoming;
    }
    return null;
  }

  static function __constructor__(lv: ui.win.b.SpaceRouteListItem, route: ui.win.b.SpaceRouteListView, parent: st.SpaceRoute, _: h2d.Object) {
    this.listView = lv;
    // get_shuttlePad@26919
    // getSlotIndexForBuilding@26941
    this.slotIndex = route.getSlotIndexForBuilding(this.get_shuttlePad(), null);
    if (0 > this.slotIndex) {
      // thrown@23
      throw thrown("Invalid slot index")
    }
    // __constructor__@15474
    __constructor__(this, parent);
  }

  function init() {
    // getRoute@26920
    var route = this.getRoute();
    // getTitle@26918
    var title = this.getTitle(route);
    var inFlight = if (route.state != [unknown enum variant]) {
      true;
    } else {
      false;
    };
    // get_shuttlePad@26919
    var src = if (route.dst.building == this.get_shuttlePad()) {
      route.dst;
    } else {
      route.src;
    };
    // get_shuttlePad@26919
    var dst = if (route.dst.building == this.get_shuttlePad()) {
      route.src;
    } else {
      route.dst;
    };
    var exportItem = if (src != null) {
      src.exportItem;
    } else {
      null;
    };
    if (src != null) {
    }
    var exportAmount = null;
    var exportText = if (exportAmount > 0) {
      // itos@24
      // __alloc__@16
      // __add__@21
      "" + exportAmount;
    } else {
      if (reg16 == 0) {
        $Texts.logistics_no_export;
      } else {
        "";
      };
    };
    var importItem = if (dst != null) {
      dst.exportItem;
    } else {
      null;
    };
    if (dst != null) {
    }
    var importAmount = null;
    var importText = if (importAmount > 0) {
      // itos@24
      // __alloc__@16
      // __add__@21
      "" + importAmount;
    } else {
      if (reg17 == 0) {
        $Texts.logistics_no_import;
      } else {
        "";
      };
    };
    // getWeight@21680
    // ftos@618
    // __alloc__@16
    // __add__@21
    // getShuttleCapacity@26940
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    var capacityText = __alloc__(ftos(getWeight(route.cargo, null), reg17), reg17) + " / " + __alloc__(ftos(route.getShuttleCapacity(), reg17), reg17) + " su";
    this.titleLabel = null;
    this.removeBtn = null;
    this.exportIcon = null;
    this.exportLabel = null;
    this.exportItemView = null;
    this.importIcon = null;
    this.importLabel = null;
    this.importItemView = null;
    this.etaLabel = null;
    this.capacityLabel = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("space-route-list-item", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("space-route-list-item", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "row"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "titleLabel"});
    this.titleLabel = tmp.obj;
    // set_text@8414
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Edit";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {class: "edit-button"});
    // closure : <none>@27300
    tmp.obj.onClick = this.<none>;
    if (!inFlight) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "CancelIcon";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "removeBtn"});
      this.removeBtn = tmp.obj;
      // closure : <none>@27301
      tmp.obj.onClick = this.<none>;
    }
    if (inFlight) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "row"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "resources-group"});
      if (exportItem != null) {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = "Take";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "exportIcon"});
        this.exportIcon = tmp.obj;
      }
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "exportLabel"});
      this.exportLabel = tmp.obj;
      // set_text@8414
      if (exportItem != null) {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = exportItem;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("item-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "exportItemView"});
        this.exportItemView = tmp.obj;
      }
      if (exportItem != null) {
      }
      if (importItem == null) {
      }
      if (exportItem == null) {
        if (importItem == null) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
        }
      }
      if (importItem != null) {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = "Store";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "importIcon"});
        this.importIcon = tmp.obj;
      }
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "importLabel"});
      this.importLabel = tmp.obj;
      // set_text@8414
      if (importItem != null) {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = importItem;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("item-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "importItemView"});
        this.importItemView = tmp.obj;
      }
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "etaLabel"});
      this.etaLabel = tmp.obj;
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "row"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = route.shuttle;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "capacityLabel"});
    this.capacityLabel = tmp.obj;
    // set_text@8414
    this.lastPolledDestination = route.dst.building;
    this.lastPolledState = route.state;
    // update@26921
    this.update();
  }

  function getTitle(_: st.SpaceRoute): <none> {
    if (route.state == [unknown enum variant]) {
      return $Texts.logistics_inactive;
    }
    // get_shuttlePad@26919
    if (route.dst.building == this.get_shuttlePad()) {
      if (route.state == [unknown enum variant]) {
        return $Texts.logistics_returning;
      }
      // getDestinationDisplayName@26315
      return getDestinationDisplayName(route.src.building);
    }
    // getDestinationDisplayName@26315
    return getDestinationDisplayName(route.dst.building);
  }

  function get_shuttlePad(): ent.b.ShuttlePad {
    return this.listView.shuttlePad;
  }

  function getRoute(): st.SpaceRoute {
    // get_shuttlePad@26919
    // check@14
    if (ent.$SpaceBase.check(this.get_shuttlePad().parentState)) {
    }
    // get_shuttlePad@26919
    // getRouteFromSlot@17434
    return null.spaceRoutes.getRouteFromSlot(this.get_shuttlePad(), this.slotIndex);
  }

  function update() {
    // getRoute@26920
    var route = this.getRoute();
    if (route.dst.building == this.lastPolledDestination) {
    }
    if (route.state != this.lastPolledState) {
      // rebuild@15473
      this.rebuild();
    } else {
      if (this.etaLabel != null) {
        // get_game@8357
        var now = this.get_game().state.time;
        switch (route.state.constructorIndex) {
          case 0:
          case 2:
            // getSingleTripRemainingTime@26934
            var t = route.getSingleTripRemainingTime(now);
            // formatTime@20759
          case 1:
            // get_shuttlePad@26919
            // getRoundTripRemainingTime@26937
            t = route.getRoundTripRemainingTime(now, this.get_shuttlePad());
            // formatTime@20759
        }
        // set_text@8414
      }
    }
  }

  function onRemoveShuttle() {
    // getRoute@26920
    var r = this.getRoute();
    switch (r.state.constructorIndex) {
      case 0:
        // get_shuttlePad@26919
        // check@14
        if (ent.$SpaceBase.check(this.get_shuttlePad().parentState)) {
        }
        // get_shuttlePad@26919
        // closure : <none>@27302
        // removeInactiveShuttle@17467
        null.spaceRoutes.removeInactiveShuttle(this.get_shuttlePad(), this.slotIndex, this.<none>);
      case 2:
      case 1:
        // get_shuttlePad@26919
        // check@14
        if (ent.$SpaceBase.check(this.get_shuttlePad().parentState)) {
        }
        // get_shuttlePad@26919
        // closure : <none>@27303
        // cancelRoute@17470
        cancelRoute(null.spaceRoutes, this.get_shuttlePad(), this.slotIndex, null, this.<none>);
    }
  }

  function onEditShuttleConfig() {
    var win = new ui.win.b.SpaceRouteConfigDialog@19352([missing expr], this.slotIndex);
    // closure : <none>@27304
    win.onConfigured = this.<none>;
  }
}

static function <none>(_: ent.Building): Bool {
  return true;
}

static function <none>(_: Function, _: Dynamic): Bool {
  return reg0(reg1);
}

static function <none>(item: other, _: ent.Building): Bool {
  // getCategory@26415
  if (item.0.id == item.1.getCategory(reg1).id) {
  }
  return false;
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.RouteDestinationFilteredView {
  return new ui.win.b.RouteDestinationFilteredView@18189(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(item: ui.win.b.SelectSpaceRouteDestinationDialog, _: ent.Building) {
  if (item != null) {
    if (item.parent != null) {
      item.parent.visible(item);
    }
  }
  item.onSelectItem(reg1);
}

static function <none>(_: Function, _: Dynamic) {
  reg0(reg1);
}

static function <none>(b: other, _: ent.Building): <none> {
  // get_system@5483
  // get_system@5483
  if (reg1.get_system() != b.1.source.get_system()) {
    // get_system@5483
    // get_system@5483
    // rawDistance@5420
    return $Texts.logistics_target_too_far;
  }
  // check@14
  var st = if (ent.b.$Station.check(reg1)) {
    reg1;
  } else {
    null;
  };
  if (st != null) {
    if (b.0.nameRef.corpo != null) {
      // getStorage@6714
    }
    if (null == null) {
    }
  }
  if (false) {
    var hasStorage = false;
    while (st.soInf.props.floors.length > 0) {
      reg24++;
      if (st.soInf.props.floors.length <= 0) {
        var f = null;
      }
      f = st.soInf.props.floors.array[0];
      // get_instance@781
      if (get_instance(f).props.flags && 1 << 6 != 0) {
        hasStorage = true;
        break;
      }
    }
    if (!hasStorage) {
      return $Texts.logistics_station_no_storage_possible;
    }
    return $Texts.logistics_station_no_storage;
  }
  return null;
}

static function <none>(_: Function, _: Dynamic): <none> {
  return reg0(reg1);
}

static function <none>(_: ui.win.b.ShuttlePadView) {
  // onOpenEditName@26912
  reg0.onOpenEditName();
}

static function <none>(res: ui.win.b.ShuttlePadView, _: Bool) {
  if (reg1) {
    // rebuild@10243
    res.rebuild();
  }
}

static function <none>(name: ui.win.b.ShuttlePadView, _: <none>) {
  // closure : <none>@26983
  // rename@26363
  name.shuttlePad.rename(reg1, name.<none>);
}

static function <none>(name: ui.win.b.ShuttlePadView, _: <none>): <none> {
  // trim@15799
  name = trim(reg1);
  if (name == "") {
    return $Texts.logistics_name_must_not_be_empty;
  }
  // check@14
  if (ent.$SpaceBase.check(name.shuttlePad.parentState)) {
  }
  // getExistingNames@26344
  var existingNames = name.shuttlePad.getExistingNames(null);
  // contains@73
  if (existingNames.contains($Texts.logistics_name_must_not_be_empty)) {
    return $Texts.logistics_name_already_used;
  }
  return null;
}

static function <none>(success: ui.win.b.SpaceRouteConfigDialog, _: Bool) {
  if (reg1) {
    success.onConfigured();
    if (success != null) {
      if (success.parent != null) {
        success.parent.visible(success);
      }
    }
  }
}

static function <none>(success: ui.win.b.SpaceRouteConfigDialog, _: Bool) {
  if (reg1) {
    success.onConfigured();
  }
}

static function <none>(success: ui.win.b.SpaceRouteConfigDialog, _: Bool) {
  if (reg1) {
    success.onConfigured();
  }
}

static function <none>(d: ui.win.b.SpaceRouteConfigDialog, _: ent.Building) {
  d.selectedDestination = reg1;
  // getRoute@27254
  var route = d.getRoute();
  // updateDstButtonText@27247
  d.updateDstButtonText();
  // updateButtons@27253
  d.updateButtons(route);
}

static function <none>(item: other, _: st.ItemBase) {
  // set_item@27268
  // getRoute@27254
  var route = item.1.getRoute();
  // updateImportExportCaps@27250
  item.1.updateImportExportCaps(route);
  // updateButtons@27253
  item.1.updateButtons(route);
}

static function <none>(success: ui.win.b.SpaceRouteConfigDialog, _: Bool) {
  if (reg1) {
    success.onConfigured();
    if (success != null) {
      if (success.parent != null) {
        success.parent.visible(success);
      }
    }
  }
}

static function <none>(_: ui.win.b.SpaceRouteItemField) {
  reg0.onOpen();
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.SpaceRouteItemField {
  return new ui.win.b.SpaceRouteItemField@19353(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: ui.win.b.SpaceRouteListItem) {
  // onEditShuttleConfig@26923
  reg0.onEditShuttleConfig();
}

static function <none>(_: ui.win.b.SpaceRouteListItem) {
  // onRemoveShuttle@26922
  reg0.onRemoveShuttle();
}

static function <none>(res: ui.win.b.SpaceRouteListItem, _: Bool) {
  if (reg1) {
    // rebuild@15473
    res.listView.rebuild();
  }
}

static function <none>(res: ui.win.b.SpaceRouteListItem, _: Bool) {
  if (reg1) {
    // rebuild@15473
    res.listView.rebuild();
  }
}

static function <none>(_: ui.win.b.SpaceRouteListItem) {
  // rebuild@15473
  reg0.listView.rebuild();
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.SpaceRouteListItem {
  return new ui.win.b.SpaceRouteListItem@19378(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(success: ui.win.b.SpaceRouteListView, _: Bool) {
  if (reg1) {
    // rebuild@15473
    success.rebuild();
  }
}

static function <none>(s: ui.win.b.SpaceRouteListView, _: st.ItemBase) {
  // check@14
  if (ent.$SpaceBase.check(s.shuttlePad.parentState)) {
  }
  // closure : <none>@27308
  // addInactiveShuttle@17466
  null.spaceRoutes.addInactiveShuttle(s.shuttlePad, reg1, s.<none>);
}

static function <none>(item: st.ItemBase): Bool {
  // isType@6650
  return item.isType("Shuttle");
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.SpaceRouteListView {
  return new ui.win.b.SpaceRouteListView@18966(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

