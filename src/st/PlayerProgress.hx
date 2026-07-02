// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class st.PlayerProgress>

class st.$ProgressBackup extends hl.Class {
  var __variants: hl.types.ArrayObj;
  var __clid: Int;

  dynamic function __constructor__(_: st.Player) {
    if (p == null) {
    } else {
      if (p. == null) {
      }
    }
    if (this.obj != null) {
    }
    this.storage = new st.PlayerStorage@1142(p);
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
        // bindHost@36130
        new hxbit.MapData@937(new haxe.ds.IntMap@344()).iterator().next().bindHost(new hxbit.MapData@937(new haxe.ds.IntMap@344()), 0);
      }
    }
    if (this.obj != null) {
    }
    if (this.missions != null) {
      // unbindHost@6885
      this.missions.unbindHost();
    }
    this.missions = new hxbit.MapData@937(new haxe.ds.IntMap@344());
    if (new hxbit.MapData@937(new haxe.ds.IntMap@344()) != null) {
      if (this. == null) {
        this. = this;
      }
      // bindHost@6884
      new hxbit.MapData@937(new haxe.ds.IntMap@344()).bindHost(this, 0);
    }
  }

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var clid = ctx.input.get(ctx.inPos) - 1;
    if (0 > clid) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.ProgressBackup");
    if (conv != null) {
      if (conv.constructs.length <= clid) {
      }
      if (conv.constructs.array[clid] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    var cl = if (st.$ProgressBackup.__variants.length <= clid) {
      null;
    } else {
      st.$ProgressBackup.__variants.array[clid];
    };
    // createEmptyInstance@16346
    var v = createEmptyInstance(cl);
    return v;
  }

  dynamic function getMultiSchema(): hxbit.Schema {
    if (forSave == null) {
    }
    var s = new hxbit.Schema@825();
    while (st.$ProgressBackup.__variants.length > 0) {
      if (st.$ProgressBackup.__variants.length <= 0) {
        var v = null;
      }
      v = st.$ProgressBackup.__variants.array[0];
      0++;
      // createEmptyInstance@16346
      var sv = createEmptyInstance(v).getSerializeSchema(true);
      // getClassName@15770
      // push@64
      // alloc_array@333
      // <none>@334
      while (sv.fieldsTypes.length > 0) {
        if (sv.fieldsTypes.length <= 0) {
          var t = null;
        }
        t = sv.fieldsTypes.array[0];
        var i = 0;
        i++;
        if (sv.fieldsNames.length <= i) {
        }
        // push@64
      }
      // push@64
    }
    return s;
  }
}

class st.$PlayerProgress extends hl.Class {
  var CRAFT_PERMITS: haxe.ds.StringMap;
  var craftCustoCache: haxe.ds.StringMap;
  var __clid: Int;

  dynamic function doSerialize(__this: st.PlayerProgress) {
    if (__this.systems == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // alloc_array@333
      // <none>@334
      // keys@2571
      while (__this.systems.keys().hasNext()) {
        // push@64
      }
      // addInt@5121
      __ctx.addInt(reg14.length + 1);
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] == null) {
        }
        if (<none>(alloc_array([missing expr], 0)).array[0]. == null) {
          <none>(alloc_array([missing expr], 0)).array[0]. = <none>(alloc_array([missing expr], 0)).array[0];
        }
        __ctx.input(<none>(alloc_array([missing expr], 0)).array[0]);
        // get@2568
        if (__this.systems.get(<none>(alloc_array([missing expr], 0)).array[0]) == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        if (__this.systems.get(<none>(alloc_array([missing expr], 0)).array[0]).objects != null) {
        }
        if (__this.systems.get(<none>(alloc_array([missing expr], 0)).array[0]).planets != null) {
        }
        // addInt@5121
        __ctx.addInt(0 || 1 || 2 + 1);
        // addInt@5121
        __ctx.addInt(__this.systems.get(<none>(alloc_array([missing expr], 0)).array[0]).instDiscoveredBits);
        if (0 || 1 || 2 && 1 != 0) {
          if (__this.systems.get(<none>(alloc_array([missing expr], 0)).array[0]).objects == null) {
            // addByte@5118
            __ctx.addByte(0);
            break;
          }
          // addInt@5121
          __ctx.addInt(__this.systems.get(<none>(alloc_array([missing expr], 0)).array[0]).objects.length + 1);
          while (__this.systems.get(<none>(alloc_array([missing expr], 0)).array[0]).objects.length > 0) {
            if (__this.systems.get(<none>(alloc_array([missing expr], 0)).array[0]).objects.length <= 0) {
            }
            0++;
            if (__this.systems.get(<none>(alloc_array([missing expr], 0)).array[0]).objects.array[0] == null) {
            }
            if (__this.systems.get(<none>(alloc_array([missing expr], 0)).array[0]).objects.array[0]. == null) {
              __this.systems.get(<none>(alloc_array([missing expr], 0)).array[0]).objects.array[0]. = __this.systems.get(<none>(alloc_array([missing expr], 0)).array[0]).objects.array[0];
            }
            __ctx.input(__this.systems.get(<none>(alloc_array([missing expr], 0)).array[0]).objects.array[0]);
          }
        }
        // addInt@5121
        __ctx.addInt(__this.systems.get(<none>(alloc_array([missing expr], 0)).array[0]).planetExploredBits);
        if (0 || 1 || 2 && 2 != 0) {
          if (__this.systems.get(<none>(alloc_array([missing expr], 0)).array[0]).planets == null) {
            // addByte@5118
            __ctx.addByte(0);
            break;
          }
          // addInt@5121
          __ctx.addInt(__this.systems.get(<none>(alloc_array([missing expr], 0)).array[0]).planets.length + 1);
          while (__this.systems.get(<none>(alloc_array([missing expr], 0)).array[0]).planets.length > 0) {
            if (__this.systems.get(<none>(alloc_array([missing expr], 0)).array[0]).planets.length <= 0) {
            }
            0++;
            if (reg26 == null) {
              // addByte@5118
              __ctx.addByte(0);
              break;
            }
            if (reg26.commonRes != null) {
            }
            if (reg26.planet != null) {
            }
            if (reg26.uniqueResIds != null) {
            }
            // addInt@5121
            __ctx.addInt(0 || 1 || 2 || 4 + 1);
            if (0 || 1 || 2 || 4 && 1 != 0) {
              if (reg26.commonRes == null) {
                // addByte@5118
                __ctx.addByte(0);
                break;
              }
              // addInt@5121
              __ctx.addInt(reg26.commonRes.length + 1);
              while (reg26.commonRes.length > 0) {
                if (reg26.commonRes.length <= 0) {
                }
                0++;
                // addInt64@5123
                __ctx.addInt64(reg26.commonRes.bytes[0 << 3]);
              }
            }
            if (0 || 1 || 2 || 4 && 2 != 0) {
              if (__this.systems.get(<none>(alloc_array([missing expr], 0)).array[0]).planets.array[0].planet == null) {
              }
              if (__this.systems.get(<none>(alloc_array([missing expr], 0)).array[0]).planets.array[0].planet. == null) {
                __this.systems.get(<none>(alloc_array([missing expr], 0)).array[0]).planets.array[0].planet. = __this.systems.get(<none>(alloc_array([missing expr], 0)).array[0]).planets.array[0].planet;
              }
              __ctx.input(__this.systems.get(<none>(alloc_array([missing expr], 0)).array[0]).planets.array[0].planet);
            }
            if (0 || 1 || 2 || 4 && 4 != 0) {
              if (__this.systems.get(<none>(alloc_array([missing expr], 0)).array[0]).planets.array[0].uniqueResIds == null) {
                // addByte@5118
                __ctx.addByte(0);
                break;
              }
              // addInt@5121
              __ctx.addInt(__this.systems.get(<none>(alloc_array([missing expr], 0)).array[0]).planets.array[0].uniqueResIds.length + 1);
              while (__this.systems.get(<none>(alloc_array([missing expr], 0)).array[0]).planets.array[0].uniqueResIds.length > 0) {
                if (__this.systems.get(<none>(alloc_array([missing expr], 0)).array[0]).planets.array[0].uniqueResIds.length <= 0) {
                }
                0++;
                // addInt@5121
                __ctx.addInt(__this.systems.get(<none>(alloc_array([missing expr], 0)).array[0]).planets.array[0].uniqueResIds.bytes[0 << 2]);
              }
            }
          }
        }
        // addInt@5121
        __ctx.addInt(__this.systems.get(<none>(alloc_array([missing expr], 0)).array[0]).poisDiscoveredBits);
        // addInt@5121
        __ctx.addInt(__this.systems.get(<none>(alloc_array([missing expr], 0)).array[0]).travelPathBits);
      }
    }
    if (__this.knownItems == null) {
    }
    if (__this.knownItems.map == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // alloc_bytes@14396
      // allocGUID@59
      // keys@598
      while (__this.knownItems.map.keys().hasNext()) {
        // push@98
      }
      // addInt@5121
      __ctx.addInt(reg31.length + 1);
      while (allocGUID(alloc_bytes(0), 0).length > 0) {
        if (allocGUID(alloc_bytes(0), 0).length <= 0) {
        }
        0++;
        // addInt64@5123
        __ctx.addInt64(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]);
        // get@595
        // addInt@5121
        __ctx.addInt(__this.knownItems.map.get(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]));
      }
    }
    if (__this.knownResources == null) {
    }
    if (__this.knownResources.map == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // alloc_bytes@14396
      // allocGUID@59
      // keys@598
      while (__this.knownResources.map.keys().hasNext()) {
        // push@98
      }
      // addInt@5121
      __ctx.addInt(reg31.length + 1);
      while (allocGUID(alloc_bytes(0), 0).length > 0) {
        if (allocGUID(alloc_bytes(0), 0).length <= 0) {
        }
        0++;
        // addInt64@5123
        __ctx.addInt64(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]);
        // get@595
        // addInt@5121
        __ctx.addInt(__this.knownResources.map.get(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]));
      }
    }
    if (__this.knownPlants == null) {
    }
    if (__this.knownPlants.map == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // alloc_bytes@14396
      // allocGUID@59
      // keys@598
      while (__this.knownPlants.map.keys().hasNext()) {
        // push@98
      }
      // addInt@5121
      __ctx.addInt(reg31.length + 1);
      while (allocGUID(alloc_bytes(0), 0).length > 0) {
        if (allocGUID(alloc_bytes(0), 0).length <= 0) {
        }
        0++;
        // addInt64@5123
        __ctx.addInt64(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]);
        // get@595
        // addInt@5121
        __ctx.addInt(__this.knownPlants.map.get(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]));
      }
    }
    if (__this.knownSectors == null) {
    }
    if (__this.knownSectors.map == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // alloc_bytes@14396
      // allocGUID@59
      // keys@598
      while (__this.knownSectors.map.keys().hasNext()) {
        // push@98
      }
      // addInt@5121
      __ctx.addInt(reg31.length + 1);
      while (allocGUID(alloc_bytes(0), 0).length > 0) {
        if (allocGUID(alloc_bytes(0), 0).length <= 0) {
        }
        0++;
        // addInt64@5123
        __ctx.addInt64(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]);
        // get@595
        // addInt@5121
        __ctx.addInt(__this.knownSectors.map.get(allocGUID(alloc_bytes(0), 0).bytes[0 << 3]));
      }
    }
    if (__this.knownBlueprints == null) {
    }
    if (__this.knownBlueprints.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.knownBlueprints.array.length + 1);
      while (__this.knownBlueprints.array.length > 0) {
        if (__this.knownBlueprints.array.length <= 0) {
        }
        0++;
        if (__this.knownBlueprints.array.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        // serialize@22856
        __this.knownBlueprints.array.array[0].serialize(__ctx);
      }
    }
    if (__this.deployedBuildings == null) {
    }
    if (__this.deployedBuildings.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.deployedBuildings.array.length + 1);
      while (__this.deployedBuildings.array.length > 0) {
        if (__this.deployedBuildings.array.length <= 0) {
        }
        0++;
        // addInt64@5123
        __ctx.addInt64(__this.deployedBuildings.array.bytes[0 << 3]);
      }
    }
    if (__this.permits == null) {
    }
    if (__this.permits.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.permits.array.length + 1);
      while (__this.permits.array.length > 0) {
        if (__this.permits.array.length <= 0) {
        }
        0++;
        // addInt64@5123
        __ctx.addInt64(__this.permits.array.bytes[0 << 3]);
      }
    }
    if (__this.finishedCrafts == null) {
    }
    if (__this.finishedCrafts.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.finishedCrafts.array.length + 1);
      while (__this.finishedCrafts.array.length > 0) {
        if (__this.finishedCrafts.array.length <= 0) {
        }
        0++;
        // addInt64@5123
        __ctx.addInt64(__this.finishedCrafts.array.bytes[0 << 3]);
      }
    }
    if (__this.completedMissions == null) {
    }
    if (__this.completedMissions.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.completedMissions.array.length + 1);
      while (__this.completedMissions.array.length > 0) {
        if (__this.completedMissions.array.length <= 0) {
        }
        0++;
        // addInt64@5123
        __ctx.addInt64(__this.completedMissions.array.bytes[0 << 3]);
      }
    }
    if (__this.completedMissionsFlags == null) {
    }
    if (__this.completedMissionsFlags.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.completedMissionsFlags.array.length + 1);
      while (__this.completedMissionsFlags.array.length > 0) {
        if (__this.completedMissionsFlags.array.length <= 0) {
        }
        0++;
        // addInt@5121
        __ctx.addInt(__this.completedMissionsFlags.array.bytes[0 << 2]);
      }
    }
    if (__this.completedTutorialContracts == null) {
    }
    if (__this.completedTutorialContracts.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.completedTutorialContracts.array.length + 1);
      while (__this.completedTutorialContracts.array.length > 0) {
        if (__this.completedTutorialContracts.array.length <= 0) {
        }
        0++;
        // addInt64@5123
        __ctx.addInt64(__this.completedTutorialContracts.array.bytes[0 << 3]);
      }
    }
    if (__this.completedInstances == null) {
    }
    if (__this.completedInstances.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.completedInstances.array.length + 1);
      while (__this.completedInstances.array.length > 0) {
        if (__this.completedInstances.array.length <= 0) {
        }
        0++;
        // addInt64@5123
        __ctx.addInt64(__this.completedInstances.array.bytes[0 << 3]);
      }
    }
    if (__this.staticMissions == null) {
    }
    if (__this.staticMissions.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.staticMissions.array.length + 1);
      while (__this.staticMissions.array.length > 0) {
        if (__this.staticMissions.array.length <= 0) {
        }
        0++;
        if (__this.staticMissions.array.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        // serialize@12938
        __this.staticMissions.array.array[0].serialize(__ctx);
      }
    }
    if (__this.attributes == null) {
    }
    if (__this.attributes.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.attributes.array.length + 1);
      while (__this.attributes.array.length > 0) {
        if (__this.attributes.array.length <= 0) {
        }
        0++;
        if (__this.attributes.array.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        // serialize@18884
        __this.attributes.array.array[0].serialize(__ctx);
      }
    }
    // addFloat@5124
    __ctx.addFloat(__this.totalBoughtValue);
    // addFloat@5124
    __ctx.addFloat(__this.totalSoldValue);
    // addInt@5121
    __ctx.addInt(__this.currentSoldValue);
    // addInt@5121
    __ctx.addInt(__this.currentSoldValueBonus);
    // addInt@5121
    __ctx.addInt(__this.lastSoldDay);
    // addInt@5121
    __ctx.addInt(__this.locateInstanceUses);
    if (__this.unlockedCustos == null) {
    }
    if (__this.unlockedCustos.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.unlockedCustos.array.length + 1);
      while (__this.unlockedCustos.array.length > 0) {
        if (__this.unlockedCustos.array.length <= 0) {
        }
        0++;
        // addInt64@5123
        __ctx.addInt64(__this.unlockedCustos.array.bytes[0 << 3]);
      }
    }
    var v = __this.backup;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // serialize@11569
      v.serialize(__ctx);
    }
    // addInt@5121
    __ctx.addInt(__this.softMoney);
    if (__this.softShopLog == null) {
    }
    if (__this.softShopLog.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.softShopLog.array.length + 1);
      while (__this.softShopLog.array.length > 0) {
        if (__this.softShopLog.array.length <= 0) {
        }
        0++;
        if (__this.softShopLog.array.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        if (__this.softShopLog.array.array[0].date != null) {
        }
        // addInt@5121
        __ctx.addInt(0 || 1 + 1);
        // addInt64@5123
        __ctx.addInt64(__this.softShopLog.array.array[0].custoId);
        if (0 || 1 && 1 != 0) {
          // addString@5139
          __ctx.addString(__this.softShopLog.array.array[0].date);
        }
        // addInt@5121
        __ctx.addInt(__this.softShopLog.array.array[0].softMoneyCost);
      }
    }
    if (__this.scienceProgress == null) {
    }
    if (__this.scienceProgress.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.scienceProgress.array.length + 1);
      while (__this.scienceProgress.array.length > 0) {
        if (__this.scienceProgress.array.length <= 0) {
        }
        0++;
        if (__this.scienceProgress.array.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        // addInt@5121
        __ctx.addInt(0 + 1);
        // addFloat@5124
        __ctx.addFloat(__this.scienceProgress.array.array[0].end);
        // addInt64@5123
        __ctx.addInt64(__this.scienceProgress.array.array[0].item);
        // addInt@5121
        __ctx.addInt(__this.scienceProgress.array.array[0].level);
        // addBool@5126
        __ctx.addBool(__this.scienceProgress.array.array[0].ready);
        // addFloat@5124
        __ctx.addFloat(__this.scienceProgress.array.array[0].start);
      }
    }
    v = __this.currentInstanceVars;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      var fbits = 0;
      if (v.vars != null) {
        fbits = fbits || 1;
      }
      // addInt@5121
      __ctx.addInt(fbits + 1);
      // addInt64@5123
      __ctx.addInt64(v.inst);
      if (fbits && 1 != 0) {
        // addDynamic@5145
        __ctx.addDynamic(v.vars);
      }
    }
  }

  dynamic function doUnserialize(__this: st.PlayerProgress) {
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      while (__ctx.getInt() > 0) {
        __ctx.getInt()--;
        var k0 = __ctx.usedStructs(ent.$System, ent.$System.__clid);
        // getInt@5133
        if (__ctx.getInt() == 0) {
          var v0 = null;
        }
        __ctx.getInt()--;
        // getInt@5133
        if (__ctx.getInt() && 1 != 0) {
          // getInt@5133
          if (__ctx.getInt() == 0) {
            break;
          }
          __ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          while (__ctx.getInt() > 0) {
            reg21++;
            if (<none>(alloc_array([missing expr], 0)).length <= 0) {
              // __expand@84
              <none>(alloc_array([missing expr], 0)).__expand(0);
            }
            <none>(alloc_array([missing expr], 0)).array[0] = __ctx.usedStructs(ent.$SpaceObject, ent.$SpaceObject.__clid);
          }
        }
        // getInt@5133
        if (__ctx.getInt() && 2 != 0) {
          // getInt@5133
          if (__ctx.getInt() == 0) {
            break;
          }
          __ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          while (__ctx.getInt() > 0) {
            reg22++;
            // getInt@5133
            if (__ctx.getInt() == 0) {
            }
            __ctx.getInt()--;
            if (__ctx.getInt() && 1 != 0) {
              // getInt@5133
              if (__ctx.getInt() == 0) {
                break;
              }
              __ctx.getInt()--;
              // alloc_bytes@14396
              // allocGUID@59
              while (__ctx.getInt() > 0) {
                reg38++;
                // getInt64@362
                __ctx.inPos = __ctx.inPos + 8;
                if (allocGUID(alloc_bytes(0), 0).length <= 0) {
                  // __expand@128
                  allocGUID(alloc_bytes(0), 0).__expand(0);
                }
                allocGUID(alloc_bytes(0), 0).bytes[0 << 3] = __ctx.input.getInt64(__ctx.inPos);
              }
            }
            if (__ctx.getInt() && 2 != 0) {
            }
            if (__ctx.getInt() && 4 != 0) {
              // getInt@5133
              if (__ctx.getInt() == 0) {
                break;
              }
              __ctx.getInt()--;
              // alloc_bytes@14396
              // allocI32@53
              while (__ctx.getInt() > 0) {
                reg38++;
                // getInt@5133
                if (allocI32(alloc_bytes(0), 0).length <= 0) {
                  // __expand@332
                  allocI32(alloc_bytes(0), 0).__expand(0);
                }
                allocI32(alloc_bytes(0), 0).bytes[0 << 2] = __ctx.getInt();
              }
            }
            if (<none>(alloc_array([missing expr], 0)).length <= 0) {
              // __expand@84
              <none>(alloc_array([missing expr], 0)).__expand(0);
            }
            <none>(alloc_array([missing expr], 0)).array[0] = {commonRes: allocGUID(alloc_bytes(0), 0), planet: __ctx.usedStructs(ent.$Planet, ent.$Planet.__clid), uniqueResIds: allocI32(alloc_bytes(0), 0)};
          }
        }
        // getInt@5133
        // getInt@5133
        v0 = {instDiscoveredBits: __ctx.getInt(), objects: <none>(alloc_array([missing expr], 0)), planetExploredBits: __ctx.getInt(), planets: <none>(alloc_array([missing expr], 0)), poisDiscoveredBits: __ctx.getInt(), travelPathBits: __ctx.getInt()};
        // set@2567
        new haxe.ds.ObjectMap@347().set(k0, v0);
      }
    }
    // set_systems@11439
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      while (__ctx.getInt() > 0) {
        __ctx.getInt()--;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        k0 = __ctx.input.getInt64(__ctx.inPos);
        // getInt@5133
        v0 = __ctx.getInt();
        // set@594
        new haxe.ds.Int64Map@156().set(k0, v0);
      }
    }
    if (new haxe.ds.Int64Map@156() == null) {
    } else {
      if (new haxe.ds.Int64Map@156() == null) {
      } else {
        if (new haxe.ds.Int64Map@156(). == null) {
        }
      }
    }
    // set_knownItems@11442
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      while (__ctx.getInt() > 0) {
        __ctx.getInt()--;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        k0 = __ctx.input.getInt64(__ctx.inPos);
        // getInt@5133
        v0 = __ctx.getInt();
        // set@594
        new haxe.ds.Int64Map@156().set(k0, v0);
      }
    }
    if (new haxe.ds.Int64Map@156() == null) {
    } else {
      if (new haxe.ds.Int64Map@156() == null) {
      } else {
        if (new haxe.ds.Int64Map@156(). == null) {
        }
      }
    }
    // set_knownResources@11353
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      while (__ctx.getInt() > 0) {
        __ctx.getInt()--;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        k0 = __ctx.input.getInt64(__ctx.inPos);
        // getInt@5133
        v0 = __ctx.getInt();
        // set@594
        new haxe.ds.Int64Map@156().set(k0, v0);
      }
    }
    if (new haxe.ds.Int64Map@156() == null) {
    } else {
      if (new haxe.ds.Int64Map@156() == null) {
      } else {
        if (new haxe.ds.Int64Map@156(). == null) {
        }
      }
    }
    // set_knownPlants@11447
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      while (__ctx.getInt() > 0) {
        __ctx.getInt()--;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        k0 = __ctx.input.getInt64(__ctx.inPos);
        // getInt@5133
        v0 = __ctx.getInt();
        // set@594
        new haxe.ds.Int64Map@156().set(k0, v0);
      }
    }
    if (new haxe.ds.Int64Map@156() == null) {
    } else {
      if (new haxe.ds.Int64Map@156() == null) {
      } else {
        if (new haxe.ds.Int64Map@156(). == null) {
        }
      }
    }
    // set_knownSectors@11450
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg11++;
        reg16++;
        __ctx.inPos = reg16;
        // get@351
        if (__ctx.input.get(__ctx.inPos) == 0) {
          var e0 = null;
        }
        __ctx.inPos--;
        __ctx.inPos = __ctx.inPos;
        // doUnserialize@6700
        e0 = doUnserialize(__ctx);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_knownBlueprints@11453
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_bytes@14396
      // allocGUID@59
      while (__ctx.getInt() > 0) {
        reg11++;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        e0 = __ctx.input.getInt64(__ctx.inPos);
        if (allocGUID(alloc_bytes(0), 0).length <= 0) {
          // __expand@128
          allocGUID(alloc_bytes(0), 0).__expand(0);
        }
        allocGUID(alloc_bytes(0), 0).bytes[0 << 3] = e0;
      }
    }
    if (allocGUID(alloc_bytes(0), 0) == null) {
    }
    // set_deployedBuildings@11456
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_bytes@14396
      // allocGUID@59
      while (__ctx.getInt() > 0) {
        reg11++;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        e0 = __ctx.input.getInt64(__ctx.inPos);
        if (allocGUID(alloc_bytes(0), 0).length <= 0) {
          // __expand@128
          allocGUID(alloc_bytes(0), 0).__expand(0);
        }
        allocGUID(alloc_bytes(0), 0).bytes[0 << 3] = e0;
      }
    }
    if (allocGUID(alloc_bytes(0), 0) == null) {
    }
    // set_permits@11384
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_bytes@14396
      // allocGUID@59
      while (__ctx.getInt() > 0) {
        reg11++;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        e0 = __ctx.input.getInt64(__ctx.inPos);
        if (allocGUID(alloc_bytes(0), 0).length <= 0) {
          // __expand@128
          allocGUID(alloc_bytes(0), 0).__expand(0);
        }
        allocGUID(alloc_bytes(0), 0).bytes[0 << 3] = e0;
      }
    }
    if (allocGUID(alloc_bytes(0), 0) == null) {
    }
    // set_finishedCrafts@11461
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_bytes@14396
      // allocGUID@59
      while (__ctx.getInt() > 0) {
        reg11++;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        e0 = __ctx.input.getInt64(__ctx.inPos);
        if (allocGUID(alloc_bytes(0), 0).length <= 0) {
          // __expand@128
          allocGUID(alloc_bytes(0), 0).__expand(0);
        }
        allocGUID(alloc_bytes(0), 0).bytes[0 << 3] = e0;
      }
    }
    if (allocGUID(alloc_bytes(0), 0) == null) {
    }
    // set_completedMissions@11464
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_bytes@14396
      // allocI32@53
      while (__ctx.getInt() > 0) {
        reg11++;
        // getInt@5133
        e0 = __ctx.getInt();
        if (allocI32(alloc_bytes(0), 0).length <= 0) {
          // __expand@332
          allocI32(alloc_bytes(0), 0).__expand(0);
        }
        allocI32(alloc_bytes(0), 0).bytes[0 << 2] = e0;
      }
    }
    if (allocI32(alloc_bytes(0), 0) == null) {
    }
    // set_completedMissionsFlags@11467
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_bytes@14396
      // allocGUID@59
      while (__ctx.getInt() > 0) {
        reg11++;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        e0 = __ctx.input.getInt64(__ctx.inPos);
        if (allocGUID(alloc_bytes(0), 0).length <= 0) {
          // __expand@128
          allocGUID(alloc_bytes(0), 0).__expand(0);
        }
        allocGUID(alloc_bytes(0), 0).bytes[0 << 3] = e0;
      }
    }
    if (allocGUID(alloc_bytes(0), 0) == null) {
    }
    // set_completedTutorialContracts@11470
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_bytes@14396
      // allocGUID@59
      while (__ctx.getInt() > 0) {
        reg11++;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        e0 = __ctx.input.getInt64(__ctx.inPos);
        if (allocGUID(alloc_bytes(0), 0).length <= 0) {
          // __expand@128
          allocGUID(alloc_bytes(0), 0).__expand(0);
        }
        allocGUID(alloc_bytes(0), 0).bytes[0 << 3] = e0;
      }
    }
    if (allocGUID(alloc_bytes(0), 0) == null) {
    }
    // set_completedInstances@11473
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg11++;
        reg16++;
        __ctx.inPos = reg16;
        // get@351
        if (__ctx.input.get(__ctx.inPos) == 0) {
          e0 = null;
        }
        __ctx.inPos--;
        __ctx.inPos = __ctx.inPos;
        // doUnserialize@12945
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
    // set_staticMissions@11303
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg11++;
        reg16++;
        __ctx.inPos = reg16;
        // get@351
        if (__ctx.input.get(__ctx.inPos) == 0) {
          e0 = null;
        }
        __ctx.inPos--;
        __ctx.inPos = __ctx.inPos;
        // doUnserialize@18890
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
    // set_attributes@11478
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_totalBoughtValue@11481
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_totalSoldValue@11484
    // getInt@5133
    // set_currentSoldValue@11487
    // getInt@5133
    // set_currentSoldValueBonus@11490
    // getInt@5133
    // set_lastSoldDay@11493
    // getInt@5133
    // set_locateInstanceUses@11496
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_bytes@14396
      // allocGUID@59
      while (__ctx.getInt() > 0) {
        reg11++;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        e0 = __ctx.input.getInt64(__ctx.inPos);
        if (allocGUID(alloc_bytes(0), 0).length <= 0) {
          // __expand@128
          allocGUID(alloc_bytes(0), 0).__expand(0);
        }
        allocGUID(alloc_bytes(0), 0).bytes[0 << 3] = e0;
      }
    }
    if (allocGUID(alloc_bytes(0), 0) == null) {
    }
    // set_unlockedCustos@11499
    reg4++;
    __ctx.inPos = reg4;
    // get@351
    if (__ctx.input.get(__ctx.inPos) == 0) {
      // set_backup@11502
    } else {
      __ctx.inPos--;
      __ctx.inPos = __ctx.inPos;
      // doUnserialize@11575
      // set_backup@11502
    }
    // getInt@5133
    // set_softMoney@11304
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg11++;
        // getInt@5133
        if (__ctx.getInt() == 0) {
          e0 = null;
        }
        __ctx.getInt()--;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        if (__ctx.getInt() && 1 != 0) {
          // getString@5142
        }
        // getInt@5133
        e0 = {custoId: __ctx.input.getInt64(__ctx.inPos), date: __ctx.getString(), softMoneyCost: __ctx.getInt()};
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_softShopLog@11507
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg11++;
        // getInt@5133
        if (__ctx.getInt() == 0) {
          e0 = null;
        }
        __ctx.getInt()--;
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        // getInt@5133
        reg22++;
        __ctx.inPos = reg22;
        // get@351
        if (__ctx.input.get(__ctx.inPos) != 0) {
        }
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        e0 = new hxbit.ObjProxy_56deb5c58e9e08ca4cdd18aaad4b7c92@18715(__ctx.input.getFloat(__ctx.inPos), __ctx.input.getInt64(__ctx.inPos), __ctx.getInt(), false, __ctx.input.getFloat(__ctx.inPos));
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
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
          }
          e0 = new hxbit.ObjProxy_56deb5c58e9e08ca4cdd18aaad4b7c92@18715(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_scienceProgress@11510
    // getInt@5133
    var fbits = __ctx.getInt();
    if (fbits == 0) {
      // set_currentInstanceVars@11513
    } else {
      fbits--;
      var vars_ = null;
      // getInt64@362
      __ctx.inPos = __ctx.inPos + 8;
      var v2 = __ctx.input.getInt64(__ctx.inPos);
      if (fbits && 1 != 0) {
        // getDynamic@5144
        vars_ = __ctx.getDynamic();
      }
      // set_currentInstanceVars@11513
    }
  }

  dynamic function __constructor__(_: shiro.db.State) {
    this.systems = new haxe.ds.ObjectMap@347();
    // __constructor__@5334
    __constructor__(this, p);
    while ($Data.item.all.length > 0) {
      reg9++;
      if ($Data.item.all.length <= 0) {
        var i = null;
      }
      i = $Data.item.all.array[0];
      if (i.props.flags && 1 << 0 != 0) {
        if (i.props.flags && 1 << 5 == 0) {
          // fromKind@1425
          if (this.knownItems.obj != null) {
          }
          // set@594
          this.knownItems.map.set(fromKind(i.id), 0);
        }
      }
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    while (get_value(st.$State.CURRENT_MODE).0.state.systems.length > 0) {
      if (get_value(st.$State.CURRENT_MODE).0.state.systems.length <= 0) {
        var s = null;
      }
      s = get_value(st.$State.CURRENT_MODE).0.state.systems.array[0];
      0++;
      if (s.planets == null) {
      }
      while (s.planets.array.length > 0) {
        reg10++;
        if (s.planets.array.length <= 0) {
          p = null;
        }
        p = s.planets.array.array[0];
        if (p.inf.props.flags && 1 << 0 != 0) {
          // identifyPlanetResources@11364
          this.identifyPlanetResources(p);
          // setPlanetExplored@11325
          this.setPlanetExplored(p);
        }
      }
    }
    // getClass@15771
    if (getClass(this) == st.$PlayerProgress) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class st.$PlayerAttribute extends hl.Class {
  var __variants: hl.types.ArrayObj;
  var __clid: Int;

  dynamic function __constructor__(_: <none>) {
    if (this.obj != null) {
    }
    this.kind = kind;
  }

  dynamic function getMultiSchema(): hxbit.Schema {
    if (forSave == null) {
    }
    var s = new hxbit.Schema@825();
    while (st.$PlayerAttribute.__variants.length > 0) {
      if (st.$PlayerAttribute.__variants.length <= 0) {
        var v = null;
      }
      v = st.$PlayerAttribute.__variants.array[0];
      0++;
      // createEmptyInstance@16346
      var sv = createEmptyInstance(v).getSerializeSchema(true);
      // getClassName@15770
      // push@64
      // alloc_array@333
      // <none>@334
      while (sv.fieldsTypes.length > 0) {
        if (sv.fieldsTypes.length <= 0) {
          var t = null;
        }
        t = sv.fieldsTypes.array[0];
        var i = 0;
        i++;
        if (sv.fieldsNames.length <= i) {
        }
        // push@64
      }
      // push@64
    }
    return s;
  }

  dynamic function doUnserialize(): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var clid = ctx.input.get(ctx.inPos) - 1;
    if (0 > clid) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.PlayerAttribute");
    if (conv != null) {
      if (conv.constructs.length <= clid) {
      }
      if (conv.constructs.array[clid] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    var cl = if (st.$PlayerAttribute.__variants.length <= clid) {
      null;
    } else {
      st.$PlayerAttribute.__variants.array[clid];
    };
    // createEmptyInstance@16346
    var v = createEmptyInstance(cl);
    return v;
  }
}

class st.$ProgressNotify extends hl.Enum {

  dynamic function StartMission(): other {
    return StartMission(reg0);
  }

  dynamic function DiscoverSector(): other {
    return DiscoverSector(reg0);
  }

  dynamic function NewKnowledge(): other {
    return NewKnowledge(reg0);
  }

  dynamic function PermitUnlock(): other {
    return PermitUnlock(reg0);
  }

  dynamic function XpGain(_: Int, _: Int, _: Int): other {
    return XpGain(reg0, reg1, reg2, reg3);
  }

  dynamic function Money(): other {
    return Money(reg0);
  }

  dynamic function EndMission(_: Bool): other {
    return EndMission(reg0, reg1);
  }

  dynamic function NewResource(): other {
    return NewResource(reg0);
  }

  dynamic function CustoUnlock(): other {
    return CustoUnlock(reg0);
  }

  dynamic function NewPlantEnrichment(_: Int): other {
    return NewPlantEnrichment(reg0, reg1);
  }

  dynamic function Discover(): other {
    return Discover(reg0);
  }

  dynamic function ContractCompleted(): other {
    return ContractCompleted(reg0);
  }

  dynamic function PlayMissionIntercom(_: <none>): other {
    return PlayMissionIntercom(reg0, reg1);
  }

  dynamic function NewItem(): other {
    return NewItem(reg0);
  }

  dynamic function StudyReady(): other {
    return StudyReady(reg0);
  }
}

class st.PlayerAttribute extends st.dat.Struct {
  var kind: <none>;
  var level: Int;
  var exp: Int;
  static var __variants: hl.types.ArrayObj;
  static var __clid: Int;

  static function __constructor__(kind: st.PlayerAttribute, _: <none>) {
    if (this.obj != null) {
    }
    this.kind = kind;
  }

  static function getMultiSchema(forSave: other): hxbit.Schema {
    if (forSave == null) {
    }
    var s = new hxbit.Schema@825();
    while (st.$PlayerAttribute.__variants.length > 0) {
      if (st.$PlayerAttribute.__variants.length <= 0) {
        var v = null;
      }
      v = st.$PlayerAttribute.__variants.array[0];
      0++;
      // createEmptyInstance@16346
      var sv = createEmptyInstance(v).getSerializeSchema(true);
      // getClassName@15770
      // push@64
      // alloc_array@333
      // <none>@334
      while (sv.fieldsTypes.length > 0) {
        if (sv.fieldsTypes.length <= 0) {
          var t = null;
        }
        t = sv.fieldsTypes.array[0];
        var i = 0;
        i++;
        if (sv.fieldsNames.length <= i) {
        }
        // push@64
      }
      // push@64
    }
    return s;
  }

  static function doUnserialize(ctx: hxbit.Serializer): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var clid = ctx.input.get(ctx.inPos) - 1;
    if (0 > clid) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.PlayerAttribute");
    if (conv != null) {
      if (conv.constructs.length <= clid) {
      }
      if (conv.constructs.array[clid] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    var cl = if (st.$PlayerAttribute.__variants.length <= clid) {
      null;
    } else {
      st.$PlayerAttribute.__variants.array[clid];
    };
    // createEmptyInstance@16346
    var v = createEmptyInstance(cl);
    return v;
  }

  function getNextLevel(): Int {
    // getToLevel@18878
    return this.getToLevel(this.level);
  }

  function getToLevel(_: Int): Int {
    return $Const.PlayerAttributeBaseXP + $Const.PlayerAttributeMultiplierXP * level + $Const.PlayerAttributeMultiplierXP_2 * level * level;
  }

  function isZero(): Bool {
    if (this.level == 0) {
    }
    if (this.exp == 0) {
    }
    return false;
  }

  function set_kind(_: <none>): <none> {
    if (this.obj != null) {
    }
    this.kind = v;
    return v;
  }

  function set_level(_: Int): Int {
    if (this.obj != null) {
    }
    this.level = v;
    return v;
  }

  function set_exp(_: Int): Int {
    if (this.obj != null) {
    }
    this.exp = v;
    return v;
  }

  function getCLID(): Int {
    return st.$PlayerAttribute.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // set@533
    __ctx.usedStructs.set("st.PlayerAttribute", true);
    // getCLID@18883
    // addByte@5118
    __ctx.addByte(this.getCLID());
    // addString@5139
    __ctx.addString(this.kind);
    // addInt@5121
    __ctx.addInt(this.level);
    // addInt@5121
    __ctx.addInt(this.exp);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    var schema = new hxbit.Schema@825();
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    schema.isFinal = true;
    return schema;
  }

  function markReferences(from: Int, _: other) {}

  function clearReferences(_: Int) {}

  function unserializeInit() {}

  function unserialize(_: hxbit.Serializer) {
    // getString@5142
    var v0 = __ctx.getString();
    if (this.obj != null) {
    }
    this.kind = v0;
    // getInt@5133
    if (this.obj != null) {
    }
    this.level = __ctx.getInt();
    // getInt@5133
    if (this.obj != null) {
    }
    this.exp = __ctx.getInt();
  }
}

static function <none>(_: other) {
  // spend@6721
  if (!reg0.3.spend(reg0.2.cost, Permit(reg0.0))) {
    reg0.1(false);
    return;
  }
  // notify@11429
  reg0.4.notify(PermitUnlock(reg0.2.id));
  // unlockPermit@11388
  reg0.4.unlockPermit(reg0.2.id, null);
  // updateSoldValue@11344
  reg0.4.updateSoldValue(-reg0.2.cost);
  reg0.1(true);
}

static function <none>(_: other) {
  // get_value@15807
  if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
  } else {
    // thrown@23
    throw thrown("Can't access game on server")
  }
  // playSfx@13683
  while (reg0.1.intercom.length > 0) {
    reg8++;
    if (reg0.1.intercom.length <= 0) {
      var i = null;
    }
    i = reg0.1.intercom.array[0];
    if (i.id == "Start") {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      }
      // thrown@23
      throw thrown("Can't access game on server")
      // playIntercom@13745
      break;
    }
  }
}

static function <none>() {
  // get_value@15807
  if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
  } else {
    // thrown@23
    throw thrown("Can't access game on server")
  }
  // playSfx@13683
}

static function <none>() {
  // get_value@15807
  if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
  } else {
    // thrown@23
    throw thrown("Can't access game on server")
  }
  // playSfx@13683
}

static function <none>(_: ent.SpaceObject) {
  // isOfType@387
  if (isOfType(reg0, ent.$Planet)) {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // playSfx@13683
  }
}

static function <none>() {
  // get_value@15807
  if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
  } else {
    // thrown@23
    throw thrown("Can't access game on server")
  }
  // playSfx@13683
}

static function <none>(cond: other): <none> {
  var str = "";
  switch (cond.constructorIndex) {
    case 0:
      var l = cond.0;
      if (l && 1 << 0 != 0) {
        // __add__@21
        str = str + $Texts.building_farm_light.farm_uv;
      }
      if (l && 1 << 1 != 0) {
        // __add__@21
        str = str + $Texts.building_farm_light.farm_natural;
      }
      if (l && 1 << 2 != 0) {
        // __add__@21
        str = str + $Texts.building_farm_light.farm_dark;
      }
    case 1:
      var t = cond.0;
      if (t && 1 << 0 != 0) {
        // __add__@21
        str = str + $Texts.building_farm_temperature.farm_cold;
      }
      if (t && 1 << 1 != 0) {
        // __add__@21
        str = str + $Texts.building_farm_temperature.farm_temperate;
      }
      if (t && 1 << 2 != 0) {
        // __add__@21
        str = str + $Texts.building_farm_temperature.farm_warm;
      }
      if (t && 1 << 3 != 0) {
        // __add__@21
        str = str + $Texts.building_farm_temperature.farm_hot;
      }
    case 2:
      var sup = cond.0;
      while (sup.length > 0) {
        reg3++;
        if (sup.length <= 0) {
          var s = null;
        }
        s = sup.array[0];
        // get_item@2378
        // __add__@21
        str = str + get_item(s).name;
      }
    case 3:
      var tag = cond.0;
      if (tag && 1 << 0 != 0) {
        // __add__@21
        str = str + $Texts.farm_plant_biotags.biotag_invasive;
      }
      if (tag && 1 << 1 != 0) {
        // __add__@21
        str = str + $Texts.farm_plant_biotags.biotag_reclusive;
      }
      if (tag && 1 << 2 != 0) {
        // __add__@21
        str = str + $Texts.farm_plant_biotags.biotag_putrescent;
      }
  }
  return str;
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

static function <none>(__ctx: hl.types.ArrayObj, _: hxbit.NetworkSerializer): Bool {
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
  if (__ctx.length <= 0) {
  }
  if (__ctx.array[0] != null) {
    if (__ctx.length <= 0) {
    }
    __ctx.array[0](_v);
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

