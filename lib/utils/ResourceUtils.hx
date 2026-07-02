// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.utils.ResourceUtils {
  static var CACHE: haxe.ds.StringMap;
  static var CACHE_DROP: haxe.ds.StringMap;

  static function getDropItems(kind: <none>): hl.types.ArrayObj {
    // get@532
    var arr = lib.utils.$ResourceUtils.CACHE_DROP.get(kind);
    if (arr != null) {
      return arr;
    }
    // getMainResource@22209
    var kind2 = getMainResource(kind);
    if (kind != kind2) {
      // getDropItems@22851
      arr = getDropItems(kind2);
    } else {
      // get@532
      var inf = $Data.resource.byId.get(kind);
      // alloc_array@333
      // <none>@334
      arr = <none>(alloc_array([missing expr], 0));
      // getItemsExpectations@22873
      while (getItemsExpectations(inf, true).length > 0) {
        if (getItemsExpectations(inf, true).length <= 0) {
          var i = null;
        }
        i = getItemsExpectations(inf, true).array[0];
        0++;
        // push@64
      }
    }
    // set@533
    lib.utils.$ResourceUtils.CACHE_DROP.set(kind, arr);
    return arr;
  }

  static function getBaseResourcesGroup(g: other, res: hl.types.ArrayObj): hl.types.ArrayObj {
    if (res == null) {
      // alloc_array@333
      // <none>@334
      res = <none>(alloc_array([missing expr], 0));
    }
    // get_generation@1210
    switch (get_generation(g).constructorIndex) {
      case 0:
        var rl = get_generation(g).0;
        while (rl.length > 0) {
          reg10++;
          if (rl.length <= 0) {
            var r = null;
          }
          r = rl.array[0];
          // get_gen@1218
          switch (get_gen(r).constructorIndex) {
            case 0:
              r = get_gen(r).0;
              if (r.props.linkedResource == null) {
              }
              if (r.props.flags && 1 << 3 != 0) {
                continue;
              }
              // indexOf@75
              if (0 > res.indexOf(r.id, null)) {
                // push@64
              }
            case 1:
              g = get_gen(r).0;
              // getBaseResourcesGroup@22893
          }
        }
      case 1:
    }
    return res;
  }

  static function makeSubResource(inf: other): other {
    // get_linkedResource@1348
    var linf = get_linkedResource(inf.props);
    if (linf == null) {
      return inf;
    }
    // get@532
    var s = lib.utils.$ResourceUtils.CACHE.get(inf.id);
    if (s != null) {
      return s;
    }
    // get_data@17864
    // get_data@17864
    // alloc_array@333
    // <none>@334
    while (linf.items.length > 0) {
      if (linf.items.length <= 0) {
      }
      0++;
      // push@64
    }
    inf = {bgIcon: {file: linf.bgIcon.file, height: linf.bgIcon.height, size: linf.bgIcon.size, width: linf.bgIcon.width, x: linf.bgIcon.x, y: linf.bgIcon.y}, color: {colors: get_data(linf.color).colors, positions: get_data(linf.color).positions}, desc: linf.desc, generation: inf.generation, guid: inf.guid, icon: {file: linf.icon.file, height: linf.icon.height, size: linf.icon.size, width: linf.icon.width, x: linf.icon.x, y: linf.icon.y}, id: inf.id, items: <none>(alloc_array([missing expr], 0)), name: inf.name, props: linf.props, tier: linf.tier, timeFactor: linf.timeFactor, type: inf.type, visuals: inf.visuals};
    // set@533
    lib.utils.$ResourceUtils.CACHE.set(inf.id, inf);
    return inf;
  }

  static function getMainResource(k: <none>): <none> {
    // get@532
    var inf = $Data.resource.byId.get(k);
    if (inf.props.linkedResource != null) {
      return inf.props.linkedResource;
    }
    return k;
  }

  static function getBaseResources(groups: hl.types.ArrayObj): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var res = <none>(alloc_array([missing expr], 0));
    while (groups.length > 0) {
      if (groups.length <= 0) {
        var g = null;
      }
      g = groups.array[0];
      0++;
      // getBaseResourcesGroup@22893
    }
    return res;
  }

  static function clearCache() {
    lib.utils.$ResourceUtils.CACHE = new haxe.ds.StringMap@137();
    lib.utils.$ResourceUtils.CACHE_DROP = new haxe.ds.StringMap@137();
  }

  static function getItemsExpectations(inf: other, secondary: other): hl.types.ArrayObj {
    secondary = if (secondary == null) {
      false;
    } else {
      secondary;
    };
    // alloc_array@333
    // <none>@334
    var expectations = <none>(alloc_array([missing expr], 0));
    if (inf.props.loot != null) {
      while (inf.props.loot.length > 0) {
        reg12++;
        if (inf.props.loot.length <= 0) {
        }
      }
      var sumProba = 0 + inf.props.loot.array[0].proba;
      while (inf.props.loot.length > 0) {
        reg12++;
        if (inf.props.loot.length <= 0) {
          var itInf = null;
        }
        itInf = inf.props.loot.array[0];
        while (itInf.items.length > 0) {
          reg13++;
          if (itInf.items.length <= 0) {
            var it = null;
          }
          it = itInf.items.array[0];
          while (expectations.length > 0) {
            if (expectations.length <= 0) {
            }
            0++;
            if (expectations.array[0].it == it.item) {
              break;
            }
          }
          var current = expectations.array[0];
          if (current == null) {
            current = {amt: 0, isSecondary: false, it: it.item};
            // push@64
          }
          current.amt = current.amt + itInf.proba / sumProba * it.qtyMin + it.qtyMax / 2;
        }
      }
    } else {
      if (inf.items.length != 0) {
        if (inf.generation.amounts == null) {
          while (inf.items.length > 0) {
            reg12++;
            if (inf.items.length <= 0) {
              it = null;
            }
            it = inf.items.array[0];
            if (it.kind == 1) {
            }
            // push@64
          }
        } else {
          while (inf.generation.amounts.length > 0) {
            reg13++;
            if (inf.generation.amounts.length <= 0) {
            }
          }
          var sumAmtProba = 0 + inf.generation.amounts.array[0].proba;
          var secondaryExpectation = 0;
          while (inf.generation.amounts.length > 0) {
            if (inf.generation.amounts.length <= 0) {
            }
            reg20++;
            var n = 0;
            var amt = inf.generation.amounts.array[0];
            if (amt.proba == 0) {
              continue;
            }
            var p = inf.generation.secondaryProba;
            // alloc_bytes@14396
            // binomProba@22895
            alloc_bytes(8)[0 << 3] = binomProba(n, 0, p);
            0++;
            // allocF64@57
            var binomProbas = allocF64(alloc_bytes(8), 1);
            while (inf.generation.secondaryMax + 1 > 1) {
              var k = 1;
              k++;
              // binomProba@22895
              var binom = binomProba(n, k, p);
              if (binomProbas.length <= k) {
                // __expand@196
                binomProbas.__expand(k);
              }
              binomProbas.bytes[k << 3] = binom;
              if (inf.generation.secondaryMax != null) {
                if (inf.generation.secondaryMax > k) {
                  secondaryExpectation = secondaryExpectation + amt.proba / sumAmtProba * binom * k;
                }
              }
              var sum = 0;
              while (k > 0) {
                var i = 0;
                i++;
                if (binomProbas.length <= i) {
                }
                sum = sum + binomProbas.bytes[i << 3];
              }
              secondaryExpectation = secondaryExpectation + amt.proba / sumAmtProba * 1 - sum * reg48;
            }
          }
          var primaryExpectation = 0;
          while (inf.generation.amounts.length > 0) {
            if (inf.generation.amounts.length <= 0) {
              amt = null;
            }
            amt = inf.generation.amounts.array[0];
            n = 0;
            n++;
            primaryExpectation = primaryExpectation + n * amt.proba / sumAmtProba;
          }
          primaryExpectation = primaryExpectation - secondaryExpectation;
          var sumPrimItProba = 0;
          var sumSeconItProba = 0;
          while (inf.items.length > 0) {
            reg20++;
            if (inf.items.length <= 0) {
              it = null;
            }
            it = inf.items.array[0];
            switch (it.kind) {
              case 0:
                sumPrimItProba = sumPrimItProba + it.proba;
              case 1:
                sumSeconItProba = sumSeconItProba + it.proba;
            }
          }
          while (inf.items.length > 0) {
            reg20++;
            if (inf.items.length <= 0) {
              it = null;
            }
            it = inf.items.array[0];
            switch (it.kind) {
              default:
                var expectation = 0;
              case 0:
                expectation = it.proba / sumPrimItProba * primaryExpectation * it.qtyMin + it.qtyMax / 2;
              case 1:
                if (!secondary) {
                  continue;
                }
                expectation = it.proba / sumSeconItProba * secondaryExpectation * it.qtyMin + it.qtyMax / 2;
            }
            if (it.kind == 1) {
            }
            // push@64
          }
        }
      } else {
        if (inf.props.geyser != null) {
          // push@64
        }
      }
    }
    return reg21;
  }
}

