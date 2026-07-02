// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class ent.Unit>

class ent.$Unit extends hl.Class {
  var __clid: Int;

  dynamic function doSerialize(__this: ent.Unit) {
    var v = __this.model;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // serialize@10793
      v.serialize(__ctx);
    }
    // addFloat@5124
    __ctx.addFloat(__this.hull);
    if (__this.shield == null) {
    } else {
      if (__this.shield. == null) {
        __this.shield. = __this.shield;
      }
    }
    __ctx.input(__this.shield);
    if (__this.combat == null) {
    } else {
      if (__this.combat. == null) {
        __this.combat. = __this.combat;
      }
    }
    __ctx.input(__this.combat);
    if (__this.explorationSkills == null) {
    }
    if (__this.explorationSkills.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.explorationSkills.array.length + 1);
      while (__this.explorationSkills.array.length > 0) {
        if (__this.explorationSkills.array.length <= 0) {
        }
        0++;
        if (__this.explorationSkills.array.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        // serialize@10220
        __this.explorationSkills.array.array[0].serialize(__ctx);
      }
    }
    if (__this.combatSkills == null) {
    }
    if (__this.combatSkills.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.combatSkills.array.length + 1);
      while (__this.combatSkills.array.length > 0) {
        if (__this.combatSkills.array.length <= 0) {
        }
        0++;
        if (__this.combatSkills.array.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        // serialize@10220
        __this.combatSkills.array.array[0].serialize(__ctx);
      }
    }
    if (__this.equipmentStates == null) {
    }
    if (__this.equipmentStates.map == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // alloc_bytes@14396
      // allocI32@53
      // keys@2583
      while (__this.equipmentStates.map.keys().hasNext()) {
        // push@302
      }
      // addInt@5121
      __ctx.addInt(reg24.length + 1);
      while (allocI32(alloc_bytes(0), 0).length > 0) {
        if (allocI32(alloc_bytes(0), 0).length <= 0) {
        }
        0++;
        // addInt@5121
        __ctx.addInt(allocI32(alloc_bytes(0), 0).bytes[0 << 2]);
        // get@2580
        if (__this.equipmentStates.map.get(allocI32(alloc_bytes(0), 0).bytes[0 << 2]) == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        // serialize@10735
        __this.equipmentStates.map.get(allocI32(alloc_bytes(0), 0).bytes[0 << 2]).serialize(__ctx);
      }
    }
  }

  dynamic function __constructor__(parent: other, system: st.State, equipmentStates: ent.System, _: haxe.ds.IntMap) {
    this.inLiquidRatio = 0;
    this.modules = null;
    // alloc_array@333
    // <none>@334
    this.externalTools = <none>(alloc_array([missing expr], 0));
    // __constructor__@8824
    __constructor__(this, parent, system);
    // setUnitData@8839
    this.setUnitData(modelKind, equipmentStates);
    // set_hull@8937
    // getClass@15771
    if (getClass(this) == ent.$Unit) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function isShieldAbsorbed(): Bool {
    switch (src.constructorIndex) {
      default:
        return false;
        return true;
        return true;
        return true;
    }
  }

  dynamic function doUnserialize(__this: ent.Unit) {
    reg5++;
    __ctx.inPos = reg5;
    // get@351
    if (__ctx.input.get(__ctx.inPos) == 0) {
      // set_model@8841
    } else {
      __ctx.inPos--;
      __ctx.inPos = __ctx.inPos;
      // doUnserialize@10809
      // set_model@8841
    }
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_hull@8937
    // set_shield@8940
    // set_combat@8943
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg22++;
        reg24++;
        __ctx.inPos = reg24;
        // get@351
        if (__ctx.input.get(__ctx.inPos) == 0) {
          var e0 = null;
        }
        __ctx.inPos--;
        __ctx.inPos = __ctx.inPos;
        // doUnserialize@10226
        e0 = doUnserialize(__ctx);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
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
    // set_explorationSkills@8946
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg22++;
        reg24++;
        __ctx.inPos = reg24;
        // get@351
        if (__ctx.input.get(__ctx.inPos) == 0) {
          e0 = null;
        }
        __ctx.inPos--;
        __ctx.inPos = __ctx.inPos;
        // doUnserialize@10226
        e0 = doUnserialize(__ctx);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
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
    // set_combatSkills@8949
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      while (__ctx.getInt() > 0) {
        __ctx.getInt()--;
        // getInt@5133
        var k0 = __ctx.getInt();
        reg23++;
        __ctx.inPos = reg23;
        // get@351
        if (__ctx.input.get(__ctx.inPos) == 0) {
          var v0 = null;
        }
        __ctx.inPos--;
        __ctx.inPos = __ctx.inPos;
        // doUnserialize@6700
        v0 = doUnserialize(__ctx);
        // set@2579
        new haxe.ds.IntMap@344().set(k0, v0);
      }
    }
    if (new haxe.ds.IntMap@344() == null) {
    } else {
      if (new haxe.ds.IntMap@344() == null) {
      } else {
        if (new haxe.ds.IntMap@344(). == null) {
        }
      }
      // iterator@9445
      while (new hxbit.MapData@937(new haxe.ds.IntMap@344()).iterator().hasNext()) {
        if (new hxbit.MapData@937(new haxe.ds.IntMap@344()) == null) {
        }
        if (new hxbit.MapData@937(new haxe.ds.IntMap@344()). == null) {
          new hxbit.MapData@937(new haxe.ds.IntMap@344()). = new hxbit.MapData@937(new haxe.ds.IntMap@344());
        }
        // bindHost@10497
        new hxbit.MapData@937(new haxe.ds.IntMap@344()).iterator().next().bindHost(new hxbit.MapData@937(new haxe.ds.IntMap@344()), 0);
      }
    }
    // set_equipmentStates@8952
  }

  dynamic function createDefaultEquipmentStatesFromModel(): haxe.ds.IntMap {
    var states = new haxe.ds.IntMap@344();
    // getParts@10769
    while (newModel.getParts().length > 0) {
      if (newModel.getParts().length <= 0) {
        var part = null;
      }
      part = newModel.getParts().array[0];
      0++;
      // fromItem@10741
      // set@2579
      states.set(part.eid, fromItem(part.item));
    }
    return states;
  }
}

class ent.$DamageSource extends hl.Enum {
  var Admin: other;
  var Asteroid: other;
  var Collision: other;
  var CriticalTemperature: other;
  var FTLTravel: other;
  var PressureCrushing: other;
  var PressureHit: other;
  var SkillAccident: other;
  var StarTemperature: other;

  dynamic function Resource(): other {
    return Resource(reg0);
  }

  dynamic function Unit(): other {
    return Unit(reg0);
  }
}

class ent.$TargetKind extends hl.Enum {

  dynamic function TResource(_: Int, _: other, _: other, _: other): other {
    return TResource(reg0, reg1, reg2, reg3, reg4);
  }

  dynamic function TPoint(_: Float, _: Float): other {
    return TPoint(reg0, reg1, reg2);
  }

  dynamic function TEntity(_: other, _: other, _: other): other {
    return TEntity(reg0, reg1, reg2, reg3);
  }

  dynamic function TDirection(_: Float, _: Float): other {
    return TDirection(reg0, reg1, reg2);
  }
}

class ent.$UnitModelType extends hl.Enum {

  dynamic function Blueprint(): other {
    return Blueprint(reg0);
  }

  dynamic function Cdb(): other {
    return Cdb(reg0);
  }
}

static function <none>(xyz: ent.Unit, _: other): other {
  var pos.x = xyz.x;
  var pos.y = xyz.y;
  var pos.z = xyz.z;
  return {x: reg1.x - pos.x, y: reg1.y - pos.y, z: reg1.z - pos.z};
}

static function <none>(e: ent.Unit, _: ent.Unit): Bool {
  if (reg1._targetLock == e) {
  }
  return false;
}

static function <none>(b: other, _: Bool) {
  b.1(reg1);
  b.0(reg1);
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  // getFloat@358
  _v = reg1.input.getFloat(reg1.inPos);
  reg1.inPos = reg1.inPos + 4;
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

