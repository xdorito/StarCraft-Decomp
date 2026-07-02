// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.b.$DroneSlot extends hl.Class {
  var ref: domkit.CompDroneSlot;

  dynamic function __constructor__(tgt: ent.b.BaseBuilding, it: ent.b.BaseBuilding, isOut: st.ItemBase, parent: Bool, _: h2d.Object) {
    if (this.onRouteRemove == null) {
      // closure : onRouteRemove@22671
      this.onRouteRemove = this.onRouteRemove;
    }
    this.building = b;
    this.target = tgt;
    this.item = it;
    this.isOutput = isOut;
    // __constructor__@15474
    __constructor__(this, parent);
  }
}

class ui.comp.b.DroneSlot extends ui.comp.DynElement {
  var building: ent.b.BaseBuilding;
  var target: ent.b.BaseBuilding;
  var item: st.ItemBase;
  var isOutput: Bool;
  var addBtn: ui.comp.Button;
  var statusIcon: ui.comp.Icon;
  var buildingSlot: ui.comp.ItemSlot;
  var dist: ui.comp.FmtText;
  var removeBtn: ui.comp.Button;
  static var ref: domkit.CompDroneSlot;

  dynamic function onRouteRemove() {}

  static function __constructor__(b: ui.comp.b.DroneSlot, tgt: ent.b.BaseBuilding, it: ent.b.BaseBuilding, isOut: st.ItemBase, parent: Bool, _: h2d.Object) {
    if (this.onRouteRemove == null) {
      // closure : onRouteRemove@22671
      this.onRouteRemove = this.onRouteRemove;
    }
    this.building = b;
    this.target = tgt;
    this.item = it;
    this.isOutput = isOut;
    // __constructor__@15474
    __constructor__(this, parent);
  }

  function get_from(): ent.b.BaseBuilding {
    if (this.isOutput) {
      return this.building;
    }
    return this.target;
  }

  function get_to(): ent.b.BaseBuilding {
    if (this.isOutput) {
      return this.target;
    }
    return this.building;
  }

  function init() {
    // init@15471
    this.init();
    // getRoute@22675
    var route = this.getRoute();
    this.addBtn = null;
    this.statusIcon = null;
    this.buildingSlot = null;
    this.dist = null;
    this.removeBtn = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("drone-slot", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("drone-slot", null);
    }
    if (route == null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "empty"});
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "AddDroneRoute";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "addBtn"});
      this.addBtn = tmp.obj;
      // closure : addRoute@22673
      tmp.obj.onClick = this.addRoute;
    }
    if (route != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "route"});
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "DroneRouteStatus_Ok";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "statusIcon"});
      this.statusIcon = tmp.obj;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "BaseBuilding";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-slot", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "buildingSlot"});
      this.buildingSlot = tmp.obj;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "dist"});
      this.dist = tmp.obj;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "Remove";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "removeBtn"});
      this.removeBtn = tmp.obj;
      // closure : removeRoute@22674
      tmp.obj.onClick = this.removeRoute;
    }
    if (route != null) {
      this.statusIcon.tipType = [unknown enum variant];
      if (this.isOutput) {
        if (route.to.inf.id == null) {
        } else {
          // getCache@17608
        }
      } else {
        if (route.from.inf.id == null) {
        } else {
          // getCache@17608
        }
      }
      // setItem@22676
      this.buildingSlot.setItem(getCache(route.from.inf.id));
      // rawDistance@5420
      // itos@24
      // __alloc__@16
      // get@532
      // __add__@21
      // set_text@8414
    } else {
      // get_game@8357
      // getService@12765
      // get_game@8357
      // toItem@22681
      if (toItem("Drone0") == null) {
      }
      // checkHasItem@16923
      if (this.get_game().state.getService(st.service.$Deploy).checkHasItem(this.get_game().me, new st.ItemAmount@2912(null, 1)) == null) {
      }
      // set_enable@8663
      if (this.addBtn.enable) {
      }
      // set_tipText@8648
    }
    if (route != null) {
      // closure capture
      <construct0>().0 = route;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@22682
      // registerBind@8360
      this.registerBind((_: other) -> {
        // check@14
        if (ent.$SpaceBase.check(reg0.1.building.parentState)) {
        }
        // getRouteStatus@17510
        var status = null.droneSystem.getRouteStatus(reg0.0);
        switch (status.constructorIndex) {
          case 0:
            var ico = "DroneRouteStatus_Ok";
          case 1:
            ico = "DroneRouteStatus_WarningNoInput";
          case 2:
            ico = "DroneRouteStatus_WarningMaterials";
          case 3:
            if (reg0.1.isOutput) {
            }
            ico = "DroneRouteStatus_WarningInput";
        }
        // set@10261
        reg0.1.statusIcon.set(ico);
        if (status != [unknown enum variant]) {
        }
        // toggleClass@3797
        reg0.1.parent.dom.toggleClass("error", false);
      });
    }
  }

  function addRoute() {
    var inf = new ui.SkillInfo@2532("DroneRouteSetup", null, null);
    // get_game@8357
    this.get_game().ctrl.debugBox(new ui.input.persona.DroneRouteSetup@14481(inf, this.building, this.item, this.isOutput));
    if ([missing expr] != null) {
      if ([missing expr] != null) {
        if ([missing expr].parent != null) {
          [missing expr].parent.visible([missing expr]);
        }
      }
    }
  }

  function removeRoute() {
    // set_enable@8663
    // check@14
    if (ent.$SpaceBase.check(this.building.parentState)) {
    }
    if (this.isOutput) {
    }
    if (this.isOutput) {
    }
    // getRoutes@17501
    var route = if (null.droneSystem.getRoutes(this.target, this.building, this.item).length <= 0) {
      null;
    } else {
      null.droneSystem.getRoutes(this.target, this.building, this.item).array[0];
    };
    // get_game@8357
    // getService@12765
    // closure : <none>@22694
    // removeDroneRoute@16938
    removeDroneRoute(this.get_game().state.getService(st.service.$Deploy), route.from, route.to, route.item, this.<none>);
  }

  function getRoute(): hxbit.ObjProxy_3c7426248b9d7e317e92caba3e73daf1 {
    if (this.target == null) {
      return null;
    }
    // check@14
    if (ent.$SpaceBase.check(this.building.parentState)) {
    }
    if (this.isOutput) {
    }
    if (this.isOutput) {
    }
    // getRoutes@17501
    if (null.droneSystem.getRoutes(this.target, this.building, this.item).length <= 0) {
    }
    return null.droneSystem.getRoutes(this.target, this.building, this.item).array[0];
  }
}

static function <none>(_: other) {
  // check@14
  if (ent.$SpaceBase.check(reg0.1.building.parentState)) {
  }
  // getRouteStatus@17510
  var status = null.droneSystem.getRouteStatus(reg0.0);
  switch (status.constructorIndex) {
    case 0:
      var ico = "DroneRouteStatus_Ok";
    case 1:
      ico = "DroneRouteStatus_WarningNoInput";
    case 2:
      ico = "DroneRouteStatus_WarningMaterials";
    case 3:
      if (reg0.1.isOutput) {
      }
      ico = "DroneRouteStatus_WarningInput";
  }
  // set@10261
  reg0.1.statusIcon.set(ico);
  if (status != [unknown enum variant]) {
  }
  // toggleClass@3797
  reg0.1.parent.dom.toggleClass("error", false);
}

static function <none>(b: ui.comp.b.DroneSlot, _: Bool) {
  if (reg1) {
    // playSfx@13683
    // rebuild@15473
    b.rebuild();
    b.onRouteRemove();
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.b.DroneSlot {
  return new ui.comp.b.DroneSlot@14474(args.array(0), args.array(1), args.array(2), args.array(3), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

