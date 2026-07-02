// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.utils.CraftUtils {
  static var ECOST: haxe.ds.Int64Map;
  static var SMELT_CACHE: haxe.ds.StringMap;

  static function getDismantleResult(data: other): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    while ($Data.craft.all.length > 0) {
      reg11++;
      if ($Data.craft.all.length <= 0) {
        var craft = null;
      }
      craft = $Data.craft.all.array[0];
      if (craft.category == "Craft_Dismantle") {
        if (craft.inputs.length > 0) {
          if (craft.inputs.length <= 0) {
          }
          if (craft.inputs.array[0].item == data.id) {
            // push@64
          }
        }
      }
    }
    var dismantleItems = <none>(alloc_array([missing expr], 0));
    var tot = 0;
    while (dismantleItems.length > 0) {
      if (dismantleItems.length <= 0) {
        craft = null;
      }
      craft = dismantleItems.array[0];
      0++;
      tot = tot + craft.props.proba;
    }
    var v = random() * tot;
    var result = _hx_new();
    while (dismantleItems.length > 0) {
      if (dismantleItems.length <= 0) {
        craft = null;
      }
      craft = dismantleItems.array[0];
      0++;
      v = v - craft.props.proba;
      while (craft.outputs.length > 0) {
        reg12++;
        if (craft.outputs.length <= 0) {
          var i = null;
        }
        i = craft.outputs.array[0];
        if (i.max != null) {
          var max = i.max;
        }
        max = i.qty;
        // random@386
        var q = i.qty + random(max - i.qty + 1);
        if (q == 0) {
          continue;
        }
        if (i.item == null) {
        }
        // getCache@17608
        // add@20254
        add(result, getCache(i.item), q);
      }
      break;
    }
    return result;
  }

  static function getCost(craft: other, workshop: ent.Element): Float {
    // isOfType@387
    if (!isOfType(workshop.parentState.<field93>(), ent.b.$Station)) {
      return 0;
    }
    if (craft.props != null) {
      if (craft.props.manualCost != null) {
        return craft.props.manualCost;
      }
    }
    // getCraftValue@20627
    var priceRatioAtZero = getCraftValue("PriceRatioAtZero", craft.where);
    // getCraftValue@20627
    var minPriceRatio = getCraftValue("MinPriceRatio", craft.where);
    // getCraftValue@20627
    var priceRatioHalfLife = getCraftValue("PriceRatioHalfLife", craft.where);
    if (priceRatioAtZero != null) {
      if (minPriceRatio != null) {
      }
    }
    if (priceRatioHalfLife == null) {
      return 0;
    }
    var sumOutputPrice = 0;
    var amnt = 0;
    while (craft.outputs.length > 0) {
      reg18++;
      if (craft.outputs.length <= 0) {
        var k = null;
      }
      k = craft.outputs.array[0];
      // get@532
      var it = $Data.item.byId.get(k.item);
      if (k.qty != null) {
        if (k.qty > 0) {
          var qty = k.qty;
        }
      }
      qty = 1;
      sumOutputPrice = sumOutputPrice + qty * it.price;
      amnt = amnt + qty;
    }
    var averageOutputPrice = sumOutputPrice / amnt;
    var cost = priceRatioAtZero - minPriceRatio / averageOutputPrice / priceRatioHalfLife + 1 + minPriceRatio * sumOutputPrice;
    // math_round@16697
    return math_round(cost * 100) / 100;
  }

  static function _getEnergyCost(craft: other): Float {
    if (craft == null) {
      return 0;
    }
    if (craft.props != null) {
      if (craft.props.autoPowerCost != null) {
        return craft.props.autoPowerCost;
      }
    }
    // getCraftValue@20627
    var powerBaseCost = getCraftValue("PowerBaseCost", craft.where);
    // getCraftValue@20627
    var powerOutStorageCost = getCraftValue("PowerOutStorageCost", craft.where);
    // getCraftValue@20627
    var powerInStorageCost = getCraftValue("PowerInStorageCost", craft.where);
    // getCraftValue@20627
    var powerOutQtyCost = getCraftValue("PowerOutQtyCost", craft.where);
    // getCraftValue@20627
    var powerInQtyCost = getCraftValue("PowerInQtyCost", craft.where);
    var inputWeight = 0;
    while (craft.inputs.length > 0) {
      reg13++;
      if (craft.inputs.length <= 0) {
        var k = null;
      }
      k = craft.inputs.array[0];
      // get@532
      var it = $Data.item.byId.get(k.item);
      if (k.qty > 0) {
      }
      inputWeight = inputWeight + it.storage * 1;
    }
    var outputWeight = 0;
    while (craft.outputs.length > 0) {
      reg13++;
      if (craft.outputs.length <= 0) {
        k = null;
      }
      k = craft.outputs.array[0];
      // get@532
      it = $Data.item.byId.get(k.item);
      if (k.qty != null) {
        if (k.qty > 0) {
        }
      }
      outputWeight = outputWeight + it.storage * 1;
    }
    var inputQty = 0;
    while (craft.inputs.length > 0) {
      reg13++;
      if (craft.inputs.length <= 0) {
        k = null;
      }
      k = craft.inputs.array[0];
      if (k.qty > 0) {
      }
      inputQty = inputQty + 1;
    }
    var outputQty = 0;
    while (craft.outputs.length > 0) {
      reg13++;
      if (craft.outputs.length <= 0) {
        k = null;
      }
      k = craft.outputs.array[0];
      if (k.qty != null) {
        if (k.qty > 0) {
        }
      }
      outputQty = outputQty + 1;
    }
    return powerBaseCost + powerOutStorageCost * outputWeight + powerInStorageCost * inputWeight + powerOutQtyCost * outputQty + powerInQtyCost * inputQty;
  }

  static function getCraftValue(id: <none>, w: <none>): other {
    // get@532
    while ($Data.craftValues.byId.get(id).values.length > 0) {
      reg10++;
      if ($Data.craftValues.byId.get(id).values.length <= 0) {
        var c = null;
      }
      c = $Data.craftValues.byId.get(id).values.array[0];
      if (c.craftKind == w) {
        return c.value;
      }
    }
    return null;
  }

  static function getAllWorkshopCrafts(where: <none>): hl.types.ArrayObj {
    var result = new hl.types.ArrayObj@45();
    while ($Data.craft.all.length > 0) {
      reg8++;
      if ($Data.craft.all.length <= 0) {
        var c = null;
      }
      c = $Data.craft.all.array[0];
      if (c.where == where) {
        // push@64
      }
    }
    return result;
  }

  static function getMissingItems(craftKind: <none>, storage: other): hl.types.ArrayObj {
    // get@532
    var craftInf = $Data.craft.byId.get(craftKind);
    // getInputItems@20634
    var inputItems = getInputItems(craftInf);
    var result = _hx_new();
    var i = new haxe.iterators.ArrayIterator@8845(inputItems);
    while (i.hasNext()) {
      i = i.next();
      var current = storage.consumableCount(i.it);
      if (i.count > current) {
        // add@20254
        add(result, i.it, i.count - current);
      }
    }
    return result;
  }

  static function isItemInRecipe(kind: <none>, craft: other): Bool {
    while (craft.inputs.length > 0) {
      reg4++;
      if (craft.inputs.length <= 0) {
        var i = null;
      }
      i = craft.inputs.array[0];
      if (i.item == kind) {
        return true;
      }
    }
    while (craft.outputs.length > 0) {
      reg4++;
      if (craft.outputs.length <= 0) {
        var o = null;
      }
      o = craft.outputs.array[0];
      if (o.item == kind) {
        return true;
      }
    }
    return false;
  }

  static function getEnergyCost(craft: other): Float {
    // get@595
    var v = lib.utils.$CraftUtils.ECOST.get(craft);
    if (v == null) {
      // get@1734
      // _getEnergyCost@20632
      v = _getEnergyCost(get(craft));
      // set@594
      lib.utils.$CraftUtils.ECOST.set(craft, v);
    }
    return v;
  }

  static function getAutoTime(craft: other): Float {
    if (craft == null) {
      return 0;
    }
    if (craft.props.autoTime != null) {
      return craft.props.autoTime;
    }
    // get_where@1743
    if (get_where(craft).props.autoCraftTime != null) {
    }
    if (craft.props.craftTimeFactor != null) {
    }
    return 0 * 1;
  }

  static function getOutputItems(craft: other): hl.types.ArrayObj {
    var result = _hx_new();
    while (craft.outputs.length > 0) {
      reg5++;
      if (craft.outputs.length <= 0) {
        var o = null;
      }
      o = craft.outputs.array[0];
      if (o.item == null) {
      }
      // getCache@17608
      if (o.qty != null) {
      }
      // add@20254
      add(result, getCache(o.item), 1);
    }
    return result;
  }

  static function getCraftableAmount(craftKind: <none>, storage: other): Int {
    // get@532
    var craftInf = $Data.craft.byId.get(craftKind);
    // getInputItems@20634
    var inputItems = getInputItems(craftInf);
    var minCraftable = 2147483647;
    var i = new haxe.iterators.ArrayIterator@8845(inputItems);
    while (i.hasNext()) {
      i = i.next();
      var current = storage.consumableCount(i.it);
      // math_floor@619
      var craftable = math_floor(current / i.count);
      if (minCraftable > craftable) {
        minCraftable = craftable;
      }
    }
    return minCraftable;
  }

  static function getRecipe(kind: <none>, input: other, filter: Function): other {
    if (input == null) {
    }
    while ($Data.craft.all.length > 0) {
      reg9++;
      if ($Data.craft.all.length <= 0) {
        var c = null;
      }
      c = $Data.craft.all.array[0];
      if (filter != null) {
        if (!filter(c)) {
          continue;
        }
      }
      if (false) {
        while (c.inputs.length > 0) {
          reg10++;
          if (c.inputs.length <= 0) {
            var o = null;
          }
          o = c.inputs.array[0];
          if (o.item == kind) {
            return c;
          }
        }
        break;
      }
      while (c.outputs.length > 0) {
        reg10++;
        if (c.outputs.length <= 0) {
          o = null;
        }
        o = c.outputs.array[0];
        if (o.item == kind) {
          return c;
        }
      }
    }
    return null;
  }

  static function getInputItems(craft: other): hl.types.ArrayObj {
    var result = _hx_new();
    while (craft.inputs.length > 0) {
      reg5++;
      if (craft.inputs.length <= 0) {
        var i = null;
      }
      i = craft.inputs.array[0];
      if (i.item == null) {
      }
      // getCache@17608
      if (i.qty != null) {
      }
      // add@20254
      add(result, getCache(i.item), 1);
    }
    return result;
  }

  static function onCdbReload() {
    lib.utils.$CraftUtils.SMELT_CACHE = null;
  }

  static function getOnBoardTime(craft: other): Float {
    // getManualTime@20628
    return getManualTime(craft) * $Const.ShipOnBoardSmelterTimeFactor;
  }

  static function getSmeltingRecipe(kind: <none>): other {
    if (lib.utils.$CraftUtils.SMELT_CACHE == null) {
      lib.utils.$CraftUtils.SMELT_CACHE = new haxe.ds.StringMap@137();
      while ($Data.craft.all.length > 0) {
        reg9++;
        if ($Data.craft.all.length <= 0) {
          var c = null;
        }
        c = $Data.craft.all.array[0];
        if (c.inputs.length == 1) {
          if (c.where == "Workshop_Smelter") {
            if (c.inputs.length <= 0) {
            }
            var iid = c.inputs.array[0].item;
            // exists@534
            if (!lib.utils.$CraftUtils.SMELT_CACHE.exists(iid)) {
              // set@533
              lib.utils.$CraftUtils.SMELT_CACHE.set(iid, c);
            }
          }
        }
      }
    }
    // get@532
    return lib.utils.$CraftUtils.SMELT_CACHE.get(kind);
  }

  static function checkCraft(p: st.Player, kind: <none>, el: ent.Element, st: other): other {
    if (kind != null) {
      // isKnownCraft@11381
    }
    if (!p.progress.isKnownCraft(kind, null)) {
      var inf = if (kind == null) {
        null;
      } else {
        // get@532
        $Data.craft.byId.get(kind);
      };
      if (inf != null) {
      }
      if (inf.where != "Workshop_Science") {
        return InvalidAction("Workshop", "InvalidRecipe", null);
      }
    }
    // get@532
    var craftInf = $Data.craft.byId.get(kind);
    if (craftInf == null) {
      return InvalidAction("GenericMessage", "OperationFailed", null);
    }
    if (st == null) {
      if (p.storage == null) {
      } else {
        if (p.storage. == null) {
          p.storage. = p.storage;
        }
      }
      st = p.storage;
    }
    while (craftInf.inputs.length > 0) {
      reg19++;
      if (craftInf.inputs.length <= 0) {
        var ip = null;
      }
      ip = craftInf.inputs.array[0];
      // get_item@1805
      if (get_item(ip).id == null) {
      }
      // getCache@17608
      var itemCount = st.consumableCount(getCache(get_item(ip).id));
      if (ip.qty > itemCount) {
        return InvalidAction("Workshop", "MissingResources", null);
      }
    }
    if (el != null) {
      // getCost@20626
      return InvalidAction("Workshop", "NotEnoughMoney", null);
    }
    return null;
  }

  static function getManualTime(craft: other): Float {
    if (craft == null) {
      return 0;
    }
    if (craft.props.manualTime != null) {
      return craft.props.manualTime;
    }
    // get_where@1743
    if (craft.props.manualTimeFactor != null) {
    }
    if (get_where(craft).props.manualCraftTime != null) {
    }
    if (craft.props.craftTimeFactor != null) {
    }
    return 0 * 1;
  }
}

