// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class logic.$Loot>

static function <none>(_: other): other {
  // alloc_array@333
  // <none>@334
  var candidates = <none>(alloc_array([missing expr], 0));
  while (reg0.3.length > 0) {
    if (reg0.3.length <= 0) {
      var candidate = null;
    }
    candidate = reg0.3.array[0];
    0++;
    if (candidate.lootLevel != null) {
      if (candidate.lootLevel <= reg0.1) {
        if (candidate.lootLevel != null) {
          if (candidate.lootLevel <= reg0.2) {
            // isItemMatchingAnyType@22088
            if (isItemMatchingAnyType(candidate, reg0.0)) {
              // contains@73
              if (!reg0.5.contains(candidate.id)) {
                // push@64
              }
            }
          }
        }
      }
    }
  }
  if (candidates.length == 0) {
    return null;
  }
  reg0.4.seed = 36969 * reg0.4.seed && 65535 + reg0.4.seed >> 16;
  reg0.4.seed2 = 18000 * reg0.4.seed2 && 65535 + reg0.4.seed2 >> 16;
  var ri = reg0.4.seed << 16 + reg0.4.seed2 && 1073741823 % candidates.length;
  if (candidates.length <= ri) {
  }
  return candidates.array[ri];
}

static function <none>(item: other, _: other): Bool {
  if (reg1.lootLevel != null) {
    if (reg1.lootLevel > item.0) {
      return false;
    }
  }
  if (item.1) {
    return true;
  }
  while (item.2.length > 0) {
    reg5++;
    if (item.2.length <= 0) {
    }
    // get_item@1141
    if (get_item(item.2.array[0]) == reg1) {
      break;
    }
  }
  var foundSelf = if (item.2.array[0] != null) {
    true;
  } else {
    false;
  };
  if (foundSelf) {
    return true;
  }
  var itemLootMaterial = if (reg1.props != null) {
    reg1.props.lootMaterial;
  } else {
    null;
  };
  if (itemLootMaterial != null) {
  }
  if (itemLootMaterial.length == 0) {
    return true;
  }
  var missing = null;
  while (itemLootMaterial.length > 0) {
    reg5++;
    if (itemLootMaterial.length <= 0) {
    }
    while (item.2.length > 0) {
      reg10++;
      if (item.2.length <= 0) {
      }
      // get_item@1141
      // get_item@1576
      if (get_item(item.2.array[0]) == get_item(itemLootMaterial.array[0])) {
        break;
      }
    }
    if (item.2.array[0] == null) {
      missing = itemLootMaterial.array[0];
      break;
    }
  }
  if (missing == null) {
  }
  return false;
}

static function <none>(_: other): other {
  // pickRandomPatch@22096
  return pickRandomPatch(reg0.3, reg0.4, reg0.2, reg0.0, reg0.1);
}

static function <none>(levelMin: hxd.Rand, levelMax: Int, _: Int): other {
  // alloc_array@333
  // <none>@334
  var candidates = <none>(alloc_array([missing expr], 0));
  while ($Data.craft.all.length > 0) {
    reg13++;
    if ($Data.craft.all.length <= 0) {
      var candidate = null;
    }
    candidate = $Data.craft.all.array[0];
    if (candidate.lootLevel != null) {
      if (levelMax <= candidate.lootLevel) {
        if (candidate.lootLevel != null) {
          if (candidate.lootLevel <= reg2) {
            if (candidate.unlockType == 2) {
              // push@64
            }
          }
        }
      }
    }
  }
  if (candidates.length == 0) {
    return null;
  }
  levelMin.seed = 36969 * levelMin.seed && 65535 + levelMin.seed >> 16;
  levelMin.seed2 = 18000 * levelMin.seed2 && 65535 + levelMin.seed2 >> 16;
  var ri = levelMin.seed << 16 + levelMin.seed2 && 1073741823 % candidates.length;
  var craftInf = if (candidates.length <= ri) {
    null;
  } else {
    candidates.array[ri];
  };
  return {item: new st.ItemBlueprint@14728([missing expr]), itl: $Const.Loot_Primary_ItemTypeLevel_Blueprint, lootLevel: craftInf.lootLevel};
}

static function <none>(levelMin: other, levelMax: Int, _: Int): other {
  // alloc_array@333
  // <none>@334
  var candidates = <none>(alloc_array([missing expr], 0));
  while (levelMin.0.length > 0) {
    if (levelMin.0.length <= 0) {
      var candidate = null;
    }
    candidate = levelMin.0.array[0];
    0++;
    if (candidate.lootLevel != null) {
      if (levelMax <= candidate.lootLevel) {
        if (candidate.lootLevel != null) {
          if (candidate.lootLevel <= reg2) {
            // get_type@1433
            // isTypeMatching@14417
            if (isTypeMatching(get_type(candidate), levelMin.2)) {
              // push@64
            }
          }
        }
      }
    }
  }
  if (candidates.length == 0) {
    return null;
  }
  levelMin.1.seed = 36969 * levelMin.1.seed && 65535 + levelMin.1.seed >> 16;
  levelMin.1.seed2 = 18000 * levelMin.1.seed2 && 65535 + levelMin.1.seed2 >> 16;
  var ri = levelMin.1.seed << 16 + levelMin.1.seed2 && 1073741823 % candidates.length;
  var itemInf = if (candidates.length <= ri) {
    null;
  } else {
    candidates.array[ri];
  };
  if (itemInf.id == null) {
  } else {
    // getCache@17608
  }
  // create@10533
  // resolve@501
  return {item: create(getCache(itemInf.id), null, null), itl: resolve(levelMin.3), lootLevel: itemInf.lootLevel};
}

