// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.ux.$Beacon extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(data: shiro.db.State, _: st.ItemBeacon) {
    // __constructor__@5522
    __constructor__(this, p);
    this.databaseFlags = this.databaseFlags || 2;
    this.data = data;
    // getClass@15771
    if (getClass(this) == ent.ux.$Beacon) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class ent.ux.$EditBeacon extends hl.Class {
  var ref: domkit.CompEditBeacon;

  dynamic function __constructor__(_: ent.ux.Beacon) {
    this.beacon = beacon;
    // __constructor__@10257
    __constructor__(this);
    // set_enableModal@10234
    // set_enableClose@10232
  }
}

class ent.ux.Beacon extends ent.SpaceObject {
  var data: st.ItemBeacon;
  static var __clid: Int;

  static function __constructor__(p: ent.ux.Beacon, data: shiro.db.State, _: st.ItemBeacon) {
    // __constructor__@5522
    __constructor__(this, p);
    this.databaseFlags = this.databaseFlags || 2;
    this.data = data;
    // getClass@15771
    if (getClass(this) == ent.ux.$Beacon) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function init() {
    // init@5366
    this.init();
    var pos = if (this.data.kind == null) {
      new h3d.VectorImpl@664(0, 0, 0);
    } else {
      // hasLocation@7312
      if (this.data.hasLocation()) {
        new h3d.VectorImpl@664(this.data.x, this.data.y, this.data.z);
      } else {
        new h3d.VectorImpl@664(this.data.target.x, this.data.target.y, this.data.target.z);
      };
    };
    // set_x@5417
    // set_y@5418
    // set_z@5419
    // syncPosition@7299
    this.syncPosition();
    // initInteractive@7297
    this.initInteractive();
  }

  function activate() {}

  function getInteraction(): other {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (get_value(st.$State.CURRENT_MODE).0.ctrl != get_value(st.$State.CURRENT_MODE).0.persoCtrl) {
      return null;
    }
    new dynobj@10325()["action"] = "ActEditBeacon";
    new dynobj@10325()["maxDistance"] = $Const.PersonaBaseBuildingInteractDistance;
    return new dynobj@10325();
  }

  function initInteractive() {
    // initInteractive@5395
    this.initInteractive();
  }

  function getRotation(): h3d.Quat {
    // check@14
    var pl = if (ent.$Planet.check(this.data.target)) {
      this.data.target;
    } else {
      null;
    };
    if (pl != null) {
      // getOrbitalRotation@20782
      return getOrbitalRotation(new h3d.VectorImpl@664(this.x, this.y, this.z), pl, 0);
    }
    return new h3d.Quat@656(null, null, null, null);
  }

  function syncPosition() {
    // syncPosition@5388
    this.syncPosition();
    // getRotation@7298
    // setRotationQuat@3953
    this.obj.setRotationQuat(this.getRotation());
  }

  function getModel(): hxd.res.Resource {
    // getDeploy@7318
    var inf = this.data.getDeploy();
    if (inf == null) {
      return null;
    }
    if (inf.visual.model == null) {
      // string@388
      // __add__@21
      // thrown@23
      throw thrown(string(this) + " is missing model")
    }
    // load@14468
    return load(inf.visual.model);
  }

  function createObject() {
    // getDeploy@7318
    if (this.data.getDeploy() == null) {
      this.obj = new h3d.scene.Object@653(null);
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      // addChild@3909
      get_value(st.$State.CURRENT_MODE).0.s3d.addChild(this.obj);
    } else {
      // createObject@5378
      this.createObject();
    }
  }

  function getName(): <none> {
    // getName@7315
    return this.data.getName();
  }

  function initHud(_: h2d.Object) {
    // initHud@5400
    this.initHud(content);
    this.hud.cameraRelative = true;
  }

  function makeHud(): h2d.Object {
    // hasLocation@7312
    var hasPos = this.data.hasLocation();
    // check@14
    var planet = if (ent.$Planet.check(this.data.target)) {
      this.data.target;
    } else {
      null;
    };
    if (hasPos) {
    }
    if (!hasPos) {
    }
    if (planet == null) {
    }
    if (!hasPos) {
    }
    return new ui.comp.hud.SpaceObjectHud@12247(null, [missing expr], this.data.target, 10, null);
  }

  function clientRegularUpdate(_: Float) {
    // clientRegularUpdate@5389
    this.clientRegularUpdate(dt);
    if (this.data.target == null) {
      // remove@5078
      this.remove();
    }
  }

  function getCLID(): Int {
    return ent.ux.$Beacon.__clid;
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5516
    this.networkFlush(ctx);
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5517
    this.networkSync(ctx);
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5518
    var mask = this.getVisibilityMask(groups) || 0;
    return mask;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5507
    this.markReferences(mark, from);
    if (from == null) {
    }
  }
}

class ent.ux.EditBeacon extends ui.Window {
  var beacon: ent.ux.Beacon;
  var beaconName: h2d.TextInput;
  static var ref: domkit.CompEditBeacon;

  static function __constructor__(beacon: ent.ux.EditBeacon, _: ent.ux.Beacon) {
    this.beacon = beacon;
    // __constructor__@10257
    __constructor__(this);
    // set_enableModal@10234
    // set_enableClose@10232
  }

  function init() {
    // init@10236
    this.init();
    this.beaconName = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("edit-beacon", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("edit-beacon", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "flow-name"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "input-container"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("input", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "beacon-name"});
    this.beaconName = tmp.obj;
    if (this.beacon.data.customName != null) {
    }
    // set_text@12331
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Validate";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // closure : onConfirm@22790
    tmp.obj.onClick = this.onConfirm;
    // focus@12341
    this.beaconName.focus();
  }

  function onConfirm() {
    // get_game@8357
    // closure : <none>@22792
    // editBeacon@7109
    this.get_game().me.editBeacon(this.beacon.data, this.beaconName.text, this.<none>);
  }
}

static function <none>(r: ent.ux.EditBeacon, _: Bool) {
  if (r != null) {
    if (r.parent != null) {
      r.parent.visible(r);
    }
  }
}

