// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.$PlanetResourceProxy extends hl.Class {

  dynamic function _setModified(resId: Int, withStatic: other) {
    withStatic = if (withStatic == null) {
      false;
    } else {
      withStatic;
    };
    if (mgr.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= resId) {
    }
    if (mgr.resources.count <= resId) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + resId + "; count: " + mgr.resources.count)
    }
    var d = if (mgr.resources.dynamicChunks.array.length <= reg9 >> 7) {
      null;
    } else {
      mgr.resources.dynamicChunks.array.array[reg9 >> 7];
    };
    // setDataModified@5032
    d.setDataModified();
    if (withStatic) {
      if (mgr.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= reg9) {
      }
      if (mgr.resources.count <= reg9) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + reg9 + "; count: " + mgr.resources.count)
      }
      var s = if (mgr.resources.staticChunks.array.length <= reg9 >> 7) {
        null;
      } else {
        mgr.resources.staticChunks.array.array[reg9 >> 7];
      };
      // setDataModified@5032
      s.setDataModified();
    }
  }

  dynamic function getTierStatus(myTier: Float): other {
    var tierDiff = myTier - resInf.tier;
    return OverMineable(tierDiff);
    if (tierDiff == 0) {
      return [unknown enum variant];
    }
    return [unknown enum variant];
    return [unknown enum variant];
  }

  dynamic function _regenerate(resD: other, resS: other) {
    resD.secondaryMined = 0;
    if (inf.type == 3) {
      resD._count = 0;
      resD._maxCountLow = 0;
      resD._countExtra = resD._countExtra && 15 || 0;
      return;
    }
    if (inf.type == 5) {
      if (0 > inf.props.geyser.quantity) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("maxCount underflow " + inf.props.geyser.quantity)
      }
      if (reg6 > 4095) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("maxCount overflow " + reg6)
      }
      resD._maxCountLow = reg6 && 255;
      resD._countExtra = resD._countExtra && 15 || reg6 >> 4 && 240;
      if (0 > resD._maxCountLow || resD._countExtra << 4 && 3840) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("count underflow " + resD._maxCountLow || resD._countExtra << 4 && 3840)
      }
      if (reg6 > 255) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("count overflow " + reg6)
      }
      resD._count = reg6;
      return;
    }
    // hasFlagInf@23592
    if (hasFlagInf(inf, 7)) {
      if (inf.id == "ShipWreck_Core") {
        return;
      }
      if (0 > resD._maxCountLow || resD._countExtra << 4 && 3840) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("count underflow " + resD._maxCountLow || resD._countExtra << 4 && 3840)
      }
      if (reg6 > 255) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("count overflow " + reg6)
      }
      resD._count = reg6;
      return;
    }
    var gen = inf.generation;
    if (gen.amounts == null) {
      resD._maxCountLow = 1;
      resD._countExtra = resD._countExtra && 15 || 0;
      resD._count = 1;
    } else {
      var tot = 0;
      while (gen.amounts.length > 0) {
        reg10++;
        if (gen.amounts.length <= 0) {
          var s = null;
        }
        s = gen.amounts.array[0];
        tot = tot + s.proba;
      }
      // random@386
      var k = random(tot);
      while (gen.amounts.length > 0) {
        if (gen.amounts.length <= 0) {
          s = null;
        }
        s = gen.amounts.array[0];
        var i = 0;
        i++;
        k = k - s.proba;
        if (0 > k) {
          if (0 > i) {
            // itos@24
            // __alloc__@16
            // __add__@21
            // thrown@23
            throw thrown("count underflow " + i)
          }
          if (reg22 > 255) {
            // itos@24
            // __alloc__@16
            // __add__@21
            // thrown@23
            throw thrown("count overflow " + reg22)
          }
          resD._count = reg22;
          if (0 > reg22) {
            // itos@24
            // __alloc__@16
            // __add__@21
            // thrown@23
            throw thrown("maxCount underflow " + reg22)
          }
          if (reg22 > 4095) {
            // itos@24
            // __alloc__@16
            // __add__@21
            // thrown@23
            throw thrown("maxCount overflow " + reg22)
          }
          resD._maxCountLow = reg22 && 255;
          resD._countExtra = resD._countExtra && 15 || reg22 >> 4 && 240;
          break;
        }
      }
    }
  }

  dynamic function getMiningSpeed(by: logic.Module): Float {
    var power = 0;
    // getAttributeMax@10724
    var maxMiningTier = by.getAttributeMax("MiningTier");
    // allItemsDestroyed@10720
    if (by.allItemsDestroyed()) {
      power = $Const.MiningDefaultPower;
      maxMiningTier = 1;
    } else {
      var itemCount = 0;
      while (true) {
        while (by.items.length > -1 + 1) {
          reg16++;
          // checkIndex@10715
          by.checkIndex(-1 + 1);
          if (by.user == null) {
          }
          if (by.itemEquipmentIds.length <= -1 + 1) {
          }
          if (by.user.isItemSkillEnabled(by.itemEquipmentIds.bytes[-1 + 1 << 2], by.kind)) {
            break;
          }
        }
        if (-1 + 1 == -1) {
          break;
        }
        var ii = -1;
        while (by.items.length > -1 + 1) {
          reg21++;
          // checkIndex@10715
          by.checkIndex(-1 + 1);
          if (by.user == null) {
          }
          if (by.itemEquipmentIds.length <= -1 + 1) {
          }
          if (by.user.isItemSkillEnabled(by.itemEquipmentIds.bytes[-1 + 1 << 2], by.kind)) {
            ii = -1 + 1;
            break;
          }
        }
        itemCount++;
      }
      if (itemCount > 1) {
        // alloc_bytes@14396
        // allocF64@57
        var powers = allocF64(alloc_bytes(0), 0);
        while (true) {
          while (reg5.items.length > -1 + 1) {
            reg16++;
            // checkIndex@10715
            reg5.checkIndex(-1 + 1);
            if (reg5.user == null) {
            }
            if (reg5.itemEquipmentIds.length <= -1 + 1) {
            }
            if (reg5.user.isItemSkillEnabled(reg5.itemEquipmentIds.bytes[-1 + 1 << 2], reg5.kind)) {
              break;
            }
          }
          if (-1 + 1 == -1) {
            break;
          }
          ii = -1;
          while (reg5.items.length > -1 + 1) {
            reg21++;
            // checkIndex@10715
            reg5.checkIndex(-1 + 1);
            if (reg5.user == null) {
            }
            if (reg5.itemEquipmentIds.length <= -1 + 1) {
            }
            if (reg5.user.isItemSkillEnabled(reg5.itemEquipmentIds.bytes[-1 + 1 << 2], reg5.kind)) {
              ii = -1 + 1;
              break;
            }
          }
          if (reg5.itemsInf.length <= reg11) {
            var item = null;
          }
          item = reg5.itemsInf.array[reg11];
          // getBaseAttribute@20668
          var tierDiff = maxMiningTier - getBaseAttribute(item, "MiningTier", null);
          // getItemSkillAttribute@20625
          // math_pow@620
          var adjustedPower = getItemSkillAttribute(item, reg5.kind, "MiningPower", null) / math_pow($Const.ToolSpeedupHighTier, tierDiff);
          // push@166
        }
        // closure : <none>@41710
        while (true) {
          while (powers.length - 1 > 0) {
            reg13++;
            if (powers.length <= 0) {
            }
            if (powers.length <= 0 + 1) {
            }
            if (powers.length <= 0) {
            }
            if (powers.length <= 0 + 1) {
            }
            if (powers.length <= 0) {
              // __expand@196
              powers.__expand(0);
            }
            powers.bytes[0 << 3] = powers.bytes[0 + 1 << 3];
            if (powers.length <= 0 + 1) {
              // __expand@196
              powers.__expand(0 + 1);
            }
            powers.bytes[0 + 1 << 3] = powers.bytes[0 << 3];
          }
        }
        power = 0;
        while (powers.length > 0) {
          if (powers.length <= 0) {
            var p = 0;
          }
          p = powers.bytes[0 << 3];
          var i = 0;
          i++;
          // math_pow@620
          power = power + p * math_pow($Const.MultiLaserPowerScale, i);
        }
      } else {
        // getAttribute@10723
        power = reg5.getAttribute("MiningPower");
      }
      if (power == 0) {
        return -1;
      }
    }
    // getToolTierFactor@23602
    return power * getToolTierFactor(resInf, maxMiningTier);
  }

  dynamic function _remove(resId: Int) {
    if (mgr.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= resId) {
    }
    if (mgr.resources.count <= resId) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + resId + "; count: " + mgr.resources.count)
    }
    if (mgr.resources.staticChunks.array.length <= reg7 >> 7) {
    }
    if (0 <= reg7 && 127) {
    }
    if (128 <= reg7 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    if (mgr.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= reg7) {
    }
    if (mgr.resources.count <= reg7) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + reg7 + "; count: " + mgr.resources.count)
    }
    if (mgr.resources.dynamicChunks.array.length <= reg8 >> 7) {
    }
    if (0 <= reg8 && 127) {
    }
    if (128 <= reg8 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    if (mgr.resources.staticChunks.array.array[reg7 >> 7].data[reg7 && 127].x == 0) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Trying to remove null resource " + reg8);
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
      logError("spacecraft", getVersion(), "Trying to remove null resource " + reg8, false, new dynobj@10325(), null, null);
      return;
    }
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = reg17;
    0++;
    // allocI32@53
    var toRemove = allocI32(alloc_bytes(4), 1);
    // closure capture
    <construct0>().0 = reg17;
    // closure capture
    <construct0>().1 = toRemove;
    // closure : <none>@41709
    if (mgr.resources != null) {
      while (mgr.resources.count > 0) {
        reg46++;
        if (new st.PlanetResourceProxy@15393(mgr, 0).s.x == 0) {
          continue;
        }
        (res: other, _: st.PlanetResourceProxy) -> {
          if (reg1.s.parentIdPlusOne - 1 == res.0) {
            // push@302
          }
        }(new st.PlanetResourceProxy@15393(mgr, 0));
      }
    }
    while (toRemove.length > 0) {
      if (toRemove.length <= 0) {
        var remId = 0;
      }
      remId = toRemove.bytes[0 << 2];
      0++;
      if (mgr.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= remId) {
      }
      if (mgr.resources.count <= remId) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + remId + "; count: " + mgr.resources.count)
      }
      if (mgr.resources.staticChunks.array.length <= reg47 >> 7) {
      }
      if (0 <= reg47 && 127) {
      }
      if (128 <= reg47 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      var res.s = mgr.resources.staticChunks.array.array[reg47 >> 7].data[reg47 && 127];
      if (mgr.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= reg47) {
      }
      if (mgr.resources.count <= reg47) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + reg47 + "; count: " + mgr.resources.count)
      }
      if (mgr.resources.dynamicChunks.array.length <= reg50 >> 7) {
      }
      if (0 <= reg50 && 127) {
      }
      if (128 <= reg50 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      var res.d = mgr.resources.dynamicChunks.array.array[reg50 >> 7].data[reg50 && 127];
      if (mgr.resourceInfs.length <= res.s.guidIndex) {
      }
      // fromKind@1273
      var guid = fromKind(mgr.resourceInfs.array[res.s.guidIndex].id);
      // resetSlot@11229
      mgr.resources.resetSlot(reg50);
      // _setModified@23594
      _setModified(mgr, reg50, true);
      // get@595
      var data = mgr.summary.map.get(guid);
      if (data != null) {
        var count = data && 65535;
        if (count > 0) {
          count--;
          if (count > 0) {
            if (0 <= count) {
            }
            if (count > 65535) {
              // itos@24
              // __alloc__@16
              // __add__@21
              // __add__@21
              new dynobj@10325()["fileName"] = "src/lib/Error.hx";
              new dynobj@10325()["lineNumber"] = 101;
              new dynobj@10325()["className"] = "lib.Error";
              new dynobj@10325()["methodName"] = "logError";
              trace("[ERROR] " + "Resource summary invalid count " + count);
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
              logError("spacecraft", getVersion(), "Resource summary invalid count " + count, false, new dynobj@10325(), null, null);
            }
            data = data && -65536 || reg53;
            if (mgr.summary.obj != null) {
            }
            // set@594
            mgr.summary.map.set(guid, data);
          }
          // remove@597
          if (mgr.summary.map.remove(guid)) {
            if (mgr.summary.obj != null) {
            }
          }
        }
      }
    }
    // rpcDestroy@11254
    mgr.resources.rpcDestroy(toRemove);
  }

  dynamic function getRegenTime(): Float {
    var time = $Const.ResourceRegenTime;
    // get_system@5483
    if (mgr.planet.get_system().sector.inf.props != null) {
    }
    if (null != null) {
    }
    time = time * 1;
    return time;
  }

  dynamic function decreaseCount(resId: Int): Int {
    if (mgr.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= resId) {
    }
    if (mgr.resources.count <= resId) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + resId + "; count: " + mgr.resources.count)
    }
    if (mgr.resources.dynamicChunks.array.length <= reg6 >> 7) {
    }
    if (0 <= reg6 && 127) {
    }
    if (128 <= reg6 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    var resD = mgr.resources.dynamicChunks.array.array[reg6 >> 7].data[reg6 && 127];
    // getPlayer@5073
    var player = mgr.getPlayer();
    var afterCount = if (player.solo) {
      // getSoloResource@6985
      var sr = player.getSoloResource(mgr.planet, reg6, null);
      if (sr.count == 0) {
        return -1;
      }
      if (sr.count != sr.count - 1) {
        if (sr.obj != null) {
        }
      }
      sr.count = sr.count - 1;
      sr.count;
    } else {
      if (resD._count == 0) {
        return -1;
      }
      if (0 > resD._count - 1) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("count underflow " + resD._count - 1)
      }
      if (reg24 > 255) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("count overflow " + reg24)
      }
      resD._count = reg24;
      resD._count;
    };
    return afterCount;
  }

  dynamic function _getCount(resId: Int, d: other, forPlayer: st.Player): Int {
    if (forPlayer != null) {
      var planet = mgr.planet;
      // getSoloResource@6985
      var sr = forPlayer.getSoloResource(planet, resId, false);
      if (sr != null) {
        return sr.count;
      }
      // hasMinedResourceRecently@6984
      if (forPlayer.hasMinedResourceRecently(planet, resId)) {
        return 0;
      }
    }
    return d._count;
  }

  dynamic function _updateRegenerationOverTime(resD: other, resId: Int) {
    if (resD._count == 0) {
      if (resD._maxCountLow || resD._countExtra << 4 && 3840 != 0) {
        // getRegenTime@23610
        var regenTime = getRegenTime(mgr);
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
        } else {
          // thrown@23
          throw thrown("Can't access server on client")
        }
        if (mgr.resources == null) {
          // thrown@23
          throw thrown("Accessing null PlanetResources")
        }
        if (0 <= resId) {
        }
        if (mgr.resources.count <= resId) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Accessing resource out of bounds " + resId + "; count: " + mgr.resources.count)
        }
        if (mgr.resources.staticChunks.array.length <= reg8 >> 7) {
        }
        if (0 <= reg8 && 127) {
        }
        if (128 <= reg8 && 127) {
          // thrown@23
          throw thrown("OOB")
        }
        if (mgr.resources == null) {
          // thrown@23
          throw thrown("Accessing null PlanetResources")
        }
        if (0 <= reg8) {
        }
        if (mgr.resources.count <= reg8) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Accessing resource out of bounds " + reg8 + "; count: " + mgr.resources.count)
        }
        if (mgr.resources.dynamicChunks.array.length <= reg21 >> 7) {
        }
        if (0 <= reg21 && 127) {
        }
        if (128 <= reg21 && 127) {
          // thrown@23
          throw thrown("OOB")
        }
        if (mgr.resourceInfs.length <= mgr.resources.staticChunks.array.array[reg8 >> 7].data[reg8 && 127].guidIndex) {
        }
        // _regenerate@23612
        _regenerate(mgr.resourceInfs.array[mgr.resources.staticChunks.array.array[reg8 >> 7].data[reg8 && 127].guidIndex], mgr.resources.dynamicChunks.array.array[reg21 >> 7].data[reg21 && 127], mgr.resources.staticChunks.array.array[reg8 >> 7].data[reg8 && 127]);
        // _syncDynamic@23595
        _syncDynamic(mgr, resD, reg21);
        // _setModified@23594
        _setModified(mgr, reg21, null);
      }
    }
  }

  dynamic function _getExtractor(resId: Int): ent.b.Extractor {
    var planet = mgr.planet;
    if (planet.spaceBases == null) {
    }
    while (planet.spaceBases.array.length > 0) {
      reg8++;
      if (planet.spaceBases.array.length <= 0) {
        var s = null;
      }
      s = planet.spaceBases.array.array[0];
      if (s.buildings == null) {
      }
      while (s.buildings.array.length > 0) {
        reg9++;
        if (s.buildings.array.length <= 0) {
          var b = null;
        }
        b = s.buildings.array.array[0];
        // check@14
        if (ent.b.$Extractor.check(b)) {
          var e = b;
        }
        e = null;
        if (e != null) {
          // isExtracting@23129
          if (e.isExtracting(resId)) {
            return e;
          }
        }
      }
    }
    return null;
  }

  dynamic function getMiningTimeInf(): Float {
    if (inf.type != 3) {
    }
    var baseTime = if (inf.type == 6) {
      $Const.DepositMiningBaseTime;
    } else {
      $Const.MiningBaseTime;
    };
    if (inf.timeFactor != null) {
    }
    return baseTime * 1;
  }

  dynamic function _syncDynamic(d: other, resId: Int) {
    // rpcSyncDynamic@11253
    rpcSyncDynamic(mgr.resources, resId, d._count, d._maxCountLow || d._countExtra << 4 && 3840, d.miningProgress);
  }

  dynamic function _shellBomb(resD: other, inf: other, resId: Int): hl.types.ArrayObj {
    var prevCount = resD._count;
    if (0 > resD._count - 1) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("count underflow " + resD._count - 1)
    }
    if (reg8 > 255) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("count overflow " + reg8)
    }
    resD._count = reg8;
    // getMiningTimeInf@23587
    resD.miningProgress = 1 - resD._count / resD._maxCountLow || resD._countExtra << 4 && 3840 * getMiningTimeInf(inf);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    resD.lastMining = get_value(st.$State.CURRENT_MODE).0.state.time;
    // resourceSyncServerRegularUpdate@8088
    mgr.resourceSyncServerRegularUpdate(resId);
    if (resD._count != 0) {
      // _syncDynamic@23595
      _syncDynamic(mgr, resD, resId);
      // _setModified@23594
      _setModified(mgr, resId, null);
      return null;
    }
    resD.miningProgress = 0;
    if (prevCount > 0) {
      if (resD._count <= 0) {
        // onDepleted@23607
        onDepleted(mgr, resId);
      }
    }
    // genLoot@23606
    var loot = genLoot(inf);
    // _syncDynamic@23595
    _syncDynamic(mgr, resD, resId);
    // _setModified@23594
    _setModified(mgr, resId, null);
    return loot;
  }

  dynamic function _isAtRange(resS: other, inf: other, ent: ent.Entity, scale: Float): Bool {
    if (ent == null) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
      }
      ent = get_value(st.$State.CURRENT_MODE).0.me.persona;
    }
    // _rawDistanceSq@23588
    var distSq = _rawDistanceSq(mgr, resS, ent);
    // getActionRange@23590
    var range = getActionRange(inf, scale);
    return false;
  }

  dynamic function _dismantle(resD: other, resS: other, resId: Int, inf: other): hl.types.ArrayObj {
    // genLoot@23606
    var loot = genLoot(inf);
    if (loot != null) {
      // isEmpty@21686
    }
    if (!isEmpty(loot)) {
      // getPlayer@5073
      var p = mgr.getPlayer();
      if (p.storage == null) {
      } else {
        if (p.storage. == null) {
          p.storage. = p.storage;
        }
      }
      // storeAll@22109
      var row = new haxe.iterators.ArrayIterator@8845(loot);
      while (row.hasNext()) {
        row = row.next();
        // event@6967
        p.event(ObtainResource(row.it, row.count, mgr.planet, resId));
      }
    } else {
      if (inf.id == null) {
      }
      // __add__@21
      // __add__@21
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Resource #" + inf.id + " gives empty loot");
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
      logError("spacecraft", getVersion(), "Resource #" + inf.id + " gives empty loot", false, new dynobj@10325(), null, null);
    }
    var parentId = resS.parentIdPlusOne - 1;
    if (0 <= parentId) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
        var server = get_value(st.$State.CURRENT_MODE).0;
      } else {
        // thrown@23
        throw thrown("Can't access server on client")
      }
      if (mgr.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= parentId) {
      }
      if (mgr.resources.count <= parentId) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + parentId + "; count: " + mgr.resources.count)
      }
      if (mgr.resources.staticChunks.array.length <= reg46 >> 7) {
      }
      if (0 <= reg46 && 127) {
      }
      if (128 <= reg46 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      var parent.s = mgr.resources.staticChunks.array.array[reg46 >> 7].data[reg46 && 127];
      if (mgr.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= reg46) {
      }
      if (mgr.resources.count <= reg46) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + reg46 + "; count: " + mgr.resources.count)
      }
      if (mgr.resources.dynamicChunks.array.length <= reg47 >> 7) {
      }
      if (0 <= reg47 && 127) {
      }
      if (128 <= reg47 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      var parent.d = mgr.resources.dynamicChunks.array.array[reg47 >> 7].data[reg47 && 127];
      parent.d.lastMining = server.state.time;
      // _setModified@23594
      _setModified(mgr, reg47, null);
    }
    // _remove@23596
    _remove(mgr, resId);
    return loot;
  }

  dynamic function hasFlagInf(flag: Int): Bool {
    if (inf.props.flags && 1 << flag != 0) {
    }
    return false;
  }

  dynamic function _rawDistanceSq(resS: other, from: ent.Entity): Float {
    var _this.x = resS.x;
    var _this.y = resS.y;
    var _this.z = resS.z;
    var entPos.x = from.x;
    var entPos.y = from.y;
    var entPos.z = from.z;
    var planet = mgr.planet;
    // get_system@5483
    if (from.<field45>() == planet.get_system()) {
      return entPos.x - _this.x * entPos.x - _this.x + entPos.y - _this.y * entPos.y - _this.y + entPos.z - _this.z * entPos.z - _this.z;
    }
    // get_system@5483
    _this.x = _this.x + planet.get_system().x - from.<field45>().x;
    _this.y = _this.y + planet.get_system().y - from.<field45>().y;
    _this.z = _this.z + planet.get_system().z - from.<field45>().z;
    return entPos.x - _this.x * entPos.x - _this.x + entPos.y - _this.y * entPos.y - _this.y + entPos.z - _this.z * entPos.z - _this.z;
  }

  dynamic function _collect(resD: other, resS: other, resId: Int, inf: other): hl.types.ArrayObj {
    if (resD._count == 0) {
      return null;
    }
    // decreaseCount@23603
    if (decreaseCount(mgr, resId) == -1) {
      return null;
    }
    // genLootItem@23604
    var loot = genLootItem(mgr, resId, inf, null, null);
    // getPlayer@5073
    var p = mgr.getPlayer();
    if (p.storage == null) {
    } else {
      if (p.storage. == null) {
        p.storage. = p.storage;
      }
    }
    // storeAll@22109
    var row = new haxe.iterators.ArrayIterator@8845(loot);
    while (row.hasNext()) {
      row = row.next();
      // event@6967
      p.event(ObtainResource(row.it, row.count, mgr.planet, resId));
    }
    // isEmpty@21686
    if (isEmpty(loot)) {
      if (inf.id == null) {
      }
      // __add__@21
      // __add__@21
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Resource #" + inf.id + " gives empty loot");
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
      logError("spacecraft", getVersion(), "Resource #" + inf.id + " gives empty loot", false, new dynobj@10325(), null, null);
    }
    resD._count = 0;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      var server = get_value(st.$State.CURRENT_MODE).0;
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    var parentId = resS.parentIdPlusOne - 1;
    if (0 <= parentId) {
      if (mgr.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= parentId) {
      }
      if (mgr.resources.count <= parentId) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + parentId + "; count: " + mgr.resources.count)
      }
      if (mgr.resources.staticChunks.array.length <= reg50 >> 7) {
      }
      if (0 <= reg50 && 127) {
      }
      if (128 <= reg50 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      var parent.s = mgr.resources.staticChunks.array.array[reg50 >> 7].data[reg50 && 127];
      if (mgr.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= reg50) {
      }
      if (mgr.resources.count <= reg50) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + reg50 + "; count: " + mgr.resources.count)
      }
      if (mgr.resources.dynamicChunks.array.length <= reg51 >> 7) {
      }
      if (0 <= reg51 && 127) {
      }
      if (128 <= reg51 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      var parent.d = mgr.resources.dynamicChunks.array.array[reg51 >> 7].data[reg51 && 127];
      parent.d.lastMining = server.state.time;
      // _setModified@23594
      _setModified(mgr, reg51, null);
    }
    if (inf.props.flags && 1 << 8 != 0) {
      // _remove@23596
      _remove(mgr, resId);
    } else {
      resD.lastMining = server.state.time;
      // resourceSyncServerRegularUpdate@8088
      mgr.resourceSyncServerRegularUpdate(resId);
      // onDepleted@23607
      onDepleted(mgr, resId);
      // _syncDynamic@23595
      _syncDynamic(mgr, resD, resId);
      // _setModified@23594
      _setModified(mgr, resId, null);
    }
    return loot;
  }

  dynamic function genLootItem(resId: Int, inf: other, primaryQtyFactor: other, secondaryProbaIncrease: other): hl.types.ArrayObj {
    primaryQtyFactor = if (primaryQtyFactor == null) {
      1;
    } else {
      primaryQtyFactor;
    };
    secondaryProbaIncrease = if (secondaryProbaIncrease == null) {
      0;
    } else {
      secondaryProbaIncrease;
    };
    if (mgr.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= resId) {
    }
    if (mgr.resources.count <= resId) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + resId + "; count: " + mgr.resources.count)
    }
    if (mgr.resources.dynamicChunks.array.length <= reg11 >> 7) {
    }
    if (0 <= reg11 && 127) {
    }
    if (128 <= reg11 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    var resD = mgr.resources.dynamicChunks.array.array[reg11 >> 7].data[reg11 && 127];
    // getPlayer@5073
    var player = mgr.getPlayer();
    var p = inf.generation.secondaryProba + secondaryProbaIncrease;
    var kind = 0;
    if (inf.generation.secondaryMax != null) {
    }
    if (inf.generation.secondaryMax != null) {
      if (inf.generation.secondaryMax > resD.secondaryMined) {
        resD.secondaryMined++;
        resD.secondaryMined = resD.secondaryMined;
        kind = 1;
      }
    }
    var tot = 0;
    while (inf.items.length > 0) {
      reg32++;
      if (inf.items.length <= 0) {
        var i = null;
      }
      i = inf.items.array[0];
      if (i.kind != kind) {
        continue;
      }
      tot = tot + i.proba;
    }
    var v = random() * tot;
    var items = _hx_new();
    while (inf.items.length > 0) {
      reg32++;
      if (inf.items.length <= 0) {
        i = null;
      }
      i = inf.items.array[0];
      if (i.kind != kind) {
        continue;
      }
      v = v - i.proba;
      if (i.item != null) {
        if (i.qtyMin != null) {
          var qmin = i.qtyMin;
        }
        qmin = 1;
        if (i.qtyMax != null) {
          var qmax = i.qtyMax;
        }
        qmax = qmin;
        if (kind == 0) {
          // math_floor@619
          qmin = math_floor(qmax * primaryQtyFactor);
          // math_floor@619
          qmax = math_floor(qmax * primaryQtyFactor);
        }
        // random@386
        var q = qmin + random(qmax - qmin + 1);
        if (q > 0) {
          if (i.item == null) {
          }
          // getCache@17608
          // add@20254
          add(items, getCache(i.item), q);
        }
      }
      // get_loot@1306
      if (get_loot(i) != null) {
        // get_loot@1306
        if (player.currentShip != null) {
        }
        if (player.persona.cinematicSystem != null) {
        }
        // getFromCDB@22085
        var extraItems = getFromCDB(get_loot(i), null, player.persona.currentSystem.sector.inf);
        // append@21683
        append(items, extraItems);
      }
      break;
    }
    // isEmpty@21686
    if (isEmpty(items)) {
      return null;
    }
    return items;
  }

  dynamic function genLoot(): hl.types.ArrayObj {
    if (inf.props.loot == null) {
      return null;
    }
    var tot = 0;
    while (inf.props.loot.length > 0) {
      reg7++;
      if (inf.props.loot.length <= 0) {
        var it = null;
      }
      it = inf.props.loot.array[0];
      tot = tot + it.proba;
    }
    var v = random() * tot;
    while (inf.props.loot.length > 0) {
      reg7++;
      if (inf.props.loot.length <= 0) {
        it = null;
      }
      it = inf.props.loot.array[0];
      v = v - it.proba;
      var items = _hx_new();
      while (it.items.length > 0) {
        reg8++;
        if (it.items.length <= 0) {
          var i = null;
        }
        i = it.items.array[0];
        if (i.qtyMax == null) {
        }
        // random@386
        if (i.qtyMin != null) {
        }
        var q = 1 + random(i.qtyMax - i.qtyMin + 1);
        if (q == 0) {
          continue;
        }
        if (i.item == null) {
        }
        // getCache@17608
        // add@20254
        add(items, getCache(i.item), q);
      }
      return items;
    }
    return null;
  }

  dynamic function getToolTierFactor(toolTier: Float): Float {
    // getTierStatus@23593
    var status = getTierStatus(resInf, toolTier);
    switch (status.constructorIndex) {
      case 0:
        return 1;
        return $Const.ToolSlowdownLowTier;
        var diff = status.0;
        // math_pow@620
        return math_pow($Const.ToolSpeedupHighTier, diff);
        return 0;
    }
    return 0;
  }

  dynamic function _gatherFluid(resD: other, inf: other, resId: Int, dt: Float, module: logic.Module, max: Int): Int {
    if (inf.props.geyser != null) {
    }
    if (null == null) {
      return 0;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      var server = get_value(st.$State.CURRENT_MODE).0;
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    var prevCount = resD._count;
    // getAttribute@10723
    // math_floor@619
    var amt = math_floor(module.getAttribute("FluidPumpingSpeed") * dt);
    if (amt > max) {
      amt = max;
    }
    if (amt > resD._count) {
      amt = resD._count;
    }
    if (0 > resD._count - amt) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("count underflow " + resD._count - amt)
    }
    if (reg21 > 255) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("count overflow " + reg21)
    }
    resD._count = reg21;
    resD.lastMining = server.state.time;
    // resourceSyncServerRegularUpdate@8088
    mgr.resourceSyncServerRegularUpdate(resId);
    if (resD._count <= 0) {
      resD._count = 0;
    }
    if (prevCount > 0) {
      if (resD._count == 0) {
        // onDepleted@23607
        onDepleted(mgr, resId);
      }
    }
    // _syncDynamic@23595
    _syncDynamic(mgr, resD, resId);
    // _setModified@23594
    _setModified(mgr, resId, null);
    return amt;
  }

  dynamic function _explode(resS: other, resD: other, inf: other, resId: Int, damageReceivers: hl.types.ArrayObj): Bool {
    var prevCount = resD._count;
    resD.miningProgress = 0;
    resD._count = 0;
    while (damageReceivers.length > 0) {
      if (damageReceivers.length <= 0) {
        var u = null;
      }
      u = damageReceivers.array[0];
      0++;
      // takeDamage@8958
      takeDamage(u, inf.props.heat.damage, Resource(resId), null, null);
    }
    if (prevCount > 0) {
      // onDepleted@23607
      onDepleted(mgr, resId);
    }
    // _syncDynamic@23595
    _syncDynamic(mgr, resD, resId);
    // _setModified@23594
    _setModified(mgr, resId, null);
    return true;
  }

  dynamic function __constructor__(id: st.PlanetResourceManager, _: Int) {
    this.mgr = mgr;
    this.id = id;
    if (mgr.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= id) {
    }
    if (mgr.resources.count <= id) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + id + "; count: " + mgr.resources.count)
    }
    if (mgr.resources.staticChunks.array.length <= reg3 >> 7) {
    }
    if (0 <= reg3 && 127) {
    }
    if (128 <= reg3 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    this.s = mgr.resources.staticChunks.array.array[reg3 >> 7].data[reg3 && 127];
    if (mgr.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= reg3) {
    }
    if (mgr.resources.count <= reg3) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + reg3 + "; count: " + mgr.resources.count)
    }
    if (mgr.resources.dynamicChunks.array.length <= reg9 >> 7) {
    }
    if (0 <= reg9 && 127) {
    }
    if (128 <= reg9 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    this.d = mgr.resources.dynamicChunks.array.array[reg9 >> 7].data[reg9 && 127];
  }

  dynamic function _serverRegularUpdate(resD: other, resId: Int) {
    if (resD.miningProgress != 0) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      } else {
        // thrown@23
        throw thrown("Can't access server on client")
      }
    }
    if (false) {
      resD.miningProgress = 0;
      // _syncDynamic@23595
      _syncDynamic(mgr, resD, resId);
      // _setModified@23594
      _setModified(mgr, resId, null);
    }
    // _updateRegenerationOverTime@23609
    _updateRegenerationOverTime(mgr, resD, resId);
  }

  dynamic function onDepleted(resId: Int) {
    if (mgr.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= resId) {
    }
    if (mgr.resources.count <= resId) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + resId + "; count: " + mgr.resources.count)
    }
    if (mgr.resources.staticChunks.array.length <= reg7 >> 7) {
    }
    if (0 <= reg7 && 127) {
    }
    if (128 <= reg7 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    var res.s = mgr.resources.staticChunks.array.array[reg7 >> 7].data[reg7 && 127];
    if (mgr.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= reg7) {
    }
    if (mgr.resources.count <= reg7) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + reg7 + "; count: " + mgr.resources.count)
    }
    if (mgr.resources.dynamicChunks.array.length <= reg8 >> 7) {
    }
    if (0 <= reg8 && 127) {
    }
    if (128 <= reg8 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    var res.d = mgr.resources.dynamicChunks.array.array[reg8 >> 7].data[reg8 && 127];
    if (mgr.resourceInfs.length <= res.s.guidIndex) {
    }
    // getMainResource@22209
    // getSunLightAtPosition@7227
    // updateAntiStarvationForKind@8085
    mgr.updateAntiStarvationForKind(getMainResource(mgr.resourceInfs.array[res.s.guidIndex].id), false);
    // getPlayer@5073
    var player = mgr.getPlayer();
    // pushLastMinedResource@6983
    player.pushLastMinedResource(mgr.planet, reg8);
  }

  dynamic function _adminForceDeplete(resD: other, resId: Int): Bool {
    if (mgr.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= resId) {
    }
    if (mgr.resources.count <= resId) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + resId + "; count: " + mgr.resources.count)
    }
    if (mgr.resources.staticChunks.array.length <= reg8 >> 7) {
    }
    if (0 <= reg8 && 127) {
    }
    if (128 <= reg8 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    if (mgr.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= reg8) {
    }
    if (mgr.resources.count <= reg8) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + reg8 + "; count: " + mgr.resources.count)
    }
    if (mgr.resources.dynamicChunks.array.length <= reg9 >> 7) {
    }
    if (0 <= reg9 && 127) {
    }
    if (128 <= reg9 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    if (mgr.resourceInfs.length <= mgr.resources.staticChunks.array.array[reg8 >> 7].data[reg8 && 127].guidIndex) {
    }
    if (mgr.resourceInfs.array[mgr.resources.staticChunks.array.array[reg8 >> 7].data[reg8 && 127].guidIndex].id == "BaliseInstance") {
    } else {
      if (mgr.resourceInfs.length <= mgr.resources.staticChunks.array.array[reg8 >> 7].data[reg8 && 127].guidIndex) {
      }
      if (mgr.resourceInfs.array[mgr.resources.staticChunks.array.array[reg8 >> 7].data[reg8 && 127].guidIndex].type != 3) {
        if (mgr.resourceInfs.length <= mgr.resources.staticChunks.array.array[reg8 >> 7].data[reg8 && 127].guidIndex) {
        }
      }
      if (mgr.resourceInfs.array[mgr.resources.staticChunks.array.array[reg8 >> 7].data[reg8 && 127].guidIndex].type == 6) {
      } else {
        if (mgr.resourceInfs.length <= mgr.resources.staticChunks.array.array[reg8 >> 7].data[reg8 && 127].guidIndex) {
        }
        if (mgr.resourceInfs.array[mgr.resources.staticChunks.array.array[reg8 >> 7].data[reg8 && 127].guidIndex].type == 1) {
        }
      }
    }
    if (true) {
      // _getCount@23586
      if (_getCount(mgr, reg9, mgr.resources.dynamicChunks.array.array[reg9 >> 7].data[reg9 && 127], null) > 0) {
        resD._count = 0;
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
        } else {
          // thrown@23
          throw thrown("Can't access server on client")
        }
        resD.lastMining = get_value(st.$State.CURRENT_MODE).0.state.time;
        resD.miningProgress = 0;
        // resourceSyncServerRegularUpdate@8088
        mgr.resourceSyncServerRegularUpdate(reg9);
        // _syncDynamic@23595
        _syncDynamic(mgr, resD, reg9);
        // _setModified@23594
        _setModified(mgr, reg9, null);
        return true;
      }
    }
    return false;
  }

  dynamic function getActionRange(scale: other): Float {
    scale = if (scale == null) {
      1;
    } else {
      scale;
    };
    if (resInf.props.rangeScale != null) {
      scale = scale * resInf.props.rangeScale;
    }
    var range = $Const.ShipGatherDistance * scale;
    return range;
  }
}

class st.PlanetResourceProxy {
  var id: Int;
  var mgr: st.PlanetResourceManager;
  var s: other;
  var d: other;

  static function _setModified(mgr: st.PlanetResourceManager, resId: Int, withStatic: other) {
    withStatic = if (withStatic == null) {
      false;
    } else {
      withStatic;
    };
    if (mgr.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= resId) {
    }
    if (mgr.resources.count <= resId) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + resId + "; count: " + mgr.resources.count)
    }
    var d = if (mgr.resources.dynamicChunks.array.length <= reg9 >> 7) {
      null;
    } else {
      mgr.resources.dynamicChunks.array.array[reg9 >> 7];
    };
    // setDataModified@5032
    d.setDataModified();
    if (withStatic) {
      if (mgr.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= reg9) {
      }
      if (mgr.resources.count <= reg9) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + reg9 + "; count: " + mgr.resources.count)
      }
      var s = if (mgr.resources.staticChunks.array.length <= reg9 >> 7) {
        null;
      } else {
        mgr.resources.staticChunks.array.array[reg9 >> 7];
      };
      // setDataModified@5032
      s.setDataModified();
    }
  }

  static function getTierStatus(resInf: other, myTier: Float): other {
    var tierDiff = myTier - resInf.tier;
    return OverMineable(tierDiff);
    if (tierDiff == 0) {
      return [unknown enum variant];
    }
    return [unknown enum variant];
    return [unknown enum variant];
  }

  static function _regenerate(inf: other, resD: other, resS: other) {
    resD.secondaryMined = 0;
    if (inf.type == 3) {
      resD._count = 0;
      resD._maxCountLow = 0;
      resD._countExtra = resD._countExtra && 15 || 0;
      return;
    }
    if (inf.type == 5) {
      if (0 > inf.props.geyser.quantity) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("maxCount underflow " + inf.props.geyser.quantity)
      }
      if (reg6 > 4095) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("maxCount overflow " + reg6)
      }
      resD._maxCountLow = reg6 && 255;
      resD._countExtra = resD._countExtra && 15 || reg6 >> 4 && 240;
      if (0 > resD._maxCountLow || resD._countExtra << 4 && 3840) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("count underflow " + resD._maxCountLow || resD._countExtra << 4 && 3840)
      }
      if (reg6 > 255) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("count overflow " + reg6)
      }
      resD._count = reg6;
      return;
    }
    // hasFlagInf@23592
    if (hasFlagInf(inf, 7)) {
      if (inf.id == "ShipWreck_Core") {
        return;
      }
      if (0 > resD._maxCountLow || resD._countExtra << 4 && 3840) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("count underflow " + resD._maxCountLow || resD._countExtra << 4 && 3840)
      }
      if (reg6 > 255) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("count overflow " + reg6)
      }
      resD._count = reg6;
      return;
    }
    var gen = inf.generation;
    if (gen.amounts == null) {
      resD._maxCountLow = 1;
      resD._countExtra = resD._countExtra && 15 || 0;
      resD._count = 1;
    } else {
      var tot = 0;
      while (gen.amounts.length > 0) {
        reg10++;
        if (gen.amounts.length <= 0) {
          var s = null;
        }
        s = gen.amounts.array[0];
        tot = tot + s.proba;
      }
      // random@386
      var k = random(tot);
      while (gen.amounts.length > 0) {
        if (gen.amounts.length <= 0) {
          s = null;
        }
        s = gen.amounts.array[0];
        var i = 0;
        i++;
        k = k - s.proba;
        if (0 > k) {
          if (0 > i) {
            // itos@24
            // __alloc__@16
            // __add__@21
            // thrown@23
            throw thrown("count underflow " + i)
          }
          if (reg22 > 255) {
            // itos@24
            // __alloc__@16
            // __add__@21
            // thrown@23
            throw thrown("count overflow " + reg22)
          }
          resD._count = reg22;
          if (0 > reg22) {
            // itos@24
            // __alloc__@16
            // __add__@21
            // thrown@23
            throw thrown("maxCount underflow " + reg22)
          }
          if (reg22 > 4095) {
            // itos@24
            // __alloc__@16
            // __add__@21
            // thrown@23
            throw thrown("maxCount overflow " + reg22)
          }
          resD._maxCountLow = reg22 && 255;
          resD._countExtra = resD._countExtra && 15 || reg22 >> 4 && 240;
          break;
        }
      }
    }
  }

  static function getMiningSpeed(resInf: other, by: logic.Module): Float {
    var power = 0;
    // getAttributeMax@10724
    var maxMiningTier = by.getAttributeMax("MiningTier");
    // allItemsDestroyed@10720
    if (by.allItemsDestroyed()) {
      power = $Const.MiningDefaultPower;
      maxMiningTier = 1;
    } else {
      var itemCount = 0;
      while (true) {
        while (by.items.length > -1 + 1) {
          reg16++;
          // checkIndex@10715
          by.checkIndex(-1 + 1);
          if (by.user == null) {
          }
          if (by.itemEquipmentIds.length <= -1 + 1) {
          }
          if (by.user.isItemSkillEnabled(by.itemEquipmentIds.bytes[-1 + 1 << 2], by.kind)) {
            break;
          }
        }
        if (-1 + 1 == -1) {
          break;
        }
        var ii = -1;
        while (by.items.length > -1 + 1) {
          reg21++;
          // checkIndex@10715
          by.checkIndex(-1 + 1);
          if (by.user == null) {
          }
          if (by.itemEquipmentIds.length <= -1 + 1) {
          }
          if (by.user.isItemSkillEnabled(by.itemEquipmentIds.bytes[-1 + 1 << 2], by.kind)) {
            ii = -1 + 1;
            break;
          }
        }
        itemCount++;
      }
      if (itemCount > 1) {
        // alloc_bytes@14396
        // allocF64@57
        var powers = allocF64(alloc_bytes(0), 0);
        while (true) {
          while (reg5.items.length > -1 + 1) {
            reg16++;
            // checkIndex@10715
            reg5.checkIndex(-1 + 1);
            if (reg5.user == null) {
            }
            if (reg5.itemEquipmentIds.length <= -1 + 1) {
            }
            if (reg5.user.isItemSkillEnabled(reg5.itemEquipmentIds.bytes[-1 + 1 << 2], reg5.kind)) {
              break;
            }
          }
          if (-1 + 1 == -1) {
            break;
          }
          ii = -1;
          while (reg5.items.length > -1 + 1) {
            reg21++;
            // checkIndex@10715
            reg5.checkIndex(-1 + 1);
            if (reg5.user == null) {
            }
            if (reg5.itemEquipmentIds.length <= -1 + 1) {
            }
            if (reg5.user.isItemSkillEnabled(reg5.itemEquipmentIds.bytes[-1 + 1 << 2], reg5.kind)) {
              ii = -1 + 1;
              break;
            }
          }
          if (reg5.itemsInf.length <= reg11) {
            var item = null;
          }
          item = reg5.itemsInf.array[reg11];
          // getBaseAttribute@20668
          var tierDiff = maxMiningTier - getBaseAttribute(item, "MiningTier", null);
          // getItemSkillAttribute@20625
          // math_pow@620
          var adjustedPower = getItemSkillAttribute(item, reg5.kind, "MiningPower", null) / math_pow($Const.ToolSpeedupHighTier, tierDiff);
          // push@166
        }
        // closure : <none>@41710
        while (true) {
          while (powers.length - 1 > 0) {
            reg13++;
            if (powers.length <= 0) {
            }
            if (powers.length <= 0 + 1) {
            }
            if (powers.length <= 0) {
            }
            if (powers.length <= 0 + 1) {
            }
            if (powers.length <= 0) {
              // __expand@196
              powers.__expand(0);
            }
            powers.bytes[0 << 3] = powers.bytes[0 + 1 << 3];
            if (powers.length <= 0 + 1) {
              // __expand@196
              powers.__expand(0 + 1);
            }
            powers.bytes[0 + 1 << 3] = powers.bytes[0 << 3];
          }
        }
        power = 0;
        while (powers.length > 0) {
          if (powers.length <= 0) {
            var p = 0;
          }
          p = powers.bytes[0 << 3];
          var i = 0;
          i++;
          // math_pow@620
          power = power + p * math_pow($Const.MultiLaserPowerScale, i);
        }
      } else {
        // getAttribute@10723
        power = reg5.getAttribute("MiningPower");
      }
      if (power == 0) {
        return -1;
      }
    }
    // getToolTierFactor@23602
    return power * getToolTierFactor(resInf, maxMiningTier);
  }

  static function _remove(mgr: st.PlanetResourceManager, resId: Int) {
    if (mgr.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= resId) {
    }
    if (mgr.resources.count <= resId) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + resId + "; count: " + mgr.resources.count)
    }
    if (mgr.resources.staticChunks.array.length <= reg7 >> 7) {
    }
    if (0 <= reg7 && 127) {
    }
    if (128 <= reg7 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    if (mgr.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= reg7) {
    }
    if (mgr.resources.count <= reg7) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + reg7 + "; count: " + mgr.resources.count)
    }
    if (mgr.resources.dynamicChunks.array.length <= reg8 >> 7) {
    }
    if (0 <= reg8 && 127) {
    }
    if (128 <= reg8 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    if (mgr.resources.staticChunks.array.array[reg7 >> 7].data[reg7 && 127].x == 0) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Trying to remove null resource " + reg8);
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
      logError("spacecraft", getVersion(), "Trying to remove null resource " + reg8, false, new dynobj@10325(), null, null);
      return;
    }
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = reg17;
    0++;
    // allocI32@53
    var toRemove = allocI32(alloc_bytes(4), 1);
    // closure capture
    <construct0>().0 = reg17;
    // closure capture
    <construct0>().1 = toRemove;
    // closure : <none>@41709
    if (mgr.resources != null) {
      while (mgr.resources.count > 0) {
        reg46++;
        if (new st.PlanetResourceProxy@15393(mgr, 0).s.x == 0) {
          continue;
        }
        (res: other, _: st.PlanetResourceProxy) -> {
          if (reg1.s.parentIdPlusOne - 1 == res.0) {
            // push@302
          }
        }(new st.PlanetResourceProxy@15393(mgr, 0));
      }
    }
    while (toRemove.length > 0) {
      if (toRemove.length <= 0) {
        var remId = 0;
      }
      remId = toRemove.bytes[0 << 2];
      0++;
      if (mgr.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= remId) {
      }
      if (mgr.resources.count <= remId) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + remId + "; count: " + mgr.resources.count)
      }
      if (mgr.resources.staticChunks.array.length <= reg47 >> 7) {
      }
      if (0 <= reg47 && 127) {
      }
      if (128 <= reg47 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      var res.s = mgr.resources.staticChunks.array.array[reg47 >> 7].data[reg47 && 127];
      if (mgr.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= reg47) {
      }
      if (mgr.resources.count <= reg47) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + reg47 + "; count: " + mgr.resources.count)
      }
      if (mgr.resources.dynamicChunks.array.length <= reg50 >> 7) {
      }
      if (0 <= reg50 && 127) {
      }
      if (128 <= reg50 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      var res.d = mgr.resources.dynamicChunks.array.array[reg50 >> 7].data[reg50 && 127];
      if (mgr.resourceInfs.length <= res.s.guidIndex) {
      }
      // fromKind@1273
      var guid = fromKind(mgr.resourceInfs.array[res.s.guidIndex].id);
      // resetSlot@11229
      mgr.resources.resetSlot(reg50);
      // _setModified@23594
      _setModified(mgr, reg50, true);
      // get@595
      var data = mgr.summary.map.get(guid);
      if (data != null) {
        var count = data && 65535;
        if (count > 0) {
          count--;
          if (count > 0) {
            if (0 <= count) {
            }
            if (count > 65535) {
              // itos@24
              // __alloc__@16
              // __add__@21
              // __add__@21
              new dynobj@10325()["fileName"] = "src/lib/Error.hx";
              new dynobj@10325()["lineNumber"] = 101;
              new dynobj@10325()["className"] = "lib.Error";
              new dynobj@10325()["methodName"] = "logError";
              trace("[ERROR] " + "Resource summary invalid count " + count);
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
              logError("spacecraft", getVersion(), "Resource summary invalid count " + count, false, new dynobj@10325(), null, null);
            }
            data = data && -65536 || reg53;
            if (mgr.summary.obj != null) {
            }
            // set@594
            mgr.summary.map.set(guid, data);
          }
          // remove@597
          if (mgr.summary.map.remove(guid)) {
            if (mgr.summary.obj != null) {
            }
          }
        }
      }
    }
    // rpcDestroy@11254
    mgr.resources.rpcDestroy(toRemove);
  }

  static function getRegenTime(mgr: st.PlanetResourceManager): Float {
    var time = $Const.ResourceRegenTime;
    // get_system@5483
    if (mgr.planet.get_system().sector.inf.props != null) {
    }
    if (null != null) {
    }
    time = time * 1;
    return time;
  }

  static function decreaseCount(mgr: st.PlanetResourceManager, resId: Int): Int {
    if (mgr.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= resId) {
    }
    if (mgr.resources.count <= resId) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + resId + "; count: " + mgr.resources.count)
    }
    if (mgr.resources.dynamicChunks.array.length <= reg6 >> 7) {
    }
    if (0 <= reg6 && 127) {
    }
    if (128 <= reg6 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    var resD = mgr.resources.dynamicChunks.array.array[reg6 >> 7].data[reg6 && 127];
    // getPlayer@5073
    var player = mgr.getPlayer();
    var afterCount = if (player.solo) {
      // getSoloResource@6985
      var sr = player.getSoloResource(mgr.planet, reg6, null);
      if (sr.count == 0) {
        return -1;
      }
      if (sr.count != sr.count - 1) {
        if (sr.obj != null) {
        }
      }
      sr.count = sr.count - 1;
      sr.count;
    } else {
      if (resD._count == 0) {
        return -1;
      }
      if (0 > resD._count - 1) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("count underflow " + resD._count - 1)
      }
      if (reg24 > 255) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("count overflow " + reg24)
      }
      resD._count = reg24;
      resD._count;
    };
    return afterCount;
  }

  static function _getCount(mgr: st.PlanetResourceManager, resId: Int, d: other, forPlayer: st.Player): Int {
    if (forPlayer != null) {
      var planet = mgr.planet;
      // getSoloResource@6985
      var sr = forPlayer.getSoloResource(planet, resId, false);
      if (sr != null) {
        return sr.count;
      }
      // hasMinedResourceRecently@6984
      if (forPlayer.hasMinedResourceRecently(planet, resId)) {
        return 0;
      }
    }
    return d._count;
  }

  static function _updateRegenerationOverTime(mgr: st.PlanetResourceManager, resD: other, resId: Int) {
    if (resD._count == 0) {
      if (resD._maxCountLow || resD._countExtra << 4 && 3840 != 0) {
        // getRegenTime@23610
        var regenTime = getRegenTime(mgr);
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
        } else {
          // thrown@23
          throw thrown("Can't access server on client")
        }
        if (mgr.resources == null) {
          // thrown@23
          throw thrown("Accessing null PlanetResources")
        }
        if (0 <= resId) {
        }
        if (mgr.resources.count <= resId) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Accessing resource out of bounds " + resId + "; count: " + mgr.resources.count)
        }
        if (mgr.resources.staticChunks.array.length <= reg8 >> 7) {
        }
        if (0 <= reg8 && 127) {
        }
        if (128 <= reg8 && 127) {
          // thrown@23
          throw thrown("OOB")
        }
        if (mgr.resources == null) {
          // thrown@23
          throw thrown("Accessing null PlanetResources")
        }
        if (0 <= reg8) {
        }
        if (mgr.resources.count <= reg8) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Accessing resource out of bounds " + reg8 + "; count: " + mgr.resources.count)
        }
        if (mgr.resources.dynamicChunks.array.length <= reg21 >> 7) {
        }
        if (0 <= reg21 && 127) {
        }
        if (128 <= reg21 && 127) {
          // thrown@23
          throw thrown("OOB")
        }
        if (mgr.resourceInfs.length <= mgr.resources.staticChunks.array.array[reg8 >> 7].data[reg8 && 127].guidIndex) {
        }
        // _regenerate@23612
        _regenerate(mgr.resourceInfs.array[mgr.resources.staticChunks.array.array[reg8 >> 7].data[reg8 && 127].guidIndex], mgr.resources.dynamicChunks.array.array[reg21 >> 7].data[reg21 && 127], mgr.resources.staticChunks.array.array[reg8 >> 7].data[reg8 && 127]);
        // _syncDynamic@23595
        _syncDynamic(mgr, resD, reg21);
        // _setModified@23594
        _setModified(mgr, reg21, null);
      }
    }
  }

  static function _getExtractor(mgr: st.PlanetResourceManager, resId: Int): ent.b.Extractor {
    var planet = mgr.planet;
    if (planet.spaceBases == null) {
    }
    while (planet.spaceBases.array.length > 0) {
      reg8++;
      if (planet.spaceBases.array.length <= 0) {
        var s = null;
      }
      s = planet.spaceBases.array.array[0];
      if (s.buildings == null) {
      }
      while (s.buildings.array.length > 0) {
        reg9++;
        if (s.buildings.array.length <= 0) {
          var b = null;
        }
        b = s.buildings.array.array[0];
        // check@14
        if (ent.b.$Extractor.check(b)) {
          var e = b;
        }
        e = null;
        if (e != null) {
          // isExtracting@23129
          if (e.isExtracting(resId)) {
            return e;
          }
        }
      }
    }
    return null;
  }

  static function getMiningTimeInf(inf: other): Float {
    if (inf.type != 3) {
    }
    var baseTime = if (inf.type == 6) {
      $Const.DepositMiningBaseTime;
    } else {
      $Const.MiningBaseTime;
    };
    if (inf.timeFactor != null) {
    }
    return baseTime * 1;
  }

  static function _syncDynamic(mgr: st.PlanetResourceManager, d: other, resId: Int) {
    // rpcSyncDynamic@11253
    rpcSyncDynamic(mgr.resources, resId, d._count, d._maxCountLow || d._countExtra << 4 && 3840, d.miningProgress);
  }

  static function _shellBomb(mgr: st.PlanetResourceManager, resD: other, inf: other, resId: Int): hl.types.ArrayObj {
    var prevCount = resD._count;
    if (0 > resD._count - 1) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("count underflow " + resD._count - 1)
    }
    if (reg8 > 255) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("count overflow " + reg8)
    }
    resD._count = reg8;
    // getMiningTimeInf@23587
    resD.miningProgress = 1 - resD._count / resD._maxCountLow || resD._countExtra << 4 && 3840 * getMiningTimeInf(inf);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    resD.lastMining = get_value(st.$State.CURRENT_MODE).0.state.time;
    // resourceSyncServerRegularUpdate@8088
    mgr.resourceSyncServerRegularUpdate(resId);
    if (resD._count != 0) {
      // _syncDynamic@23595
      _syncDynamic(mgr, resD, resId);
      // _setModified@23594
      _setModified(mgr, resId, null);
      return null;
    }
    resD.miningProgress = 0;
    if (prevCount > 0) {
      if (resD._count <= 0) {
        // onDepleted@23607
        onDepleted(mgr, resId);
      }
    }
    // genLoot@23606
    var loot = genLoot(inf);
    // _syncDynamic@23595
    _syncDynamic(mgr, resD, resId);
    // _setModified@23594
    _setModified(mgr, resId, null);
    return loot;
  }

  static function _isAtRange(mgr: st.PlanetResourceManager, resS: other, inf: other, ent: ent.Entity, scale: Float): Bool {
    if (ent == null) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
      }
      ent = get_value(st.$State.CURRENT_MODE).0.me.persona;
    }
    // _rawDistanceSq@23588
    var distSq = _rawDistanceSq(mgr, resS, ent);
    // getActionRange@23590
    var range = getActionRange(inf, scale);
    return false;
  }

  static function _dismantle(mgr: st.PlanetResourceManager, resD: other, resS: other, resId: Int, inf: other): hl.types.ArrayObj {
    // genLoot@23606
    var loot = genLoot(inf);
    if (loot != null) {
      // isEmpty@21686
    }
    if (!isEmpty(loot)) {
      // getPlayer@5073
      var p = mgr.getPlayer();
      if (p.storage == null) {
      } else {
        if (p.storage. == null) {
          p.storage. = p.storage;
        }
      }
      // storeAll@22109
      var row = new haxe.iterators.ArrayIterator@8845(loot);
      while (row.hasNext()) {
        row = row.next();
        // event@6967
        p.event(ObtainResource(row.it, row.count, mgr.planet, resId));
      }
    } else {
      if (inf.id == null) {
      }
      // __add__@21
      // __add__@21
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Resource #" + inf.id + " gives empty loot");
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
      logError("spacecraft", getVersion(), "Resource #" + inf.id + " gives empty loot", false, new dynobj@10325(), null, null);
    }
    var parentId = resS.parentIdPlusOne - 1;
    if (0 <= parentId) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
        var server = get_value(st.$State.CURRENT_MODE).0;
      } else {
        // thrown@23
        throw thrown("Can't access server on client")
      }
      if (mgr.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= parentId) {
      }
      if (mgr.resources.count <= parentId) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + parentId + "; count: " + mgr.resources.count)
      }
      if (mgr.resources.staticChunks.array.length <= reg46 >> 7) {
      }
      if (0 <= reg46 && 127) {
      }
      if (128 <= reg46 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      var parent.s = mgr.resources.staticChunks.array.array[reg46 >> 7].data[reg46 && 127];
      if (mgr.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= reg46) {
      }
      if (mgr.resources.count <= reg46) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + reg46 + "; count: " + mgr.resources.count)
      }
      if (mgr.resources.dynamicChunks.array.length <= reg47 >> 7) {
      }
      if (0 <= reg47 && 127) {
      }
      if (128 <= reg47 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      var parent.d = mgr.resources.dynamicChunks.array.array[reg47 >> 7].data[reg47 && 127];
      parent.d.lastMining = server.state.time;
      // _setModified@23594
      _setModified(mgr, reg47, null);
    }
    // _remove@23596
    _remove(mgr, resId);
    return loot;
  }

  static function hasFlagInf(inf: other, flag: Int): Bool {
    if (inf.props.flags && 1 << flag != 0) {
    }
    return false;
  }

  static function _rawDistanceSq(mgr: st.PlanetResourceManager, resS: other, from: ent.Entity): Float {
    var _this.x = resS.x;
    var _this.y = resS.y;
    var _this.z = resS.z;
    var entPos.x = from.x;
    var entPos.y = from.y;
    var entPos.z = from.z;
    var planet = mgr.planet;
    // get_system@5483
    if (from.<field45>() == planet.get_system()) {
      return entPos.x - _this.x * entPos.x - _this.x + entPos.y - _this.y * entPos.y - _this.y + entPos.z - _this.z * entPos.z - _this.z;
    }
    // get_system@5483
    _this.x = _this.x + planet.get_system().x - from.<field45>().x;
    _this.y = _this.y + planet.get_system().y - from.<field45>().y;
    _this.z = _this.z + planet.get_system().z - from.<field45>().z;
    return entPos.x - _this.x * entPos.x - _this.x + entPos.y - _this.y * entPos.y - _this.y + entPos.z - _this.z * entPos.z - _this.z;
  }

  static function _collect(mgr: st.PlanetResourceManager, resD: other, resS: other, resId: Int, inf: other): hl.types.ArrayObj {
    if (resD._count == 0) {
      return null;
    }
    // decreaseCount@23603
    if (decreaseCount(mgr, resId) == -1) {
      return null;
    }
    // genLootItem@23604
    var loot = genLootItem(mgr, resId, inf, null, null);
    // getPlayer@5073
    var p = mgr.getPlayer();
    if (p.storage == null) {
    } else {
      if (p.storage. == null) {
        p.storage. = p.storage;
      }
    }
    // storeAll@22109
    var row = new haxe.iterators.ArrayIterator@8845(loot);
    while (row.hasNext()) {
      row = row.next();
      // event@6967
      p.event(ObtainResource(row.it, row.count, mgr.planet, resId));
    }
    // isEmpty@21686
    if (isEmpty(loot)) {
      if (inf.id == null) {
      }
      // __add__@21
      // __add__@21
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Resource #" + inf.id + " gives empty loot");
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
      logError("spacecraft", getVersion(), "Resource #" + inf.id + " gives empty loot", false, new dynobj@10325(), null, null);
    }
    resD._count = 0;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      var server = get_value(st.$State.CURRENT_MODE).0;
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    var parentId = resS.parentIdPlusOne - 1;
    if (0 <= parentId) {
      if (mgr.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= parentId) {
      }
      if (mgr.resources.count <= parentId) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + parentId + "; count: " + mgr.resources.count)
      }
      if (mgr.resources.staticChunks.array.length <= reg50 >> 7) {
      }
      if (0 <= reg50 && 127) {
      }
      if (128 <= reg50 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      var parent.s = mgr.resources.staticChunks.array.array[reg50 >> 7].data[reg50 && 127];
      if (mgr.resources == null) {
        // thrown@23
        throw thrown("Accessing null PlanetResources")
      }
      if (0 <= reg50) {
      }
      if (mgr.resources.count <= reg50) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Accessing resource out of bounds " + reg50 + "; count: " + mgr.resources.count)
      }
      if (mgr.resources.dynamicChunks.array.length <= reg51 >> 7) {
      }
      if (0 <= reg51 && 127) {
      }
      if (128 <= reg51 && 127) {
        // thrown@23
        throw thrown("OOB")
      }
      var parent.d = mgr.resources.dynamicChunks.array.array[reg51 >> 7].data[reg51 && 127];
      parent.d.lastMining = server.state.time;
      // _setModified@23594
      _setModified(mgr, reg51, null);
    }
    if (inf.props.flags && 1 << 8 != 0) {
      // _remove@23596
      _remove(mgr, resId);
    } else {
      resD.lastMining = server.state.time;
      // resourceSyncServerRegularUpdate@8088
      mgr.resourceSyncServerRegularUpdate(resId);
      // onDepleted@23607
      onDepleted(mgr, resId);
      // _syncDynamic@23595
      _syncDynamic(mgr, resD, resId);
      // _setModified@23594
      _setModified(mgr, resId, null);
    }
    return loot;
  }

  static function genLootItem(mgr: st.PlanetResourceManager, resId: Int, inf: other, primaryQtyFactor: other, secondaryProbaIncrease: other): hl.types.ArrayObj {
    primaryQtyFactor = if (primaryQtyFactor == null) {
      1;
    } else {
      primaryQtyFactor;
    };
    secondaryProbaIncrease = if (secondaryProbaIncrease == null) {
      0;
    } else {
      secondaryProbaIncrease;
    };
    if (mgr.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= resId) {
    }
    if (mgr.resources.count <= resId) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + resId + "; count: " + mgr.resources.count)
    }
    if (mgr.resources.dynamicChunks.array.length <= reg11 >> 7) {
    }
    if (0 <= reg11 && 127) {
    }
    if (128 <= reg11 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    var resD = mgr.resources.dynamicChunks.array.array[reg11 >> 7].data[reg11 && 127];
    // getPlayer@5073
    var player = mgr.getPlayer();
    var p = inf.generation.secondaryProba + secondaryProbaIncrease;
    var kind = 0;
    if (inf.generation.secondaryMax != null) {
    }
    if (inf.generation.secondaryMax != null) {
      if (inf.generation.secondaryMax > resD.secondaryMined) {
        resD.secondaryMined++;
        resD.secondaryMined = resD.secondaryMined;
        kind = 1;
      }
    }
    var tot = 0;
    while (inf.items.length > 0) {
      reg32++;
      if (inf.items.length <= 0) {
        var i = null;
      }
      i = inf.items.array[0];
      if (i.kind != kind) {
        continue;
      }
      tot = tot + i.proba;
    }
    var v = random() * tot;
    var items = _hx_new();
    while (inf.items.length > 0) {
      reg32++;
      if (inf.items.length <= 0) {
        i = null;
      }
      i = inf.items.array[0];
      if (i.kind != kind) {
        continue;
      }
      v = v - i.proba;
      if (i.item != null) {
        if (i.qtyMin != null) {
          var qmin = i.qtyMin;
        }
        qmin = 1;
        if (i.qtyMax != null) {
          var qmax = i.qtyMax;
        }
        qmax = qmin;
        if (kind == 0) {
          // math_floor@619
          qmin = math_floor(qmax * primaryQtyFactor);
          // math_floor@619
          qmax = math_floor(qmax * primaryQtyFactor);
        }
        // random@386
        var q = qmin + random(qmax - qmin + 1);
        if (q > 0) {
          if (i.item == null) {
          }
          // getCache@17608
          // add@20254
          add(items, getCache(i.item), q);
        }
      }
      // get_loot@1306
      if (get_loot(i) != null) {
        // get_loot@1306
        if (player.currentShip != null) {
        }
        if (player.persona.cinematicSystem != null) {
        }
        // getFromCDB@22085
        var extraItems = getFromCDB(get_loot(i), null, player.persona.currentSystem.sector.inf);
        // append@21683
        append(items, extraItems);
      }
      break;
    }
    // isEmpty@21686
    if (isEmpty(items)) {
      return null;
    }
    return items;
  }

  static function genLoot(inf: other): hl.types.ArrayObj {
    if (inf.props.loot == null) {
      return null;
    }
    var tot = 0;
    while (inf.props.loot.length > 0) {
      reg7++;
      if (inf.props.loot.length <= 0) {
        var it = null;
      }
      it = inf.props.loot.array[0];
      tot = tot + it.proba;
    }
    var v = random() * tot;
    while (inf.props.loot.length > 0) {
      reg7++;
      if (inf.props.loot.length <= 0) {
        it = null;
      }
      it = inf.props.loot.array[0];
      v = v - it.proba;
      var items = _hx_new();
      while (it.items.length > 0) {
        reg8++;
        if (it.items.length <= 0) {
          var i = null;
        }
        i = it.items.array[0];
        if (i.qtyMax == null) {
        }
        // random@386
        if (i.qtyMin != null) {
        }
        var q = 1 + random(i.qtyMax - i.qtyMin + 1);
        if (q == 0) {
          continue;
        }
        if (i.item == null) {
        }
        // getCache@17608
        // add@20254
        add(items, getCache(i.item), q);
      }
      return items;
    }
    return null;
  }

  static function getToolTierFactor(resInf: other, toolTier: Float): Float {
    // getTierStatus@23593
    var status = getTierStatus(resInf, toolTier);
    switch (status.constructorIndex) {
      case 0:
        return 1;
        return $Const.ToolSlowdownLowTier;
        var diff = status.0;
        // math_pow@620
        return math_pow($Const.ToolSpeedupHighTier, diff);
        return 0;
    }
    return 0;
  }

  static function _gatherFluid(mgr: st.PlanetResourceManager, resD: other, inf: other, resId: Int, dt: Float, module: logic.Module, max: Int): Int {
    if (inf.props.geyser != null) {
    }
    if (null == null) {
      return 0;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      var server = get_value(st.$State.CURRENT_MODE).0;
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    var prevCount = resD._count;
    // getAttribute@10723
    // math_floor@619
    var amt = math_floor(module.getAttribute("FluidPumpingSpeed") * dt);
    if (amt > max) {
      amt = max;
    }
    if (amt > resD._count) {
      amt = resD._count;
    }
    if (0 > resD._count - amt) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("count underflow " + resD._count - amt)
    }
    if (reg21 > 255) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("count overflow " + reg21)
    }
    resD._count = reg21;
    resD.lastMining = server.state.time;
    // resourceSyncServerRegularUpdate@8088
    mgr.resourceSyncServerRegularUpdate(resId);
    if (resD._count <= 0) {
      resD._count = 0;
    }
    if (prevCount > 0) {
      if (resD._count == 0) {
        // onDepleted@23607
        onDepleted(mgr, resId);
      }
    }
    // _syncDynamic@23595
    _syncDynamic(mgr, resD, resId);
    // _setModified@23594
    _setModified(mgr, resId, null);
    return amt;
  }

  static function _explode(mgr: st.PlanetResourceManager, resS: other, resD: other, inf: other, resId: Int, damageReceivers: hl.types.ArrayObj): Bool {
    var prevCount = resD._count;
    resD.miningProgress = 0;
    resD._count = 0;
    while (damageReceivers.length > 0) {
      if (damageReceivers.length <= 0) {
        var u = null;
      }
      u = damageReceivers.array[0];
      0++;
      // takeDamage@8958
      takeDamage(u, inf.props.heat.damage, Resource(resId), null, null);
    }
    if (prevCount > 0) {
      // onDepleted@23607
      onDepleted(mgr, resId);
    }
    // _syncDynamic@23595
    _syncDynamic(mgr, resD, resId);
    // _setModified@23594
    _setModified(mgr, resId, null);
    return true;
  }

  static function __constructor__(mgr: st.PlanetResourceProxy, id: st.PlanetResourceManager, _: Int) {
    this.mgr = mgr;
    this.id = id;
    if (mgr.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= id) {
    }
    if (mgr.resources.count <= id) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + id + "; count: " + mgr.resources.count)
    }
    if (mgr.resources.staticChunks.array.length <= reg3 >> 7) {
    }
    if (0 <= reg3 && 127) {
    }
    if (128 <= reg3 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    this.s = mgr.resources.staticChunks.array.array[reg3 >> 7].data[reg3 && 127];
    if (mgr.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= reg3) {
    }
    if (mgr.resources.count <= reg3) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + reg3 + "; count: " + mgr.resources.count)
    }
    if (mgr.resources.dynamicChunks.array.length <= reg9 >> 7) {
    }
    if (0 <= reg9 && 127) {
    }
    if (128 <= reg9 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    this.d = mgr.resources.dynamicChunks.array.array[reg9 >> 7].data[reg9 && 127];
  }

  static function _serverRegularUpdate(mgr: st.PlanetResourceManager, resD: other, resId: Int) {
    if (resD.miningProgress != 0) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      } else {
        // thrown@23
        throw thrown("Can't access server on client")
      }
    }
    if (false) {
      resD.miningProgress = 0;
      // _syncDynamic@23595
      _syncDynamic(mgr, resD, resId);
      // _setModified@23594
      _setModified(mgr, resId, null);
    }
    // _updateRegenerationOverTime@23609
    _updateRegenerationOverTime(mgr, resD, resId);
  }

  static function onDepleted(mgr: st.PlanetResourceManager, resId: Int) {
    if (mgr.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= resId) {
    }
    if (mgr.resources.count <= resId) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + resId + "; count: " + mgr.resources.count)
    }
    if (mgr.resources.staticChunks.array.length <= reg7 >> 7) {
    }
    if (0 <= reg7 && 127) {
    }
    if (128 <= reg7 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    var res.s = mgr.resources.staticChunks.array.array[reg7 >> 7].data[reg7 && 127];
    if (mgr.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= reg7) {
    }
    if (mgr.resources.count <= reg7) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + reg7 + "; count: " + mgr.resources.count)
    }
    if (mgr.resources.dynamicChunks.array.length <= reg8 >> 7) {
    }
    if (0 <= reg8 && 127) {
    }
    if (128 <= reg8 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    var res.d = mgr.resources.dynamicChunks.array.array[reg8 >> 7].data[reg8 && 127];
    if (mgr.resourceInfs.length <= res.s.guidIndex) {
    }
    // getMainResource@22209
    // getSunLightAtPosition@7227
    // updateAntiStarvationForKind@8085
    mgr.updateAntiStarvationForKind(getMainResource(mgr.resourceInfs.array[res.s.guidIndex].id), false);
    // getPlayer@5073
    var player = mgr.getPlayer();
    // pushLastMinedResource@6983
    player.pushLastMinedResource(mgr.planet, reg8);
  }

  static function _adminForceDeplete(mgr: st.PlanetResourceManager, resD: other, resId: Int): Bool {
    if (mgr.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= resId) {
    }
    if (mgr.resources.count <= resId) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + resId + "; count: " + mgr.resources.count)
    }
    if (mgr.resources.staticChunks.array.length <= reg8 >> 7) {
    }
    if (0 <= reg8 && 127) {
    }
    if (128 <= reg8 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    if (mgr.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= reg8) {
    }
    if (mgr.resources.count <= reg8) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + reg8 + "; count: " + mgr.resources.count)
    }
    if (mgr.resources.dynamicChunks.array.length <= reg9 >> 7) {
    }
    if (0 <= reg9 && 127) {
    }
    if (128 <= reg9 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    if (mgr.resourceInfs.length <= mgr.resources.staticChunks.array.array[reg8 >> 7].data[reg8 && 127].guidIndex) {
    }
    if (mgr.resourceInfs.array[mgr.resources.staticChunks.array.array[reg8 >> 7].data[reg8 && 127].guidIndex].id == "BaliseInstance") {
    } else {
      if (mgr.resourceInfs.length <= mgr.resources.staticChunks.array.array[reg8 >> 7].data[reg8 && 127].guidIndex) {
      }
      if (mgr.resourceInfs.array[mgr.resources.staticChunks.array.array[reg8 >> 7].data[reg8 && 127].guidIndex].type != 3) {
        if (mgr.resourceInfs.length <= mgr.resources.staticChunks.array.array[reg8 >> 7].data[reg8 && 127].guidIndex) {
        }
      }
      if (mgr.resourceInfs.array[mgr.resources.staticChunks.array.array[reg8 >> 7].data[reg8 && 127].guidIndex].type == 6) {
      } else {
        if (mgr.resourceInfs.length <= mgr.resources.staticChunks.array.array[reg8 >> 7].data[reg8 && 127].guidIndex) {
        }
        if (mgr.resourceInfs.array[mgr.resources.staticChunks.array.array[reg8 >> 7].data[reg8 && 127].guidIndex].type == 1) {
        }
      }
    }
    if (true) {
      // _getCount@23586
      if (_getCount(mgr, reg9, mgr.resources.dynamicChunks.array.array[reg9 >> 7].data[reg9 && 127], null) > 0) {
        resD._count = 0;
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
        } else {
          // thrown@23
          throw thrown("Can't access server on client")
        }
        resD.lastMining = get_value(st.$State.CURRENT_MODE).0.state.time;
        resD.miningProgress = 0;
        // resourceSyncServerRegularUpdate@8088
        mgr.resourceSyncServerRegularUpdate(reg9);
        // _syncDynamic@23595
        _syncDynamic(mgr, resD, reg9);
        // _setModified@23594
        _setModified(mgr, reg9, null);
        return true;
      }
    }
    return false;
  }

  static function getActionRange(resInf: other, scale: other): Float {
    scale = if (scale == null) {
      1;
    } else {
      scale;
    };
    if (resInf.props.rangeScale != null) {
      scale = scale * resInf.props.rangeScale;
    }
    var range = $Const.ShipGatherDistance * scale;
    return range;
  }

  function get_kind(): <none> {
    if (this.mgr.resourceInfs.length <= this.s.guidIndex) {
    }
    return this.mgr.resourceInfs.array[this.s.guidIndex].id;
  }

  function get_inf(): other {
    if (this.mgr.resourceInfs.length <= this.s.guidIndex) {
    }
    return this.mgr.resourceInfs.array[this.s.guidIndex];
  }

  function get_locateTimeout(): Float {
    return this.d.locateTimeout;
  }

  function get_position(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.s.x, this.s.y, this.s.z);
  }

  function get_maxCount(): Int {
    return this.d._maxCountLow || this.d._countExtra << 4 && 3840;
  }

  function get_lastMining(): Int {
    return this.d.lastMining;
  }

  function get_asteroidIndex(): Int {
    // check@14
    if (ent.$Asteroid.check(this.mgr.planet)) {
    }
    if (null != null) {
      return this.s.asteroidIndex;
    }
    return -1;
  }

  function get_miningProgress(): Float {
    return this.d.miningProgress;
  }

  function get_parentId(): Int {
    return this.s.parentIdPlusOne - 1;
  }

  function get_hasParent(): Bool {
    if (this.s.parentIdPlusOne - 1 != -1) {
    }
    return false;
  }

  function isNull(): Bool {
    if (this.s.x == 0) {
    }
    return false;
  }

  function makeNull() {
    // resetSlot@11229
    this.mgr.resources.resetSlot(this.id);
  }

  function getCount(_: st.Player): Int {
    // _getCount@23586
    return _getCount(this.mgr, this.id, this.d, forPlayer);
  }

  function hasFlag(_: Int): Bool {
    if (this.mgr.resourceInfs.length <= this.s.guidIndex) {
    }
    // hasFlagInf@23592
    return hasFlagInf(this.mgr.resourceInfs.array[this.s.guidIndex], flag);
  }

  function hasLoot(_: st.Player): Bool {
    if (this.mgr.resourceInfs.length <= this.s.guidIndex) {
    }
    if (this.mgr.resourceInfs.array[this.s.guidIndex].id == "BaliseInstance") {
    } else {
      if (this.mgr.resourceInfs.length <= this.s.guidIndex) {
      }
      if (this.mgr.resourceInfs.array[this.s.guidIndex].type != 3) {
        if (this.mgr.resourceInfs.length <= this.s.guidIndex) {
        }
      }
      if (this.mgr.resourceInfs.array[this.s.guidIndex].type == 6) {
      } else {
        if (this.mgr.resourceInfs.length <= this.s.guidIndex) {
        }
        if (this.mgr.resourceInfs.array[this.s.guidIndex].type == 1) {
        }
      }
    }
    if (true) {
      // _getCount@23586
    }
    if (_getCount(this.mgr, this.id, this.d, forPlayer) > 0) {
    }
    return false;
  }

  function canRegen(): Bool {
    if (this.mgr.resourceInfs.length <= this.s.guidIndex) {
    }
    if (this.mgr.resourceInfs.array[this.s.guidIndex].id == "BaliseInstance") {
    } else {
      if (this.mgr.resourceInfs.length <= this.s.guidIndex) {
      }
      if (this.mgr.resourceInfs.array[this.s.guidIndex].type != 3) {
        if (this.mgr.resourceInfs.length <= this.s.guidIndex) {
        }
      }
      if (this.mgr.resourceInfs.array[this.s.guidIndex].type == 6) {
      } else {
        if (this.mgr.resourceInfs.length <= this.s.guidIndex) {
        }
        if (this.mgr.resourceInfs.array[this.s.guidIndex].type == 1) {
        }
      }
    }
    if (true) {
      if (this.d._maxCountLow || this.d._countExtra << 4 && 3840 > 0) {
      }
      return false;
    }
    return false;
  }

  function countMeansLoot(): Bool {
    if (this.mgr.resourceInfs.length <= this.s.guidIndex) {
    }
    if (this.mgr.resourceInfs.array[this.s.guidIndex].id == "BaliseInstance") {
      return false;
    }
    if (this.mgr.resourceInfs.length <= this.s.guidIndex) {
    }
    if (this.mgr.resourceInfs.array[this.s.guidIndex].type != 3) {
      if (this.mgr.resourceInfs.length <= this.s.guidIndex) {
      }
    }
    if (this.mgr.resourceInfs.array[this.s.guidIndex].type == 6) {
      return false;
    }
    if (this.mgr.resourceInfs.length <= this.s.guidIndex) {
    }
    if (this.mgr.resourceInfs.array[this.s.guidIndex].type == 1) {
      return false;
    }
    return true;
  }

  function getMiningTime(): Float {
    if (this.mgr.resourceInfs.length <= this.s.guidIndex) {
    }
    // getMiningTimeInf@23587
    return getMiningTimeInf(this.mgr.resourceInfs.array[this.s.guidIndex]);
  }

  function rawDistanceSq(_: ent.Entity): Float {
    // _rawDistanceSq@23588
    return _rawDistanceSq(this.mgr, this.s, from);
  }

  function isAtRange(scale: ent.MovingObject, _: Float): Bool {
    if (this.mgr.resourceInfs.length <= this.s.guidIndex) {
    }
    // _isAtRange@23589
    return _isAtRange(this.mgr, this.s, this.mgr.resourceInfs.array[this.s.guidIndex], ent, scale);
  }

  function isDeposit(): Bool {
    if (this.mgr.resourceInfs.length <= this.s.guidIndex) {
    }
    if (this.mgr.resourceInfs.array[this.s.guidIndex].type != 3) {
      if (this.mgr.resourceInfs.length <= this.s.guidIndex) {
      }
    }
    if (this.mgr.resourceInfs.array[this.s.guidIndex].type != 6) {
    }
    return true;
  }

  function getDepositItem(): st.ItemBase {
    if (this.mgr.resourceInfs.length <= this.s.guidIndex) {
    }
    if (this.mgr.resourceInfs.array[this.s.guidIndex].type != 3) {
      if (this.mgr.resourceInfs.length <= this.s.guidIndex) {
      }
      if (this.mgr.resourceInfs.array[this.s.guidIndex].type != 6) {
        // string@388
        // __add__@21
        // thrown@23
        throw thrown(string(this) + " is not a deposit")
      }
    }
    if (this.mgr.resourceInfs.length <= this.s.guidIndex) {
    }
    if (this.mgr.resourceInfs.array[this.s.guidIndex].props.depositItem == null) {
    } else {
      // getCache@17608
    }
    return getCache(this.mgr.resourceInfs.array[this.s.guidIndex].props.depositItem);
  }

  function getExtractor(): ent.b.Extractor {
    // _getExtractor@23591
    return _getExtractor(this.mgr, this.id);
  }

  function getAsteroid(): ent.Asteroid {
    var planet = this.mgr.planet;
    // check@14
    if (ent.$Asteroid.check(planet)) {
    }
    return null;
  }

  function getSubAsteroid(): ent.SubAsteroid {
    // check@14
    var asteroid = if (ent.$Asteroid.check(this.mgr.planet)) {
      this.mgr.planet;
    } else {
      null;
    };
    if (asteroid == null) {
      return null;
    }
    // getSubAsteroid@22578
    return asteroid.getSubAsteroid(this.s.asteroidIndex);
  }

  function getType(): Int {
    if (this.mgr.resourceInfs.length <= this.s.guidIndex) {
    }
    return this.mgr.resourceInfs.array[this.s.guidIndex].type;
  }

  function isType(_: Int): Bool {
    if (this.mgr.resourceInfs.length <= this.s.guidIndex) {
    }
    if (this.mgr.resourceInfs.array[this.s.guidIndex].type == t) {
    }
    return false;
  }

  function setModified(_: other) {
    withStatic = if (withStatic == null) {
      false;
    } else {
      withStatic;
    };
    // _setModified@23594
    _setModified(this.mgr, this.id, withStatic);
  }

  function syncDynamic() {
    // _syncDynamic@23595
    _syncDynamic(this.mgr, this.d, this.id);
  }

  function refreshLocated() {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    var now = get_value(st.$State.CURRENT_MODE).0.state.time;
    this.d.locateTimeout = now + $Const.ResourceLocateTimeout;
    // _setModified@23594
    _setModified(this.mgr, this.id, false);
  }

  function remove() {
    // _remove@23596
    _remove(this.mgr, this.id);
  }

  function explode(_: hl.types.ArrayObj): Bool {
    if (this.mgr.resourceInfs.length <= this.s.guidIndex) {
    }
    // _explode@23597
    return _explode(this.mgr, this.s, this.d, this.mgr.resourceInfs.array[this.s.guidIndex], this.id, damageReceivers);
  }

  function gatherFluid(module: Float, max: logic.Module, _: Int): Int {
    if (this.mgr.resourceInfs.length <= this.s.guidIndex) {
    }
    // _gatherFluid@23598
    return _gatherFluid(this.mgr, this.d, this.mgr.resourceInfs.array[this.s.guidIndex], this.id, dt, module, max);
  }

  function collect(): hl.types.ArrayObj {
    if (this.mgr.resourceInfs.length <= this.s.guidIndex) {
    }
    // _collect@23599
    return _collect(this.mgr, this.d, this.s, this.id, this.mgr.resourceInfs.array[this.s.guidIndex]);
  }

  function allowDismantle(_: st.Player): Bool {
    if (this.mgr.resourceInfs.length <= this.s.guidIndex) {
    }
    if (this.mgr.resourceInfs.array[this.s.guidIndex].type != 7) {
      return false;
    }
    // hasToolThatCanDismantleShipWrecks@10141
    return player.persona.hasToolThatCanDismantleShipWrecks();
  }

  function dismantle(): hl.types.ArrayObj {
    if (this.mgr.resourceInfs.length <= this.s.guidIndex) {
    }
    // _dismantle@23600
    return _dismantle(this.mgr, this.d, this.s, this.id, this.mgr.resourceInfs.array[this.s.guidIndex]);
  }

  function mining(module: Float, _: logic.Module): hl.types.ArrayObj {
    if (this.mgr.resourceInfs.length <= this.s.guidIndex) {
    }
    // _mining@23573
    return _mining(this, this.mgr, this.d, this.mgr.resourceInfs.array[this.s.guidIndex], this.id, dt, module);
  }

  function _mining(resD: st.PlanetResourceManager, inf: other, resId: other, dt: Int, module: Float, _: logic.Module): hl.types.ArrayObj {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      var server = get_value(st.$State.CURRENT_MODE).0;
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    // getMiningSpeed@23601
    resD.miningProgress = resD.miningProgress + getMiningSpeed(inf, module) * dt;
    resD.lastMining = server.state.time;
    // resourceSyncServerRegularUpdate@8088
    mgr.resourceSyncServerRegularUpdate(resId);
    var result = null;
    // getMiningTimeInf@23587
    resD.miningProgress = 0;
    var prevCount = resD._count;
    // decreaseCount@23603
    var afterCount = decreaseCount(mgr, resId);
    if (afterCount != -1) {
      // getAttribute@10723
      var primaryFactor = 1 + module.getAttribute("MiningOutputIncrease") / 100;
      // getAttribute@10723
      var secondaryProbaIncrease = module.getAttribute("MiningSecondaryChanceIncrease") / 100;
      // genLootItem@23604
      result = genLootItem(mgr, resId, inf, primaryFactor, secondaryProbaIncrease);
      if (afterCount == 0) {
        // getAttribute@10723
        // genLootItem@23604
        var extraItems = genLootItem(mgr, resId, inf, reg26, reg29);
        if (extraItems != null) {
          if (result == null) {
            result = _hx_new();
          }
          // append@21683
          append(result, extraItems);
        }
      }
    }
    if (prevCount > 0) {
      if (resD._count == 0) {
        // onDepleted@23607
        onDepleted(mgr, resId);
      }
    }
    // _syncDynamic@23595
    _syncDynamic(mgr, resD, resId);
    // _setModified@23594
    _setModified(mgr, resId, null);
    return result;
  }

  function shellBomb(): hl.types.ArrayObj {
    if (this.mgr.resourceInfs.length <= this.s.guidIndex) {
    }
    // _shellBomb@23605
    return _shellBomb(this.mgr, this.d, this.mgr.resourceInfs.array[this.s.guidIndex], this.id);
  }

  function hasServerRegularUpdate(): Bool {
    if (this.d.miningProgress == 0) {
      if (this.d._count == 0) {
        if (this.d._maxCountLow || this.d._countExtra << 4 && 3840 != 0) {
        }
      }
      if (false) {
        if (this.mgr.resourceInfs.length <= this.s.guidIndex) {
        }
      }
      if (this.mgr.resourceInfs.array[this.s.guidIndex].id != "ShipWreck_Core") {
      }
      return false;
    }
    return true;
  }

  function serverRegularUpdate() {
    // _serverRegularUpdate@23608
    _serverRegularUpdate(this.mgr, this.d, this.id);
  }

  function adminForceDeplete(): Bool {
    // _adminForceDeplete@23611
    return _adminForceDeplete(this.mgr, this.d, this.id);
  }

  function regenerate() {
    if (this.mgr.resourceInfs.length <= this.s.guidIndex) {
    }
    // _regenerate@23612
    _regenerate(this.mgr.resourceInfs.array[this.s.guidIndex], this.d, this.s);
  }
}

static function <none>(res: other, _: st.PlanetResourceProxy) {
  if (reg1.s.parentIdPlusOne - 1 == res.0) {
    // push@302
  }
}

static function <none>(p: Float): Float {
  return p;
}

