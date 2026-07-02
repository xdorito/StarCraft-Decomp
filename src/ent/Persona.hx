// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.Persona extends ent.UnitFps {
  var player: st.Player;
  var location: other;
  var animState: <none>;
  var appearance: hxbit.ObjProxy_ba664651a841eaa7615a7c5eabd842ed;
  var inHandItem: other;
  var equipmentPreset: hxbit.ArrayProxyData;
  var skillsPreset: hxbit.ArrayProxyData;
  var systems: st.PersonaSystems;
  var currentHangar: hxbit.ArrayProxyData;
  var buildingPreviews: hxbit.ArrayProxyData;
  var prevIsFPS: Bool;
  var tpsLocomotion: logic.LocomotionController;
  var fpsLocomotion: logic.LocomotionController;
  var tpsObj: prefab.NpcObject;
  var fpsObj: prefab.NpcObject;
  var tpsHandAttach: h3d.scene.Object;
  var fpsHandAttach: h3d.scene.Object;
  var inHandObj: h3d.scene.Object;
  var tpsAnimation: h3d.anim.Animation;
  var skipAnim: Bool;
  var toolCache: haxe.ds.StringMap;
  var move: h3d.VectorImpl;
  var movePlane: h3d.VectorImpl;
  var deltaRot: h3d.Quat;
  var locoPrevPos: h3d.VectorImpl;
  var locoPrevRot: h3d.Quat;
  var dustFx: gfx.FxHandler;
  var standBody: other;
  var crouchBody: other;
  var lastFloorContact: other;
  var healStartDelay: Float;
  var healTickDelay: Float;
  var hpBar: ui.win.persona.PersonaHealthBar;
  var checksEnabled: Bool;
  var : other;
  static var play__prevAnim_32410: shiro.debug.GenWatchObj;
  static var play__locoOpt_blendDuration_32474: shiro.debug.GenWatchObj;
  static var FPS_SUFFIX: <none>;
  static var TOOL_PREFIX: <none>;
  static var __clid: Int;

  static function createRandomAppearance(woman: other): hxbit.ObjProxy_ba664651a841eaa7615a7c5eabd842ed {
    woman = if (woman == null) {
      false;
    } else {
      woman;
    };
    // getPossibleAppearance@10487
    var max = getPossibleAppearance(woman, false);
    var face = 2;
    // getPreferedFaceColor@14453
    var faceColor = getPreferedFaceColor(woman, face);
    // random@386
    if (max.skins.length <= random(max.skins.length)) {
    }
    // fromKind@2125
    // random@386
    if (max.hairs.length <= random(max.hairs.length >> 1)) {
    }
    // random@386
    if (max.hairColors.length <= random(max.hairColors.length)) {
    }
    // random@386
    if (max.hairColors.length <= random(max.hairColors.length)) {
    }
    if (max.eyeColors.length <= max.eyeColors.length) {
    }
    return new hxbit.ObjProxy_ba664651a841eaa7615a7c5eabd842ed@1149(fromKind(max.skins.array[random(max.skins.length)].id), max.eyeColors.array[max.eyeColors.length], face, faceColor, max.hairs.array[random(max.hairs.length >> 1)], max.hairColors.array[random(max.hairColors.length)], max.hairColors.array[random(max.hairColors.length)], woman);
  }

  static function getSkillsFromItem(item: st.ItemBase, skills: hl.types.ArrayObj): hl.types.ArrayObj {
    // getKind@6667
    // getSkillsFromItemKind@20616
    return getSkillsFromItemKind(item.getKind(), skills);
  }

  static function getPossibleAppearance(woman: Bool, all: other): other {
    all = if (all == null) {
      true;
    } else {
      all;
    };
    if (all) {
    }
    if (woman) {
    }
    // getHairOptions@14452
    var hairs = getHairOptions(woman, false);
    // resolveValue@500
    if (resolveValue("PriorityHairs") == null) {
      // thrown@23
      throw thrown("assert")
    }
    if (resolveValue("PriorityHairs").constructorIndex == 7) {
      var l = resolveValue("PriorityHairs").0;
      // alloc_array@333
      // <none>@334
      var prio = <none>(alloc_array([missing expr], 0));
      while (l.length > 0) {
        reg12++;
        if (l.length <= 0) {
          var v = null;
        }
        v = l.array[0];
        // get_val@669
        if (get_val(v).constructorIndex == 11) {
          var i = get_val(v).0;
        }
        // thrown@23
        throw thrown("assert")
        // push@64
      }
    } else {
      // thrown@23
      throw thrown("assert")
    }
    // closure : <none>@28088
    if (prio.<none> == null) {
    } else {
      // closure : <none>@22113
    }
    // sort@68
    hairs.sort(prio.<none>.<none>);
    // unshift@71
    hairs.unshift(null);
    // getFaceCount@14451
    // alloc_array@333
    // <none>@334
    while (getHairColorOptions().length > 0) {
      if (getHairColorOptions().length <= 0) {
      }
      0++;
      // push@64
    }
    // alloc_array@333
    // <none>@334
    while (getEyeColorOptions().length > 0) {
      if (getEyeColorOptions().length <= 0) {
      }
      0++;
      // push@64
    }
    // alloc_array@333
    // <none>@334
    while ($Data.custo.all.length > 0) {
      reg19++;
      if ($Data.custo.all.length <= 0) {
        var c = null;
      }
      c = $Data.custo.all.array[0];
      if (c.group == 0) {
        if (c.props.isDefault) {
          // push@64
        }
      }
    }
    return {eyeColors: <none>(alloc_array([missing expr], 0)), faceCount: getFaceCount(woman), hairColors: <none>(alloc_array([missing expr], 0)), hairs: hairs, skinColors: getSkinColors(), skins: <none>(alloc_array([missing expr], 0))};
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.Persona) {
    // set_player@10153
    // doUnserialize@28091
    var __e = doUnserialize(__ctx);
    // set_location@10086
    // getString@5142
    var v0 = __ctx.getString();
    // set_animState@10048
    // getInt@5133
    var fbits = __ctx.getInt();
    if (fbits == 0) {
      // set_appearance@10160
    } else {
      fbits--;
      var hairColor2_ = null;
      var hairColor_ = null;
      var hair_ = null;
      var eyeColor_ = null;
      // getInt64@362
      __ctx.inPos = __ctx.inPos + 8;
      var v2 = __ctx.input.getInt64(__ctx.inPos);
      if (fbits && 1 != 0) {
        // getString@5142
        eyeColor_ = __ctx.getString();
      }
      // getInt@5133
      var face_ = __ctx.getInt();
      // getInt@5133
      var faceColor_ = __ctx.getInt();
      if (fbits && 2 != 0) {
        // getString@5142
        hair_ = __ctx.getString();
      }
      if (fbits && 4 != 0) {
        // getString@5142
        hairColor_ = __ctx.getString();
      }
      if (fbits && 8 != 0) {
        // getString@5142
        hairColor2_ = __ctx.getString();
      }
      reg22++;
      __ctx.inPos = reg22;
      // get@351
      var woman_ = if (__ctx.input.get(__ctx.inPos) != 0) {
        true;
      } else {
        false;
      };
    }
    if (fbits == 0) {
    } else {
      fbits--;
      while (fbits > 0) {
        reg21++;
        reg30++;
        if (reg30 == 0) {
          var e0 = null;
        }
        __ctx.inPos--;
        e0 = [missing expr];
        if (null.length <= 0) {
        }
        null.array[0] = e0;
      }
    }
    if (null == null) {
    } else {
      while (null.length > 0) {
        if (null.length <= 0) {
        }
        0++;
        if (null.array[0] != null) {
          if (new hxbit.ArrayProxyData@935(null) == null) {
          }
          if (new hxbit.ArrayProxyData@935(null). == null) {
          }
        }
      }
    }
    if (reg13 == 0) {
    } else {
      reg13--;
      while (reg13 > 0) {
        reg21++;
        reg30++;
        if (reg30 == 0) {
          e0 = null;
        }
        __ctx.inPos--;
        e0 = [missing expr];
        if (null.length <= 0) {
        }
        null.array[0] = e0;
      }
    }
    if (null == null) {
    } else {
      while (null.length > 0) {
        if (null.length <= 0) {
        }
        0++;
        if (null.array[0] != null) {
          if (new hxbit.ArrayProxyData@935(null) == null) {
          }
          if (new hxbit.ArrayProxyData@935(null). == null) {
          }
        }
      }
    }
    if (__ctx.visibilityGroups && 2 != 0) {
    }
    if (!__ctx.forSave) {
      if (__ctx.visibilityGroups && 2 != 0) {
        if (__ctx.visibilityGroups && 2 == 0) {
        } else {
          __ctx.visibilityGroups && 2--;
          while (__ctx.visibilityGroups && 2 > 0) {
            reg21++;
            e0 = __ctx.usedStructs(ent.$Ship, ent.$Ship.__clid);
            if (null.length <= 0) {
            }
            null.array[0] = e0;
          }
        }
        if (null == null) {
        }
      }
    }
    if (!__ctx.forSave) {
      if (reg13 == 0) {
      } else {
        reg13--;
        while (reg13 > 0) {
          reg21++;
          e0 = __ctx.usedStructs(ent.b.$BuildingPreviewReplicator, ent.b.$BuildingPreviewReplicator.__clid);
          if (null.length <= 0) {
          }
          null.array[0] = e0;
        }
      }
      if (null == null) {
      }
    }
  }

  static function getHandsItem(preset: hl.types.ArrayObj): other {
    while (preset.length > 0) {
      if (preset.length <= 0) {
        var e = null;
      }
      e = preset.array[0];
      0++;
      // getInfo@6670
      if (e.getInfo().type == "PlayerHands") {
        return Tool(e.<field13>());
      }
    }
    return null;
  }

  static function __constructor__(player: ent.Persona, system: st.Player, _: ent.System) {
    this.checksEnabled = false;
    this.healTickDelay = 0;
    this.healStartDelay = 0;
    this.locoPrevRot = null;
    this.locoPrevPos = null;
    this.deltaRot = new h3d.Quat@656(null, null, null, null);
    this.movePlane = new h3d.VectorImpl@664(0, 0, 0);
    this.move = new h3d.VectorImpl@664(0, 0, 0);
    this.prevIsFPS = false;
    this.animState = "Locomotion";
    this.location = [unknown enum variant];
    if ([missing expr] == ent.$Persona) {
    }
  }

  static function getItemWithSkillFromPreset(preset: hl.types.ArrayObj, skill: <none>): st.ItemBase {
    while (preset.length > 0) {
      if (preset.length <= 0) {
        var e = null;
      }
      e = preset.array[0];
      0++;
      // getInfo@6670
      var itemInf = e.getInfo();
      if (itemInf.props.skills != null) {
        while (itemInf.props.skills.length > 0) {
          reg4++;
          if (itemInf.props.skills.length <= 0) {
            var skillLine = null;
          }
          skillLine = itemInf.props.skills.array[0];
          if (skillLine.skill == skill) {
            return e.<field13>();
          }
        }
      }
    }
    return null;
  }

  static function getSkillsFromItems(preset: hl.types.ArrayObj): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var skills = <none>(alloc_array([missing expr], 0));
    while (preset.length > 0) {
      if (preset.length <= 0) {
        var e = null;
      }
      e = preset.array[0];
      0++;
      // getSkillsFromItem@10490
    }
    return skills;
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.Persona) {
    if (__this.player == null) {
    } else {
      if (__this.player. == null) {
        __this.player. = __this.player;
      }
    }
    __ctx.input(__this.player);
    // set@533
    __ctx.usedEnums.set("ent.PersonaLocation", true);
    // doSerialize@28089
    doSerialize(__ctx, __this.location);
    // addString@5139
    __ctx.addString(__this.animState);
    var v = __this.appearance;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      var fbits = 0;
      if (v.eyeColor != null) {
        fbits = fbits || 1;
      }
      if (v.hair != null) {
        fbits = fbits || 2;
      }
      if (v.hairColor != null) {
        fbits = fbits || 4;
      }
      if (v.hairColor2 != null) {
        fbits = fbits || 8;
      }
      // addInt@5121
      __ctx.addInt(fbits + 1);
      // addInt64@5123
      __ctx.addInt64(v.custo);
      if (fbits && 1 != 0) {
        // addString@5139
        __ctx.addString(v.eyeColor);
      }
      // addInt@5121
      __ctx.addInt(v.face);
      // addInt@5121
      __ctx.addInt(v.faceColor);
      if (fbits && 2 != 0) {
        // addString@5139
        __ctx.addString(v.hair);
      }
      if (fbits && 4 != 0) {
        // addString@5139
        __ctx.addString(v.hairColor);
      }
      if (fbits && 8 != 0) {
        // addString@5139
        __ctx.addString(v.hairColor2);
      }
      // addBool@5126
      __ctx.addBool(v.woman);
    }
    // set@533
    __ctx.usedEnums.set("ent.InHandItem", true);
    // doSerialize@28090
    doSerialize(__ctx, __this.inHandItem);
    if (__this.equipmentPreset == null) {
    }
    if (__this.equipmentPreset.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.equipmentPreset.array.length + 1);
      while (__this.equipmentPreset.array.length > 0) {
        if (__this.equipmentPreset.array.length <= 0) {
        }
        0++;
        if (__this.equipmentPreset.array.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        __this.equipmentPreset.array.array[0].<field17>(__ctx);
      }
    }
    if (__this.skillsPreset == null) {
    }
    if (__this.skillsPreset.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.skillsPreset.array.length + 1);
      while (__this.skillsPreset.array.length > 0) {
        if (__this.skillsPreset.array.length <= 0) {
        }
        0++;
        if (__this.skillsPreset.array.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        // serialize@10220
        __this.skillsPreset.array.array[0].serialize(__ctx);
      }
    }
    if (__ctx.visibilityGroups && 2 != 0) {
      if (__this.systems == null) {
      } else {
        if (__this.systems. == null) {
          __this.systems. = __this.systems;
        }
      }
      __ctx.input(__this.systems);
    }
    if (!__ctx.forSave) {
      if (__ctx.visibilityGroups && 2 != 0) {
        if (__this.currentHangar == null) {
        }
        if (__this.currentHangar.array == null) {
          // addByte@5118
          __ctx.addByte(0);
        } else {
          // addInt@5121
          __ctx.addInt(__this.currentHangar.array.length + 1);
          while (__this.currentHangar.array.length > 0) {
            if (__this.currentHangar.array.length <= 0) {
            }
            0++;
            if (__this.currentHangar.array.array[0] == null) {
            }
            if (__this.currentHangar.array.array[0]. == null) {
              __this.currentHangar.array.array[0]. = __this.currentHangar.array.array[0];
            }
            __ctx.input(__this.currentHangar.array.array[0]);
          }
        }
      }
    }
    if (!__ctx.forSave) {
      if (__this.buildingPreviews == null) {
      }
      if (__this.buildingPreviews.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.buildingPreviews.array.length + 1);
        while (__this.buildingPreviews.array.length > 0) {
          if (__this.buildingPreviews.array.length <= 0) {
          }
          0++;
          if (__this.buildingPreviews.array.array[0] == null) {
          }
          if (__this.buildingPreviews.array.array[0]. == null) {
            __this.buildingPreviews.array.array[0]. = __this.buildingPreviews.array.array[0];
          }
          __ctx.input(__this.buildingPreviews.array.array[0]);
        }
      }
    }
  }

  function isCurrentServer(): Bool {
    // isCurrentServer@6904
    return this.player.isCurrentServer();
  }

  function get_isMe(): Bool {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (this.player == get_value(st.$State.CURRENT_MODE).0.me) {
    }
    return false;
  }

  function get_isFPS(): Bool {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (this.player == get_value(st.$State.CURRENT_MODE).0.me) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        // isCockpitViewActive@13615
      }
    }
    if (false) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (get_value(st.$State.CURRENT_MODE).0.ctrl != null) {
      }
      if (null != null) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        if (get_value(st.$State.CURRENT_MODE).0.ctrl != null) {
        }
        if (null.cameraFollowMode == [unknown enum variant]) {
        }
        return false;
      }
      return true;
    }
    return false;
  }

  function get_curObj(): prefab.NpcObject {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (this.player == get_value(st.$State.CURRENT_MODE).0.me) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        // isCockpitViewActive@13615
      }
    }
    if (false) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (get_value(st.$State.CURRENT_MODE).0.ctrl != null) {
      }
      if (null != null) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        if (get_value(st.$State.CURRENT_MODE).0.ctrl != null) {
        }
        if (null.cameraFollowMode == [unknown enum variant]) {
        }
      }
    }
    if (false) {
      return this.fpsObj;
    }
    return this.tpsObj;
  }

  function get_showHelmet(): Bool {
    if (this.tpsObj != null) {
      return this.tpsObj.showHelmet;
    }
    return null;
  }

  function get_showGear(): Bool {
    if (this.tpsObj != null) {
      return this.tpsObj.showGear;
    }
    return null;
  }

  function get_showWatch(): Bool {
    if (this.tpsObj != null) {
      return this.tpsObj.showWatch;
    }
    return null;
  }

  function set_showHelmet(_: Bool): Bool {
    if (this.tpsObj != null) {
      // set_showHelmet@10352
      return this.tpsObj.set_showHelmet(b);
    }
    return null;
  }

  function set_showGear(_: Bool): Bool {
    if (this.tpsObj != null) {
      // set_showGear@10353
      return this.tpsObj.set_showGear(b);
    }
    return null;
  }

  function set_showWatch(_: Bool): Bool {
    if (this.tpsObj != null) {
      // set_showWatch@10354
      return this.tpsObj.set_showWatch(b);
    }
    return null;
  }

  function set_animState(_: <none>): <none> {
    if (a == null) {
      a = "Locomotion";
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (this.player != get_value(st.$State.CURRENT_MODE).0.me) {
        if (this.obj != null) {
          if (a == "Locomotion") {
            // resetLocomotion@10078
            this.resetLocomotion();
          } else {
            // playTpsAnim@10123
            this.playTpsAnim(a, this.animState, null);
          }
        }
      }
    }
    if (this.animState != a) {
      // networkSetBit@5031
      this.networkSetBit(22);
    }
    this.animState = a;
    return a;
  }

  function set_inHandItem(_: other): other {
    if (this.inHandItem == it) {
      return it;
    }
    var prev = this.inHandItem;
    // type_enum_eq@16377
    if (!type_enum_eq(this.inHandItem, it)) {
      // networkSetBit@5031
      this.networkSetBit(24);
    }
    this.inHandItem = it;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      // refreshInHandItem@10110
      this.refreshInHandItem(prev);
    }
    return this.inHandItem;
  }

  function getMaxHealth(): Float {
    return $Const.PersonaMaxDamages;
  }

  function getHitDamages(): Float {
    var dmg = $Const.PersonaHandsDamage;
    if (this.inHandItem != null) {
      switch (this.inHandItem.constructorIndex) {
        case 0:
          var item = this.inHandItem.0;
          dmg = item.<field9>("Damage", dmg, null);
        case 1:
          var el = this.inHandItem.0;
      }
    }
    return dmg;
  }

  function networkAllow(propId: Int, client: Int, _: other): Bool {
    if (op != 2) {
    }
    if (op == 0) {
      var p = client;
      // allowAccess@10053
      return this.allowAccess(p);
    }
    // networkAllow@5488
    return this.networkAllow(op, propId, client);
  }

  function allowAccess(_: st.Player): Bool {
    if (this.player == player) {
    }
    return false;
  }

  function isInWorld(): Bool {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (this.player == get_value(st.$State.CURRENT_MODE).0.me) {
      return true;
    }
    if (!this.player.connected) {
      return false;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (!get_value(st.$State.CURRENT_MODE).0.me.solo) {
    }
    if (this.player.solo) {
      return false;
    }
    // isInWorld@5363
    return this.isInWorld();
  }

  function isInside(): Bool {
    switch (this.location.constructorIndex) {
      default:
        return true;
        return false;
        return false;
    }
  }

  function init() {
    // init@5366
    this.init();
    // syncLocation@10089
    this.syncLocation();
  }

  function rpcTriggerActivateShip__impl(_: ent.Ship) {
    // executeLocalRPC@5364
    if (!this.executeLocalRPC(16)) {
      return;
    }
    // activate@9090
    ship.activate();
  }

  function postInit(): Bool {
    // postInit@5372
    if (!this.postInit()) {
      return false;
    }
    if (this.inHandItem != null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = false;
      // <none>@334
      var cancel = <none>(alloc_array([missing expr], 1));
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        // closure capture
        <construct0>().0 = cancel;
        // closure capture
        <construct0>().1 = this;
        // closure : <none>@28093
        (_: other) -> {
          if (reg0.1.inHandItem.constructorIndex == 1) {
            var e = reg0.1.inHandItem.0;
            // isInWorld@9690
            if (!e.isInWorld()) {
              return;
            }
            if (e.obj == null) {
              if (reg0.0.length <= 0) {
                // __expand@84
                reg0.0.__expand(0);
              }
              reg0.0.array[0] = true;
              return;
            }
          }
          // refreshInHandItem@10110
          reg0.1.refreshInHandItem(null);
        }();
      }
      if (cancel.length <= 0) {
      }
      if (cancel.array[0]) {
        return false;
      }
    }
    return true;
  }

  function initObject() {
    // initObject@8724
    this.initObject();
    this.prevIsFPS = false;
    // switchModels@10105
    this.switchModels(true);
    this.currentAnim = "Locomotion";
    this.tpsLocomotion = new logic.LocomotionController@1152(this.tpsObj);
    this.tpsLocomotion.enableHeadLook = false;
    // set_fps@10361
    // closure : onAnimEvent@10119
    // setEvents@10379
    this.tpsLocomotion.setEvents(this.onAnimEvent);
    var objStand = this.obj.cullingCollider("collisionStand");
    var objCrouch = this.obj.cullingCollider("collisionCrouch");
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (this.player == get_value(st.$State.CURRENT_MODE).0.me) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      new dynobj@10325()["fullMesh"] = true;
      new dynobj@10325()["basicShapes"] = true;
      // objectToDynamic@5353
      this.standBody = get_value(st.$State.CURRENT_MODE).0.physics.objectToDynamic(objStand, new dynobj@10325());
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      new dynobj@10325()["fullMesh"] = true;
      new dynobj@10325()["basicShapes"] = true;
      // objectToDynamic@5353
      this.crouchBody = get_value(st.$State.CURRENT_MODE).0.physics.objectToDynamic(objCrouch, new dynobj@10325());
      this.fpsLocomotion = new logic.LocomotionController@1152(this.fpsObj);
      this.fpsLocomotion.enableHeadLook = false;
      // set_fps@10361
      this.hpBar = new ui.win.persona.PersonaHealthBar@1161(this);
    }
    if (objStand != null) {
      if (objStand.parent != null) {
        // removeChild@3915
        objStand.parent.removeChild(objStand);
      }
    }
    if (objCrouch != null) {
      if (objCrouch.parent != null) {
        // removeChild@3915
        objCrouch.parent.removeChild(objCrouch);
      }
    }
  }

  function postInitObject() {
    // postInitObject@5376
    this.postInitObject();
    if (this.player.currentShip != null) {
      if (this.player.currentShip != null) {
      }
      // onEnterShip@10181
      this.onEnterShip(null);
    } else {
      // onExitShip@10182
      this.onExitShip();
    }
  }

  function dispose() {
    // dispose@5371
    this.dispose();
    if (this.fpsLocomotion != null) {
      // dispose@10382
      this.fpsLocomotion.dispose();
    }
    if (this.tpsLocomotion != null) {
      // dispose@10382
      this.tpsLocomotion.dispose();
    }
  }

  function getCustomizedPrefabNpc(): prefab.Npc {
    var prefabNpc = null;
    if (this.setup == null) {
      // initPrefab@5375
    }
    var p = this.setup.prefab.reloadedVersion();
    if (p._children != null) {
    }
    if (hrt.prefab.$Prefab.NULL_CHILDREN != null) {
      if (p._children != null) {
      }
    }
    var c = new haxe.iterators.ArrayIterator@8845(reg12);
    while (c.hasNext()) {
      c = c.next();
      // isOfType@387
      if (isOfType(c, prefab.$Npc)) {
        prefabNpc = c.editorOnly(null, null, null);
        break;
      }
    }
    prefabNpc.woman = this.appearance.woman;
    prefabNpc.face = this.appearance.face;
    prefabNpc.faceColor = this.appearance.faceColor;
    prefabNpc.hair = this.appearance.hair;
    prefabNpc.hairColor = this.appearance.hairColor;
    prefabNpc.hairColor2 = this.appearance.hairColor2;
    prefabNpc.eyeColor = this.appearance.eyeColor;
    // getSkin@10112
    // load@14468
    // toPrefab@11790
    // get@4782
    var custoNpc = load(this.getSkin().prefab).toPrefab().reloadedVersion().get(prefab.$Npc, null);
    prefabNpc.cloth = custoNpc.cloth;
    prefabNpc.mat = custoNpc.mat;
    // copy@78
    prefabNpc.accessories = custoNpc.accessories.copy();
    return prefabNpc;
  }

  function findDropPos(_: h3d.VectorImpl): h3d.VectorImpl {
    // getRotation@8738
    // toMatrix@4363
    var m = this.getRotation().toMatrix(null);
    m._41 = this.x;
    m._42 = this.y;
    m._43 = this.z;
    m._41 = desired.x;
    m._42 = desired.y;
    m._43 = desired.z;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // bumpOut@5345
    return bumpOut(get_value(st.$State.CURRENT_MODE).0.physics, this.standBody, m, null, null);
  }

  function createObject() {
    // createObject@5378
    this.createObject();
    // getCustomizedPrefabNpc@10062
    var prefabNpc = this.getCustomizedPrefabNpc();
    if (prefabNpc == null) {
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "NPC prefab not found");
      if (null != null) {
      }
      if (null != null) {
      }
      // toString@14286
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 102;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace(toString(callStack()));
      shiro.online.$Log.maxErrorCount = 10;
      if (null == null) {
      }
      // fillExtra@14389
      fillExtra(new dynobj@10325());
      // aggregate@14390
      aggregate("stats.errors.sum", 1);
      // logError@14303
      logError("spacecraft", getVersion(), "NPC prefab not found", false, new dynobj@10325(), null, null);
      return;
    }
    while (this.obj.children.length > 0) {
      reg23++;
      if (this.obj.children.length <= 0) {
        var c = null;
      }
      c = this.obj.children.array[0];
      // isOfType@387
      if (isOfType(c, prefab.$NpcObject)) {
        // removeChild@3915
        this.obj.removeChild(c);
        break;
      }
    }
    // make@14442
    var prefabTPS = prefabNpc.make(null);
    this.tpsObj = prefabTPS.obj;
    this.tpsObj.name = "Model";
    // getObjectByName@3907
    this.tpsHandAttach = this.tpsObj.getObjectByName("ATTACH_Local_R");
    // addChildAt@3910
    this.obj.addChildAt(this.tpsObj, 0);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (this.player == get_value(st.$State.CURRENT_MODE).0.me) {
      // set_isFPS@14428
      // make@14442
      var prefabFPS = prefabNpc.make(null);
      this.fpsObj = prefabFPS.obj;
      this.fpsObj.name = "ModelFPS";
      if (this.fpsObj.hair != null) {
        this.fpsObj.hair.flags = this.fpsObj.hair.flags && 2 ^ -1;
      }
      // getObjectByName@3907
      this.fpsHandAttach = this.fpsObj.getObjectByName("ATTACH_Local_R");
      // addChildAt@3910
      this.obj.addChildAt(this.fpsObj, 0);
    }
    if (this.tpsObj != null) {
      // set_showWatch@10354
    }
    if (this.tpsObj != null) {
      // set_showGear@10353
    }
    if (this.tpsObj != null) {
      // set_showHelmet@10352
    }
  }

  function getModel(): hxd.res.Resource {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (this.player == get_value(st.$State.CURRENT_MODE).0.me) {
      // loadCache@11798
      return get_loader().loadCache("prefabs/persona/personaFPS.prefab", hrt.prefab.$Resource);
    }
    // loadCache@11798
    return get_loader().loadCache("prefabs/persona/persona.prefab", hrt.prefab.$Resource);
  }

  function initHud(_: h2d.Object) {
    // initHud@5400
    this.initHud(content);
    if (this.hud != null) {
      this.hud.cameraRelative = true;
    }
  }

  function makeHud(): h2d.Object {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (this.player == get_value(st.$State.CURRENT_MODE).0.me) {
      return null;
    }
    var soh = new ui.comp.hud.PersonaHud@17302(this, null);
    soh.discoverable = false;
    return soh;
  }

  function getName(): <none> {
    // getName@6895
    return this.player.getName();
  }

  function debugGetName(): <none> {
    if (this.player == null) {
      return "<no_player_set>";
    }
    // getName@6895
    return this.player.getName();
  }

  function getLocalUp(): h3d.VectorImpl {
    if (this.location.constructorIndex == 2) {
      var p = this.location.0;
    } else {
      // math_sqrt@15808
    }
    return new h3d.VectorImpl@664(this.x - p.x * 1 / math_sqrt(0), this.y - p.y * 1 / math_sqrt(0), this.z - p.z * 1 / math_sqrt(0));
    return new h3d.VectorImpl@664(0, 0, 1);
  }

  function clientAuthority(_: st.Player): Bool {
    if (player != null) {
    }
    if (this.player != player) {
    }
    return true;
  }

  function hasServerUpdate(): Bool {
    return true;
  }

  function hasServerRegularUpdate(): Bool {
    return true;
  }

  function serverUpdate(_: Float) {
    // serverUpdate@8770
    this.serverUpdate(dt);
    // isInInstanceType@10085
    if (!this.isInInstanceType(1)) {
      this.healStartDelay = this.healStartDelay + dt;
    } else {
      this.healTickDelay = this.healTickDelay + dt;
      // healDamages@10023
      this.healDamages($Const.PersonaHealAmount, false);
      this.healTickDelay = 0;
    }
  }

  function onDisconnect() {
    while (this.buildingPreviews.array.length > 0) {
      if (this.buildingPreviews.obj != null) {
      }
      // pop@63
      // remove@5078
      this.buildingPreviews.array.pop().remove();
    }
  }

  function update(_: Float) {
    // update@8751
    this.update(dt);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (this.player == get_value(st.$State.CURRENT_MODE).0.me) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (this.player == get_value(st.$State.CURRENT_MODE).0.me) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
          } else {
            // thrown@23
            throw thrown("Can't access game on server")
          }
          // isCockpitViewActive@13615
        }
      }
      var fps = if (false) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        if (get_value(st.$State.CURRENT_MODE).0.ctrl != null) {
        }
        if (null != null) {
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
          } else {
            // thrown@23
            throw thrown("Can't access game on server")
          }
          if (get_value(st.$State.CURRENT_MODE).0.ctrl != null) {
          }
          if (null.cameraFollowMode == [unknown enum variant]) {
          }
          false;
        } else {
          true;
        };
      } else {
        false;
      };
      if (this.prevIsFPS != fps) {
        this.prevIsFPS = fps;
        // switchModels@10105
        this.switchModels(!fps);
      }
      // isInside@10055
      if (this.isInside()) {
      }
      if (!$Main.PREFS.forceShowHelmet) {
      }
      if (this.tpsObj != null) {
        // set_showHelmet@10352
      }
      // updateDustFx@10080
      this.updateDustFx();
    }
    // updateLocomotion@10079
    this.updateLocomotion(dt);
    if (this.buildingPreviews == null) {
    }
    while (this.buildingPreviews.array.length > 0) {
      reg10++;
      if (this.buildingPreviews.array.length <= 0) {
        var b = null;
      }
      b = this.buildingPreviews.array.array[0];
      // clientUpdate@17323
      b.clientUpdate();
    }
  }

  function clientRegularUpdate(_: Float) {
    // clientRegularUpdate@5389
    this.clientRegularUpdate(dt);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (this.player == get_value(st.$State.CURRENT_MODE).0.me) {
      // clientRegularUpdate@10415
      this.systems.clientRegularUpdate(dt);
    }
  }

  function resetLocomotion() {
    if (this.fpsLocomotion != null) {
      // stopAction@10381
      this.fpsLocomotion.stopAction();
    }
    // stopAction@10381
    this.tpsLocomotion.stopAction();
    this.currentAnim = "Locomotion";
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (this.player == get_value(st.$State.CURRENT_MODE).0.me) {
      // syncAnim@10121
      this.syncAnim("Locomotion");
    }
  }

  function updateLocomotion(_: Float) {
    if (this.obj == null) {
      return;
    }
    if (this.allowBreakCurrentAnim != null) {
      if (this.allowBreakCurrentAnim()) {
        this.allowBreakCurrentAnim = null;
        // resetLocomotion@10078
        this.resetLocomotion();
      }
    }
    var objPos.x = this.obj.x;
    var objPos.y = this.obj.y;
    var objPos.z = this.obj.z;
    if (this.locoPrevPos != null) {
      this.move.x = objPos.x - this.locoPrevPos.x;
      this.move.y = objPos.y - this.locoPrevPos.y;
      this.move.z = objPos.z - this.locoPrevPos.z;
    }
    // getRotationQuat@3952
    var objRot = new h3d.Quat@656(this.obj.getRotationQuat().x, this.obj.getRotationQuat().y, this.obj.getRotationQuat().z, this.obj.getRotationQuat().w);
    if (this.locoPrevRot != null) {
    }
    objRot = new h3d.Quat@656(null);
    // initInverse@4176
    null.initInverse(null);
    this.movePlane.x = this.movePlane.x * null._11 + this.movePlane.y * null._21 + this.movePlane.z * null._31;
    this.movePlane.y = this.movePlane.x * null._12 + this.movePlane.y * null._22 + this.movePlane.z * null._32;
    this.movePlane.z = this.movePlane.x * null._13 + this.movePlane.y * null._23 + this.movePlane.z * null._33;
    // math_sqrt@15808
    this.movePlane.x = this.movePlane.x * 1 / math_sqrt(0);
    this.movePlane.y = this.movePlane.y * 1 / math_sqrt(0);
    this.movePlane.z = this.movePlane.z * 1 / math_sqrt(0);
    this.movePlane.x = 0;
    this.movePlane.y = 0;
    this.movePlane.z = 0;
    var _this.x = 0;
    var _this.y = 0;
    var _this.z = 1;
    // toMatrix@4363
    _this.x = _this.x * objRot.toMatrix(null)._11 + _this.y * objRot.toMatrix(null)._21 + _this.z * objRot.toMatrix(null)._31;
    _this.y = _this.x * objRot.toMatrix(null)._12 + _this.y * objRot.toMatrix(null)._22 + _this.z * objRot.toMatrix(null)._32;
    _this.z = _this.x * objRot.toMatrix(null)._13 + _this.y * objRot.toMatrix(null)._23 + _this.z * objRot.toMatrix(null)._33;
    _this.x = 0;
    _this.y = 0;
    _this.z = 0;
    // math_sqrt@15808
    var sinHalfAngle = math_sqrt(this.deltaRot.x * this.deltaRot.x + this.deltaRot.y * this.deltaRot.y + this.deltaRot.z * this.deltaRot.z);
    // math_atan2@16707
    var angle = 2 * math_atan2(sinHalfAngle, this.deltaRot.w);
    _this.x = this.deltaRot.x / sinHalfAngle * angle;
    _this.y = this.deltaRot.y / sinHalfAngle * angle;
    _this.z = this.deltaRot.z / sinHalfAngle * angle;
    var rotateSpeed = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var walking = true;
    walking = false;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (this.player == get_value(st.$State.CURRENT_MODE).0.me) {
      this.fpsLocomotion.moveDirection.x = this.movePlane.y;
      this.fpsLocomotion.moveDirection.y = this.movePlane.x;
      this.fpsLocomotion.rotationSpeed = rotateSpeed;
      this.fpsLocomotion.walking = walking;
      // update@10378
      this.fpsLocomotion.update(dt);
    }
    this.tpsLocomotion.moveDirection.x = this.movePlane.y;
    this.tpsLocomotion.moveDirection.y = this.movePlane.x;
    this.tpsLocomotion.rotationSpeed = rotateSpeed;
    this.tpsLocomotion.walking = walking;
    // update@10378
    this.tpsLocomotion.update(dt);
    if (this.animState == "Climb") {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (this.player == get_value(st.$State.CURRENT_MODE).0.me) {
        if (this.animation != null) {
          this.animation.speed = this.move.x * this.move.x + this.move.y * this.move.y + this.move.z * this.move.z * $Const.PersonaLadderClimbAnimSpeed;
        }
      }
      if (this.tpsAnimation != null) {
        this.tpsAnimation.speed = this.move.x * this.move.x + this.move.y * this.move.y + this.move.z * this.move.z * $Const.PersonaLadderClimbAnimSpeed;
      }
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (this.player == get_value(st.$State.CURRENT_MODE).0.me) {
      if (this.inHandItem != null) {
        if (this.currentAnim == "Locomotion") {
          // isHoldingHeavyItem@10108
          var isHeavy = this.isHoldingHeavyItem(this.inHandItem);
          if (isHeavy) {
          }
          new dynobj@10325()["loop"] = true;
          // play@10120
          this.play("Tool_Idle", new dynobj@10325());
        }
      }
    }
    if (this.locoPrevPos == null) {
      this.locoPrevPos = new h3d.VectorImpl@664(0, 0, 0);
    }
    this.locoPrevPos.x = objPos.x;
    this.locoPrevPos.y = objPos.y;
    this.locoPrevPos.z = objPos.z;
    if (this.locoPrevRot == null) {
      this.locoPrevRot = new h3d.Quat@656(null, null, null, null);
    }
  }

  function updateDustFx() {
    if (this.dustFx == null) {
      return;
    }
    if (this.location.constructorIndex == 2) {
      var p = this.location.0;
      if (this.dustFx != null) {
        if (this.dustFx.visible != false) {
          this.dustFx.changed = true;
        }
        this.dustFx.visible = false;
      }
      if (this.dustFx != null) {
        var pos = new h3d.VectorImpl@664(this.x, this.y, this.z);
        // getGroundColorAt@7248
        var color = p.getGroundColorAt(pos);
        // getGroundGradientAt@7250
        var gradient = p.getGroundGradientAt(pos);
        // setParameter@6019
        this.dustFx.setParameter("color", color);
        if (this.dustFx.fx != null) {
          while (this.dustFx.fx.emitters.length > 0) {
            if (this.dustFx.fx.emitters.length <= 0) {
              var e = null;
            }
            e = this.dustFx.fx.emitters.array[0];
            0++;
            e.randomColor1 = new h3d.VectorImpl@664(color >> 16 && 255 * 0.00392156862745098, color >> 8 && 255 * 0.00392156862745098, color && 255 * 0.00392156862745098);
            e.randomColor2 = new h3d.VectorImpl@664(color >> 16 && 255 * 0.00392156862745098 * 0.5, color >> 8 && 255 * 0.00392156862745098 * 0.5, color && 255 * 0.00392156862745098 * 0.5);
            e.randomGradient = gradient;
          }
        }
      }
    } else {
      if (this.dustFx != null) {
        if (this.dustFx.visible != false) {
          this.dustFx.changed = true;
        }
        this.dustFx.visible = false;
      }
    }
  }

  function isInStation(_: ent.SpaceObject): Bool {
    if (this.location.constructorIndex == 1) {
      var st = this.location.0;
      if (station != null) {
      }
      if (station != st) {
      }
      return true;
    }
    return false;
  }

  function isOnDock(): Bool {
    if (this.location.constructorIndex == 1) {
      var st = this.location.0;
      var room = this.location.1;
      if (room && 63 != 63) {
      }
      if (room && 63 == 61) {
        return true;
      }
      if (st.soInf.props != null) {
        if (st.soInf.props.floors.length <= room && 63) {
        }
      }
      if (null != null) {
        // get_instance@781
      }
      if (null != null) {
      }
      if (null.props.flags && 1 << 0 != 0) {
      }
      return false;
    }
    return false;
  }

  function isInShipyard(): Bool {
    if (this.location.constructorIndex == 1) {
      var st = this.location.0;
      var room = this.location.1;
      if (st.soInf.props != null) {
        if (st.soInf.props.floors.length <= room && 63) {
        }
      }
      if (null != null) {
        // get_instance@781
      }
      if (null != null) {
      }
      if (null.props.flags && 1 << 2 != 0) {
      }
      return false;
    }
    return false;
  }

  function isInInstance(_: <none>): Bool {
    switch (this.location.constructorIndex) {
      default:
        return false;
        var st = this.location.0;
        var room = this.location.1;
        if (st.soInf.props != null) {
          if (st.soInf.props.floors.length <= room && 63) {
          }
        }
        var inf = if (null != null) {
          // get_instance@781
          get_instance(null);
        } else {
          null;
        };
        if (inf != null) {
          if (k != null) {
          }
        }
        if (inf.id == k) {
        }
        return false;
        var e = this.location.0;
        if (k != null) {
          // fromKind@811
        }
        if (e.instanceType != fromKind(k)) {
        }
        return true;
    }
  }

  function isInInstanceType(_: Int): Bool {
    switch (this.location.constructorIndex) {
      default:
        return false;
        var st = this.location.0;
        var room = this.location.1;
        if (st.soInf.props != null) {
          if (st.soInf.props.floors.length <= room && 63) {
          }
        }
        var inf = if (null != null) {
          // get_instance@781
          get_instance(null);
        } else {
          null;
        };
        if (inf != null) {
        }
        if (inf.type == type) {
        }
        return false;
        var e = this.location.0;
        // get@809
        if (get(e.instanceType).type == type) {
        }
        return false;
    }
  }

  function set_location(_: other): other {
    if (this.__host != null) {
    }
    if (this.__host.syncingProperties) {
      // type_enum_eq@16377
      if (!type_enum_eq(this.location, l)) {
        // networkSetBit@5031
        this.networkSetBit(21);
      }
      this.location = l;
      return l;
    }
    // type_enum_eq@16377
    if (!type_enum_eq(this.location, l)) {
      // get_value@15807
      switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
        case 0:
          // isCurrentServer@10038
          var sync = this.isCurrentServer();
        case 1:
          sync = true;
      }
      if (sync) {
        // preSyncLocation@10088
        this.preSyncLocation();
      }
      // type_enum_eq@16377
      if (!type_enum_eq(this.location, l)) {
        // networkSetBit@5031
        this.networkSetBit(21);
      }
      this.location = l;
      if (sync) {
        // syncLocation@10089
        this.syncLocation();
      }
    }
    return l;
  }

  function setLocation(_: other) {
    // type_enum_eq@16377
    if (!type_enum_eq(this.location, l)) {
      var prev = this.location;
      // set_location@10086
      // changeLocationId@8742
      this.changeLocationId();
      switch (l.constructorIndex) {
        case 2:
          var p = l.0;
        case 3:
          var b = l.0;
      }
      // set_planet@5511
      // event@6967
      this.player.event(LocationChanged(prev));
    }
  }

  function preSyncLocation() {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      switch (this.location.constructorIndex) {
        case 1:
          // set_currentHangar@10174
        case 3:
          if (this.inHandItem != null) {
            if (this.inHandItem.constructorIndex == 1) {
              // dropElement@10195
              this.dropElement(null);
            }
          }
          if (this.player.progress.backup != null) {
            // backupRestore@11421
            this.player.progress.backupRestore();
          }
      }
    }
  }

  function syncLocation() {
    if (this.location == null) {
      return;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      switch (reg1.location.constructorIndex) {
        case 0:
          if (reg1.player.currentShip != null) {
            if (reg1.player.currentShip.cinematicSystem != null) {
            }
            // set_currentSystem@8729
          }
          // set_instanceID@5367
        case 1:
          // get_system@5483
          // set_currentSystem@8729
          // getRoomInstance@9453
          // set_instanceID@5367
          // alloc_array@333
          // <none>@334
          if (<none>(alloc_array([missing expr], 0)) == null) {
          }
          // set_currentHangar@10174
          // get@2580
          if (reg1.location.0.hangars.map.get(reg1.location.1) != null) {
            // get@2580
            if (reg1.location.0.hangars.map.get(reg1.location.1) == null) {
            }
            while (reg1.location.0.hangars.map.get(reg1.location.1).array.length > 0) {
              reg28++;
              if (reg1.location.0.hangars.map.get(reg1.location.1).array.length <= 0) {
              }
              if (reg1.location.0.hangars.map.get(reg1.location.1).array.array[0] != null) {
                // indexOf@75
                if (0 > this.currentHangar.array.indexOf(reg1.location.0.hangars.map.get(reg1.location.1).array.array[0], null)) {
                  // push@64
                  if (this.currentHangar.obj != null) {
                  }
                }
              }
            }
          }
        case 2:
          // get_system@5483
          // set_currentSystem@8729
          // set_instanceID@5367
        case 3:
          if (reg1.location.0 == null) {
            // __add__@21
            new dynobj@10325()["fileName"] = "src/lib/Error.hx";
            new dynobj@10325()["lineNumber"] = 101;
            new dynobj@10325()["className"] = "lib.Error";
            new dynobj@10325()["methodName"] = "logError";
            trace("[ERROR] " + "Player inside null instance");
            if (null != null) {
            }
            if (null != null) {
            }
            // toString@14286
            new dynobj@10325()["fileName"] = "src/lib/Error.hx";
            new dynobj@10325()["lineNumber"] = 102;
            new dynobj@10325()["className"] = "lib.Error";
            new dynobj@10325()["methodName"] = "logError";
            trace(toString(callStack()));
            shiro.online.$Log.maxErrorCount = 10;
            if (null == null) {
            }
            // fillExtra@14389
            fillExtra(new dynobj@10325());
            // aggregate@14390
            aggregate("stats.errors.sum", 1);
            // logError@14303
            logError("spacecraft", getVersion(), "Player inside null instance", false, new dynobj@10325(), null, null);
            if (reg1.player.lastShip != null) {
            }
            if (null != null) {
              switch (null.constructorIndex) {
                case 1:
                  // set_location@10086
                case 2:
                  // set_location@10086
              }
            }
          } else {
            // get_system@5483
            // set_currentSystem@8729
            // set_instanceID@5367
            // addPlayer@9604
            reg1.location.0.addPlayer(reg1.player);
          }
      }
    }
  }

  function getCurrentRoom(): other {
    if (this.location.constructorIndex == 1) {
      var roomId = this.location.1;
      return roomId;
    }
    return null;
  }

  function getCurrentStationFloor(): ent.Building {
    if (this.location.constructorIndex == 1) {
      var st = this.location.0;
      var room = this.location.1;
      if (st.floors.array.length <= room && 63) {
      }
      return st.floors.array.array[room && 63];
    }
    return null;
  }

  function getCurrentPlanet(): ent.Planet {
    if (this.location.constructorIndex == 2) {
      var p = this.location.0;
      return p;
    }
    return null;
  }

  function isWorldSpace(): Bool {
    if (this.player.currentShip == null) {
    }
    return false;
  }

  function onEnterShip__impl(_: other) {
    // executeLocalRPC@5364
    if (!this.executeLocalRPC(17)) {
      return;
    }
    // resolve@23394
    ship = resolve(ship);
    if (this.obj != null) {
      if (ship != null) {
      }
      if (null != null) {
        this.freezeObjPos = true;
        this.freezeObjRot = true;
        var seat = ship.obj.cullingCollider(prefab.$ShipObject.SEAT_ANCHOR_NAME);
        if (seat != null) {
          // addChild@3909
          seat.addChild(this.obj);
        } else {
          new dynobj@10325()["fileName"] = "src/ent/Persona.hx";
          new dynobj@10325()["lineNumber"] = 737;
          new dynobj@10325()["className"] = "ent.Persona";
          new dynobj@10325()["methodName"] = "onEnterShip__impl";
          trace("No seat anchor for the ship");
        }
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        // getShipTrail@6902
        // applyEngineColors@9066
        ship.applyEngineColors(get_value(st.$State.CURRENT_MODE).0.me.getShipTrail());
        if (this.obj.x != 0) {
          if (true) {
            this.obj.flags = this.obj.flags || 1;
          } else {
            this.obj.flags = this.obj.flags && 1 ^ -1;
          }
          if (true) {
            if (this.obj.flags && 131072 != 0) {
              this.obj.flags = this.obj.flags || 262144;
            }
          }
        }
        this.obj.x = 0;
        if (this.obj.y != 0) {
          if (true) {
            this.obj.flags = this.obj.flags || 1;
          } else {
            this.obj.flags = this.obj.flags && 1 ^ -1;
          }
          if (true) {
            if (this.obj.flags && 131072 != 0) {
              this.obj.flags = this.obj.flags || 262144;
            }
          }
        }
        this.obj.y = 0;
        if (this.obj.z != 0) {
          if (true) {
            this.obj.flags = this.obj.flags || 1;
          } else {
            this.obj.flags = this.obj.flags && 1 ^ -1;
          }
          if (true) {
            if (this.obj.flags && 131072 != 0) {
              this.obj.flags = this.obj.flags || 262144;
            }
          }
        }
        this.obj.z = 0;
        if (this.obj != null) {
        }
      }
    }
  }

  function onExitShip__impl() {
    // executeLocalRPC@5364
    if (!this.executeLocalRPC(18)) {
      return;
    }
    this.freezeObjPos = false;
    this.freezeObjRot = false;
    if (this.obj != null) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      // addChild@3909
      get_value(st.$State.CURRENT_MODE).0.s3d.addChild(this.obj);
      // resetLocomotion@10078
      this.resetLocomotion();
      // syncPosition@8731
      this.syncPosition();
    }
  }

  function onLeaveShipToPlanet__impl(planet: other, _: ent.Planet) {
    // executeLocalRPC@5364
    if (!this.executeLocalRPC(19)) {
      return;
    }
    // resolve@23394
    ship = resolve(ship);
    if (ship == null) {
      return;
    }
    // onExitShip@10182
    this.onExitShip();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (this.player == get_value(st.$State.CURRENT_MODE).0.me) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      // syncControllers@4971
      get_value(st.$State.CURRENT_MODE).0.syncControllers(null);
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (null == null) {
      } else {
        // closure : <none>@25149
      }
      // getWindow@13701
      var win = get_value(st.$State.CURRENT_MODE).0.ui.getWindow(ui.win.ship.$ResourceRadar, null.<none>);
      if (win != null) {
        if (win != null) {
          if (win.parent != null) {
            win.parent.visible(win);
          }
        }
      }
    }
    // initHud@9098
    ship.initHud(null);
  }

  function onLeavePlanetToShip__impl(_: other) {
    // executeLocalRPC@5364
    if (!this.executeLocalRPC(20)) {
      return;
    }
    // resolve@23394
    ship = resolve(ship);
    if (ship == null) {
      return;
    }
    if (ship != null) {
    }
    // onEnterShip@10181
    this.onEnterShip(null);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (this.player == get_value(st.$State.CURRENT_MODE).0.me) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      get_value(st.$State.CURRENT_MODE).0.ctrl.debugBox(null);
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      // syncControllers@4971
      get_value(st.$State.CURRENT_MODE).0.syncControllers(null);
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      // resetCam@13515
      get_value(st.$State.CURRENT_MODE).0.shipCtrl.resetCam();
    }
    // initHud@9098
    ship.initHud(null);
  }

  function getStation(): ent.b.Station {
    if (this.location.constructorIndex == 1) {
      var st = this.location.0;
      return st;
    }
    return null;
  }

  function isInDarkness(): Bool {
    if (this.location.constructorIndex == 3) {
      var e = this.location.0;
      if (e.elements == null) {
      }
      while (e.elements.array.length > 0) {
        reg3++;
        if (e.elements.array.length <= 0) {
          var el = null;
        }
        el = e.elements.array.array[0];
        if (el.inf.props.baseElement == "Script_dark_zone") {
          if (el.status != [unknown enum variant]) {
            return true;
          }
        }
      }
    }
    return false;
  }

  function isOnPlatform(): Bool {
    if (this.location.constructorIndex == 2) {
      var p = this.location.0;
      if (this.lastFloorContact != null) {
      }
      var e = if (null != null) {
        null.ent;
      } else {
        null;
      };
      if (e != null) {
        // check@14
        if (ent.$Building.check(e)) {
        }
      }
      if (null != null) {
      }
      return false;
    }
    return false;
  }

  function takeDamages__impl(_: Float) {
    // hasCheat@6951
    if (this.player.hasCheat([unknown enum variant])) {
      return;
    }
    // takeDamages__impl@10005
    this.takeDamages__impl(v);
    this.healStartDelay = 0;
    this.healTickDelay = 0;
  }

  function clientOnTakeDamages__impl() {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (this.player == get_value(st.$State.CURRENT_MODE).0.me) {
      // playSfx@5433
      // getMaxHealth@10050
      // set@533
      new haxe.ds.StringMap@137().set("Value", 1 - this.damages / this.getMaxHealth());
      // playSfx@5433
    }
    // loadCache@11798
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // fromObject3D@14418
    // findFirstLocal3d@4781
    var fx = get_loader().loadCache("assets/fx/Feedback/Screen/PersonaHitEffect.fx", hrt.prefab.$Resource).reloadedVersion().<field23>(fromObject3D(get_value(st.$State.CURRENT_MODE).0.s3d)).findFirstLocal3d(null);
    // check@14
    var hitFx = if (hrt.prefab.fx.$FXAnimation.check(fx)) {
      fx;
    } else {
      null;
    };
    // set_autoCull@6386
    // alloc_bytes@14396
    alloc_bytes(8)[0 << 3] = 1;
    0++;
    // allocF64@57
    var t = allocF64(alloc_bytes(8), 1);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // closure capture
    <construct0>().0 = hitFx;
    // closure capture
    <construct0>().1 = t;
    // closure : <none>@28094
    // waitUntil@10278
    get_value(st.$State.CURRENT_MODE).0.globalEvents.waitUntil((dt: other, _: Float) -> {
      if (dt.1.length <= 0) {
        // __expand@196
        dt.1.__expand(0);
      }
      dt.1.bytes[0 << 3] = dt.1.bytes[0 << 3] - 4 * reg1;
      if (dt.1.length <= 0) {
      }
      // easingInSine@22909
      // setParameter@6381
      dt.0.setParameter("opacity", easingInSine(dt.1.bytes[0 << 3], null, null, null));
      if (dt.1.length <= 0) {
      }
      if (dt.0 != null) {
        if (dt.0.parent != null) {
          // removeChild@3915
          dt.0.parent.removeChild(dt.0);
        }
      }
      return true;
      return false;
    });
  }

  function clientOnHealDamages__impl() {
    // loadCache@11798
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // fromObject3D@14418
    // findFirstLocal3d@4781
    var fx = get_loader().loadCache("assets/fx/Feedback/Screen/PersonaHealEffect.fx", hrt.prefab.$Resource).reloadedVersion().<field23>(fromObject3D(get_value(st.$State.CURRENT_MODE).0.s3d)).findFirstLocal3d(null);
    // check@14
    var hitFx = if (hrt.prefab.fx.$FXAnimation.check(fx)) {
      fx;
    } else {
      null;
    };
    // set_autoCull@6386
    // alloc_bytes@14396
    alloc_bytes(8)[0 << 3] = 1;
    0++;
    // allocF64@57
    var t = allocF64(alloc_bytes(8), 1);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // closure capture
    <construct0>().0 = hitFx;
    // closure capture
    <construct0>().1 = t;
    // closure : <none>@28095
    // waitUntil@10278
    get_value(st.$State.CURRENT_MODE).0.globalEvents.waitUntil((dt: other, _: Float) -> {
      if (dt.1.length <= 0) {
        // __expand@196
        dt.1.__expand(0);
      }
      dt.1.bytes[0 << 3] = dt.1.bytes[0 << 3] - 1.5 * reg1;
      if (dt.1.length <= 0) {
      }
      // easingInSine@22909
      // setParameter@6381
      dt.0.setParameter("opacity", easingInSine(dt.1.bytes[0 << 3], null, null, null));
      if (dt.1.length <= 0) {
      }
      if (dt.0 != null) {
        if (dt.0.parent != null) {
          // removeChild@3915
          dt.0.parent.removeChild(dt.0);
        }
      }
      return true;
      return false;
    });
  }

  function onDeath__impl() {
    // onDeath__impl@10009
    this.onDeath__impl();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (this.player == get_value(st.$State.CURRENT_MODE).0.me) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      // playSfx@13683
    }
  }

  function switchModels(_: Bool) {
    if (this.fpsObj != null) {
      // getMaterials@3899
      while (this.fpsObj.getMaterials(null, null).length > 0) {
        if (this.fpsObj.getMaterials(null, null).length <= 0) {
          var m = null;
        }
        m = this.fpsObj.getMaterials(null, null).array[0];
        0++;
        // set_castShadows@4571
        // getPasses@4558
        while (m.getPasses().length > 0) {
          if (m.getPasses().length <= 0) {
            var p = null;
          }
          p = m.getPasses().array[0];
          0++;
          // set_culled@3492
        }
      }
      if (!tpsOn) {
        if (this.inHandObj != null) {
          // set_follow@3927
        }
      }
    }
    if (this.tpsObj != null) {
      // getMaterials@3899
      while (this.tpsObj.getMaterials(null, null).length > 0) {
        if (this.tpsObj.getMaterials(null, null).length <= 0) {
          m = null;
        }
        m = this.tpsObj.getMaterials(null, null).array[0];
        0++;
        // set_castShadows@4571
        // getPasses@4558
        while (m.getPasses().length > 0) {
          if (m.getPasses().length <= 0) {
            p = null;
          }
          p = m.getPasses().array[0];
          0++;
          if (p.name != "shadow") {
            // set_culled@3492
          }
        }
      }
      if (tpsOn) {
        if (this.inHandObj != null) {
          // set_follow@3927
        }
      }
    }
  }

  function getInHandObj(_: other): h3d.scene.Object {
    switch (handItem.constructorIndex) {
      case 0:
        var item = handItem.0;
        if (this.toolCache == null) {
          this.toolCache = new haxe.ds.StringMap@137();
        }
        // getKind@6667
        var kind = item.getKind();
        // exists@534
        if (this.toolCache.exists(kind)) {
          // get@532
          return this.toolCache.get(kind);
        }
        var toolObj = new gfx.ItemObject@16082(item, null, null, null);
        if (toolObj.children.length <= 0) {
        }
        if (toolObj.children.array[0] != null) {
        }
        toolObj = new gfx.ItemObject@16082(null, null);
        while (null.length > 0) {
          if (null.length <= 0) {
            var m = null;
          }
          m = null.array[0];
          0++;
          // set_castShadows@4571
        }
        // set@533
        this.toolCache.set(kind, toolObj);
        return toolObj;
        var el = handItem.0;
        return el.obj;
    }
    return null;
  }

  function getHandAttach(_: other): h3d.MatrixImpl {
    if (handItem.constructorIndex == 1) {
      var el = handItem.0;
      var o = el.obj.cullingCollider("anchor");
      if (o != null) {
        // getTransform@3946
        // clone@4182
        return o.getTransform(null).clone();
      }
    }
    return null;
  }

  function isHoldingHeavyItem(_: other): Bool {
    if (handItem == null) {
      handItem = this.inHandItem;
    }
    if (handItem == null) {
      return false;
    }
    if (handItem == null) {
      return false;
    }
    if (handItem.constructorIndex == 1) {
      var el = handItem.0;
      if (el.inf.props.holdType != null) {
      }
      if (el.inf.props.holdType == 2) {
      }
      return false;
    }
    return false;
  }

  function setInHandItem(_: other) {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      this.__host = null;
      // set_inHandItem@10049
      this.__host = this.__host;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // set_inHandItem@10049
    }
  }

  function refreshInHandItem(_: other) {
    if (this.obj == null) {
      return;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (this.player == get_value(st.$State.CURRENT_MODE).0.me) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        // isCockpitViewActive@13615
      }
    }
    if (false) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (get_value(st.$State.CURRENT_MODE).0.ctrl != null) {
      }
      if (null != null) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        if (get_value(st.$State.CURRENT_MODE).0.ctrl != null) {
        }
        if (null.cameraFollowMode == [unknown enum variant]) {
        }
      }
    }
    if (false) {
    }
    var toFollow = this.tpsHandAttach;
    var hadInHand = if (prev != null) {
      true;
    } else {
      false;
    };
    if (this.inHandItem != null) {
      // getInHandObj@10106
      this.inHandObj = this.getInHandObj(this.inHandItem);
      // addChild@3909
      this.obj.addChild(this.inHandObj);
      // set_follow@3927
      // getHandAttach@10107
      var anchor = this.getHandAttach(this.inHandItem);
      if (anchor != null) {
        // setTransform@3945
        this.inHandObj.setTransform(anchor);
      }
    }
    // closure capture
    <construct0>().0 = toFollow;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@28096
    var removeInHandItem = (_: other) -> {
      if (reg0.1.inHandObj != null) {
        if (reg0.1.inHandObj.parent == reg0.1.obj) {
          if (reg0.1.inHandObj != null) {
            if (reg0.1.inHandObj.parent != null) {
              // removeChild@3915
              reg0.1.inHandObj.parent.removeChild(reg0.1.inHandObj);
            }
          }
        } else {
          // setRotation@3948
          reg0.1.inHandObj.setRotation(0, 0, 0);
          if (reg0.1.inHandObj.scaleX != 1) {
            if (true) {
              reg0.1.inHandObj.flags = reg0.1.inHandObj.flags || 1;
            } else {
              reg0.1.inHandObj.flags = reg0.1.inHandObj.flags && 1 ^ -1;
            }
            if (true) {
              if (reg0.1.inHandObj.flags && 131072 != 0) {
                reg0.1.inHandObj.flags = reg0.1.inHandObj.flags || 262144;
              }
            }
          }
          reg0.1.inHandObj.scaleX = 1;
          if (reg0.1.inHandObj.scaleY != 1) {
            if (true) {
              reg0.1.inHandObj.flags = reg0.1.inHandObj.flags || 1;
            } else {
              reg0.1.inHandObj.flags = reg0.1.inHandObj.flags && 1 ^ -1;
            }
            if (true) {
              if (reg0.1.inHandObj.flags && 131072 != 0) {
                reg0.1.inHandObj.flags = reg0.1.inHandObj.flags || 262144;
              }
            }
          }
          reg0.1.inHandObj.scaleY = 1;
          if (reg0.1.inHandObj.scaleZ != 1) {
            if (true) {
              reg0.1.inHandObj.flags = reg0.1.inHandObj.flags || 1;
            } else {
              reg0.1.inHandObj.flags = reg0.1.inHandObj.flags && 1 ^ -1;
            }
            if (true) {
              if (reg0.1.inHandObj.flags && 131072 != 0) {
                reg0.1.inHandObj.flags = reg0.1.inHandObj.flags || 262144;
              }
            }
          }
          reg0.1.inHandObj.scaleZ = 1;
          if (true) {
            reg0.1.inHandObj.flags = reg0.1.inHandObj.flags || 1;
          } else {
            reg0.1.inHandObj.flags = reg0.1.inHandObj.flags && 1 ^ -1;
          }
          if (true) {
            if (reg0.1.inHandObj.flags && 131072 != 0) {
              reg0.1.inHandObj.flags = reg0.1.inHandObj.flags || 262144;
            }
          }
        }
        if (reg0.1.inHandObj.follow == reg0.0) {
          // set_follow@3927
        }
        reg0.1.inHandObj = null;
      }
    };
    if (hadInHand) {
    }
    // isHoldingHeavyItem@10108
    var isHeavy = this.isHoldingHeavyItem(this.inHandItem);
    if (this.inHandItem == null) {
    }
    if (hadInHand) {
      if (isHeavy) {
      }
      new dynobj@10325()["loop"] = false;
      new dynobj@10325()["onEnd"] = removeInHandItem;
      // play@10120
      this.play("Tool_Unequip", new dynobj@10325());
    } else {
      if (this.inHandItem != null) {
        if (!hadInHand) {
          if (isHeavy) {
          }
          new dynobj@10325()["loop"] = false;
          // play@10120
          this.play("Tool_Equip", new dynobj@10325());
        }
      }
    }
  }

  function onEquipmentModified(_: other) {
    reset = if (reset == null) {
      false;
    } else {
      reset;
    };
    if (!reset) {
      if (this.inHandItem != null) {
        if (this.inHandItem.constructorIndex == 1) {
          return;
        }
      }
    }
    // setInHandItem@10109
    this.setInHandItem(null);
  }

  function getSkin(): other {
    // get@2123
    return get(this.appearance.custo);
  }

  function setCusto__impl(_: <none>): Bool {
    // hasCusto@11426
    if (!this.player.progress.hasCusto(c)) {
      return false;
    }
    // fromKind@2125
    if (this.appearance.obj != null) {
    }
    this.appearance.custo = fromKind(c);
    // event@6967
    this.player.event(SpecialAction([unknown enum variant]));
    // onCustoChanged@10187
    this.onCustoChanged();
    return true;
  }

  function setAppearance__impl(shipColor: other, _: other): Bool {
    shipColor = if (shipColor == null) {
      true;
    } else {
      shipColor;
    };
    // get@2123
    if (get(a.custo) != null) {
    }
    // hasCusto@11426
    if (!this.player.progress.hasCusto(null)) {
      // get@2123
      if (!get(a.custo).props.isDefault) {
        return false;
      }
      // getCustos@11425
      while (this.player.progress.getCustos(0).length > 0) {
        if (this.player.progress.getCustos(0).length <= 0) {
          var c = null;
        }
        c = this.player.progress.getCustos(0).array[0];
        0++;
        if (c.props.isDefault) {
          return false;
        }
      }
      // push@98
      if (this.player.progress.unlockedCustos.obj != null) {
      }
      if (shipColor) {
        // get@2123
        var inf = get(a.custo);
        if (inf.props.shipColor != null) {
          var s = if (this.player.selfCorpo.ownedShips.array.length <= 0) {
            null;
          } else {
            this.player.selfCorpo.ownedShips.array.array[0];
          };
          if (s.model.pieces == null) {
          }
          while (s.model.pieces.array.length > 0) {
            reg18++;
            if (s.model.pieces.array.length <= 0) {
              var p = null;
            }
            p = s.model.pieces.array.array[0];
            if (p.obj != null) {
            }
            p.primaryColor = inf.props.shipColor;
          }
        }
      }
    }
    return true;
  }

  function onCustoChanged__impl() {
    // executeLocalRPC@5364
    if (!this.executeLocalRPC(23)) {
      return;
    }
    // rebuild@10118
    this.rebuild();
  }

  function syncAnimState__impl(_: <none>) {
    // set_animState@10048
  }

  function syncInHandItem__impl(_: other) {
    if (item != null) {
      if (item.constructorIndex == 1) {
        var el = item.0;
        if (this.inHandItem != null) {
          // string@388
          // __add__@21
          // __add__@21
          // string@388
          // __add__@21
          // __add__@21
          // __add__@21
          new dynobj@10325()["fileName"] = "src/lib/Error.hx";
          new dynobj@10325()["lineNumber"] = 101;
          new dynobj@10325()["className"] = "lib.Error";
          new dynobj@10325()["methodName"] = "logError";
          trace("[ERROR] " + "Can't swap inHandItem (holding " + string(this.inHandItem) + ", setting " + string(item) + ")");
          if (null != null) {
          }
          if (null != null) {
          }
          // toString@14286
          new dynobj@10325()["fileName"] = "src/lib/Error.hx";
          new dynobj@10325()["lineNumber"] = 102;
          new dynobj@10325()["className"] = "lib.Error";
          new dynobj@10325()["methodName"] = "logError";
          trace(toString(callStack()));
          shiro.online.$Log.maxErrorCount = 10;
          if (null == null) {
          }
          // fillExtra@14389
          fillExtra(new dynobj@10325());
          // aggregate@14390
          aggregate("stats.errors.sum", 1);
          // logError@14303
          logError("spacecraft", getVersion(), "Can't swap inHandItem (holding " + string(this.inHandItem) + ", setting " + string(item) + ")", false, new dynobj@10325(), null, null);
          return;
        }
        if (el.status.constructorIndex == 2) {
          var p = el.status.0;
          if (p != this) {
            // string@388
            // __add__@21
            // __add__@21
            new dynobj@10325()["fileName"] = "src/lib/Error.hx";
            new dynobj@10325()["lineNumber"] = 101;
            new dynobj@10325()["className"] = "lib.Error";
            new dynobj@10325()["methodName"] = "logError";
            trace("[ERROR] " + "Can't pick already picked item " + string(el));
            if (null != null) {
            }
            if (null != null) {
            }
            // toString@14286
            new dynobj@10325()["fileName"] = "src/lib/Error.hx";
            new dynobj@10325()["lineNumber"] = 102;
            new dynobj@10325()["className"] = "lib.Error";
            new dynobj@10325()["methodName"] = "logError";
            trace(toString(callStack()));
            shiro.online.$Log.maxErrorCount = 10;
            if (null == null) {
            }
            // fillExtra@14389
            fillExtra(new dynobj@10325());
            // aggregate@14390
            aggregate("stats.errors.sum", 1);
            // logError@14303
            logError("spacecraft", getVersion(), "Can't pick already picked item " + string(el), false, new dynobj@10325(), null, null);
            return;
          }
        }
      }
    }
    // set_inHandItem@10049
  }

  function rebuild() {
    if (this.animation != null) {
    }
    var frame = if (null != null) {
      null;
    } else {
      0;
    };
    if (this.tpsAnimation != null) {
    }
    var frameTps = if (null != null) {
      null;
    } else {
      0;
    };
    var cur = this.currentAnim;
    // initObject@10059
    this.initObject();
    // postInitObject@10060
    this.postInitObject();
    if (cur != "Locomotion") {
      new dynobj@10325()["force"] = true;
      new dynobj@10325()["smooth"] = false;
      new dynobj@10325()["optional"] = true;
      // play@10120
      this.play(cur, new dynobj@10325());
    }
    if (this.animation != null) {
      this.animation.frameCount(frame);
    }
    if (this.tpsAnimation != null) {
      this.tpsAnimation.frameCount(frameTps);
    }
  }

  function onAnimEvent(_: <none>) {
    // onAnimEvent@5441
    this.onAnimEvent(name);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (this.player == get_value(st.$State.CURRENT_MODE).0.me) {
      if (name != null) {
        if (name.length == 4) {
          // string_compare@2484
        }
      }
      if (string_compare(name.bytes, "Skip", name.length) != 0) {
        if (name != null) {
          if (name.length == 3) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(name.bytes, "hit", name.length) != 0) {
      } else {
        this.skipAnim = true;
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        // check@14
        var unit = if (ent.$UnitFps.check(get_value(st.$State.CURRENT_MODE).0.ctrl.currentOverEntity)) {
          get_value(st.$State.CURRENT_MODE).0.ctrl.currentOverEntity;
        } else {
          null;
        };
        if (unit != null) {
          // getHitDamages@10051
          // takeDamages@10022
          unit.takeDamages(this.getHitDamages());
        }
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        // shakeImpulse@14187
        get_value(st.$State.CURRENT_MODE).0.shake.shakeImpulse("PersonaAttack", null);
      }
    }
  }

  function play(options: <none>, _: other) {
    if (options == null) {
      options = new dynobj@10325();
    }
    if (options.loop == null) {
      options.loop = true;
    }
    if (options.smooth == null) {
      options.smooth = true;
    }
    if (options.speed == null) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      options.speed = get_value(st.$State.CURRENT_MODE).0.state.gameSpeed;
    }
    var isSameAnim = if (a == this.currentAnim) {
      true;
    } else {
      false;
    };
    if (isSameAnim) {
      if (options.loop) {
        if (!options.force) {
          return;
        }
      }
    }
    // canBreakCurrentAnim@5442
    if (!this.canBreakCurrentAnim()) {
      if (!this.skipAnim) {
        if (!options.force) {
          return;
        }
      }
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (this.player != get_value(st.$State.CURRENT_MODE).0.me) {
      if (!isSameAnim) {
        // playTpsAnim@10123
        this.playTpsAnim(a, this.currentAnim, options);
        return;
      }
    }
    if (options.force) {
      if (isSameAnim) {
        if (this.animation != null) {
        }
        if (null != null) {
          options.onEnd = this.animation.onAnimEnd;
        }
        if (this.allowBreakCurrentAnim != null) {
          options.allowBreak = this.allowBreakCurrentAnim;
        }
      }
    }
    var prevAnim = this.currentAnim;
    this.currentAnim = a;
    this.baseAnimSpeed = options.speed;
    this.allowBreakCurrentAnim = options.allowBreak;
    // closure capture
    <construct0>().0 = options;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@28097
    var onEnd = (_: other) -> {
      if (!reg0.0.loop) {
        // resetLocomotion@10078
        reg0.1.resetLocomotion();
      }
      if (reg0.0.onEnd != null) {
        reg0.0.onEnd();
      }
    };
    if (options.smooth) {
      // getBlendDuration@10124
    }
    // getBlendBone@27924
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (this.player == get_value(st.$State.CURRENT_MODE).0.me) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        // isCockpitViewActive@13615
      }
    }
    if (false) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (get_value(st.$State.CURRENT_MODE).0.ctrl != null) {
      }
      if (null != null) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        if (get_value(st.$State.CURRENT_MODE).0.ctrl != null) {
        }
        if (null.cameraFollowMode == [unknown enum variant]) {
        }
      }
    }
    if (false) {
      // closure : onAnimEvent@10119
    }
    // get_enable@9410
    if (ent.$Persona.play__prevAnim_32410.get_enable()) {
      // set@9406
      ent.$Persona.play__prevAnim_32410.set(prevAnim, null);
    }
    // get_enable@9410
    if (ent.$Persona.play__locoOpt_blendDuration_32474.get_enable()) {
      // set@9406
      ent.$Persona.play__locoOpt_blendDuration_32474.set({blendDuration: 0, boneName: getBlendBone(a), loop: options.loop, onEnd: onEnd, onEvent: null, optional: options.optional, speed: options.speed}.blendDuration, null);
    }
    // setAction@10380
    this.fpsLocomotion.setAction(this.currentAnim, {blendDuration: 0, boneName: getBlendBone(a), loop: options.loop, onEnd: onEnd, onEvent: null, optional: options.optional, speed: options.speed});
    if (this.fpsLocomotion.currentAction != null) {
    }
    this.animation = null;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (this.player == get_value(st.$State.CURRENT_MODE).0.me) {
      // playTpsAnim@10123
      this.playTpsAnim(this.currentAnim, prevAnim, options);
      // syncAnim@10121
      this.syncAnim(this.currentAnim);
    }
    this.skipAnim = false;
  }

  function syncAnim(_: <none>) {
    if (this.animState == a) {
      return;
    }
    this.__host = null;
    this.animState = a;
    this.__host = this.__host;
    // syncAnimState@10188
    this.syncAnimState(a);
  }

  function setArmPitch(_: Float) {
    if (this.inHandItem != null) {
      // isHoldingHeavyItem@10108
    }
    var hasTool = if (!this.isHoldingHeavyItem(this.inHandItem)) {
      true;
    } else {
      false;
    };
    if (!hasTool) {
    }
    if (this.currentAnim == "Punch") {
    }
    this.fpsLocomotion.armPitch = null;
  }

  function playTpsAnim(prevAnim: <none>, options: <none>, _: other) {
    if (options == null) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      new dynobj@10325()["loop"] = true;
      new dynobj@10325()["smooth"] = true;
      new dynobj@10325()["speed"] = get_value(st.$State.CURRENT_MODE).0.state.gameSpeed;
      options = new dynobj@10325();
    }
    if (options.smooth) {
      // getBlendDuration@10124
    }
    // getBlendBone@27924
    if (options.optional) {
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (this.player == get_value(st.$State.CURRENT_MODE).0.me) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        // isCockpitViewActive@13615
      }
    }
    if (false) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (get_value(st.$State.CURRENT_MODE).0.ctrl != null) {
      }
      if (null != null) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        if (get_value(st.$State.CURRENT_MODE).0.ctrl != null) {
        }
        if (null.cameraFollowMode == [unknown enum variant]) {
        }
      }
    }
    if (false) {
    } else {
      // closure : onAnimEvent@10119
    }
    // setAction@10380
    this.tpsLocomotion.setAction(a, {blendDuration: 0, boneName: getBlendBone(a), loop: options.loop, onEnd: null, onEvent: this.onAnimEvent, optional: options.optional, speed: options.speed});
    if (this.tpsLocomotion.currentAction != null) {
    }
    this.tpsAnimation = null;
  }

  function getBlendDuration(prevAnim: <none>, _: <none>): Float {
    // __add__@21
    // __add__@21
    // __add__@21
    // resolve@551
    var blend = $Data.constant.resolve(a + "_From" + prevAnim + "_BlendDuration", true, false);
    if (blend != null) {
      // resolve@501
      return resolve(blend.id);
    }
    // __add__@21
    // resolve@551
    blend = $Data.constant.resolve(a + "_BlendDuration", true, false);
    if (blend != null) {
      // resolve@501
      return resolve(blend.id);
    }
    return $Const.DefaultBlendDuration;
  }

  function rpcCreateBuildingPreview__impl(kind: ent.SpaceBase, _: <none>): ent.b.BuildingPreviewReplicator {
    // getCurrentPlanet@10092
    var planet = this.getCurrentPlanet();
    if (planet != null) {
    }
    if (base != null) {
      if (base.planet != planet) {
        return null;
      }
    }
    var replicator = new ent.b.BuildingPreviewReplicator@3506(base, this);
    // fromKind@1425
    // set_iid@17339
    // push@64
    if (this.buildingPreviews.obj != null) {
    }
    return replicator;
  }

  function getAvailableSkills(): hl.types.ArrayObj {
    if (this.equipmentPreset == null) {
    }
    // getSkillsFromItems@10489
    return getSkillsFromItems(this.equipmentPreset.array);
  }

  function getSkillPreset(_: other): hl.types.ArrayObj {
    if (context.constructorIndex == 2) {
      if (this.skillsPreset == null) {
        return null;
      }
      return this.skillsPreset.array;
    }
    // alloc_array@333
    // <none>@334
    return <none>(alloc_array([missing expr], 0));
  }

  function rpcEquipItem__impl(index: st.ItemBase, _: Int): Bool {
    // swapEquipItem@10131
    return this.swapEquipItem(null, item, index);
  }

  function rpcUnequipItem__impl(index: st.ItemBase, _: Int): Bool {
    // swapEquipItem@10131
    return this.swapEquipItem(item, null, index);
  }

  function rpcSwapEquipItem__impl(newItem: st.ItemBase, index: st.ItemBase, _: Int): Bool {
    // swapEquipItem@10131
    return this.swapEquipItem(oldItem, newItem, index);
  }

  function swapEquipItem(newItem: st.ItemBase, index: st.ItemBase, _: Int): Bool {
    if (0 <= index) {
    }
    if (index > this.equipmentPreset.array.length) {
      // notify@6924
      notify(this.player, "GenericMessage", "OperationFailed", null, null);
      return false;
    }
    if (oldItem != null) {
      // isOfType@387
      if (isOfType(oldItem, st.$ItemInstance)) {
        if (this.equipmentPreset.array.length <= index) {
        }
        // getKind@6667
        // getKind@6667
        if (this.equipmentPreset.array.array[index].getKind() != oldItem.getKind()) {
          // notify@6924
          notify(this.player, "GenericMessage", "OperationFailed", null, null);
          return false;
        }
        if (this.equipmentPreset.array.length <= index) {
        }
        // remove@74
        if (this.equipmentPreset.array.remove(this.equipmentPreset.array.array[index])) {
          if (this.equipmentPreset.array.array[index] != null) {
            // unbindHost@10498
            this.equipmentPreset.array.array[index].unbindHost();
          }
          if (this.equipmentPreset.obj != null) {
          }
        }
      } else {
        var equippedItem = null;
        if (this.equipmentPreset == null) {
        }
        while (this.equipmentPreset.array.length > 0) {
          reg6++;
          if (this.equipmentPreset.array.length <= 0) {
          }
          if (this.equipmentPreset.array.array[0].<field13>().inf(oldItem)) {
            equippedItem = this.equipmentPreset.array.array[0];
            break;
          }
        }
        if (equippedItem == null) {
          // notify@6924
          notify(this.player, "GenericMessage", "OperationFailed", null, null);
          return false;
        }
        // remove@74
        if (this.equipmentPreset.array.remove(equippedItem)) {
          if (equippedItem != null) {
            // unbindHost@10498
            equippedItem.unbindHost();
          }
          if (this.equipmentPreset.obj != null) {
          }
        }
      }
      // getInfo@6670
      if (oldItem.getInfo().props.flags && 1 << 3 == 0) {
        // store@7144
        this.player.storage.store(oldItem, 1);
      }
      // removeSkillsWithoutItem@10132
      this.removeSkillsWithoutItem();
    }
    if (newItem != null) {
      // canEquip@10138
      if (!this.canEquip(newItem)) {
        // notify@6924
        notify(this.player, "GenericMessage", "OperationFailed", null, null);
        return false;
      }
      // getInfo@6670
      if (newItem.getInfo().props.flags && 1 << 3 == 0) {
        // consume@7145
        this.player.storage.consume(newItem, 1);
      }
      if (newItem.<field15>().<field22>() != null) {
        if (this.equipmentPreset == null) {
        } else {
          if (this.equipmentPreset. == null) {
            this.equipmentPreset. = this.equipmentPreset;
          }
        }
        // bindHost@10497
        newItem.<field15>().<field22>().bindHost(this.equipmentPreset, 0);
      }
      // insert@72
      this.equipmentPreset.array.insert(index, newItem.<field15>().<field22>());
      if (this.equipmentPreset.obj != null) {
      }
      // updateSkillPresetFromNewItem@10133
      this.updateSkillPresetFromNewItem(newItem);
    }
    return true;
  }

  function removeSkillsWithoutItem() {
    var equipment = if (this.equipmentPreset == null) {
      null;
    } else {
      this.equipmentPreset.array;
    };
    // getSkillsFromItems@10489
    var availableSkills = getSkillsFromItems(equipment);
    if (this.skillsPreset == null) {
    }
    while (this.skillsPreset.array.length > 0) {
      if (this.skillsPreset.array.length <= 0) {
        var skill = null;
      }
      skill = this.skillsPreset.array.array[0];
      var i = 0;
      i++;
      if (skill == null) {
        continue;
      }
      // contains@73
      if (!availableSkills.contains(skill.kind)) {
        if (this.skillsPreset.array.length <= i) {
        }
        if (this.skillsPreset.array.array[i] != null) {
          // unbindHost@6885
          this.skillsPreset.array.array[i].unbindHost();
        }
        if (null != null) {
          if (this.skillsPreset == null) {
          }
          if (this.skillsPreset. == null) {
            this.skillsPreset. = this.skillsPreset;
          }
          // bindHost@6884
          null.bindHost(this.skillsPreset, 0);
        }
        if (this.skillsPreset.array.length <= i) {
          // __expand@84
          this.skillsPreset.array.__expand(i);
        }
        this.skillsPreset.array.array[i] = null;
        if (this.skillsPreset.obj != null) {
        }
      }
    }
  }

  function updateSkillPresetFromNewItem(_: st.ItemBase) {
    // getSkillsFromItem@10490
    var newSkillKinds = getSkillsFromItem(item, null);
    if (newSkillKinds.length > 0) {
      if (this.skillsPreset == null) {
      }
      // copy@78
      var updatedSkills = this.skillsPreset.array.copy();
      while (updatedSkills.length > 0) {
        if (updatedSkills.length <= 0) {
          var s = null;
        }
        s = updatedSkills.array[0];
        var i = 0;
        i++;
        if (s != null) {
          // clone@10215
          if (reg9.length <= i) {
            // __expand@84
            reg9.__expand(i);
          }
          reg9.array[i] = s.clone();
        }
      }
      // initNewSkills@20195
      if (initNewSkills(reg9, newSkillKinds)) {
        if (reg9 == null) {
        } else {
          while (reg9.length > 0) {
            if (reg9.length <= 0) {
            }
            0++;
            if (reg9.array[0] != null) {
              if (new hxbit.ArrayProxyData@935(reg9) == null) {
              }
              if (new hxbit.ArrayProxyData@935(reg9). == null) {
                new hxbit.ArrayProxyData@935(reg9). = new hxbit.ArrayProxyData@935(reg9);
              }
              // bindHost@6884
              reg9.array[0].bindHost(new hxbit.ArrayProxyData@935(reg9), 0);
            }
          }
        }
        // set_skillsPreset@10168
      }
    }
  }

  function damageEquipment(_: Float) {
    while (this.equipmentPreset.array.length > 0) {
      reg7--;
      if (this.equipmentPreset.array.length <= reg7) {
      }
      // damage@10514
      // isDestroyed@10513
      if (this.equipmentPreset.array.array[reg7].isDestroyed()) {
        // remove@74
        if (this.equipmentPreset.array.remove(this.equipmentPreset.array.array[reg7])) {
          if (this.equipmentPreset.array.array[reg7] != null) {
            // unbindHost@10498
            this.equipmentPreset.array.array[reg7].unbindHost();
          }
          if (this.equipmentPreset.obj != null) {
          }
        }
      }
    }
  }

  function rpcSetSkills__impl(_: hl.types.ArrayObj): Bool {
    // copy@78
    var checkedPreset = newPreset.copy();
    if (this.equipmentPreset == null) {
    }
    // getSkillsFromItems@10489
    // checkPreset@20613
    checkPreset(checkedPreset, getSkillsFromItems(this.equipmentPreset.array));
    if (checkedPreset == null) {
    } else {
      while (checkedPreset.length > 0) {
        if (checkedPreset.length <= 0) {
        }
        0++;
        if (checkedPreset.array[0] != null) {
          if (new hxbit.ArrayProxyData@935(checkedPreset) == null) {
          }
          if (new hxbit.ArrayProxyData@935(checkedPreset). == null) {
            new hxbit.ArrayProxyData@935(checkedPreset). = new hxbit.ArrayProxyData@935(checkedPreset);
          }
          // bindHost@6884
          checkedPreset.array[0].bindHost(new hxbit.ArrayProxyData@935(checkedPreset), 0);
        }
      }
    }
    // set_skillsPreset@10168
    if (this.skillsPreset == null) {
    }
    // isSamePreset@20607
    return isSamePreset(newPreset, this.skillsPreset.array);
  }

  function pickupElement(_: ent.Element) {
    if (el.status.constructorIndex == 2) {
      return;
    }
    if (this.inHandItem != null) {
      return;
    }
    // playSfx@5433
    // setStatus@9716
    el.setStatus(Picked(this));
    // setInHandItem@10109
    this.setInHandItem(Element(el));
    // syncInHandItem@10189
    this.syncInHandItem(Element(el));
  }

  function dropElement__impl(_: other) {
    // executeLocalRPC@5364
    if (!this.executeLocalRPC(31)) {
      return;
    }
    if (this.inHandItem == null) {
      return;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      if (this.inHandItem.constructorIndex == 1) {
        // playSfx@5433
      }
    }
    this.__host = null;
    if (this.inHandItem.constructorIndex == 1) {
      this.inHandItem.0.__host = null;
      // setInHandItem@10109
      this.setInHandItem(null);
      if (pos != null) {
        // set_positionWasChanged@9676
        // set_x@5417
        // set_y@5418
        // set_z@5419
        // setStatus@9716
        this.inHandItem.0.setStatus([unknown enum variant]);
        // syncPosition@9699
        this.inHandItem.0.syncPosition();
      } else {
        // setStatus@9716
        this.inHandItem.0.setStatus([unknown enum variant]);
      }
      // setDataModified@5032
      this.inHandItem.0.setDataModified();
      // setDataModified@5032
      this.setDataModified();
      this.inHandItem.0.__host = this.inHandItem.0.__host;
    }
    this.__host = this.__host;
  }

  function canEquip(_: st.ItemBase): Bool {
    // isType@6650
    if (!it.isType("PlayerItem")) {
      return false;
    }
    // getInfo@6670
    if (it.getInfo().props.flags && 1 << 3 != 0) {
      // hasEquippedItem@10140
      return !this.hasEquippedItem(it);
    }
    var storage = this.player.storage;
    // consumableCount@7141
    var storedCount = storage.consumableCount(it);
    if (storedCount > 0) {
    }
    return false;
  }

  function indexOfEquippedItem(_: st.ItemBase): Int {
    if (this.equipmentPreset == null) {
    }
    // indexOfItem@23079
    return indexOfItem(this.equipmentPreset.array, item);
  }

  function hasEquippedItem(_: st.ItemBase): Bool {
    // indexOfEquippedItem@10139
    if (0 <= this.indexOfEquippedItem(item)) {
    }
    return false;
  }

  function hasToolThatCanDismantleShipWrecks(): Bool {
    var tool = if (this.inHandItem == null) {
      null;
    } else {
      if (this.inHandItem.constructorIndex == 0) {
        this.inHandItem.0;
      } else {
        null;
      };
    };
    if (tool == null) {
      return false;
    }
    // getInfo@6670
    // getItemSkillAttribute@20625
    var allow = getItemSkillAttribute(tool.getInfo(), "Dismantle", "AllowDismantleShipWrecks", null);
    return false;
  }

  function getAttributeFromEquipment(_: <none>): Float {
    // get@20993
    var calc = get(attr);
    if (this.equipmentPreset == null) {
    }
    while (this.equipmentPreset.array.length > 0) {
      reg7++;
      if (this.equipmentPreset.array.length <= 0) {
        var e = null;
      }
      e = this.equipmentPreset.array.array[0];
      if (e.<field13>().<field9>(attr, null, null) != 0) {
        calc.tot = calc.tot + e.<field13>().<field9>(attr, null, null);
        calc.max = e.<field13>().<field9>(attr, null, null);
        calc.count++;
        calc.count = calc.count;
      }
    }
    // get_value@20990
    return calc.get_value();
  }

  function getItemWithSkill(_: <none>): st.ItemBase {
    if (this.equipmentPreset == null) {
    }
    // getItemWithSkillFromPreset@10491
    return getItemWithSkillFromPreset(this.equipmentPreset.array, skill);
  }

  function getSoundParam(_: <none>): Dynamic {
    var p = if (this.location.constructorIndex == 2) {
      this.location.0;
    } else {
      null;
    };
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    this.lastFloorContact = get_value(st.$State.CURRENT_MODE).0.me.persona.lastFloorContact;
    var isPlanetContact = if (planet != null) {
      if (this.lastFloorContact != null) {
      }
      if (null != null) {
      }
      null;
    } else {
      false;
    };
    // closure capture
    <construct0>().0 = id;
    // closure capture
    <construct0>().1 = planet;
    // closure capture
    <construct0>().2 = isPlanetContact;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@28098
    var getParamValue = (_: other) -> {
      if (reg0.0 != null) {
        if (reg0.0.length == 13) {
          // string_compare@2484
        }
      }
      if (string_compare(reg0.0.bytes, "FootStepGrass", reg0.0.length) != 0) {
        if (reg0.0 != null) {
          if (reg0.0.length == 14) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(reg0.0.bytes, "FootStepGravel", reg0.0.length) != 0) {
        if (reg0.0 != null) {
          if (reg0.0.length == 12) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(reg0.0.bytes, "FootStepRock", reg0.0.length) != 0) {
        if (reg0.0 != null) {
          if (reg0.0.length == 12) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(reg0.0.bytes, "FootStepSand", reg0.0.length) != 0) {
        if (reg0.0 != null) {
          if (reg0.0.length == 10) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(reg0.0.bytes, "GroundType", reg0.0.length) != 0) {
        if (reg0.0 != null) {
          if (reg0.0.length == 10) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(reg0.0.bytes, "SourceType", reg0.0.length) != 0) {
        return null;
        if (reg0.2) {
          // getGroundMaterials@7249
        }
        return new h3d.Vector4Impl@323(0, 0, 0, 0).w;
        if (reg0.2) {
        }
        return new h3d.Vector4Impl@323(0, 0, 0, 0).x;
        if (reg0.2) {
        }
        return new h3d.Vector4Impl@323(0, 0, 0, 0).y;
        if (reg0.2) {
        }
        return new h3d.Vector4Impl@323(0, 0, 0, 0).z;
        if (reg0.1 == null) {
          return "Metal_Hard";
        }
        if (reg0.2) {
          return "Planet";
        }
        if (reg0.3.lastFloorContact != null) {
        }
        var e = if (null != null) {
          null.ent;
        } else {
          null;
        };
        if (e != null) {
          var res = if (reg0.2) {
            e;
          } else {
            null;
          };
          if (res != null) {
            if (res.inf.props.groundType != null) {
              return res.inf.props.groundType;
            }
          }
          if (reg0.2) {
          }
          if (null != null) {
            return "Metal_Soft";
          }
        }
        return "None";
      }
      if (new h3d.Vector4Impl@323(0, 0, 0, 0).z.constructorIndex == 1) {
      } else {
        throw new h3d.Vector4Impl@323(0, 0, 0, 0).z
      }
      if (reg0.3.player == new h3d.Vector4Impl@323(0, 0, 0, 0).z.0.me) {
        return "Player";
      }
      return "Other";
    };
    var param = if (getParamValue() != null) {
      getParamValue();
    } else {
      // getSoundParam@5415
      this.getSoundParam(id);
    };
    return param;
  }

  function getCLID(): Int {
    return ent.$Persona.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@10013
    this.serialize(__ctx);
    // doSerialize@10492
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@10014
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 8)[0] = {name: "custo", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 8)[1] = {name: "eyeColor", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 8)[2] = {name: "face", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 8)[3] = {name: "faceColor", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 8)[4] = {name: "hair", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 8)[5] = {name: "hairColor", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 8)[6] = {name: "hairColor2", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 8)[7] = {name: "woman", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    if (!true) {
      // push@64
      // push@64
    }
    if (!true) {
      // push@64
      // push@64
    }
    // isClassFinal@5224
    schema.isFinal = isClassFinal(ent.$Persona.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@10015
    this.markReferences(mark, from);
    if (this.player != null) {
      // markReferences@6925
      this.player.markReferences(mark, from);
    }
    if (this.location != null) {
      // doMarkReferences@28099
      doMarkReferences(this.location, mark, from);
    }
    if (this.inHandItem != null) {
      // doMarkReferences@28100
      doMarkReferences(this.inHandItem, mark, from);
    }
    if (this.equipmentPreset != null) {
      if (this.equipmentPreset == null) {
      }
      while (this.equipmentPreset.array.length > 0) {
        reg5++;
        if (this.equipmentPreset.array.length <= 0) {
          var __val = null;
        }
        __val = this.equipmentPreset.array.array[0];
        if (__val != null) {
          __val.<field19>(mark, from);
        }
      }
    }
    if (this.skillsPreset != null) {
      if (this.skillsPreset == null) {
      }
      while (this.skillsPreset.array.length > 0) {
        reg5++;
        if (this.skillsPreset.array.length <= 0) {
          __val = null;
        }
        __val = this.skillsPreset.array.array[0];
        if (__val != null) {
          // markReferences@10222
          __val.markReferences(mark, from);
        }
      }
    }
    if (this.buildingPreviews != null) {
      if (this.buildingPreviews == null) {
      }
      while (this.buildingPreviews.array.length > 0) {
        reg5++;
        if (this.buildingPreviews.array.length <= 0) {
          __val = null;
        }
        __val = this.buildingPreviews.array.array[0];
        if (__val != null) {
          // markReferences@17335
          __val.markReferences(mark, from);
        }
      }
    }
    if (from == null) {
      if (this.systems != null) {
        // markReferences@10434
        this.systems.markReferences(mark, from);
      }
      if (this.currentHangar != null) {
        if (this.currentHangar == null) {
        }
        while (this.currentHangar.array.length > 0) {
          reg5++;
          if (this.currentHangar.array.length <= 0) {
            __val = null;
          }
          __val = this.currentHangar.array.array[0];
          if (__val != null) {
            // markReferences@9119
            __val.markReferences(mark, from);
          }
        }
      }
    } else {
      if (from == null) {
      } else {
        // hi64get@14398
      }
      var groups = hi64get(from, this.__uid);
      if (groups && 2 != 0) {
        if (this.systems != null) {
          // markReferences@10434
          this.systems.markReferences(mark, from);
        }
        if (this.currentHangar != null) {
          if (this.currentHangar == null) {
          }
          while (this.currentHangar.array.length > 0) {
            reg6++;
            if (this.currentHangar.array.length <= 0) {
              __val = null;
            }
            __val = this.currentHangar.array.array[0];
            if (__val != null) {
              // markReferences@9119
              __val.markReferences(mark, from);
            }
          }
        }
      }
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@10016
    this.clearReferences(mark);
    if (this.player != null) {
      if (this.player.__mark && -2147483648 != 0) {
        // set_player@10153
      } else {
        // clearReferences@7001
        this.player.clearReferences(mark);
      }
    }
    // doClearReferences@28101
    var _e = doClearReferences(this.location, mark);
    if (_e != this.location) {
      // set_location@10086
    }
    // doClearReferences@28102
    _e = doClearReferences(this.inHandItem, mark);
    if (_e != this.inHandItem) {
      // set_inHandItem@10049
    }
    var __arr = this.equipmentPreset;
    if (__arr != null) {
      if (__arr == null) {
      }
      while (__arr.array.length > 0) {
        if (__arr.array.length <= 0) {
          var __val = null;
        }
        __val = __arr.array.array[0];
        var i = 0;
        i++;
        if (__val != null) {
          __val.<field20>(mark);
        }
      }
    }
    __arr = this.skillsPreset;
    if (__arr != null) {
      if (__arr == null) {
      }
      while (__arr.array.length > 0) {
        if (__arr.array.length <= 0) {
          __val = null;
        }
        __val = __arr.array.array[0];
        i = 0;
        i++;
        if (__val != null) {
          // clearReferences@10223
          __val.clearReferences(mark);
        }
      }
    }
    if (this.systems != null) {
      if (this.systems.__mark && -2147483648 != 0) {
        // set_systems@10171
      } else {
        // clearReferences@10435
        this.systems.clearReferences(mark);
      }
    }
    __arr = this.currentHangar;
    if (__arr != null) {
      if (__arr == null) {
      }
      while (__arr.array.length > 0) {
        if (__arr.array.length <= 0) {
          __val = null;
        }
        __val = __arr.array.array[0];
        i = 0;
        i++;
        if (__val != null) {
          if (__val.__mark && -2147483648 != 0) {
            if (__arr.array.length <= i) {
              // __expand@84
              __arr.array.__expand(i);
            }
            __arr.array.array[i] = null;
            if (__arr.obj != null) {
            }
          }
          // clearReferences@9120
          __val.clearReferences(mark);
        }
      }
    }
    __arr = this.buildingPreviews;
    if (__arr != null) {
      if (__arr == null) {
      }
      while (__arr.array.length > 0) {
        if (__arr.array.length <= 0) {
          __val = null;
        }
        __val = __arr.array.array[0];
        i = 0;
        i++;
        if (__val != null) {
          if (__val.__mark && -2147483648 != 0) {
            if (__arr.array.length <= i) {
              // __expand@84
              __arr.array.__expand(i);
            }
            __arr.array.array[i] = null;
            if (__arr.obj != null) {
            }
          }
          // clearReferences@17336
          __val.clearReferences(mark);
        }
      }
    }
  }

  function unserializeInit() {
    // unserializeInit@8777
    this.unserializeInit();
    // set_location@10086
    // set_animState@10048
    // createRandomAppearance@10488
    // set_appearance@10160
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
            new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          }
          // bindHost@10497
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_equipmentPreset@10165
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
            new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          }
          // bindHost@6884
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_skillsPreset@10168
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_buildingPreviews@10177
    this.prevIsFPS = false;
    this.move = new h3d.VectorImpl@664(0, 0, 0);
    this.movePlane = new h3d.VectorImpl@664(0, 0, 0);
    this.deltaRot = new h3d.Quat@656(null, null, null, null);
    this.locoPrevPos = null;
    this.locoPrevRot = null;
    this.healStartDelay = 0;
    this.healTickDelay = 0;
    this.checksEnabled = false;
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@10017
    this.unserialize(__ctx);
    // doUnserialize@10493
    doUnserialize(__ctx, this);
  }

  function __net_mark_player(_: st.Player): st.Player {
    if (this.player != v) {
      // networkSetBit@5031
      this.networkSetBit(20);
    }
    return v;
  }

  function set_player(_: st.Player): st.Player {
    if (this.player != v) {
      // networkSetBit@5031
      this.networkSetBit(20);
    }
    this.player = v;
    return v;
  }

  function get_networkPropPlayer(): Int {
    return 20;
  }

  function __net_mark_location(_: other): other {
    // type_enum_eq@16377
    if (!type_enum_eq(this.location, v)) {
      // networkSetBit@5031
      this.networkSetBit(21);
    }
    return v;
  }

  function get_networkPropLocation(): Int {
    return 21;
  }

  function __net_mark_animState(_: <none>): <none> {
    if (this.animState != v) {
      // networkSetBit@5031
      this.networkSetBit(22);
    }
    return v;
  }

  function get_networkPropAnimState(): Int {
    return 22;
  }

  function __net_mark_appearance(_: hxbit.ObjProxy_ba664651a841eaa7615a7c5eabd842ed): hxbit.ObjProxy_ba664651a841eaa7615a7c5eabd842ed {
    if (this.appearance != v) {
      // networkSetBit@5031
      this.networkSetBit(23);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@10472
        v.bindHost(this, 23);
      }
    }
    return v;
  }

  function set_appearance(_: hxbit.ObjProxy_ba664651a841eaa7615a7c5eabd842ed): hxbit.ObjProxy_ba664651a841eaa7615a7c5eabd842ed {
    if (this.appearance != v) {
      // networkSetBit@5031
      this.networkSetBit(23);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@10472
        v.bindHost(this, 23);
      }
    }
    this.appearance = v;
    return v;
  }

  function get_networkPropAppearance(): Int {
    return 23;
  }

  function __net_mark_inHandItem(_: other): other {
    // type_enum_eq@16377
    if (!type_enum_eq(this.inHandItem, v)) {
      // networkSetBit@5031
      this.networkSetBit(24);
    }
    return v;
  }

  function get_networkPropInHandItem(): Int {
    return 24;
  }

  function __net_mark_equipmentPreset(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.equipmentPreset != v) {
      // networkSetBit@5031
      this.networkSetBit(25);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        v.obj = this;
        v.bit = 25;
      }
    }
    return v;
  }

  function set_equipmentPreset(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.equipmentPreset != v) {
      // networkSetBit@5031
      this.networkSetBit(25);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        v.obj = this;
        v.bit = 25;
      }
    }
    this.equipmentPreset = v;
    return v;
  }

  function get_networkPropEquipmentPreset(): Int {
    return 25;
  }

  function __net_mark_skillsPreset(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.skillsPreset != v) {
      // networkSetBit@5031
      this.networkSetBit(26);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        v.obj = this;
        v.bit = 26;
      }
    }
    return v;
  }

  function set_skillsPreset(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.skillsPreset != v) {
      // networkSetBit@5031
      this.networkSetBit(26);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        v.obj = this;
        v.bit = 26;
      }
    }
    this.skillsPreset = v;
    return v;
  }

  function get_networkPropSkillsPreset(): Int {
    return 26;
  }

  function __net_mark_systems(_: st.PersonaSystems): st.PersonaSystems {
    if (this.systems != v) {
      // networkSetBit@5031
      this.networkSetBit(27);
    }
    return v;
  }

  function set_systems(_: st.PersonaSystems): st.PersonaSystems {
    if (this.systems != v) {
      // networkSetBit@5031
      this.networkSetBit(27);
    }
    this.systems = v;
    return v;
  }

  function get_networkPropSystems(): Int {
    return 27;
  }

  function __net_mark_currentHangar(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.currentHangar != v) {
      // networkSetBit@5031
      this.networkSetBit(28);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 28);
      }
    }
    return v;
  }

  function set_currentHangar(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.currentHangar != v) {
      // networkSetBit@5031
      this.networkSetBit(28);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 28);
      }
    }
    this.currentHangar = v;
    return v;
  }

  function get_networkPropCurrentHangar(): Int {
    return 28;
  }

  function __net_mark_buildingPreviews(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.buildingPreviews != v) {
      // networkSetBit@5031
      this.networkSetBit(29);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 29);
      }
    }
    return v;
  }

  function set_buildingPreviews(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.buildingPreviews != v) {
      // networkSetBit@5031
      this.networkSetBit(29);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 29);
      }
    }
    this.buildingPreviews = v;
    return v;
  }

  function get_networkPropBuildingPreviews(): Int {
    return 29;
  }

  function networkSetBitCond(_: Int) {
    switch (b) {
      default:
        // networkSetBitCond@10021
        this.networkSetBitCond(b);
      case 20:
        // networkSetBit@5031
        this.networkSetBit(20);
      case 21:
        // networkSetBit@5031
        this.networkSetBit(21);
      case 22:
        // networkSetBit@5031
        this.networkSetBit(22);
      case 23:
        // networkSetBit@5031
        this.networkSetBit(23);
      case 24:
        // networkSetBit@5031
        this.networkSetBit(24);
      case 25:
        // networkSetBit@5031
        this.networkSetBit(25);
      case 26:
        // networkSetBit@5031
        this.networkSetBit(26);
      case 27:
        // networkSetBit@5031
        this.networkSetBit(27);
      case 28:
        // networkSetBit@5031
        this.networkSetBit(28);
      case 29:
        // networkSetBit@5031
        this.networkSetBit(29);
    }
  }

  function rpcTriggerActivateShip(_: ent.Ship) {
    if (this.__host == null) {
      return;
    }
    if (this.__host.isAuth) {
      if (reg2. == null) {
        reg2. = reg2;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(reg2, 16);
      this.__host.totalSentBytes();
      this.__host.isDispatching = true;
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        reg12++;
        // networkAllow@10052
        if (this.networkAllow(2, 16, this.__host.clients.array[0].ownerObject)) {
          if (this.__host.clients.array[0] == null) {
            if (this.__host.isAuth) {
            }
          }
          this.__host.ctx = this.__host.clients.array[0].ctx;
          this.__host.targetClient = this.__host.clients.array[0];
          if (this == null) {
          }
          if (this. == null) {
            this. = this;
          }
          // beginRPC@5263
          if (0 <= beginRPC(this.__host, this.__host.ctx, this, 16, null)) {
            if (ship == null) {
            }
            if (ship. == null) {
              ship. = ship;
            }
            // addKnownRef@5305
            this.__host.ctx.addKnownRef(ship);
            // endRPC@5264
            this.__host.endRPC(this.__host.ctx, beginRPC(this.__host, this.__host.ctx, this, 16, null));
            if (!this.__host.isAuth) {
              // flushSend@5284
              this.__host.flushSend();
            }
          }
        }
      }
      this.__host.isDispatching = false;
      if (this.__host.targetClient == null) {
        if (this.__host.isAuth) {
        }
      }
      this.__host.ctx = this.__host.targetClient.ctx;
      this.__host.targetClient = this.__host.targetClient;
      // networkAllow@10052
      if (reg2.networkAllow(2, 16, this.__host.self.ownerObject)) {
        // rpcTriggerActivateShip__impl@10057
        reg2.rpcTriggerActivateShip__impl(ship);
      }
    } else {
      // networkAllow@10052
      if (!reg2.networkAllow(6, 16, this.__host.self.ownerObject)) {
        // networkGetName@10203
        var fieldName = reg2.networkGetName(16, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (reg2. == null) {
        reg2. = reg2;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(reg2, 16);
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (reg2. == null) {
          reg2. = reg2;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, reg2, 16, null)) {
          continue;
        }
        if (ship == null) {
        }
        if (ship. == null) {
          ship. = ship;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(ship);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, reg2, 16, null));
      }
    }
  }

  function onEnterShip(_: other) {
    if (this.__host != null) {
      if (this.__host.isAuth) {
        if (this. == null) {
          this. = this;
        }
        // beforeRPC@5262
        this.__host.beforeRPC(this, 17);
        while (this.__host.clients.length > 0) {
          if (this.__host.clients.length <= 0) {
          }
          0++;
          if (this.__host.targetClient != null) {
            if (this.__host.targetClient != this.__host.clients.array[0]) {
              continue;
            }
          }
          if (this. == null) {
            this. = this;
          }
          // beginRPC@5263
          if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 17, null)) {
            continue;
          }
          // addInt64@5123
          this.__host.clients.array[0].ctx.addInt64(ship);
          // endRPC@5264
          this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 17, null));
        }
        return;
      }
    }
    // onEnterShip__impl@10094
    this.onEnterShip__impl(ship);
  }

  function onExitShip() {
    if (this.__host != null) {
      if (this.__host.isAuth) {
        if (this. == null) {
          this. = this;
        }
        // beforeRPC@5262
        this.__host.beforeRPC(this, 18);
        while (this.__host.clients.length > 0) {
          if (this.__host.clients.length <= 0) {
          }
          0++;
          if (this.__host.targetClient != null) {
            if (this.__host.targetClient != this.__host.clients.array[0]) {
              continue;
            }
          }
          if (this. == null) {
            this. = this;
          }
          // beginRPC@5263
          if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 18, null)) {
            continue;
          }
          // endRPC@5264
          this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 18, null));
        }
        return;
      }
    }
    // onExitShip__impl@10095
    this.onExitShip__impl();
  }

  function onLeaveShipToPlanet(planet: other, _: ent.Planet) {
    if (this.__host != null) {
      if (this.__host.isAuth) {
        if (this. == null) {
          this. = this;
        }
        // beforeRPC@5262
        this.__host.beforeRPC(this, 19);
        while (this.__host.clients.length > 0) {
          if (this.__host.clients.length <= 0) {
          }
          0++;
          if (this.__host.targetClient != null) {
            if (this.__host.targetClient != this.__host.clients.array[0]) {
              continue;
            }
          }
          if (this. == null) {
            this. = this;
          }
          // beginRPC@5263
          if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 19, null)) {
            continue;
          }
          // addInt64@5123
          this.__host.clients.array[0].ctx.addInt64(ship);
          if (planet == null) {
          }
          if (planet. == null) {
            planet. = planet;
          }
          // addKnownRef@5305
          this.__host.clients.array[0].ctx.addKnownRef(planet);
          // endRPC@5264
          this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 19, null));
        }
        return;
      }
    }
    // onLeaveShipToPlanet__impl@10096
    this.onLeaveShipToPlanet__impl(ship, planet);
  }

  function onLeavePlanetToShip(_: other) {
    if (this.__host != null) {
      if (this.__host.isAuth) {
        if (this. == null) {
          this. = this;
        }
        // beforeRPC@5262
        this.__host.beforeRPC(this, 20);
        while (this.__host.clients.length > 0) {
          if (this.__host.clients.length <= 0) {
          }
          0++;
          if (this.__host.targetClient != null) {
            if (this.__host.targetClient != this.__host.clients.array[0]) {
              continue;
            }
          }
          if (this. == null) {
            this. = this;
          }
          // beginRPC@5263
          if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 20, null)) {
            continue;
          }
          // addInt64@5123
          this.__host.clients.array[0].ctx.addInt64(ship);
          // endRPC@5264
          this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 20, null));
        }
        return;
      }
    }
    // onLeavePlanetToShip__impl@10097
    this.onLeavePlanetToShip__impl(ship);
  }

  function setCusto(onResult: <none>, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@10052
      if (!this.networkAllow(1, 21, this.__host.self.ownerObject)) {
        // networkGetName@10203
        var fieldName = this.networkGetName(21, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 21);
      // closure : <none>@28103
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 21, onResult.<none>.<none>)) {
          continue;
        }
        // addString@5139
        this.__host.clients.array[0].ctx.addString(c);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 21, onResult.<none>.<none>));
      }
      return;
    }
    // setCusto__impl@10113
    var _v = this.setCusto__impl(c);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function setAppearance(shipColor: other, onResult: other, _: Function) {
    shipColor = if (shipColor == null) {
      true;
    } else {
      shipColor;
    };
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@10052
      if (!this.networkAllow(1, 22, this.__host.self.ownerObject)) {
        // networkGetName@10203
        var fieldName = this.networkGetName(22, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 22);
      // closure : <none>@28104
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 22, onResult.<none>.<none>)) {
          continue;
        }
        if (a == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        if (a.eyeColor != null) {
        }
        if (a.hair != null) {
        }
        if (a.hairColor != null) {
        }
        if (a.hairColor2 != null) {
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(0 || 1 || 2 || 4 || 8 + 1);
        // addInt64@5123
        this.__host.clients.array[0].ctx.addInt64(a.custo);
        if (0 || 1 || 2 || 4 || 8 && 1 != 0) {
          // addString@5139
          this.__host.clients.array[0].ctx.addString(a.eyeColor);
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(a.face);
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(a.faceColor);
        if (0 || 1 || 2 || 4 || 8 && 2 != 0) {
          // addString@5139
          this.__host.clients.array[0].ctx.addString(a.hair);
        }
        if (0 || 1 || 2 || 4 || 8 && 4 != 0) {
          // addString@5139
          this.__host.clients.array[0].ctx.addString(a.hairColor);
        }
        if (0 || 1 || 2 || 4 || 8 && 8 != 0) {
          // addString@5139
          this.__host.clients.array[0].ctx.addString(a.hairColor2);
        }
        // addBool@5126
        this.__host.clients.array[0].ctx.addBool(a.woman);
        // addBool@5126
        this.__host.clients.array[0].ctx.addBool(shipColor);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 22, onResult.<none>.<none>));
      }
      return;
    }
    // setAppearance__impl@10114
    var _v = this.setAppearance__impl(a, shipColor);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function onCustoChanged() {
    if (this.__host != null) {
      if (this.__host.isAuth) {
        if (this. == null) {
          this. = this;
        }
        // beforeRPC@5262
        this.__host.beforeRPC(this, 23);
        while (this.__host.clients.length > 0) {
          if (this.__host.clients.length <= 0) {
          }
          0++;
          if (this.__host.targetClient != null) {
            if (this.__host.targetClient != this.__host.clients.array[0]) {
              continue;
            }
          }
          if (this. == null) {
            this. = this;
          }
          // beginRPC@5263
          if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 23, null)) {
            continue;
          }
          // endRPC@5264
          this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 23, null));
        }
        return;
      }
    }
    // onCustoChanged__impl@10115
    this.onCustoChanged__impl();
  }

  function syncAnimState(_: <none>) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@10052
      if (!this.networkAllow(1, 24, this.__host.self.ownerObject)) {
        // networkGetName@10203
        var fieldName = this.networkGetName(24, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 24);
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 24, null)) {
          continue;
        }
        // addString@5139
        this.__host.clients.array[0].ctx.addString(a);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 24, null));
      }
      return;
    }
    // syncAnimState__impl@10116
    this.syncAnimState__impl(a);
  }

  function syncInHandItem(_: other) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@10052
      if (!this.networkAllow(1, 25, this.__host.self.ownerObject)) {
        // networkGetName@10203
        var fieldName = this.networkGetName(25, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 25);
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 25, null)) {
          continue;
        }
        // set@533
        this.__host.clients.array[0].ctx.usedEnums.set("ent.InHandItem", true);
        // doSerialize@28090
        doSerialize(this.__host.clients.array[0].ctx, item);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 25, null));
      }
      return;
    }
    // syncInHandItem__impl@10117
    this.syncInHandItem__impl(item);
  }

  function rpcCreateBuildingPreview(kind: ent.SpaceBase, onResult: <none>, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@10052
      if (!this.networkAllow(1, 26, this.__host.self.ownerObject)) {
        // networkGetName@10203
        var fieldName = this.networkGetName(26, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 26);
      // closure : <none>@28105
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 26, onResult.<none>.<none>)) {
          continue;
        }
        if (base == null) {
        }
        if (base. == null) {
          base. = base;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(base);
        // addString@5139
        this.__host.clients.array[0].ctx.addString(kind);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 26, onResult.<none>.<none>));
      }
      return;
    }
    // rpcCreateBuildingPreview__impl@10125
    var _v = this.rpcCreateBuildingPreview__impl(base, kind);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function rpcEquipItem(index: st.ItemBase, onResult: Int, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@10052
      if (!this.networkAllow(1, 27, this.__host.self.ownerObject)) {
        // networkGetName@10203
        var fieldName = this.networkGetName(27, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 27);
      // closure : <none>@28106
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 27, onResult.<none>.<none>)) {
          continue;
        }
        if (item == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(index);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 27, onResult.<none>.<none>));
      }
      return;
    }
    // rpcEquipItem__impl@10128
    var _v = this.rpcEquipItem__impl(item, index);
    if (onResult != null) {
    }
  }

  function rpcUnequipItem(index: st.ItemBase, onResult: Int, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@10052
      if (!this.networkAllow(1, 28, this.__host.self.ownerObject)) {
        // networkGetName@10203
        var fieldName = this.networkGetName(28, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 28);
      // closure : <none>@28107
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 28, onResult.<none>.<none>)) {
          continue;
        }
        if (item == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(index);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 28, onResult.<none>.<none>));
      }
      return;
    }
    // rpcUnequipItem__impl@10129
    var _v = this.rpcUnequipItem__impl(item, index);
    if (onResult != null) {
    }
  }

  function rpcSwapEquipItem(newItem: st.ItemBase, index: st.ItemBase, onResult: Int, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@10052
      if (!this.networkAllow(1, 29, this.__host.self.ownerObject)) {
        // networkGetName@10203
        var fieldName = this.networkGetName(29, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 29);
      // closure : <none>@28108
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 29, onResult.<none>.<none>)) {
          continue;
        }
        if (oldItem == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        if (newItem == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(index);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 29, onResult.<none>.<none>));
      }
      return;
    }
    // rpcSwapEquipItem__impl@10130
    var _v = this.rpcSwapEquipItem__impl(oldItem, newItem, index);
    if (onResult != null) {
    }
  }

  function rpcSetSkills(onResult: hl.types.ArrayObj, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@10052
      if (!this.networkAllow(1, 30, this.__host.self.ownerObject)) {
        // networkGetName@10203
        var fieldName = this.networkGetName(30, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 30);
      // closure : <none>@28109
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 30, onResult.<none>.<none>)) {
          continue;
        }
        if (newPreset == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
          break;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(newPreset.length + 1);
        while (newPreset.length > 0) {
          if (newPreset.length <= 0) {
          }
          0++;
          if (newPreset.array[0] == null) {
            // addByte@5118
            this.__host.clients.array[0].ctx.addByte(0);
          }
          // serialize@10220
          newPreset.array[0].serialize(this.__host.clients.array[0].ctx);
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 30, onResult.<none>.<none>));
      }
      return;
    }
    // rpcSetSkills__impl@10135
    var _v = this.rpcSetSkills__impl(newPreset);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function dropElement(_: other) {
    if (this.__host != null) {
      if (!this.__host.isAuth) {
        // networkAllow@10052
        if (!this.networkAllow(0, 31, this.__host.self.ownerObject)) {
          // networkGetName@10203
          var fieldName = this.networkGetName(31, true);
          // __add__@21
          // __add__@21
          this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
          return;
        }
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 31);
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 31, null)) {
          continue;
        }
        if (pos == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(0 + 1);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(pos.x);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(pos.y);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(pos.z);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 31, null));
      }
      if (!this.__host.isAuth) {
        return;
      }
    }
    // dropElement__impl@10137
    this.dropElement__impl(pos);
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@10029
    this.networkFlush(ctx);
    if (b1 && 1048576 != 0) {
      if (this.player == null) {
      } else {
        if (this.player. == null) {
          this.player. = this.player;
        }
      }
      ctx.input(this.player);
    }
    if (b1 && 2097152 != 0) {
      // set@533
      ctx.usedEnums.set("ent.PersonaLocation", true);
      // doSerialize@28089
      doSerialize(ctx, this.location);
    }
    if (b1 && 4194304 != 0) {
      // addString@5139
      ctx.addString(this.animState);
    }
    if (b1 && 8388608 != 0) {
      var v = this.appearance;
      if (v == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        var fbits = 0;
        if (v.eyeColor != null) {
          fbits = fbits || 1;
        }
        if (v.hair != null) {
          fbits = fbits || 2;
        }
        if (v.hairColor != null) {
          fbits = fbits || 4;
        }
        if (v.hairColor2 != null) {
          fbits = fbits || 8;
        }
        // addInt@5121
        ctx.addInt(fbits + 1);
        // addInt64@5123
        ctx.addInt64(v.custo);
        if (fbits && 1 != 0) {
          // addString@5139
          ctx.addString(v.eyeColor);
        }
        // addInt@5121
        ctx.addInt(v.face);
        // addInt@5121
        ctx.addInt(v.faceColor);
        if (fbits && 2 != 0) {
          // addString@5139
          ctx.addString(v.hair);
        }
        if (fbits && 4 != 0) {
          // addString@5139
          ctx.addString(v.hairColor);
        }
        if (fbits && 8 != 0) {
          // addString@5139
          ctx.addString(v.hairColor2);
        }
        // addBool@5126
        ctx.addBool(v.woman);
      }
    }
    if (b1 && 16777216 != 0) {
      // set@533
      ctx.usedEnums.set("ent.InHandItem", true);
      // doSerialize@28090
      doSerialize(ctx, this.inHandItem);
    }
    if (b1 && 33554432 != 0) {
      if (this.equipmentPreset == null) {
      }
      if (this.equipmentPreset.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.equipmentPreset.array.length + 1);
        while (this.equipmentPreset.array.length > 0) {
          if (this.equipmentPreset.array.length <= 0) {
          }
          0++;
          if (this.equipmentPreset.array.array[0] == null) {
            // addByte@5118
            ctx.addByte(0);
          }
          this.equipmentPreset.array.array[0].<field17>(ctx);
        }
      }
    }
    if (b1 && 67108864 != 0) {
      if (this.skillsPreset == null) {
      }
      if (this.skillsPreset.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.skillsPreset.array.length + 1);
        while (this.skillsPreset.array.length > 0) {
          if (this.skillsPreset.array.length <= 0) {
          }
          0++;
          if (this.skillsPreset.array.array[0] == null) {
            // addByte@5118
            ctx.addByte(0);
          }
          // serialize@10220
          this.skillsPreset.array.array[0].serialize(ctx);
        }
      }
    }
    if (b1 && 134217728 != 0) {
      if (this.systems == null) {
      } else {
        if (this.systems. == null) {
          this.systems. = this.systems;
        }
      }
      ctx.input(this.systems);
    }
    if (b1 && 268435456 != 0) {
      if (this.currentHangar == null) {
      }
      if (this.currentHangar.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.currentHangar.array.length + 1);
        while (this.currentHangar.array.length > 0) {
          if (this.currentHangar.array.length <= 0) {
          }
          0++;
          if (this.currentHangar.array.array[0] == null) {
          }
          if (this.currentHangar.array.array[0]. == null) {
            this.currentHangar.array.array[0]. = this.currentHangar.array.array[0];
          }
          ctx.input(this.currentHangar.array.array[0]);
        }
      }
    }
    if (b1 && 536870912 != 0) {
      if (this.buildingPreviews == null) {
      }
      if (this.buildingPreviews.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.buildingPreviews.array.length + 1);
        while (this.buildingPreviews.array.length > 0) {
          if (this.buildingPreviews.array.length <= 0) {
          }
          0++;
          if (this.buildingPreviews.array.array[0] == null) {
          }
          if (this.buildingPreviews.array.array[0]. == null) {
            this.buildingPreviews.array.array[0]. = this.buildingPreviews.array.array[0];
          }
          ctx.input(this.buildingPreviews.array.array[0]);
        }
      }
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@10030
    this.networkSync(ctx);
    if (this.__bits1 && 1048576 != 0) {
      this.__host.isSyncingProperty = 20;
      // set_player@10153
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 2097152 != 0) {
      this.__host.isSyncingProperty = 21;
      // doUnserialize@28091
      var __e = doUnserialize(ctx);
      // set_location@10086
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 4194304 != 0) {
      this.__host.isSyncingProperty = 22;
      // getString@5142
      var v0 = ctx.getString();
      // set_animState@10048
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 8388608 != 0) {
      this.__host.isSyncingProperty = 23;
      // getInt@5133
      var fbits = ctx.getInt();
      if (fbits == 0) {
        // set_appearance@10160
      } else {
        fbits--;
        var hairColor2_ = null;
        var hairColor_ = null;
        var hair_ = null;
        var eyeColor_ = null;
        // getInt64@362
        ctx.inPos = ctx.inPos + 8;
        var v2 = ctx.input.getInt64(ctx.inPos);
        if (fbits && 1 != 0) {
          // getString@5142
          eyeColor_ = ctx.getString();
        }
        // getInt@5133
        var face_ = ctx.getInt();
        // getInt@5133
        var faceColor_ = ctx.getInt();
        if (fbits && 2 != 0) {
          // getString@5142
          hair_ = ctx.getString();
        }
        if (fbits && 4 != 0) {
          // getString@5142
          hairColor_ = ctx.getString();
        }
        if (fbits && 8 != 0) {
          // getString@5142
          hairColor2_ = ctx.getString();
        }
        reg23++;
        ctx.inPos = reg23;
        // get@351
        var woman_ = if (ctx.input.get(ctx.inPos) != 0) {
          true;
        } else {
          false;
        };
      }
    }
    if (this.__bits1 && 16777216 != 0) {
    }
    if (this.__bits1 && 33554432 != 0) {
      if (25 == 0) {
      } else {
        25--;
        while (25 > 0) {
          reg22++;
          reg31++;
          if (reg31 == 0) {
            var e0 = null;
          }
          ctx.inPos--;
          e0 = [missing expr];
          if (null.length <= 0) {
          }
          null.array[0] = e0;
        }
      }
      if (null == null) {
      } else {
        while (null.length > 0) {
          if (null.length <= 0) {
          }
          0++;
          if (null.array[0] != null) {
            if (new hxbit.ArrayProxyData@935(null) == null) {
            }
            if (new hxbit.ArrayProxyData@935(null). == null) {
            }
          }
        }
      }
    }
    if (this.__bits1 && 67108864 != 0) {
      if (26 == 0) {
      } else {
        26--;
        while (26 > 0) {
          reg22++;
          reg31++;
          if (reg31 == 0) {
            e0 = null;
          }
          ctx.inPos--;
          e0 = [missing expr];
          if (null.length <= 0) {
          }
          null.array[0] = e0;
        }
      }
      if (null == null) {
      } else {
        while (null.length > 0) {
          if (null.length <= 0) {
          }
          0++;
          if (null.array[0] != null) {
            if (new hxbit.ArrayProxyData@935(null) == null) {
            }
            if (new hxbit.ArrayProxyData@935(null). == null) {
            }
          }
        }
      }
    }
    if (this.__bits1 && 134217728 != 0) {
    }
    if (this.__bits1 && 268435456 != 0) {
      if (28 == 0) {
      } else {
        28--;
        while (28 > 0) {
          reg22++;
          e0 = ctx.usedStructs(ent.$Ship, ent.$Ship.__clid);
          if (null.length <= 0) {
          }
          null.array[0] = e0;
        }
      }
      if (null == null) {
      }
    }
    if (this.__bits1 && 536870912 != 0) {
      if (29 == 0) {
      } else {
        29--;
        while (29 > 0) {
          reg22++;
          e0 = ctx.usedStructs(ent.b.$BuildingPreviewReplicator, ent.b.$BuildingPreviewReplicator.__clid);
          if (null.length <= 0) {
          }
          null.array[0] = e0;
        }
      }
      if (null == null) {
      }
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@10031
    var mask = this.getVisibilityMask(groups) || 670040064;
    if (groups && 2 != 0) {
      mask = mask || 402653184;
    }
    return mask;
  }

  function getNoSaveMask(): other {
    var mask = 0 << 32 || 805306368 && haxe._Int64.$Int64_Impl_.MASK;
    // getNoSaveMask@8817
    mask = mask || this.getNoSaveMask();
    return mask;
  }

  function networkInitProxys() {
    // networkInitProxys@5014
    this.networkInitProxys();
    // createRandomAppearance@10488
    // set_appearance@10160
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
            new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          }
          // bindHost@10497
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_equipmentPreset@10165
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
            new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          }
          // bindHost@6884
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_skillsPreset@10168
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_buildingPreviews@10177
  }

  function networkRPC(__id: hxbit.NetworkSerializer, __clientResult: Int, _: hxbit.NetworkClient): Bool {
    if (16 > __id) {
      // networkRPC@10032
      return reg4.networkRPC(__ctx, __id, __clientResult);
    }
    switch (__id) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Unknown RPC identifier " + __id)
        var ship = null;
        // getRef@5162
        ship = __ctx.getRef(ent.$Ship, ent.$Ship.__clid);
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            // networkAllow@10052
            if (!reg4.networkAllow(0, 16, this.__host.get_rpcClient().ownerObject)) {
              return false;
            }
            if (reg4. == null) {
              reg4. = reg4;
            }
            // beforeRPC@5262
            this.__host.beforeRPC(reg4, 16);
            this.__host.totalSentBytes();
            this.__host.isDispatching = true;
            while (this.__host.clients.length > 0) {
              if (this.__host.clients.length <= 0) {
              }
              reg7++;
              // networkAllow@10052
              if (this.networkAllow(2, 16, this.__host.clients.array[0].ownerObject)) {
                if (this.__host.clients.array[0] == null) {
                  if (this.__host.isAuth) {
                  }
                }
                this.__host.ctx = this.__host.clients.array[0].ctx;
                this.__host.targetClient = this.__host.clients.array[0];
                if (this == null) {
                }
                if (this. == null) {
                  this. = this;
                }
                // beginRPC@5263
                if (0 <= beginRPC(this.__host, this.__host.ctx, this, 16, null)) {
                  if (ship == null) {
                  }
                  if (ship. == null) {
                    ship. = ship;
                  }
                  // addKnownRef@5305
                  this.__host.ctx.addKnownRef(ship);
                  // endRPC@5264
                  this.__host.endRPC(this.__host.ctx, beginRPC(this.__host, this.__host.ctx, this, 16, null));
                  if (!this.__host.isAuth) {
                    // flushSend@5284
                    this.__host.flushSend();
                  }
                }
              }
            }
            this.__host.isDispatching = false;
            if (this.__host.targetClient == null) {
              if (this.__host.isAuth) {
              }
            }
            this.__host.ctx = this.__host.targetClient.ctx;
            this.__host.targetClient = this.__host.targetClient;
            // networkAllow@10052
            if (!reg4.networkAllow(2, 16, this.__host.self.ownerObject)) {
              return true;
            }
          }
        }
        // rpcTriggerActivateShip__impl@10057
        reg4.rpcTriggerActivateShip__impl(ship);
      case 17:
        ship = null;
        // getInt64@362
        var v0 = __ctx.input.getInt64(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 8;
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            return false;
          }
        }
        // onEnterShip__impl@10094
        reg4.onEnterShip__impl(v0);
      case 18:
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            return false;
          }
        }
        // onExitShip__impl@10095
        reg4.onExitShip__impl();
      case 19:
        ship = null;
        var planet = null;
        // getInt64@362
        v0 = __ctx.input.getInt64(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 8;
        // getRef@5162
        planet = __ctx.getRef(ent.$Planet, ent.$Planet.__clid);
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            return false;
          }
        }
        // onLeaveShipToPlanet__impl@10096
        reg4.onLeaveShipToPlanet__impl(v0, planet);
      case 20:
        ship = null;
        // getInt64@362
        v0 = __ctx.input.getInt64(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 8;
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            return false;
          }
        }
        // onLeavePlanetToShip__impl@10097
        reg4.onLeavePlanetToShip__impl(v0);
      case 21:
        var c = null;
        // getString@5142
        v0 = __ctx.getString();
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            // networkAllow@10052
          }
        }
        if (!reg4.networkAllow(1, 21, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // setCusto__impl@10113
        var result = reg4.setCusto__impl(v0);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 22:
        var a = null;
        var shipColor = null;
        // getInt@5133
        var fbits = __ctx.getInt();
        a = if (fbits == 0) {
          null;
        } else {
          fbits--;
          var hairColor2_ = null;
          var hairColor_ = null;
          var hair_ = null;
          var eyeColor_ = null;
          // getInt64@362
          __ctx.inPos = __ctx.inPos + 8;
          var v2 = __ctx.input.getInt64(__ctx.inPos);
          if (fbits && 1 != 0) {
            // getString@5142
            eyeColor_ = __ctx.getString();
          }
          // getInt@5133
          var face_ = __ctx.getInt();
          // getInt@5133
          var faceColor_ = __ctx.getInt();
          if (fbits && 2 != 0) {
            // getString@5142
            hair_ = __ctx.getString();
          }
          if (fbits && 4 != 0) {
            // getString@5142
            hairColor_ = __ctx.getString();
          }
          if (fbits && 8 != 0) {
            // getString@5142
            hairColor2_ = __ctx.getString();
          }
          reg28++;
          __ctx.inPos = reg28;
          // get@351
          var woman_ = if (__ctx.input.get(__ctx.inPos) != 0) {
            true;
          } else {
            false;
          };
          {custo: v2, eyeColor: eyeColor_, face: face_, faceColor: faceColor_, hair: hair_, hairColor: hairColor_, hairColor2: hairColor2_, woman: woman_};
        };
        reg7++;
        __ctx.inPos = reg7;
        // get@351
        if (__ctx.input.get(__ctx.inPos) != 0) {
        }
        shipColor = false;
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            // networkAllow@10052
          }
        }
        if (!reg4.networkAllow(1, 22, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // setAppearance__impl@10114
        result = reg4.setAppearance__impl(a, shipColor);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 23:
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            return false;
          }
        }
        // onCustoChanged__impl@10115
        reg4.onCustoChanged__impl();
      case 24:
        a = null;
        // getString@5142
        v0 = __ctx.getString();
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            // networkAllow@10052
          }
        }
        if (!reg4.networkAllow(1, 24, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // syncAnimState__impl@10116
        reg4.syncAnimState__impl(v0);
      case 25:
        var item = null;
        // doUnserialize@28092
        var __e = doUnserialize(__ctx);
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            // networkAllow@10052
          }
        }
        if (!reg4.networkAllow(1, 25, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // syncInHandItem__impl@10117
        reg4.syncInHandItem__impl(__e);
      case 26:
        var base = null;
        var kind = null;
        // getRef@5162
        base = __ctx.getRef(ent.$SpaceBase, ent.$SpaceBase.__clid);
        // getString@5142
        v0 = __ctx.getString();
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            // networkAllow@10052
          }
        }
        if (!reg4.networkAllow(1, 26, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // rpcCreateBuildingPreview__impl@10125
        result = reg4.rpcCreateBuildingPreview__impl(base, v0);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        if (result == null) {
        } else {
          if (result. == null) {
            result. = result;
          }
        }
        // addKnownRef@5305
        __ctx.addKnownRef(result);
      case 27:
        item = null;
        var index = null;
        reg24++;
        __ctx.inPos = reg24;
        // get@351
        v0 = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@6700
          doUnserialize(__ctx);
        };
        // getInt@5133
        index = __ctx.getInt();
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            // networkAllow@10052
          }
        }
        if (!reg4.networkAllow(1, 27, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // rpcEquipItem__impl@10128
        result = reg4.rpcEquipItem__impl(v0, index);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 28:
        item = null;
        index = null;
        reg24++;
        __ctx.inPos = reg24;
        // get@351
        v0 = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@6700
          doUnserialize(__ctx);
        };
        // getInt@5133
        index = __ctx.getInt();
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            // networkAllow@10052
          }
        }
        if (!reg4.networkAllow(1, 28, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // rpcUnequipItem__impl@10129
        result = reg4.rpcUnequipItem__impl(v0, index);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 29:
        var oldItem = null;
        var newItem = null;
        index = null;
        reg24++;
        __ctx.inPos = reg24;
        // get@351
        v0 = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@6700
          doUnserialize(__ctx);
        };
        oldItem = v0;
        reg24++;
        __ctx.inPos = reg24;
        // get@351
        v0 = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@6700
          doUnserialize(__ctx);
        };
        // getInt@5133
        index = __ctx.getInt();
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            // networkAllow@10052
          }
        }
        if (!reg4.networkAllow(1, 29, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // rpcSwapEquipItem__impl@10130
        result = reg4.rpcSwapEquipItem__impl(oldItem, v0, index);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 30:
        var newPreset = null;
        // getInt@5133
        if (__ctx.getInt() == 0) {
          newPreset = null;
        } else {
          __ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          newPreset = <none>(alloc_array([missing expr], 0));
          while (__ctx.getInt() > 0) {
            reg27++;
            reg30++;
            __ctx.inPos = reg30;
            // get@351
            if (__ctx.input.get(__ctx.inPos) == 0) {
              var e0 = null;
            }
            __ctx.inPos--;
            __ctx.inPos = __ctx.inPos;
            // doUnserialize@10226
            e0 = doUnserialize(__ctx);
            if (newPreset.length <= 0) {
              // __expand@84
              newPreset.__expand(0);
            }
            newPreset.array[0] = e0;
          }
        }
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            // networkAllow@10052
          }
        }
        if (!reg4.networkAllow(1, 30, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // rpcSetSkills__impl@10135
        result = reg4.rpcSetSkills__impl(newPreset);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 31:
        var pos = null;
        // getInt@5133
        fbits = __ctx.getInt();
        pos = if (fbits == 0) {
          null;
        } else {
          fbits--;
          // getFloat@358
          var x_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          var y_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          // getFloat@358
          var z_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          {x: x_, y: y_, z: z_};
        };
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            // networkAllow@10052
            if (!reg4.networkAllow(0, 31, this.__host.get_rpcClient().ownerObject)) {
              return false;
            }
            if (reg4. == null) {
              reg4. = reg4;
            }
            // beforeRPC@5262
            this.__host.beforeRPC(reg4, 31);
            while (this.__host.clients.length > 0) {
              if (this.__host.clients.length <= 0) {
              }
              0++;
              if (this.__host.targetClient != null) {
                if (this.__host.targetClient != this.__host.clients.array[0]) {
                  continue;
                }
              }
              if (reg4. == null) {
                reg4. = reg4;
              }
              // beginRPC@5263
              if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, reg4, 31, null)) {
                continue;
              }
              if (pos == null) {
                // addByte@5118
                this.__host.clients.array[0].ctx.addByte(0);
              }
              // addInt@5121
              this.__host.clients.array[0].ctx.addInt(0 + 1);
              // addFloat@5124
              this.__host.clients.array[0].ctx.addFloat(pos.x);
              // addFloat@5124
              this.__host.clients.array[0].ctx.addFloat(pos.y);
              // addFloat@5124
              this.__host.clients.array[0].ctx.addFloat(pos.z);
              // endRPC@5264
              this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, reg4, 31, null));
            }
          }
        }
        // dropElement__impl@10137
        reg4.dropElement__impl(pos);
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@10033
    var schema = this.getRPCSchema();
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PSerializable("ent.Ship");
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = [unknown enum variant];
    alloc_array([missing expr], 2)[1] = PSerializable("ent.Planet");
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 8)[0] = {name: "custo", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 8)[1] = {name: "eyeColor", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 8)[2] = {name: "face", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 8)[3] = {name: "faceColor", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 8)[4] = {name: "hair", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 8)[5] = {name: "hairColor", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 8)[6] = {name: "hairColor2", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 8)[7] = {name: "woman", opt: false, type: [unknown enum variant]};
    // <none>@334
    alloc_array([missing expr], 2)[0] = PObj(<none>(alloc_array([missing expr], 8)));
    alloc_array([missing expr], 2)[1] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PEnum("ent.InHandItem");
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = PSerializable("ent.SpaceBase");
    alloc_array([missing expr], 2)[1] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = PStruct("st.ItemBase");
    alloc_array([missing expr], 2)[1] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = PStruct("st.ItemBase");
    alloc_array([missing expr], 2)[1] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = PStruct("st.ItemBase");
    alloc_array([missing expr], 3)[1] = PStruct("st.ItemBase");
    alloc_array([missing expr], 3)[2] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PArray(PStruct("st.dat.Skill"));
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "x", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[1] = {name: "y", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "z", opt: false, type: [unknown enum variant]};
    // <none>@334
    alloc_array([missing expr], 1)[0] = PObj(<none>(alloc_array([missing expr], 3)));
    // <none>@334
    // push@64
    return schema;
  }

  function networkGetName(isRPC: Int, _: other): <none> {
    isRPC = if (isRPC == null) {
      false;
    } else {
      isRPC;
    };
    if (isRPC) {
    }
    if (20 > id) {
      // networkGetName@10034
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    switch (id) {
      default:
        return null;
        return "player";
        return "location";
        return "animState";
        return "appearance";
        return "inHandItem";
        return "equipmentPreset";
        return "skillsPreset";
        return "systems";
        return "currentHangar";
        return "buildingPreviews";
        return "rpcTriggerActivateShip";
        return "onEnterShip";
        return "onExitShip";
        return "onLeaveShipToPlanet";
        return "onLeavePlanetToShip";
        return "setCusto";
        return "setAppearance";
        return "onCustoChanged";
        return "syncAnimState";
        return "syncInHandItem";
        return "rpcCreateBuildingPreview";
        return "rpcEquipItem";
        return "rpcUnequipItem";
        return "rpcSwapEquipItem";
        return "rpcSetSkills";
        return "dropElement";
    }
  }
}

class ent.$InHandItem extends hl.Enum {

  dynamic function Tool(): other {
    return Tool(reg0);
  }

  dynamic function Element(): other {
    return Element(reg0);
  }
}

class ent.$Persona extends hl.Class {
  var play__prevAnim_32410: shiro.debug.GenWatchObj;
  var play__locoOpt_blendDuration_32474: shiro.debug.GenWatchObj;
  var FPS_SUFFIX: <none>;
  var TOOL_PREFIX: <none>;
  var __clid: Int;

  dynamic function createRandomAppearance(): hxbit.ObjProxy_ba664651a841eaa7615a7c5eabd842ed {
    woman = if (woman == null) {
      false;
    } else {
      woman;
    };
    // getPossibleAppearance@10487
    var max = getPossibleAppearance(woman, false);
    var face = 2;
    // getPreferedFaceColor@14453
    var faceColor = getPreferedFaceColor(woman, face);
    // random@386
    if (max.skins.length <= random(max.skins.length)) {
    }
    // fromKind@2125
    // random@386
    if (max.hairs.length <= random(max.hairs.length >> 1)) {
    }
    // random@386
    if (max.hairColors.length <= random(max.hairColors.length)) {
    }
    // random@386
    if (max.hairColors.length <= random(max.hairColors.length)) {
    }
    if (max.eyeColors.length <= max.eyeColors.length) {
    }
    return new hxbit.ObjProxy_ba664651a841eaa7615a7c5eabd842ed@1149(fromKind(max.skins.array[random(max.skins.length)].id), max.eyeColors.array[max.eyeColors.length], face, faceColor, max.hairs.array[random(max.hairs.length >> 1)], max.hairColors.array[random(max.hairColors.length)], max.hairColors.array[random(max.hairColors.length)], woman);
  }

  dynamic function getSkillsFromItem(skills: hl.types.ArrayObj): hl.types.ArrayObj {
    // getKind@6667
    // getSkillsFromItemKind@20616
    return getSkillsFromItemKind(item.getKind(), skills);
  }

  dynamic function getPossibleAppearance(all: other): other {
    all = if (all == null) {
      true;
    } else {
      all;
    };
    if (all) {
    }
    if (woman) {
    }
    // getHairOptions@14452
    var hairs = getHairOptions(woman, false);
    // resolveValue@500
    if (resolveValue("PriorityHairs") == null) {
      // thrown@23
      throw thrown("assert")
    }
    if (resolveValue("PriorityHairs").constructorIndex == 7) {
      var l = resolveValue("PriorityHairs").0;
      // alloc_array@333
      // <none>@334
      var prio = <none>(alloc_array([missing expr], 0));
      while (l.length > 0) {
        reg12++;
        if (l.length <= 0) {
          var v = null;
        }
        v = l.array[0];
        // get_val@669
        if (get_val(v).constructorIndex == 11) {
          var i = get_val(v).0;
        }
        // thrown@23
        throw thrown("assert")
        // push@64
      }
    } else {
      // thrown@23
      throw thrown("assert")
    }
    // closure : <none>@28088
    if (prio.<none> == null) {
    } else {
      // closure : <none>@22113
    }
    // sort@68
    hairs.sort(prio.<none>.<none>);
    // unshift@71
    hairs.unshift(null);
    // getFaceCount@14451
    // alloc_array@333
    // <none>@334
    while (getHairColorOptions().length > 0) {
      if (getHairColorOptions().length <= 0) {
      }
      0++;
      // push@64
    }
    // alloc_array@333
    // <none>@334
    while (getEyeColorOptions().length > 0) {
      if (getEyeColorOptions().length <= 0) {
      }
      0++;
      // push@64
    }
    // alloc_array@333
    // <none>@334
    while ($Data.custo.all.length > 0) {
      reg19++;
      if ($Data.custo.all.length <= 0) {
        var c = null;
      }
      c = $Data.custo.all.array[0];
      if (c.group == 0) {
        if (c.props.isDefault) {
          // push@64
        }
      }
    }
    return {eyeColors: <none>(alloc_array([missing expr], 0)), faceCount: getFaceCount(woman), hairColors: <none>(alloc_array([missing expr], 0)), hairs: hairs, skinColors: getSkinColors(), skins: <none>(alloc_array([missing expr], 0))};
  }

  dynamic function doUnserialize(__this: ent.Persona) {
    // set_player@10153
    // doUnserialize@28091
    var __e = doUnserialize(__ctx);
    // set_location@10086
    // getString@5142
    var v0 = __ctx.getString();
    // set_animState@10048
    // getInt@5133
    var fbits = __ctx.getInt();
    if (fbits == 0) {
      // set_appearance@10160
    } else {
      fbits--;
      var hairColor2_ = null;
      var hairColor_ = null;
      var hair_ = null;
      var eyeColor_ = null;
      // getInt64@362
      __ctx.inPos = __ctx.inPos + 8;
      var v2 = __ctx.input.getInt64(__ctx.inPos);
      if (fbits && 1 != 0) {
        // getString@5142
        eyeColor_ = __ctx.getString();
      }
      // getInt@5133
      var face_ = __ctx.getInt();
      // getInt@5133
      var faceColor_ = __ctx.getInt();
      if (fbits && 2 != 0) {
        // getString@5142
        hair_ = __ctx.getString();
      }
      if (fbits && 4 != 0) {
        // getString@5142
        hairColor_ = __ctx.getString();
      }
      if (fbits && 8 != 0) {
        // getString@5142
        hairColor2_ = __ctx.getString();
      }
      reg22++;
      __ctx.inPos = reg22;
      // get@351
      var woman_ = if (__ctx.input.get(__ctx.inPos) != 0) {
        true;
      } else {
        false;
      };
    }
    if (fbits == 0) {
    } else {
      fbits--;
      while (fbits > 0) {
        reg21++;
        reg30++;
        if (reg30 == 0) {
          var e0 = null;
        }
        __ctx.inPos--;
        e0 = [missing expr];
        if (null.length <= 0) {
        }
        null.array[0] = e0;
      }
    }
    if (null == null) {
    } else {
      while (null.length > 0) {
        if (null.length <= 0) {
        }
        0++;
        if (null.array[0] != null) {
          if (new hxbit.ArrayProxyData@935(null) == null) {
          }
          if (new hxbit.ArrayProxyData@935(null). == null) {
          }
        }
      }
    }
    if (reg13 == 0) {
    } else {
      reg13--;
      while (reg13 > 0) {
        reg21++;
        reg30++;
        if (reg30 == 0) {
          e0 = null;
        }
        __ctx.inPos--;
        e0 = [missing expr];
        if (null.length <= 0) {
        }
        null.array[0] = e0;
      }
    }
    if (null == null) {
    } else {
      while (null.length > 0) {
        if (null.length <= 0) {
        }
        0++;
        if (null.array[0] != null) {
          if (new hxbit.ArrayProxyData@935(null) == null) {
          }
          if (new hxbit.ArrayProxyData@935(null). == null) {
          }
        }
      }
    }
    if (__ctx.visibilityGroups && 2 != 0) {
    }
    if (!__ctx.forSave) {
      if (__ctx.visibilityGroups && 2 != 0) {
        if (__ctx.visibilityGroups && 2 == 0) {
        } else {
          __ctx.visibilityGroups && 2--;
          while (__ctx.visibilityGroups && 2 > 0) {
            reg21++;
            e0 = __ctx.usedStructs(ent.$Ship, ent.$Ship.__clid);
            if (null.length <= 0) {
            }
            null.array[0] = e0;
          }
        }
        if (null == null) {
        }
      }
    }
    if (!__ctx.forSave) {
      if (reg13 == 0) {
      } else {
        reg13--;
        while (reg13 > 0) {
          reg21++;
          e0 = __ctx.usedStructs(ent.b.$BuildingPreviewReplicator, ent.b.$BuildingPreviewReplicator.__clid);
          if (null.length <= 0) {
          }
          null.array[0] = e0;
        }
      }
      if (null == null) {
      }
    }
  }

  dynamic function getHandsItem(): other {
    while (preset.length > 0) {
      if (preset.length <= 0) {
        var e = null;
      }
      e = preset.array[0];
      0++;
      // getInfo@6670
      if (e.getInfo().type == "PlayerHands") {
        return Tool(e.<field13>());
      }
    }
    return null;
  }

  dynamic function __constructor__(system: st.Player, _: ent.System) {
    this.checksEnabled = false;
    this.healTickDelay = 0;
    this.healStartDelay = 0;
    this.locoPrevRot = null;
    this.locoPrevPos = null;
    this.deltaRot = new h3d.Quat@656(null, null, null, null);
    this.movePlane = new h3d.VectorImpl@664(0, 0, 0);
    this.move = new h3d.VectorImpl@664(0, 0, 0);
    this.prevIsFPS = false;
    this.animState = "Locomotion";
    this.location = [unknown enum variant];
    if ([missing expr] == ent.$Persona) {
    }
  }

  dynamic function getItemWithSkillFromPreset(skill: <none>): st.ItemBase {
    while (preset.length > 0) {
      if (preset.length <= 0) {
        var e = null;
      }
      e = preset.array[0];
      0++;
      // getInfo@6670
      var itemInf = e.getInfo();
      if (itemInf.props.skills != null) {
        while (itemInf.props.skills.length > 0) {
          reg4++;
          if (itemInf.props.skills.length <= 0) {
            var skillLine = null;
          }
          skillLine = itemInf.props.skills.array[0];
          if (skillLine.skill == skill) {
            return e.<field13>();
          }
        }
      }
    }
    return null;
  }

  dynamic function getSkillsFromItems(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var skills = <none>(alloc_array([missing expr], 0));
    while (preset.length > 0) {
      if (preset.length <= 0) {
        var e = null;
      }
      e = preset.array[0];
      0++;
      // getSkillsFromItem@10490
    }
    return skills;
  }

  dynamic function doSerialize(__this: ent.Persona) {
    if (__this.player == null) {
    } else {
      if (__this.player. == null) {
        __this.player. = __this.player;
      }
    }
    __ctx.input(__this.player);
    // set@533
    __ctx.usedEnums.set("ent.PersonaLocation", true);
    // doSerialize@28089
    doSerialize(__ctx, __this.location);
    // addString@5139
    __ctx.addString(__this.animState);
    var v = __this.appearance;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      var fbits = 0;
      if (v.eyeColor != null) {
        fbits = fbits || 1;
      }
      if (v.hair != null) {
        fbits = fbits || 2;
      }
      if (v.hairColor != null) {
        fbits = fbits || 4;
      }
      if (v.hairColor2 != null) {
        fbits = fbits || 8;
      }
      // addInt@5121
      __ctx.addInt(fbits + 1);
      // addInt64@5123
      __ctx.addInt64(v.custo);
      if (fbits && 1 != 0) {
        // addString@5139
        __ctx.addString(v.eyeColor);
      }
      // addInt@5121
      __ctx.addInt(v.face);
      // addInt@5121
      __ctx.addInt(v.faceColor);
      if (fbits && 2 != 0) {
        // addString@5139
        __ctx.addString(v.hair);
      }
      if (fbits && 4 != 0) {
        // addString@5139
        __ctx.addString(v.hairColor);
      }
      if (fbits && 8 != 0) {
        // addString@5139
        __ctx.addString(v.hairColor2);
      }
      // addBool@5126
      __ctx.addBool(v.woman);
    }
    // set@533
    __ctx.usedEnums.set("ent.InHandItem", true);
    // doSerialize@28090
    doSerialize(__ctx, __this.inHandItem);
    if (__this.equipmentPreset == null) {
    }
    if (__this.equipmentPreset.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.equipmentPreset.array.length + 1);
      while (__this.equipmentPreset.array.length > 0) {
        if (__this.equipmentPreset.array.length <= 0) {
        }
        0++;
        if (__this.equipmentPreset.array.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        __this.equipmentPreset.array.array[0].<field17>(__ctx);
      }
    }
    if (__this.skillsPreset == null) {
    }
    if (__this.skillsPreset.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.skillsPreset.array.length + 1);
      while (__this.skillsPreset.array.length > 0) {
        if (__this.skillsPreset.array.length <= 0) {
        }
        0++;
        if (__this.skillsPreset.array.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        // serialize@10220
        __this.skillsPreset.array.array[0].serialize(__ctx);
      }
    }
    if (__ctx.visibilityGroups && 2 != 0) {
      if (__this.systems == null) {
      } else {
        if (__this.systems. == null) {
          __this.systems. = __this.systems;
        }
      }
      __ctx.input(__this.systems);
    }
    if (!__ctx.forSave) {
      if (__ctx.visibilityGroups && 2 != 0) {
        if (__this.currentHangar == null) {
        }
        if (__this.currentHangar.array == null) {
          // addByte@5118
          __ctx.addByte(0);
        } else {
          // addInt@5121
          __ctx.addInt(__this.currentHangar.array.length + 1);
          while (__this.currentHangar.array.length > 0) {
            if (__this.currentHangar.array.length <= 0) {
            }
            0++;
            if (__this.currentHangar.array.array[0] == null) {
            }
            if (__this.currentHangar.array.array[0]. == null) {
              __this.currentHangar.array.array[0]. = __this.currentHangar.array.array[0];
            }
            __ctx.input(__this.currentHangar.array.array[0]);
          }
        }
      }
    }
    if (!__ctx.forSave) {
      if (__this.buildingPreviews == null) {
      }
      if (__this.buildingPreviews.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.buildingPreviews.array.length + 1);
        while (__this.buildingPreviews.array.length > 0) {
          if (__this.buildingPreviews.array.length <= 0) {
          }
          0++;
          if (__this.buildingPreviews.array.array[0] == null) {
          }
          if (__this.buildingPreviews.array.array[0]. == null) {
            __this.buildingPreviews.array.array[0]. = __this.buildingPreviews.array.array[0];
          }
          __ctx.input(__this.buildingPreviews.array.array[0]);
        }
      }
    }
  }
}

class ent.$PersonaLocation extends hl.Enum {
  var InShip: other;

  dynamic function InStation(_: Int): other {
    return InStation(reg0, reg1);
  }

  dynamic function InInstance(): other {
    return InInstance(reg0);
  }

  dynamic function PlanetWalk(): other {
    return PlanetWalk(reg0);
  }
}

static function <none>(h1: hl.types.ArrayObj, h2: <none>, _: <none>): Int {
  // indexOf@75
  if (0 > h1.indexOf(h2, null)) {
  }
  // indexOf@75
  if (0 > h1.indexOf(reg2, null)) {
  }
  return h1.indexOf(h2, null) - h1.indexOf(reg2, null);
}

static function <none>(_: other) {
  if (reg0.1.inHandItem.constructorIndex == 1) {
    var e = reg0.1.inHandItem.0;
    // isInWorld@9690
    if (!e.isInWorld()) {
      return;
    }
    if (e.obj == null) {
      if (reg0.0.length <= 0) {
        // __expand@84
        reg0.0.__expand(0);
      }
      reg0.0.array[0] = true;
      return;
    }
  }
  // refreshInHandItem@10110
  reg0.1.refreshInHandItem(null);
}

static function <none>(dt: other, _: Float): Bool {
  if (dt.1.length <= 0) {
    // __expand@196
    dt.1.__expand(0);
  }
  dt.1.bytes[0 << 3] = dt.1.bytes[0 << 3] - 4 * reg1;
  if (dt.1.length <= 0) {
  }
  // easingInSine@22909
  // setParameter@6381
  dt.0.setParameter("opacity", easingInSine(dt.1.bytes[0 << 3], null, null, null));
  if (dt.1.length <= 0) {
  }
  if (dt.0 != null) {
    if (dt.0.parent != null) {
      // removeChild@3915
      dt.0.parent.removeChild(dt.0);
    }
  }
  return true;
  return false;
}

static function <none>(dt: other, _: Float): Bool {
  if (dt.1.length <= 0) {
    // __expand@196
    dt.1.__expand(0);
  }
  dt.1.bytes[0 << 3] = dt.1.bytes[0 << 3] - 1.5 * reg1;
  if (dt.1.length <= 0) {
  }
  // easingInSine@22909
  // setParameter@6381
  dt.0.setParameter("opacity", easingInSine(dt.1.bytes[0 << 3], null, null, null));
  if (dt.1.length <= 0) {
  }
  if (dt.0 != null) {
    if (dt.0.parent != null) {
      // removeChild@3915
      dt.0.parent.removeChild(dt.0);
    }
  }
  return true;
  return false;
}

static function <none>(_: other) {
  if (reg0.1.inHandObj != null) {
    if (reg0.1.inHandObj.parent == reg0.1.obj) {
      if (reg0.1.inHandObj != null) {
        if (reg0.1.inHandObj.parent != null) {
          // removeChild@3915
          reg0.1.inHandObj.parent.removeChild(reg0.1.inHandObj);
        }
      }
    } else {
      // setRotation@3948
      reg0.1.inHandObj.setRotation(0, 0, 0);
      if (reg0.1.inHandObj.scaleX != 1) {
        if (true) {
          reg0.1.inHandObj.flags = reg0.1.inHandObj.flags || 1;
        } else {
          reg0.1.inHandObj.flags = reg0.1.inHandObj.flags && 1 ^ -1;
        }
        if (true) {
          if (reg0.1.inHandObj.flags && 131072 != 0) {
            reg0.1.inHandObj.flags = reg0.1.inHandObj.flags || 262144;
          }
        }
      }
      reg0.1.inHandObj.scaleX = 1;
      if (reg0.1.inHandObj.scaleY != 1) {
        if (true) {
          reg0.1.inHandObj.flags = reg0.1.inHandObj.flags || 1;
        } else {
          reg0.1.inHandObj.flags = reg0.1.inHandObj.flags && 1 ^ -1;
        }
        if (true) {
          if (reg0.1.inHandObj.flags && 131072 != 0) {
            reg0.1.inHandObj.flags = reg0.1.inHandObj.flags || 262144;
          }
        }
      }
      reg0.1.inHandObj.scaleY = 1;
      if (reg0.1.inHandObj.scaleZ != 1) {
        if (true) {
          reg0.1.inHandObj.flags = reg0.1.inHandObj.flags || 1;
        } else {
          reg0.1.inHandObj.flags = reg0.1.inHandObj.flags && 1 ^ -1;
        }
        if (true) {
          if (reg0.1.inHandObj.flags && 131072 != 0) {
            reg0.1.inHandObj.flags = reg0.1.inHandObj.flags || 262144;
          }
        }
      }
      reg0.1.inHandObj.scaleZ = 1;
      if (true) {
        reg0.1.inHandObj.flags = reg0.1.inHandObj.flags || 1;
      } else {
        reg0.1.inHandObj.flags = reg0.1.inHandObj.flags && 1 ^ -1;
      }
      if (true) {
        if (reg0.1.inHandObj.flags && 131072 != 0) {
          reg0.1.inHandObj.flags = reg0.1.inHandObj.flags || 262144;
        }
      }
    }
    if (reg0.1.inHandObj.follow == reg0.0) {
      // set_follow@3927
    }
    reg0.1.inHandObj = null;
  }
}

static function <none>(_: other) {
  if (!reg0.0.loop) {
    // resetLocomotion@10078
    reg0.1.resetLocomotion();
  }
  if (reg0.0.onEnd != null) {
    reg0.0.onEnd();
  }
}

static function <none>(_: other): Dynamic {
  if (reg0.0 != null) {
    if (reg0.0.length == 13) {
      // string_compare@2484
    }
  }
  if (string_compare(reg0.0.bytes, "FootStepGrass", reg0.0.length) != 0) {
    if (reg0.0 != null) {
      if (reg0.0.length == 14) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(reg0.0.bytes, "FootStepGravel", reg0.0.length) != 0) {
    if (reg0.0 != null) {
      if (reg0.0.length == 12) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(reg0.0.bytes, "FootStepRock", reg0.0.length) != 0) {
    if (reg0.0 != null) {
      if (reg0.0.length == 12) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(reg0.0.bytes, "FootStepSand", reg0.0.length) != 0) {
    if (reg0.0 != null) {
      if (reg0.0.length == 10) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(reg0.0.bytes, "GroundType", reg0.0.length) != 0) {
    if (reg0.0 != null) {
      if (reg0.0.length == 10) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(reg0.0.bytes, "SourceType", reg0.0.length) != 0) {
    return null;
    if (reg0.2) {
      // getGroundMaterials@7249
    }
    return new h3d.Vector4Impl@323(0, 0, 0, 0).w;
    if (reg0.2) {
    }
    return new h3d.Vector4Impl@323(0, 0, 0, 0).x;
    if (reg0.2) {
    }
    return new h3d.Vector4Impl@323(0, 0, 0, 0).y;
    if (reg0.2) {
    }
    return new h3d.Vector4Impl@323(0, 0, 0, 0).z;
    if (reg0.1 == null) {
      return "Metal_Hard";
    }
    if (reg0.2) {
      return "Planet";
    }
    if (reg0.3.lastFloorContact != null) {
    }
    var e = if (null != null) {
      null.ent;
    } else {
      null;
    };
    if (e != null) {
      var res = if (reg0.2) {
        e;
      } else {
        null;
      };
      if (res != null) {
        if (res.inf.props.groundType != null) {
          return res.inf.props.groundType;
        }
      }
      if (reg0.2) {
      }
      if (null != null) {
        return "Metal_Soft";
      }
    }
    return "None";
  }
  if (new h3d.Vector4Impl@323(0, 0, 0, 0).z.constructorIndex == 1) {
  } else {
    throw new h3d.Vector4Impl@323(0, 0, 0, 0).z
  }
  if (reg0.3.player == new h3d.Vector4Impl@323(0, 0, 0, 0).z.0.me) {
    return "Player";
  }
  return "Other";
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg8++;
  reg1.inPos = reg8;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
    __ctx(_v);
  }
  return true;
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg8++;
  reg1.inPos = reg8;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
    __ctx(_v);
  }
  return true;
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  // getRef@5162
  _v = reg1.getRef(ent.b.$BuildingPreviewReplicator, ent.b.$BuildingPreviewReplicator.__clid);
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
    __ctx(_v);
  }
  return true;
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg7++;
  reg1.inPos = reg7;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
  }
  return true;
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg7++;
  reg1.inPos = reg7;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
  }
  return true;
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg7++;
  reg1.inPos = reg7;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
  }
  return true;
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg8++;
  reg1.inPos = reg8;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
    __ctx(_v);
  }
  return true;
}

