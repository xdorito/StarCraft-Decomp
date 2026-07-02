// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.script.$SpaceObjectApi extends hl.Class {

  dynamic function getBaseClass(): hl.Class {
    // isOfType@387
    if (isOfType(v, ent.$Planet)) {
      return logic.script.$PlanetApi;
    }
    // isOfType@387
    if (isOfType(v, ent.$Ship)) {
      return logic.script.$ShipApi;
    }
    // isOfType@387
    if (isOfType(v, ent.$System)) {
      return logic.script.$SystemApi;
    }
    // isOfType@387
    if (isOfType(v, ent.$Building)) {
      return logic.script.$BuildingApi;
    }
    return logic.script.$SpaceObjectApi;
  }

  dynamic function __constructor__(o: logic.script.Context, _: ent.SpaceObject) {
    // __constructor__@9794
    __constructor__(this, ctx);
    this.o = o;
  }
}

class logic.script.$ShipApi extends hl.Class {

  dynamic function __constructor__(s: logic.script.Context, _: ent.Ship) {
    this.editProps = new dynobj@10325();
    this.s = s;
    // __constructor__@37420
    __constructor__(this, ctx, s);
  }
}

class logic.script.$PlanetApi extends hl.Class {

  dynamic function __constructor__(p: logic.script.Context, _: ent.Planet) {
    this.p = p;
    // __constructor__@37420
    __constructor__(this, ctx, p);
  }
}

class logic.script.$SystemApi extends hl.Class {

  dynamic function __constructor__(s: logic.script.Context, _: ent.System) {
    this.s = s;
    // __constructor__@37420
    __constructor__(this, ctx, s);
  }
}

class logic.script.$PlanetResourceApi extends hl.Class {

  dynamic function __constructor__(res: logic.script.Context, _: ent.PlanetResource) {
    // __constructor__@9794
    __constructor__(this, ctx);
    this.res = res;
  }
}

class logic.script.$SpaceBaseApi extends hl.Class {

  dynamic function __constructor__(base: logic.script.Context, _: ent.SpaceBase) {
    // __constructor__@37420
    __constructor__(this, ctx, base);
    this.base = base;
  }
}

class logic.script.$BuildingApi extends hl.Class {

  dynamic function __constructor__(b: logic.script.Context, _: ent.Building) {
    this.b = b;
    // __constructor__@37420
    __constructor__(this, ctx, b);
  }
}

class logic.script.$SectorApi extends hl.Class {

  dynamic function __constructor__(s: logic.script.Context, _: st.Sector) {
    this.s = s;
    // __constructor__@9794
    __constructor__(this, ctx);
  }
}

class logic.script.$PlanetResApi extends hl.Class {

  dynamic function __constructor__(r: logic.script.Context, _: ent.PlanetResource) {
    this.r = r;
    // __constructor__@9794
    __constructor__(this, ctx);
  }
}

class logic.script.SpaceObjectApi extends logic.script.BaseApi {
  var o: ent.SpaceObject;

  static function getBaseClass(v: Dynamic): hl.Class {
    // isOfType@387
    if (isOfType(v, ent.$Planet)) {
      return logic.script.$PlanetApi;
    }
    // isOfType@387
    if (isOfType(v, ent.$Ship)) {
      return logic.script.$ShipApi;
    }
    // isOfType@387
    if (isOfType(v, ent.$System)) {
      return logic.script.$SystemApi;
    }
    // isOfType@387
    if (isOfType(v, ent.$Building)) {
      return logic.script.$BuildingApi;
    }
    return logic.script.$SpaceObjectApi;
  }

  static function __constructor__(ctx: logic.script.SpaceObjectApi, o: logic.script.Context, _: ent.SpaceObject) {
    // __constructor__@9794
    __constructor__(this, ctx);
    this.o = o;
  }

  function get_game(): Game {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      var g = get_value(st.$State.CURRENT_MODE).0;
      return g;
    }
    // thrown@23
    throw thrown("Can't access game in server")
  }

  function get_system(): logic.script.SystemApi {
    // wrap@9777
    return this.ctx.wrap(logic.script.$SystemApi, this.o.<field45>());
  }

  function getDistance(_: logic.script.SpaceObjectApi): Float {
    if (o != null) {
    }
    if (null != null) {
    } else {
      if (this.ctx.player.currentShip != null) {
      }
    }
    // rawDistance@5420
    return this.o.rawDistance(this.ctx.player.persona);
  }

  function getName(): <none> {
    return this.o.<field86>();
  }

  function hasAccess(): Bool {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    return this.o.<field89>(get_value(st.$State.CURRENT_MODE).0.me);
  }

  function toString(): <none> {
    if (this.o != null) {
    }
    // __add__@21
    return "Api:" + null;
  }

  function __string(): hl.Bytes {
    // toString@37427
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class logic.script.ShipApi extends logic.script.SpaceObjectApi {
  var s: ent.Ship;
  var editProps: other;

  static function __constructor__(ctx: logic.script.ShipApi, s: logic.script.Context, _: ent.Ship) {
    this.editProps = new dynobj@10325();
    this.s = s;
    // __constructor__@37420
    __constructor__(this, ctx, s);
  }

  function isDocked(_: logic.script.BuildingApi): Bool {
    if (b == null) {
      if (this.s.status.constructorIndex == 1) {
      }
      return false;
    }
    b = b.b;
    switch (this.s.status.constructorIndex) {
      default:
        return false;
        var sta = this.s.status.0;
        if (sta == b) {
        }
        return false;
        var land = this.s.status.1;
        if (land == b) {
        }
        return false;
    }
  }

  function isDockedAtStation(): Bool {
    if (this.s.status.constructorIndex == 1) {
      var sta = this.s.status.0;
      return true;
    }
    return false;
  }

  function getTeleportBackTarget(): logic.script.BuildingApi {
    // wrap@9777
    return this.ctx.wrap(logic.script.$BuildingApi, this.s.teleportBackLocation);
  }

  function hasComponent(_: <none>): Bool {
    // hasItem@10775
    return this.s.model.hasItem(k);
  }

  function getPoints(): Int {
    // getPointsValue@10813
    return this.s.stats.getPointsValue();
  }

  function getAttribute(sk: <none>, _: <none>): Float {
    if (sk != null) {
      // getModule@10905
      var module = this.s.modules.getModule(sk);
      if (module != null) {
        // getAttribute@10723
      }
      if (null != null) {
        return null;
      }
      return 0;
    }
    // getAttribute@8863
    return this.s.getAttribute(a);
  }

  function getModuleItemCount(allItems: <none>, _: other): Int {
    allItems = if (allItems == null) {
      false;
    } else {
      allItems;
    };
    // getModule@10905
    var module = this.s.modules.getModule(sk);
    if (module == null) {
      return 0;
    }
    if (allItems) {
      return module.items.length;
    }
    var count = 0;
    while (module.items.length > 0) {
      var i = 0;
      i++;
      // checkIndex@10715
      module.checkIndex(i);
      if (module.user == null) {
      }
      if (module.itemEquipmentIds.length <= i) {
      }
      if (module.user.isItemSkillEnabled(module.itemEquipmentIds.bytes[i << 2], module.kind)) {
        count++;
      }
    }
    return count;
  }

  function isDamaged(): Bool {
    return false;
  }

  function isCorpo(): Bool {
    // get_owner@8835
    if (this.s.get_owner() != null) {
      // get_owner@8835
    }
    if (this.s.get_owner().singlePlayer == null) {
    }
    return false;
  }

  function isDestroyed(): Bool {
    return false;
  }

  function isValid(): Bool {
    // isValid@9050
    return this.s.isValid();
  }

  function get_ftoil(): Int {
    return this.s.systems.ftoil;
  }

  function get_speed(): Float {
    return this.s.thrust * this.s.maxSpeed;
  }

  function get_orient(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.s.rotateX, this.s.rotateY, this.s.rotateZ);
  }

  function get_name(): <none> {
    // getName@10768
    return this.s.model.getName(null);
  }

  function isFullOil(): Bool {
    if (this.s.stats.ftoilStorage <= this.s.systems.ftoil) {
    }
    return false;
  }

  function hasTowingFees(): Bool {
    return false;
  }

  function hasSkill(_: <none>): Bool {
    // getAvailableSkills@8925
    // contains@73
    return this.s.getAvailableSkills().contains(sk);
  }

  function getSkillAttachment(_: <none>): <none> {
    // getSkill@8923
    if (this.s.getSkill(sk) != null) {
      // get@1423
    }
    if (null != null) {
      return null.id;
    }
    return null;
  }

  function hasLiquid(_: <none>): Bool {
    var tanks = this.s.systems.tanks;
    if (tanks == null) {
      return false;
    }
    if (tanks == null) {
    }
    while (tanks.array.length > 0) {
      reg10++;
      if (tanks.array.length <= 0) {
        var t = null;
      }
      t = tanks.array.array[0];
      if (t.content != 0) {
        // get@1423
        if (get(t.content) != null) {
        }
        if (null == it) {
        }
      }
      if (false) {
        return true;
      }
    }
    return false;
  }
}

class logic.script.PlanetApi extends logic.script.SpaceObjectApi {
  var p: ent.Planet;

  static function __constructor__(ctx: logic.script.PlanetApi, p: logic.script.Context, _: ent.Planet) {
    this.p = p;
    // __constructor__@37420
    __constructor__(this, ctx, p);
  }

  function isExplored(): Bool {
    // isPlanetExplored@11324
    return this.ctx.player.progress.isPlanetExplored(this.p);
  }

  function countIdentifiedResources(): Int {
    // isGenerated@8056
    if (!this.p.res.isGenerated()) {
      return 0;
    }
    var count = 0;
    // getList@8064
    while (this.p.res.getList(null, null, null).length > 0) {
      if (this.p.res.getList(null, null, null).length <= 0) {
        var r = null;
      }
      r = this.p.res.getList(null, null, null).array[0];
      0++;
      // hasFoundResourceOnPlanet@11330
      if (this.ctx.player.progress.hasFoundResourceOnPlanet(this.p, r)) {
        count++;
      }
    }
    return count;
  }

  function getPOI(_: Int): other {
    // getPOIs@8054
    var p = if (this.p.res.getPOIs().length <= index) {
      null;
    } else {
      this.p.res.getPOIs().array[index];
    };
    if (p == null) {
      return null;
    }
    if (p.inf.props.poiIndicator != null) {
    }
    return {pos: p.pos, res: "BalisePOI"};
  }

  function hasResourceInDistance(minD: <none>, _: other): other {
    minD = if (minD == null) {
      1000000000;
    } else {
      minD;
    };
    if (k == null) {
      return null;
    }
    var resId = -1;
    if (this.p.res.resources != null) {
      while (this.p.res.resources.count > 0) {
        reg14++;
        if (this.p.res.resources == null) {
          // thrown@23
          throw thrown("Accessing null PlanetResources")
        }
        if (0 <= 0) {
        }
        if (this.p.res.resources.count <= 0) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Accessing resource out of bounds " + 0 + "; count: " + this.p.res.resources.count)
        }
        if (this.p.res.resources.staticChunks.array.length <= reg16 >> 7) {
        }
        if (0 <= reg16 && 127) {
        }
        if (128 <= reg16 && 127) {
          // thrown@23
          throw thrown("OOB")
        }
        if (this.p.res.resources == null) {
          // thrown@23
          throw thrown("Accessing null PlanetResources")
        }
        if (0 <= reg16) {
        }
        if (this.p.res.resources.count <= reg16) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Accessing resource out of bounds " + reg16 + "; count: " + this.p.res.resources.count)
        }
        if (this.p.res.resources.dynamicChunks.array.length <= reg17 >> 7) {
        }
        if (0 <= reg17 && 127) {
        }
        if (128 <= reg17 && 127) {
          // thrown@23
          throw thrown("OOB")
        }
        if (this.p.res.resources.staticChunks.array.array[reg16 >> 7].data[reg16 && 127].x == 0) {
          continue;
        }
        if (this.ctx.player.currentShip != null) {
        }
        resId = reg17;
        break;
      }
    }
    if (resId != -1) {
    }
    return false;
  }

  function hasDarkResource(): Bool {
    // getPotentialList@8062
    if (this.p.res.getPotentialList(-1, false, true).length > 0) {
    }
    return false;
  }

  function getMaxResourceLevel(): Int {
    var max = 0;
    // getList@8064
    while (this.p.res.getList(null, null, null).length > 0) {
      if (this.p.res.getList(null, null, null).length <= 0) {
        var r = null;
      }
      r = this.p.res.getList(null, null, null).array[0];
      0++;
      // getMainResource@22209
      // get@532
      var inf = $Data.resource.byId.get(getMainResource(r));
      if (inf.tier != null) {
        if (inf.tier > max) {
          max = inf.tier;
        }
      }
    }
    return max;
  }
}

class logic.script.SystemApi extends logic.script.SpaceObjectApi {
  var s: ent.System;

  static function __constructor__(ctx: logic.script.SystemApi, s: logic.script.Context, _: ent.System) {
    this.s = s;
    // __constructor__@37420
    __constructor__(this, ctx, s);
  }

  function get_sector(): logic.script.SectorApi {
    // wrap@9777
    return this.ctx.wrap(logic.script.$SectorApi, this.s.sector);
  }

  function isSector(_: <none>): Bool {
    // fromKind@1024
    if (this.s.sector.id == fromKind(kind)) {
    }
    return false;
  }
}

class logic.script.PlanetResourceApi extends logic.script.BaseApi {
  var res: ent.PlanetResource;

  static function __constructor__(ctx: logic.script.PlanetResourceApi, res: logic.script.Context, _: ent.PlanetResource) {
    // __constructor__@9794
    __constructor__(this, ctx);
    this.res = res;
  }

  function getDistance(_: logic.script.SpaceObjectApi): Float {
    if (o != null) {
    }
    if (null != null) {
    } else {
      if (this.ctx.player.currentShip != null) {
      }
    }
    // rawDistance@5420
    return this.res.rawDistance(this.ctx.player.persona);
  }
}

class logic.script.SpaceBaseApi extends logic.script.SpaceObjectApi {
  var base: ent.SpaceBase;

  static function __constructor__(ctx: logic.script.SpaceBaseApi, base: logic.script.Context, _: ent.SpaceBase) {
    // __constructor__@37420
    __constructor__(this, ctx, base);
    this.base = base;
  }

  function hasBuilding(_: <none>): Bool {
    if (this.base.buildings == null) {
    }
    while (this.base.buildings.array.length > 0) {
      reg8++;
      if (this.base.buildings.array.length <= 0) {
      }
      if (this.base.buildings.array.array[0].inf.id == k) {
        break;
      }
    }
    return true;
  }

  function hasPoweredBuilding(_: <none>): Bool {
    if (this.base.buildings == null) {
    }
    while (this.base.buildings.array.length > 0) {
      reg8++;
      if (this.base.buildings.array.length <= 0) {
      }
      if (this.base.buildings.array.array[0].inf.id == k) {
        if (this.base.buildings.array.array[0].<field118>()) {
          break;
        }
      }
    }
    return true;
  }

  function hasActiveBuilding(_: <none>): Bool {
    if (this.base.buildings == null) {
    }
    while (this.base.buildings.array.length > 0) {
      reg8++;
      if (this.base.buildings.array.length <= 0) {
      }
      if (this.base.buildings.array.array[0].inf.id == k) {
        // isWorking@5755
        if (this.base.buildings.array.array[0].isWorking()) {
          break;
        }
      }
    }
    return true;
  }

  function hasConnectedBuilding(to: <none>, _: <none>): Bool {
    if (this.base.buildings == null) {
    }
    while (this.base.buildings.array.length > 0) {
      reg9++;
      if (this.base.buildings.array.length <= 0) {
      }
      if (this.base.buildings.array.array[0].inf.id == from) {
        // getRoutes@5768
        while (this.base.buildings.array.array[0].getRoutes().length > 0) {
          if (this.base.buildings.array.array[0].getRoutes().length <= 0) {
          }
          0++;
          if (this.base.buildings.array.array[0].getRoutes().array[0].to.inf.id == to) {
            break;
          }
        }
      }
      if (false) {
        break;
      }
    }
    return true;
  }

  function getBuildings(_: <none>): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    if (this.base.buildings == null) {
    }
    while (this.base.buildings.array.length > 0) {
      reg11++;
      if (this.base.buildings.array.length <= 0) {
        var b = null;
      }
      b = this.base.buildings.array.array[0];
      if (b.inf.id == k) {
        // wrap@9777
        // push@64
      }
    }
    return <none>(alloc_array([missing expr], 0));
  }

  function hasLiquid(_: <none>): Bool {
    // getAvailableFluidQuantity@17183
    if (this.base.getAvailableFluidQuantity(k) > 0) {
    }
    return false;
  }

  function hasClaimResource(_: <none>): Bool {
    if (this.base.planet.res.resources != null) {
      while (this.base.planet.res.resources.count > 0) {
        reg11++;
        if (this.base.planet.res.resources == null) {
          // thrown@23
          throw thrown("Accessing null PlanetResources")
        }
        if (0 <= 0) {
        }
        if (this.base.planet.res.resources.count <= 0) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Accessing resource out of bounds " + 0 + "; count: " + this.base.planet.res.resources.count)
        }
        if (this.base.planet.res.resources.staticChunks.array.length <= reg15 >> 7) {
        }
        if (0 <= reg15 && 127) {
        }
        if (128 <= reg15 && 127) {
          // thrown@23
          throw thrown("OOB")
        }
        if (this.base.planet.res.resources == null) {
          // thrown@23
          throw thrown("Accessing null PlanetResources")
        }
        if (0 <= reg15) {
        }
        if (this.base.planet.res.resources.count <= reg15) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Accessing resource out of bounds " + reg15 + "; count: " + this.base.planet.res.resources.count)
        }
        if (this.base.planet.res.resources.dynamicChunks.array.length <= reg16 >> 7) {
        }
        if (0 <= reg16 && 127) {
        }
        if (128 <= reg16 && 127) {
          // thrown@23
          throw thrown("OOB")
        }
        if (this.base.planet.res.resources.staticChunks.array.array[reg15 >> 7].data[reg15 && 127].x == 0) {
          continue;
        }
        if (this.base.planet.res.resourceInfs.length <= this.base.planet.res.resources.staticChunks.array.array[reg15 >> 7].data[reg15 && 127].guidIndex) {
        }
        if (this.base.planet.res.resourceInfs.array[this.base.planet.res.resources.staticChunks.array.array[reg15 >> 7].data[reg15 && 127].guidIndex].id == rk) {
          // isInEffectiveRadius@17157
          if (this.base.isInEffectiveRadius(new h3d.VectorImpl@664(this.base.planet.res.resources.staticChunks.array.array[reg15 >> 7].data[reg15 && 127].x, this.base.planet.res.resources.staticChunks.array.array[reg15 >> 7].data[reg15 && 127].y, this.base.planet.res.resources.staticChunks.array.array[reg15 >> 7].data[reg15 && 127].z))) {
            break;
          }
        }
      }
    }
    if (reg16 != -1) {
    }
    return false;
  }

  function hasCraftingBuilding(_: <none>): Bool {
    if (this.base.buildings == null) {
    }
    while (this.base.buildings.array.length > 0) {
      reg8++;
      if (this.base.buildings.array.length <= 0) {
      }
      // check@14
      if (ent.b.$Factory.check(this.base.buildings.array.array[0])) {
      }
      if (null != null) {
        // isWorking@5755
        if (null.isWorking()) {
          // get@1734
          if (get(null.currentCraft).outputs.length <= 0) {
          }
          if (get(null.currentCraft).outputs.array[0].item == output) {
            break;
          }
        }
      }
    }
    return true;
  }

  function hasShuttle(_: Bool): Bool {
    if (this.base.spaceRoutes != null) {
    }
    if (this.base.spaceRoutes.routes.array.length == 0) {
      return false;
    }
    if (!active) {
      return true;
    }
    if (this.base.spaceRoutes.routes == null) {
    }
    while (this.base.spaceRoutes.routes.array.length > 0) {
      reg8++;
      if (this.base.spaceRoutes.routes.array.length <= 0) {
        var s = null;
      }
      s = this.base.spaceRoutes.routes.array.array[0];
      if (s.state != [unknown enum variant]) {
        return true;
      }
    }
    return false;
  }
}

class logic.script.SectorApi extends logic.script.BaseApi {
  var s: st.Sector;

  static function __constructor__(ctx: logic.script.SectorApi, s: logic.script.Context, _: st.Sector) {
    this.s = s;
    // __constructor__@9794
    __constructor__(this, ctx);
  }

  function get_quadrant(): <none> {
    // getName@11675
    return this.s.quadrant.getName();
  }

  function getExplorationLevel(): Int {
    var lv = 0;
    if (this.s.inf.props.requirements != null) {
      while (this.s.inf.props.requirements.length > 0) {
        reg7++;
        if (this.s.inf.props.requirements.length <= 0) {
          var r = null;
        }
        r = this.s.inf.props.requirements.array[0];
        if (r.attribute == "Exploration") {
          lv = r.level;
        }
      }
    }
    return lv;
  }
}

