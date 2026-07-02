// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.ux.$ExternalTool extends hl.Class {

  dynamic function create(unit: ent.Unit, obj: h3d.scene.Object, eid: Int): ent.ux.ExternalTool {
    // getUxType@23377
    var uxType = getUxType(kind);
    if (uxType == null) {
      if (kind == null) {
      }
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("" + kind + " is missing a 'props.uxType', cannot display it as external tool")
    }
    if (uxType == null) {
      return null;
    }
    switch (uxType) {
      default:
        return null;
        return new ent.ux.tool.Radar@21202(reg8, unit, obj, eid);
        return new ent.ux.tool.Scanner@21203(reg8, unit, obj, eid);
        return new ent.ux.tool.MiningTool@21209(reg8, unit, obj, eid);
        return new ent.ux.tool.LaserWeapon@21204(reg8, unit, obj, eid);
        return new ent.ux.tool.MissileWeapon@15252(reg8, unit, obj, eid);
        return new ent.ux.tool.Booster@21210(reg8, unit, obj, eid);
        return new ent.ux.tool.Thruster@21197(reg8, unit, obj, eid);
        return new ent.ux.tool.FluidCollector@21211(reg8, unit, obj, eid);
        return new ent.ux.tool.Radiator@21212(reg8, unit, obj, eid);
    }
  }

  dynamic function __constructor__(unit: <none>, obj: ent.Unit, eid: h3d.scene.Object, _: Int) {
    this.ikind = kind;
    // get@532
    this.inf = $Data.item.byId.get(kind);
    this.unit = unit;
    this.obj = obj;
    this.eid = eid;
  }
}

class ent.ux.ExternalTool extends lib.GameAccess {
  var ikind: <none>;
  var inf: other;
  var unit: ent.Unit;
  var eid: Int;
  var obj: h3d.scene.Object;
  var heatFx: gfx.FxHandler;
  var heatShader: gfx.FxHandler;
  var showHeatFxs: Bool;

  static function create(kind: <none>, unit: ent.Unit, obj: h3d.scene.Object, eid: Int): ent.ux.ExternalTool {
    // getUxType@23377
    var uxType = getUxType(kind);
    if (uxType == null) {
      if (kind == null) {
      }
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("" + kind + " is missing a 'props.uxType', cannot display it as external tool")
    }
    if (uxType == null) {
      return null;
    }
    switch (uxType) {
      default:
        return null;
        return new ent.ux.tool.Radar@21202(reg8, unit, obj, eid);
        return new ent.ux.tool.Scanner@21203(reg8, unit, obj, eid);
        return new ent.ux.tool.MiningTool@21209(reg8, unit, obj, eid);
        return new ent.ux.tool.LaserWeapon@21204(reg8, unit, obj, eid);
        return new ent.ux.tool.MissileWeapon@15252(reg8, unit, obj, eid);
        return new ent.ux.tool.Booster@21210(reg8, unit, obj, eid);
        return new ent.ux.tool.Thruster@21197(reg8, unit, obj, eid);
        return new ent.ux.tool.FluidCollector@21211(reg8, unit, obj, eid);
        return new ent.ux.tool.Radiator@21212(reg8, unit, obj, eid);
    }
  }

  static function __constructor__(kind: ent.ux.ExternalTool, unit: <none>, obj: ent.Unit, eid: h3d.scene.Object, _: Int) {
    this.ikind = kind;
    // get@532
    this.inf = $Data.item.byId.get(kind);
    this.unit = unit;
    this.obj = obj;
    this.eid = eid;
  }

  function getEquipmentID(): Int {
    return this.eid;
  }

  function playFx(opts: other, params: other, _: haxe.ds.StringMap): gfx.FxHandler {
    if (opts == null) {
      opts = new dynobj@10325();
    }
    if (opts.follow == null) {
      opts.follow = this.obj;
    }
    // playFx@5432
    return this.unit.playFx(res, opts, params);
  }

  function getPrefab(): hrt.prefab.Resource {
    return null;
  }

  function loadObject(): h3d.scene.Object {
    var res = this.getPrefab();
    if (res == null) {
      return null;
    }
    // loadPrefab@13681
    var o = $Game._inst.cache.loadPrefab(res, null, null);
    if (o != null) {
      // addChild@3909
      this.unit.obj.addChild(o);
      // applyAnimationTransform@3893
      o.applyAnimationTransform(true);
    }
    return o;
  }

  function isEnabled(): Bool {
    // getEquippedItemState@8843
    var eitem = this.unit.getEquippedItemState(this.eid);
    var skills = this.inf.props.skills;
    if (skills != null) {
      while (skills.length > 0) {
        reg8++;
        if (skills.length <= 0) {
          var entry = null;
        }
        entry = skills.array[0];
        // get_skill@1510
        // isSkillEnabled@10730
        if (eitem.isSkillEnabled(get_skill(entry).id, $Game._inst.me)) {
          return true;
        }
      }
    }
    return false;
  }

  function isActive(): Bool {
    // getEquippedItemState@8843
    var eitem = this.unit.getEquippedItemState(this.eid);
    var skills = this.inf.props.skills;
    if (skills != null) {
      while (skills.length > 0) {
        reg9++;
        if (skills.length <= 0) {
          var entry = null;
        }
        entry = skills.array[0];
        // get_skill@1510
        if (get_skill(entry).id == this.unit.activeSkill) {
          // isSkillEnabled@10730
        }
        if (!eitem.isSkillEnabled(get_skill(entry).id, $Game._inst.me)) {
        }
        if (get_skill(entry).props.isCombatSkill) {
          if (this.unit.toolTarget != null) {
            if (this.unit.combat != null) {
              return true;
            }
          }
        }
      }
    }
    return false;
  }

  function loadFx(_: hrt.prefab.Resource): hrt.prefab.fx.FXAnimation {
    // loadPrefab@13681
    // toFx@22563
    return toFx($Game._inst.cache.loadPrefab(p, null, null));
  }

  function update(_: Float) {
    if (this.showHeatFxs) {
      if (this.heatFx == null) {
        // loadCache@11798
        // fromPrefabRes@21634
        new dynobj@10325()["loop"] = true;
        // playFx@10744
        this.heatFx = this.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/Ship/Explosion/Warning_ToolMalfunction.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
      }
      if (this.heatShader == null) {
        // loadCache@11798
        // fromPrefabRes@21634
        new dynobj@10325()["loop"] = true;
        // playFx@10744
        this.heatShader = this.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/Ship/Explosion/Overheat_ToolMalfunction.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
        if (this.heatShader.alpha != 0) {
          this.heatShader.changed = true;
        }
        this.heatShader.alpha = 0;
      }
    }
    if (this.heatShader.alpha != this.heatShader.alpha + dt * 2) {
      this.heatShader.changed = true;
    }
    this.heatShader.alpha = this.heatShader.alpha + dt * 2;
    if (this.heatFx != null) {
      // remove@6022
      this.heatFx.remove(null);
      this.heatFx = null;
    }
    if (this.heatShader != null) {
    }
    if (this.heatShader.alpha != this.heatShader.alpha - dt * 2) {
      this.heatShader.changed = true;
    }
    this.heatShader.alpha = this.heatShader.alpha - dt * 2;
    if (this.heatShader.alpha == 0) {
      // remove@6022
      this.heatShader.remove(null);
      this.heatShader = null;
    }
  }

  function remove() {
    if (this.obj != null) {
      if (this.obj != null) {
        if (this.obj.parent != null) {
          // removeChild@3915
          this.obj.parent.removeChild(this.obj);
        }
      }
    }
  }

  function canPlayEffect(_: <none>): Bool {
    var found = false;
    if (this.inf.props.skills != null) {
      while (this.inf.props.skills.length > 0) {
        reg7++;
        if (this.inf.props.skills.length <= 0) {
          var entry = null;
        }
        entry = this.inf.props.skills.array[0];
        // get_skill@1510
        if (get_skill(entry).id == skill) {
          found = true;
          break;
        }
      }
    }
    if (!found) {
      return false;
    }
    // getEquippedItemState@8843
    var eitem = this.unit.getEquippedItemState(this.eid);
    // isSkillEnabled@10730
    if (!eitem.isSkillEnabled(skill, $Game._inst.me)) {
      return false;
    }
    return true;
  }

  function playEffect(_: <none>) {}

  function endEffect() {}
}

