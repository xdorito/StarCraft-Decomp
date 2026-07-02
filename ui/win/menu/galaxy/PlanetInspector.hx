// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.galaxy.PlanetInspector extends ui.comp.Element {
  var head: h2d.Flow;
  var icon: ui.comp.BeaconIcon;
  var title: ui.comp.FmtText;
  var discoveredCont: h2d.Flow;
  var discovered: ui.comp.FmtText;
  var owner: h2d.Flow;
  var subInfoRight: ui.comp.FmtText;
  var list: ui.win.menu.galaxy.List;
  static var ref: domkit.CompPlanetInspector;

  static function __constructor__(planet: ui.win.menu.galaxy.PlanetInspector, data: ent.Planet, parent: other, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.head = null;
    this.icon = null;
    this.title = null;
    this.discoveredCont = null;
    this.discovered = null;
    this.owner = null;
    this.subInfoRight = null;
    this.list = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("planet-inspector", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("planet-inspector", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwindow"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwincontent"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gh2";
    new dynobj@10325()["id"] = "head";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.head = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = data.beacon;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("beacon-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "icon"});
    this.icon = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "title"});
    this.title = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "discovered-cont";
    new dynobj@10325()["id"] = "discovered-cont";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.discoveredCont = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "discovered"});
    this.discovered = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gh3";
    new dynobj@10325()["id"] = "owner";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.owner = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    if (data.subInfos != null) {
      while (data.subInfos.length > 0) {
        if (data.subInfos.length <= 0) {
          var info = null;
        }
        info = data.subInfos.array[0];
        0++;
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
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "sub-info-right"});
        this.subInfoRight = tmp.obj;
        // set_text@8414
      }
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("list", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "list"});
    this.list = tmp.obj;
    if (data.discovered != null) {
    }
    if (data.discovered == false) {
    }
    // set_text@8414
    if (data.discovered != null) {
    }
    if (data.discovered != null) {
      if (data.discovered) {
      }
      // set_text@8414
    }
    if (data.owner != null) {
    }
    if (data.owner != null) {
      if (data.owner.singlePlayer != null) {
      }
    }
    if (data.resourceList != null) {
    }
    if (data.resourceList.list.length > 0) {
    }
    // set_visible@3102
    if (this.list.visible) {
      // set_title@19210
      // fillResources@19212
      this.list.fillResources(planet, data.resourceList.list);
    }
  }
}

