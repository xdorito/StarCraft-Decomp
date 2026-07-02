// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.$Encyclopedia extends hl.Class {
  var DEBUG: Bool;
  var saveItem: st.ItemAmount;
  var ref: domkit.CompEncyclopedia;

  dynamic function selectItem() {
    // isItemKnown@15830
    if (!isItemKnown(it)) {
      if (!ui.win.menu.$Encyclopedia.DEBUG) {
        return;
      }
    }
    if (null == null) {
    } else {
      // closure : <none>@22844
    }
    // getWindow@13701
    if ($Game._inst.ui.getWindow(ui.win.menu.$Encyclopedia, null.<none>) != null) {
      // doSelectItem@22832
      $Game._inst.ui.getWindow(ui.win.menu.$Encyclopedia, null.<none>).doSelectItem(it);
    }
  }

  dynamic function isItemKnown(): Bool {
    var game = $Game._inst;
    // check@14
    var ritem = if (st.$ItemResource.check(it)) {
      it;
    } else {
      null;
    };
    if (ritem != null) {
      // get@1271
      if (get(ritem.resource) != null) {
      }
      // isResourceKindScanned@11360
      return game.me.progress.isResourceKindScanned(null);
    }
    // check@14
    var pitem = if (st.$ItemPlant.check(it)) {
      it;
    } else {
      null;
    };
    if (pitem != null) {
      // get@2273
      if (get(pitem.plant) != null) {
      }
      // isPlantKnown@11369
      return game.me.progress.isPlantKnown(null);
    }
    // getKind@6667
    var kind = it.getKind();
    // isItemKnown@11356
    if (!game.me.progress.isItemKnown(kind)) {
      // isItemKnownByCraft@11355
    }
    if (!game.me.progress.isItemKnownByCraft(kind)) {
    }
    return true;
  }

  dynamic function selectItemType() {}

  dynamic function __constructor__() {
    // __constructor__@15824
    __constructor__(this);
  }

  dynamic function showItem() {
    // isItemKnown@15830
    if (!isItemKnown(it)) {
      if (!ui.win.menu.$Encyclopedia.DEBUG) {
        return;
      }
    }
    var itemAmount = new st.ItemAmount@2912(it, 1);
    if (null == null) {
    } else {
      // closure : <none>@22844
    }
    // getWindow@13701
    if ($Game._inst.ui.getWindow(ui.win.menu.$Encyclopedia, null.<none>) != null) {
      // _selectItem@22824
      $Game._inst.ui.getWindow(ui.win.menu.$Encyclopedia, null.<none>)._selectItem(itemAmount);
    }
  }
}

class ui.win.menu.$EncyclopediaFilteredView extends hl.Class {
  var ref: domkit.CompEncyclopediaFilteredView;

  dynamic function __constructor__(items: ui.win.menu.Encyclopedia, parent: hl.types.ArrayObj, _: h2d.Object) {
    this.view = win;
    // __constructor__@15871
    __constructor__(this, items, parent);
    // closure : <none>@22866
    if (this.<none> == null) {
    } else {
      // closure : <none>@21644
    }
    // addHideFilter@15514
    this.addHideFilter(this.<none>.<none>);
    // rebuild@15483
    this.rebuild();
  }
}

class ui.win.menu.$EncyclopediaItemView extends hl.Class {
  var ref: domkit.CompEncyclopediaItemView;

  dynamic function formatEnrichmentCond(): <none> {
    var str = "";
    if (cond.light != null) {
      if (cond.light && 1 != 0) {
        // __add__@21
        // __add__@21
        str = str + $Texts.building_farm_light.farm_uv + " ";
      }
      if (cond.light && 2 != 0) {
        // __add__@21
        // __add__@21
        str = str + $Texts.building_farm_light.farm_natural + " ";
      }
      if (cond.light && 4 != 0) {
        // __add__@21
        // __add__@21
        str = str + $Texts.building_farm_light.farm_dark + " ";
      }
    } else {
      if (cond.temperature != null) {
        if (cond.temperature && 1 != 0) {
          // __add__@21
          // __add__@21
          str = str + $Texts.building_farm_temperature.farm_cold + " ";
        }
        if (cond.temperature && 2 != 0) {
          // __add__@21
          // __add__@21
          str = str + $Texts.building_farm_temperature.farm_temperate + " ";
        }
        if (cond.temperature && 4 != 0) {
          // __add__@21
          // __add__@21
          str = str + $Texts.building_farm_temperature.farm_warm + " ";
        }
        if (cond.temperature && 8 != 0) {
          // __add__@21
          // __add__@21
          str = str + $Texts.building_farm_temperature.farm_hot + " ";
        }
      } else {
        if (cond.supplements == null) {
          if (cond.yesNeighborBioTag != null) {
            // __add__@21
            // __add__@21
            str = str + $Texts.farm_plant_neighbor_biotag + ": ";
            if (cond.yesNeighborBioTag && 1 != 0) {
              // __add__@21
              // __add__@21
              str = str + $Texts.farm_plant_biotags.biotag_invasive + " ";
            }
            if (cond.yesNeighborBioTag && 2 != 0) {
              // __add__@21
              // __add__@21
              str = str + $Texts.farm_plant_biotags.biotag_reclusive + " ";
            }
            if (cond.yesNeighborBioTag && 4 != 0) {
              // __add__@21
              // __add__@21
              str = str + $Texts.farm_plant_biotags.biotag_putrescent + " ";
            }
          }
        }
      }
    }
    return str;
  }

  dynamic function __constructor__(item: ui.win.menu.Encyclopedia, parent: st.ItemBase, _: h2d.Object) {
    this.view = win;
    this.item = item;
    // __constructor__@8666
    __constructor__(reg4, parent);
    // getInfo@6670
    var inf = item.getInfo();
    var isResource = false;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var study = <none>(alloc_array([missing expr], 1));
    var tier = null;
    var expectations = null;
    var rareFinds = null;
    var permitReq = null;
    // alloc_array@333
    // <none>@334
    var permitCrafts = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var blueprintCrafts = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var sources = <none>(alloc_array([missing expr], 0));
    var growsInto = null;
    var plantProps = new dynobj@10325();
    // alloc_array@333
    // <none>@334
    var products = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var adjacency = <none>(alloc_array([missing expr], 0));
    var minReq = new dynobj@10325();
    // alloc_array@333
    // <none>@334
    var variants = <none>(alloc_array([missing expr], 0));
    var variantCountStr = null;
    // alloc_array@333
    // <none>@334
    var enrichments = <none>(alloc_array([missing expr], 0));
    var enrichmentCountStr = null;
    // closure : <none>@22870
    var formatAmount = (value: Float, inf: other) -> {
      if (inf.props.depositItem != null) {
        if (inf.timeFactor != null) {
        }
        // fmt@504
        var amount = fmt(3600 * value / 1 * $Const.DepositMiningBaseTime, 2, null, null, null);
        // get@532
        // __add__@21
        return amount + $Data.attribute.byId.get("MiningSpeed").unit;
      }
      // fmt@504
      var str = fmt(value, 2, null, null, null);
      // htmlEscape@16268
      str = htmlEscape("<1", null);
      if (inf.props.geyser != null) {
        // get@532
        // __add__@21
        str = str + $Data.attribute.byId.get("FluidStorage").unit;
      }
      return str;
    };
    // closure : <none>@22871
    var setStudy = study.<none>;
    // check@14
    var ires = if (st.$ItemResource.check(item)) {
      item;
    } else {
      null;
    };
    // check@14
    var iplant = if (st.$ItemPlant.check(item)) {
      item;
    } else {
      null;
    };
    if (ires != null) {
      isResource = true;
      // get@1271
      inf = get(ires.resource);
      if (inf.items.length > 0) {
        if (inf.tier != null) {
        }
        tier = 0;
      }
      // alloc_array@333
      // <none>@334
      expectations = <none>(alloc_array([missing expr], 0));
      // getItemsExpectations@22873
      var exp = getItemsExpectations(inf, true);
      // closure : <none>@22874
      if ((a: other, b: other) -> {
        // math_round@16697
        return math_round(b.amt * 1000 - a.amt * 1000);
      } == null) {
      } else {
        // closure : <none>@22875
      }
      // sort@68
      exp.sort((a: other, b: other) -> {
        // math_round@16697
        return math_round(b.amt * 1000 - a.amt * 1000);
      }.<none>);
      while (exp.length > 0) {
        if (exp.length <= 0) {
          var e = null;
        }
        e = exp.array[0];
        0++;
        // get_game@8357
        // get@1271
        if (get(ires.resource) != null) {
        }
        // isResourceItemKnown@11363
        if (!reg4.get_game().me.progress.isResourceItemKnown(null, e.it)) {
          if (!ui.win.menu.$Encyclopedia.DEBUG) {
            var known = false;
          }
        }
        known = true;
        if (e.isSecondary) {
          if (!known) {
            continue;
          }
          if (rareFinds == null) {
            // alloc_array@333
            // <none>@334
            rareFinds = <none>(alloc_array([missing expr], 0));
          }
          if (e.it == null) {
          }
          // getCache@17608
          // push@64
        }
        var value = formatAmount(e.amt, inf);
        if (e.it == null) {
        }
        // getCache@17608
        // push@64
      }
      if (inf.props.depositItem != null) {
        var it = inf.props.depositItem;
        if (it == null) {
        } else {
          // getCache@17608
        }
        // get_game@8357
        // isItemKnown@11356
        if (!reg4.get_game().me.progress.isItemKnown(it)) {
        }
        if (!ui.win.menu.$Encyclopedia.DEBUG) {
        }
        // push@64
      }
    } else {
      if (iplant != null) {
        // get@2273
        inf = get(iplant.plant);
        var isSeed = if (inf.props.seed != null) {
          true;
        } else {
          false;
        };
        if (inf.duration.min != 0) {
          if (inf.duration.max != 0) {
            plantProps.duration = 3600 * inf.duration.min + inf.duration.max / 2;
            if (isSeed) {
            }
            plantProps.durationTitle = $Texts.farm_plant_duration;
          }
        }
        if (inf.props.bioTag != null) {
          plantProps.bioTag = inf.props.bioTag;
        }
        if (isSeed) {
          if (inf.props.seed == null) {
          } else {
            // getCache@17608
          }
          // get_game@8357
          // isItemKnown@11356
          if (!reg4.get_game().me.progress.isItemKnown(inf.props.seed)) {
          }
          if (!ui.win.menu.$Encyclopedia.DEBUG) {
          }
          plantProps.seed = {item: getCache(inf.props.seed), known: true};
          var missing = false;
          while (inf.props.grownVariants.length > 0) {
            reg50++;
            if (inf.props.grownVariants.length <= 0) {
              var v = null;
            }
            v = inf.props.grownVariants.array[0];
            // get_game@8357
            // isPlantKnown@11369
            if (!reg4.get_game().me.progress.isPlantKnown(v.plant)) {
              if (!ui.win.menu.$Encyclopedia.DEBUG) {
                known = false;
              }
            }
            known = true;
            if (known) {
              // push@64
            }
            missing = true;
          }
          if (missing) {
            // push@64
          }
          while (variants.length > 0) {
            if (variants.length <= 0) {
            }
            0++;
            if (variants.array[0].known) {
              0++;
            }
          }
          // itos@24
          // __alloc__@16
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          variantCountStr = 0 + " / " + inf.props.grownVariants.length;
        } else {
          // findPlantOrigin@21914
          var oid = findPlantOrigin(inf.id);
          if (oid != null) {
            // get_game@8357
            // isPlantKnown@11369
            if (!reg4.get_game().me.progress.isPlantKnown(oid)) {
            }
            if (!ui.win.menu.$Encyclopedia.DEBUG) {
            }
            plantProps.seed = {item: new st.ItemPlant@11614(iplant.plant), known: true};
          }
          if (inf.fruit != null) {
          }
          if (null != null) {
            // get_game@8357
            // isItemKnown@11356
            if (!reg4.get_game().me.progress.isItemKnown(inf.fruit.item)) {
            }
            if (!ui.win.menu.$Encyclopedia.DEBUG) {
            }
            // push@64
          }
          if (inf.extra != null) {
          }
          if (null != null) {
            // get_game@8357
            // isItemKnown@11356
            if (!reg4.get_game().me.progress.isItemKnown(inf.extra.item)) {
            }
            if (!ui.win.menu.$Encyclopedia.DEBUG) {
            }
            // push@64
          }
        }
        if (inf.adjacency.length > 0) {
          while (inf.adjacency.length > 0) {
            reg50++;
            if (inf.adjacency.length <= 0) {
              var adj = null;
            }
            adj = inf.adjacency.array[0];
            // push@64
          }
        }
        if (inf.requires.liquid != null) {
          // alloc_array@333
          // <none>@334
          minReq.liquid = <none>(alloc_array([missing expr], 0));
          while (inf.requires.liquid.length > 0) {
            reg50++;
            if (inf.requires.liquid.length <= 0) {
              var l = null;
            }
            l = inf.requires.liquid.array[0];
            if (l.item == null) {
            }
            // getCache@17608
            // get_game@8357
            // isItemKnown@11356
            if (!reg4.get_game().me.progress.isItemKnown(l.item)) {
              if (!ui.win.menu.$Encyclopedia.DEBUG) {
              }
            }
            // push@64
          }
        }
        if (inf.requires.temperature != null) {
          minReq.temperature = inf.requires.temperature;
        }
        if (inf.requires.light != null) {
          minReq.light = inf.requires.light;
        }
        if (inf.requires.supplements != null) {
          // alloc_array@333
          // <none>@334
          minReq.supplements = <none>(alloc_array([missing expr], 0));
          while (inf.requires.supplements.length > 0) {
            reg50++;
            if (inf.requires.supplements.length <= 0) {
              var s = null;
            }
            s = inf.requires.supplements.array[0];
            if (s.item == null) {
            }
            // getCache@17608
            // get_game@8357
            // isItemKnown@11356
            if (!reg4.get_game().me.progress.isItemKnown(s.item)) {
              if (!ui.win.menu.$Encyclopedia.DEBUG) {
              }
            }
            // push@64
          }
        }
        if (inf.requires.noSupplements != null) {
          // alloc_array@333
          // <none>@334
          minReq.noSupplements = <none>(alloc_array([missing expr], 0));
          while (inf.requires.noSupplements.length > 0) {
            reg50++;
            if (inf.requires.noSupplements.length <= 0) {
              s = null;
            }
            s = inf.requires.noSupplements.array[0];
            if (s.item == null) {
            }
            // getCache@17608
            // get_game@8357
            // isItemKnown@11356
            if (!reg4.get_game().me.progress.isItemKnown(s.item)) {
              if (!ui.win.menu.$Encyclopedia.DEBUG) {
              }
            }
            // push@64
          }
        }
        if (inf.requires.noNeighborBioTag != null) {
          minReq.noNeighborBioTag = inf.requires.noNeighborBioTag;
        }
        missing = false;
        if (inf.enrichments.length > 0) {
          while (inf.enrichments.length > 0) {
            if (inf.enrichments.length <= 0) {
            }
            var idx = 0;
            idx++;
            e = inf.enrichments.array[0];
            // get_game@8357
            // isPlantEnrichmentKnown@11370
            if (!reg4.get_game().me.progress.isPlantEnrichmentKnown(inf.id, idx)) {
              if (!ui.win.menu.$Encyclopedia.DEBUG) {
                known = false;
              }
            }
            known = true;
            if (!known) {
              missing = true;
              continue;
            }
            // get_cond@2313
            switch (get_cond(e).constructorIndex) {
              case 0:
                l = get_cond(e).0;
                // alloc_array@333
                // <none>@334
                while (e.effects.length > 0) {
                  reg110++;
                  if (e.effects.length <= 0) {
                    var ef = null;
                  }
                  ef = e.effects.array[0];
                  // push@64
                }
                new dynobj@10325()["light"] = l;
                // push@64
              case 1:
                var t = get_cond(e).0;
                // alloc_array@333
                // <none>@334
                while (e.effects.length > 0) {
                  reg110++;
                  if (e.effects.length <= 0) {
                    ef = null;
                  }
                  ef = e.effects.array[0];
                  // push@64
                }
                new dynobj@10325()["temperature"] = t;
                // push@64
              case 2:
                var sup = get_cond(e).0;
                // alloc_array@333
                // <none>@334
                while (sup.length > 0) {
                  reg108++;
                  if (sup.length <= 0) {
                    s = null;
                  }
                  s = sup.array[0];
                  if (s.item == null) {
                  }
                  // getCache@17608
                  // get_game@8357
                  // isItemKnown@11356
                  if (!reg4.get_game().me.progress.isItemKnown(s.item)) {
                    if (!ui.win.menu.$Encyclopedia.DEBUG) {
                    }
                  }
                  // push@64
                }
                new dynobj@10325()["supplements"] = <none>(alloc_array([missing expr], 0));
                // alloc_array@333
                // <none>@334
                while (e.effects.length > 0) {
                  reg108++;
                  if (e.effects.length <= 0) {
                    ef = null;
                  }
                  ef = e.effects.array[0];
                  // push@64
                }
                // push@64
              case 3:
                var tag = get_cond(e).0;
                // alloc_array@333
                // <none>@334
                while (e.effects.length > 0) {
                  reg110++;
                  if (e.effects.length <= 0) {
                    ef = null;
                  }
                  ef = e.effects.array[0];
                  // push@64
                }
                new dynobj@10325()["yesNeighborBioTag"] = tag;
                // push@64
            }
          }
        }
        if (missing) {
          // alloc_array@333
          // <none>@334
          // push@64
        }
        while (enrichments.length > 0) {
          if (enrichments.length <= 0) {
          }
          0++;
          if (enrichments.array[0].known) {
            0++;
          }
        }
        // itos@24
        // __alloc__@16
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        enrichmentCountStr = 0 + " / " + inf.enrichments.length;
      } else {
        // getInfo@6670
        inf = item.getInfo();
        while ($Data.craft.all.length > 0) {
          reg50++;
          if ($Data.craft.all.length <= 0) {
            var c = null;
          }
          c = $Data.craft.all.array[0];
          if (c.inputs.length != 0) {
            while (c.outputs.length > 0) {
              reg58++;
              if (c.outputs.length <= 0) {
              }
              if (c.outputs.array[0].item == inf.id) {
                break;
              }
            }
          }
          if (true) {
            continue;
          }
          // get_game@8357
          // isCraftKnownFromBlueprint@11380
          var isBp = reg4.get_game().me.progress.isCraftKnownFromBlueprint(c.id, null, null);
          // get_game@8357
          // isKnownCraft@11381
          if (!reg4.get_game().me.progress.isKnownCraft(c.id, false)) {
            if (!isBp) {
            }
          }
          if (ui.win.menu.$Encyclopedia.DEBUG) {
            if (isBp) {
            }
            // push@64
          }
          if (permitReq == null) {
            // closure : <none>@22876
            var find = (cid: <none>) -> {
              while ($Data.permit.all.length > 0) {
                reg6++;
                if ($Data.permit.all.length <= 0) {
                  var p = null;
                }
                p = $Data.permit.all.array[0];
                if (p.unlocks.craft != null) {
                  if (p.group != 2) {
                    while (p.unlocks.craft.length > 0) {
                      reg7++;
                      if (p.unlocks.craft.length <= 0) {
                        var c = null;
                      }
                      c = p.unlocks.craft.array[0];
                      if (c.craft == cid) {
                        return p;
                      }
                    }
                  }
                }
              }
              return null;
            };
            permitReq = find(c.id);
          }
        }
        while ($Data.resource.all.length > 0) {
          reg50++;
          if ($Data.resource.all.length <= 0) {
            var res = null;
          }
          res = $Data.resource.all.array[0];
          if (res.props.flags && 1 << 5 != 0) {
            continue;
          }
          // get_game@8357
          // isResourceKindScanned@11360
          if (!reg4.get_game().me.progress.isResourceKindScanned(res.id)) {
            if (!ui.win.menu.$Encyclopedia.DEBUG) {
              continue;
            }
          }
          // getKind@6667
          var kind = this.item.getKind();
          // getItemsExpectations@22873
          while (getItemsExpectations(res, null).length > 0) {
            if (getItemsExpectations(res, null).length <= 0) {
              e = null;
            }
            e = getItemsExpectations(res, null).array[0];
            0++;
            if (e.it == kind) {
              // get_game@8357
              // isResourceItemKnown@11363
              if (!reg4.get_game().me.progress.isResourceItemKnown(res.id, kind)) {
              }
              if (ui.win.menu.$Encyclopedia.DEBUG) {
                // push@64
                break;
              }
            }
          }
          // getKind@6667
          if (res.props.depositItem == this.item.getKind()) {
            // push@64
          }
        }
        // closure : <none>@22877
        if ((s1: other, s2: other) -> {
          // dyn_compare@16406
          return dyn_compare(s2.v, s1.v);
        } == null) {
        } else {
          // closure : <none>@22878
        }
        // sort@68
        sources.sort((s1: other, s2: other) -> {
          // dyn_compare@16406
          return dyn_compare(s2.v, s1.v);
        }.<none>);
        // getKind@6667
        setStudy(item.getKind());
        // toPlant@21912
        var plant = toPlant(inf.id);
        if (plant != null) {
          // get_game@8357
          // isPlantKnown@11369
          if (!reg4.get_game().me.progress.isPlantKnown(plant.id)) {
          }
          if (ui.win.menu.$Encyclopedia.DEBUG) {
            growsInto = {item: new st.ItemPlant@11614(iplant.plant), known: true, title: $Texts.farm_plant_grows_into};
          }
        }
      }
    }
    // getDesc@6671
    var desc = item.getDesc();
    var craftConstruction = false;
    while (reg55.length > 0) {
      if (reg55.length <= 0) {
        c = null;
      }
      c = reg55.array[0];
      0++;
      // get_where@1743
      if (get_where(c) != null) {
      }
      if (null == "Workshop_Building") {
        craftConstruction = true;
      }
    }
    if (reg55.length == 0) {
      if (reg55.length == 0) {
        if (permitReq != null) {
        }
      }
    }
    var showNoCraft = if (permitReq.group != 3) {
      true;
    } else {
      false;
    };
    // get_type@1433
    // isTypeMatching@14417
    var isKnowledge = isTypeMatching(get_type(inf), "Knowledge");
    var knowledgeLevels = null;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = desc;
    // <none>@334
    var descs = <none>(alloc_array([missing expr], 1));
    if (isKnowledge) {
      // get_game@8357
      // getKnowledgeLevel@11374
      var level = reg4.get_game().me.progress.getKnowledgeLevel(inf.id);
      var count = 0;
      var subs = 0;
      while ($Data.item.all.length > 0) {
        reg108++;
        if ($Data.item.all.length <= 0) {
          var i = null;
        }
        i = $Data.item.all.array[0];
        // get_type@1433
        // isTypeMatching@14417
        if (isTypeMatching(get_type(i), "Knowledge")) {
          if (i.props.refKnowledge == inf.id) {
            subs++;
            if (i.lootLevel == null) {
              // get_game@8357
              // getKnowledgeLevel@11374
              if (reg4.get_game().me.progress.getKnowledgeLevel(i.id) > 0) {
              }
            }
            if (i.lootLevel != null) {
              if (i.lootLevel <= level) {
              }
            }
            if (false) {
              // unshift@71
              descs.unshift(i.desc);
              count++;
            }
          }
        }
      }
      if (subs > 0) {
        knowledgeLevels = {count: count + 1, max: subs + 1};
      }
    }
    this.itemName = null;
    this.previewContent = null;
    this.tfDesc = null;
    this.itemInfoCont = null;
    this.itemInfo = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("encyclopedia-item-view", reg4, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("encyclopedia-item-view", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwindow top"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "item-name"});
    this.itemName = tmp.obj;
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwindow bottom"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "left"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "top-scene"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = item;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-types", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "info"});
    while (item.<field3>([unknown enum variant]).length > 0) {
      if (item.<field3>([unknown enum variant]).length <= 0) {
        var p = null;
      }
      p = item.<field3>([unknown enum variant]).array[0];
      0++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // appendClasses@3805
      tmp.appendClasses(p.className, null);
      // set_text@8414
    }
    if (!isKnowledge) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "top";
      new dynobj@10325()["id"] = "preview-content";
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.previewContent = tmp.obj;
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = item;
      alloc_array([missing expr], 2)[1] = true;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-scene-viewer", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
      if (tier != null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "tier"});
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = "MiningTier";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        if (tier == null) {
        } else {
          // string@388
        }
        // __add__@21
        // set_text@8414
      }
    }
    if (knowledgeLevels != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "know"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
      if (knowledgeLevels.max > knowledgeLevels.count) {
        // alloc_array@333
        alloc_array([missing expr], 3)[0] = null;
        alloc_array([missing expr], 3)[1] = knowledgeLevels.count;
        alloc_array([missing expr], 3)[2] = knowledgeLevels.max;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("progress-bar", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), null);
      }
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "descs"});
    while (descs.length > 0) {
      if (descs.length <= 0) {
        var d = null;
      }
      d = descs.array[0];
      0++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "desc"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "tf-desc"});
      this.tfDesc = tmp.obj;
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "right gscroll"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gh3";
    new dynobj@10325()["id"] = "item-info-cont";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.itemInfoCont = tmp.obj;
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = item;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-info", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "item-info"});
    this.itemInfo = tmp.obj;
    if (study.length <= 0) {
    }
    if (study.array[0] != null) {
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = item;
      if (study.length <= 0) {
      }
      alloc_array([missing expr], 2)[1] = study.array[0];
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-study", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    }
    if (sources != null) {
    }
    if (null != null) {
      if (null > 0) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "sources"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
        while (sources.length > 0) {
          if (sources.length <= 0) {
            s = null;
          }
          s = sources.array[0];
          0++;
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = s.res;
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
          // set_countStr@15895
          // closure : <none>@22879
          tmp.obj.onClick = s.<none>;
        }
      }
    }
    if (reg55 != null) {
    }
    if (null != null) {
    }
    if (null <= 0) {
    }
    if (showNoCraft) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "recipes"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      if (reg55.length > 1) {
      } else {
        if (craftConstruction) {
        }
      }
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
      if (reg55.length == 0) {
        if (showNoCraft) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "error"});
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          if (permitReq == null) {
          }
          // set_text@8414
          if (permitReq != null) {
            // alloc_array@333
            // <none>@334
            // alloc@626
            // createNew@3842
            tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "permit"});
            // closure capture
            <construct0>().0 = permitReq;
            // closure capture
            <construct0>().1 = this;
            // closure : <none>@22880
            tmp.obj.onClick = (_: other) -> {
              // get_game@8357
              // openPermit@13730
              reg0.1.get_game().ui.openPermit(reg0.0.id);
            };
            // alloc_array@333
            // <none>@334
            // alloc@626
            // createNew@3842
            tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
            // formatPermit@20772
            // set_text@8414
          }
        }
      }
      while (reg55.length > 0) {
        if (reg55.length <= 0) {
          c = null;
        }
        c = reg55.array[0];
        0++;
        // alloc_array@333
        alloc_array([missing expr], 3)[0] = c.id;
        alloc_array([missing expr], 3)[1] = null;
        alloc_array([missing expr], 3)[2] = item;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("craft-recipe", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), null);
      }
    }
    if (reg55 != null) {
    }
    if (null != null) {
      if (null > 0) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "recipes"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        if (reg55.length > 1) {
        }
        // set_text@8414
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
        while (reg55.length > 0) {
          if (reg55.length <= 0) {
            c = null;
          }
          c = reg55.array[0];
          0++;
          // alloc_array@333
          alloc_array([missing expr], 3)[0] = c.id;
          alloc_array([missing expr], 3)[1] = null;
          alloc_array([missing expr], 3)[2] = item;
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("craft-recipe", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), null);
        }
      }
    }
    if (expectations != null) {
    }
    if (null != null) {
      if (null > 0) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "loot"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
        while (expectations.length > 0) {
          if (expectations.length <= 0) {
            e = null;
          }
          e = expectations.array[0];
          0++;
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = e.item;
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
          var __attrib = e.known;
          // set_known@15894
          // initStyle@3802
          tmp.initStyle("known", __attrib);
          if (e.known) {
          }
          // set_countStr@15895
          // closure : <none>@22881
          tmp.obj.onClick = e.<none>;
        }
      }
    }
    if (rareFinds != null) {
    }
    if (null != null) {
      if (null > 0) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "loot"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
        while (rareFinds.length > 0) {
          if (rareFinds.length <= 0) {
            e = null;
          }
          e = rareFinds.array[0];
          0++;
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = e.item;
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
          __attrib = e.known;
          // set_known@15894
          // initStyle@3802
          tmp.initStyle("known", __attrib);
          // closure : <none>@22882
          tmp.obj.onClick = e.<none>;
        }
      }
    }
    if (growsInto != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "growsInto"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = growsInto.item;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      __attrib = growsInto.known;
      // set_known@15894
      // initStyle@3802
      tmp.initStyle("known", __attrib);
      // closure : <none>@22883
      tmp.obj.onClick = growsInto.<none>;
    }
    if (plantProps.seed == null) {
      if (plantProps.duration == null) {
      }
    }
    if (plantProps.bioTag != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "plantProps"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
      if (plantProps.seed != null) {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = plantProps.seed.item;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        __attrib = plantProps.seed.known;
        // set_known@15894
        // initStyle@3802
        tmp.initStyle("known", __attrib);
        // closure : <none>@22884
        tmp.obj.onClick = plantProps.<none>;
      }
      if (plantProps.duration != null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "duration"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "duration-entry"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "name-cont"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "name"});
        // set_text@8414
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "values"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "value-cont"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "value"});
        // formatTime@20759
        // set_text@8414
      }
      if (plantProps.bioTag != null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "biotag"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "biotag-entry"});
        // closure capture
        <construct0>().0 = plantProps.bioTag;
        // closure capture
        <construct0>().1 = reg4;
        // closure : <none>@22885
        tmp.obj.getTipContent = (_: other) -> {
          // getBioTagTip@22837
          return reg0.1.getBioTagTip(reg0.0);
        };
        if (plantProps.bioTag && 1 != 0) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
        }
        if (plantProps.bioTag && 2 != 0) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
        }
        if (plantProps.bioTag && 4 != 0) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
        }
      }
    }
    if (products.length > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "products"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
      while (products.length > 0) {
        if (products.length <= 0) {
          p = null;
        }
        p = products.array[0];
        0++;
        // alloc_array@333
        if (p.item == null) {
        }
        // getCache@17608
        alloc_array([missing expr], 1)[0] = getCache(p.item);
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        __attrib = p.known;
        // set_known@15894
        // initStyle@3802
        tmp.initStyle("known", __attrib);
        // closure : <none>@22886
        tmp.obj.onClick = p.<none>;
      }
    }
    if (adjacency.length > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "adjacency"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
      while (adjacency.length > 0) {
        if (adjacency.length <= 0) {
          var a = null;
        }
        a = adjacency.array[0];
        0++;
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = a.attr;
        alloc_array([missing expr], 2)[1] = a.value;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("attribute", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
      }
    }
    if (minReq.liquid == null) {
      if (minReq.supplements == null) {
        if (minReq.temperature == null) {
        }
      }
    }
    if (minReq.light != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "requirements positive"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
      if (minReq.liquid != null) {
      } else {
        // alloc_array@333
        // <none>@334
      }
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          l = null;
        }
        l = <none>(alloc_array([missing expr], 0)).array[0];
        0++;
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = l.item;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        __attrib = l.known;
        // set_known@15894
        // initStyle@3802
        tmp.initStyle("known", __attrib);
        // closure : <none>@22887
        tmp.obj.onClick = l.<none>;
      }
      if (minReq.supplements != null) {
      } else {
        // alloc_array@333
        // <none>@334
      }
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          s = null;
        }
        s = <none>(alloc_array([missing expr], 0)).array[0];
        0++;
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = s.item;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        __attrib = s.known;
        // set_known@15894
        // initStyle@3802
        tmp.initStyle("known", __attrib);
        // closure : <none>@22888
        tmp.obj.onClick = s.<none>;
      }
      if (minReq.temperature != null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "req temperature"});
        if (minReq.temperature && 1 != 0) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
        }
        if (minReq.temperature && 2 != 0) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
        }
        if (minReq.temperature && 4 != 0) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
        }
        if (minReq.temperature && 8 != 0) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
        }
      }
      if (minReq.light != null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "req light"});
        if (minReq.light && 1 != 0) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
        }
        if (minReq.light && 2 != 0) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
        }
        if (minReq.light && 4 != 0) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
        }
      }
    }
    if (minReq.noSupplements == null) {
    }
    if (minReq.noNeighborBioTag != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "requirements negative"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
      if (minReq.noSupplements != null) {
      } else {
        // alloc_array@333
        // <none>@334
      }
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          s = null;
        }
        s = <none>(alloc_array([missing expr], 0)).array[0];
        0++;
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = s.item;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        __attrib = s.known;
        // set_known@15894
        // initStyle@3802
        tmp.initStyle("known", __attrib);
        // closure : <none>@22889
        tmp.obj.onClick = s.<none>;
      }
      if (minReq.noNeighborBioTag != null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "req nobiotag"});
        if (minReq.noNeighborBioTag && 1 != 0) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
        }
        if (minReq.noNeighborBioTag && 2 != 0) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
        }
        if (minReq.noNeighborBioTag && 4 != 0) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
        }
      }
    }
    if (reg48.length > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "variants"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
      while (reg48.length > 0) {
        if (reg48.length <= 0) {
          v = null;
        }
        v = reg48.array[0];
        0++;
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = v.item;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        __attrib = v.known;
        // set_known@15894
        // initStyle@3802
        tmp.initStyle("known", __attrib);
        // closure : <none>@22890
        tmp.obj.onClick = v.<none>;
      }
    }
    if (reg48.length > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "enrichments"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
      while (reg48.length > 0) {
        if (reg48.length <= 0) {
          e = null;
        }
        e = reg48.array[0];
        0++;
        if (e.known) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "enrichment-entry"});
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh4"});
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // formatEnrichmentCond@22841
          // set_text@8414
          if (e.cond.supplements != null) {
          }
          // alloc_array@333
          // <none>@334
          while (<none>(alloc_array([missing expr], 0)).length > 0) {
            if (<none>(alloc_array([missing expr], 0)).length <= 0) {
              s = null;
            }
            s = <none>(alloc_array([missing expr], 0)).array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 1)[0] = s.item;
            // <none>@334
            // alloc@626
            // createNew@3842
            tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
            // closure : <none>@22891
            tmp.obj.onClick = s.<none>;
          }
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist effects"});
          while (e.effects.length > 0) {
            if (e.effects.length <= 0) {
              ef = null;
            }
            ef = e.effects.array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 2)[0] = ef.attr;
            alloc_array([missing expr], 2)[1] = ef.value;
            // <none>@334
            // alloc@626
            // createNew@3842
            tmp = createNew("attribute", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
          }
        }
        if (!e.known) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "enrichment-entry"});
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh4"});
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
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist effects"});
          // alloc_array@333
          if ("Unknown" == null) {
          }
          // getCache@17608
          alloc_array([missing expr], 1)[0] = getCache("Unknown");
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
          tmp.obj.showTip = false;
        }
      }
    }
    if (this.itemInfoCont != null) {
      if (this.itemInfo != null) {
        // hasClass@3791
      }
    }
    // setClassKind@3806
    this.dom.setClassKind("type", inf.type);
  }
}

class ui.win.menu.$ItemStudy extends hl.Class {
  var ref: domkit.CompItemStudy;

  dynamic function __constructor__(study: st.ItemBase, parent: other, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(reg4, parent);
    // get_game@8357
    // getAttribute@11331
    // isZero@18879
    var hasScience = !reg4.get_game().me.progress.getAttribute("Science", null).isZero();
    // alloc_array@333
    // <none>@334
    var levels = <none>(alloc_array([missing expr], 0));
    // get_game@8357
    // getKind@6667
    // getScienceItemLevel@11407
    var currentLevel = reg4.get_game().me.progress.getScienceItemLevel(item.getKind(), null);
    // get_game@8357
    // getKind@6667
    // getScienceItemLevel@11407
    var processLevel = reg4.get_game().me.progress.getScienceItemLevel(item.getKind(), true);
    while (study.props.scienceLevels.length > 0) {
      if (study.props.scienceLevels.length <= 0) {
        var l = null;
      }
      l = study.props.scienceLevels.array[0];
      var i = 0;
      i++;
      // get_game@8357
      // getKind@6667
      // getSciencePermit@11415
      if (currentLevel > i) {
      }
      if (processLevel > i) {
      }
      if (i > processLevel) {
      }
      if ({locked: false, need: l.count, permit: reg4.get_game().me.progress.getSciencePermit(item.getKind(), i), status: [unknown enum variant]}.permit == null) {
        break;
      }
      // push@64
    }
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("item-study", reg4, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("item-study", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
    if (!hasScience) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
    }
    while (levels.length > 0) {
      if (levels.length <= 0) {
        var lvl = null;
      }
      lvl = levels.array[0];
      0++;
      if (hasScience) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        // enumConstructor@16378
        // toLowerCase@1
        // __add__@21
        if (lvl.locked) {
        }
        // __add__@21
        // appendClasses@3805
        tmp.appendClasses("level-entry " + enumConstructor(lvl.status).toLowerCase() + "", null);
        // closure capture
        <construct0>().0 = lvl;
        // closure capture
        <construct0>().1 = this;
        // closure : <none>@24384
        tmp.obj.onClick = (_: other) -> {
          if (!reg0.0.locked) {
            // get_game@8357
            // openPermit@13730
            reg0.1.get_game().ui.openPermit(reg0.0.permit.id);
          }
        };
        if (lvl.permit.requires.length <= 0) {
        }
        if (lvl.permit.requires.array[0] != null) {
        }
        // alloc_array@333
        if (null == null) {
        }
        // getCache@17608
        alloc_array([missing expr], 1)[0] = getCache(null);
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("item-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "pname"});
        // formatPermit@20772
        // set_text@8414
        if (lvl.status == [unknown enum variant]) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "needs"});
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
        }
        if (lvl.status == [unknown enum variant]) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "progress"});
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
        }
      }
    }
  }
}

class ui.win.menu.Encyclopedia extends ui.win.menu.MenuWindow {
  var itemView: ui.win.menu.EncyclopediaItemView;
  var crafts: haxe.ds.StringMap;
  var catTitle: ui.comp.FmtText;
  var storageCont: ui.win.menu.EncyclopediaFilteredView;
  var itemCont: h2d.Flow;
  static var DEBUG: Bool;
  static var saveItem: st.ItemAmount;
  static var ref: domkit.CompEncyclopedia;

  static function selectItem(it: st.ItemBase) {
    // isItemKnown@15830
    if (!isItemKnown(it)) {
      if (!ui.win.menu.$Encyclopedia.DEBUG) {
        return;
      }
    }
    if (null == null) {
    } else {
      // closure : <none>@22844
    }
    // getWindow@13701
    if ($Game._inst.ui.getWindow(ui.win.menu.$Encyclopedia, null.<none>) != null) {
      // doSelectItem@22832
      $Game._inst.ui.getWindow(ui.win.menu.$Encyclopedia, null.<none>).doSelectItem(it);
    }
  }

  static function isItemKnown(it: st.ItemBase): Bool {
    var game = $Game._inst;
    // check@14
    var ritem = if (st.$ItemResource.check(it)) {
      it;
    } else {
      null;
    };
    if (ritem != null) {
      // get@1271
      if (get(ritem.resource) != null) {
      }
      // isResourceKindScanned@11360
      return game.me.progress.isResourceKindScanned(null);
    }
    // check@14
    var pitem = if (st.$ItemPlant.check(it)) {
      it;
    } else {
      null;
    };
    if (pitem != null) {
      // get@2273
      if (get(pitem.plant) != null) {
      }
      // isPlantKnown@11369
      return game.me.progress.isPlantKnown(null);
    }
    // getKind@6667
    var kind = it.getKind();
    // isItemKnown@11356
    if (!game.me.progress.isItemKnown(kind)) {
      // isItemKnownByCraft@11355
    }
    if (!game.me.progress.isItemKnownByCraft(kind)) {
    }
    return true;
  }

  static function selectItemType(type: other) {}

  static function __constructor__(_: ui.win.menu.Encyclopedia) {
    // __constructor__@15824
    __constructor__(this);
  }

  static function showItem(it: st.ItemBase) {
    // isItemKnown@15830
    if (!isItemKnown(it)) {
      if (!ui.win.menu.$Encyclopedia.DEBUG) {
        return;
      }
    }
    var itemAmount = new st.ItemAmount@2912(it, 1);
    if (null == null) {
    } else {
      // closure : <none>@22844
    }
    // getWindow@13701
    if ($Game._inst.ui.getWindow(ui.win.menu.$Encyclopedia, null.<none>) != null) {
      // _selectItem@22824
      $Game._inst.ui.getWindow(ui.win.menu.$Encyclopedia, null.<none>)._selectItem(itemAmount);
    }
  }

  function init() {
    // init@15827
    this.init();
    // makeCrafts@22826
    this.makeCrafts();
    var texts.title = $Texts.encyclopedia_title;
    var texts.all = $Texts.ui_all;
    // getItems@22827
    // getResources@22829
    // concat@21685
    // getPlants@22830
    // concat@21685
    // getBlueprints@22831
    // concat@21685
    var items = concat(concat(concat(this.getItems(), this.getResources()), this.getPlants()), this.getBlueprints());
    this.catTitle = null;
    this.storageCont = null;
    this.itemCont = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("encyclopedia", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("encyclopedia", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwindow left"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwincontent"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "cat-title"});
    this.catTitle = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = this;
    alloc_array([missing expr], 2)[1] = items;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("encyclopedia-filtered-view", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "storage-cont"});
    this.storageCont = tmp.obj;
    // set_selectable@15477
    // set_textFilter@15478
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "right";
    new dynobj@10325()["id"] = "item-cont";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.itemCont = tmp.obj;
    if (get_isAdmin()) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "admin-btn"});
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "Debug";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("checkbox", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // set_checked@15378
      // closure : <none>@22845
      tmp.obj.onChange = this.<none>;
    }
    // syncCategory@22825
    this.syncCategory();
    // closure : <none>@22846
    if (this.<none> == null) {
    } else {
      // closure : <none>@22847
    }
    this.storageCont.onSelect = this.<none>.<none>;
    // closure : <none>@22848
    if (this.<none> == null) {
    } else {
      // closure : <none>@22847
    }
    this.storageCont.onRightSelect = this.<none>.<none>;
    // closure : <none>@22849
    if (this.<none> == null) {
    } else {
      // closure : <none>@20219
    }
    this.storageCont.onCategoryChanged = this.<none>.<none>;
    if (ui.win.menu.$Encyclopedia.saveItem != null) {
      // get_game@8357
      // closure : <none>@22850
      // wait@10277
      this.get_game().globalEvents.wait(0, this.<none>);
    }
  }

  function _selectItem(_: st.ItemAmount) {
    if (this.itemView != null) {
      if (this.itemView != null) {
        if (this.itemView.parent != null) {
          this.itemView.parent.visible(this.itemView);
        }
      }
    }
    this.itemView = new ui.win.menu.EncyclopediaItemView@14717(this, itemAmount.it, this.itemCont);
    ui.win.menu.$Encyclopedia.saveItem = itemAmount;
  }

  function syncCategory() {
    // getCategoryName@15865
    // set_text@8414
  }

  function makeCrafts() {
    this.crafts = new haxe.ds.StringMap@137();
    // get_game@8357
    // getKnownCrafts@11378
    while (this.get_game().me.progress.getKnownCrafts(null, null).length > 0) {
      if (this.get_game().me.progress.getKnownCrafts(null, null).length <= 0) {
        var c = null;
      }
      c = this.get_game().me.progress.getKnownCrafts(null, null).array[0];
      0++;
      if (c.outputs.length <= 0) {
      }
      // get@532
      var l = this.crafts.get(c.outputs.array[0].item);
      if (l == null) {
        // alloc_array@333
        // <none>@334
        l = <none>(alloc_array([missing expr], 0));
        if (c.outputs.length <= 0) {
        }
        // set@533
        this.crafts.set(c.outputs.array[0].item, l);
      }
      // push@64
    }
  }

  function getItems(): hl.types.ArrayObj {
    var items = _hx_new();
    while ($Data.item.all.length > 0) {
      reg8++;
      if ($Data.item.all.length <= 0) {
        var inf = null;
      }
      inf = $Data.item.all.array[0];
      // get_game@8357
      // isItemKnown@11356
      if (!this.get_game().me.progress.isItemKnown(inf.id)) {
        // get@532
        if (this.crafts.get(inf.id) == null) {
          if (!ui.win.menu.$Encyclopedia.DEBUG) {
            continue;
          }
        }
      }
      if (inf.id == null) {
        var item = null;
      }
      // getCache@17608
      item = getCache(inf.id);
      // isInEncyclopedia@6664
      if (!item.isInEncyclopedia()) {
        continue;
      }
      // add@20254
      add(items, item, null);
    }
    return items;
  }

  function resourceEntirelyKnown(_: other): Bool {
    // getDropItems@22851
    while (getDropItems(inf.id).length > 0) {
      if (getDropItems(inf.id).length <= 0) {
        var it = null;
      }
      it = getDropItems(inf.id).array[0];
      0++;
      // get_game@8357
      // isResourceItemKnown@11363
      if (!this.get_game().me.progress.isResourceItemKnown(inf.id, it)) {
        return false;
      }
    }
    return true;
  }

  function getResources(): hl.types.ArrayObj {
    var items = _hx_new();
    while ($Data.resource.all.length > 0) {
      reg8++;
      if ($Data.resource.all.length <= 0) {
        var inf = null;
      }
      inf = $Data.resource.all.array[0];
      if (inf.props.flags && 1 << 5 != 0) {
        continue;
      }
      // get_game@8357
      // isResourceKindScanned@11360
      if (!this.get_game().me.progress.isResourceKindScanned(inf.id)) {
        if (!ui.win.menu.$Encyclopedia.DEBUG) {
          continue;
        }
      }
      var item = new st.ItemResource@14713([missing expr]);
      // resourceEntirelyKnown@22828
      if (!this.resourceEntirelyKnown(inf)) {
      }
      if (ui.win.menu.$Encyclopedia.DEBUG) {
      }
      // add@20254
      add(items, item, 1);
    }
    return items;
  }

  function getPlants(): hl.types.ArrayObj {
    var items = _hx_new();
    while ($Data.farm.all.length > 0) {
      reg8++;
      if ($Data.farm.all.length <= 0) {
        var inf = null;
      }
      inf = $Data.farm.all.array[0];
      if (inf.props.flags && 1 << 4 != 0) {
        continue;
      }
      // get_game@8357
      // isPlantKnown@11369
      if (!this.get_game().me.progress.isPlantKnown(inf.id)) {
        if (!ui.win.menu.$Encyclopedia.DEBUG) {
          continue;
        }
      }
      var item = new st.ItemPlant@11614([missing expr]);
      // add@20254
      add(items, item, null);
    }
    return items;
  }

  function getBlueprints(): hl.types.ArrayObj {
    var items = _hx_new();
    // get_game@8357
    if (this.get_game().me.progress.knownBlueprints == null) {
    }
    while (this.get_game().me.progress.knownBlueprints.array.length > 0) {
      reg10++;
      if (this.get_game().me.progress.knownBlueprints.array.length <= 0) {
        var bp = null;
      }
      bp = this.get_game().me.progress.knownBlueprints.array.array[0];
      // add@20254
      add(items, bp, null);
    }
    return items;
  }

  function doSelectItem(_: st.ItemBase) {
    var itemAmount = null;
    while (this.storageCont.items.length > 0) {
      if (this.storageCont.items.length <= 0) {
      }
      0++;
      if (this.storageCont.items.array[0].it.inf(it)) {
        itemAmount = this.storageCont.items.array[0];
        break;
      }
    }
    if (itemAmount != null) {
      // selectItem@15501
      this.storageCont.selectItem(itemAmount);
      if (this.storageCont.nameFilter != null) {
        // set_text@12331
      }
      // selectCategoryIndex@15544
      this.storageCont.categories.selectCategoryIndex(0);
      // closure capture
      <construct0>().0 = itemAmount;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@22862
      this.storageCont.onReflowed = (_: other) -> {
        // scrollToItem@15504
        reg0.1.storageCont.scrollToItem(reg0.0);
        // closure : <none>@22863
        reg0.1.storageCont.onReflowed = () -> {
        };
      };
    }
  }
}

class ui.win.menu.EncyclopediaItemView extends ui.comp.Element {
  var view: ui.win.menu.Encyclopedia;
  var item: st.ItemBase;
  var itemName: ui.comp.FmtText;
  var previewContent: h2d.Flow;
  var tfDesc: ui.comp.FmtText;
  var itemInfoCont: h2d.Flow;
  var itemInfo: ui.comp.ItemInfo;
  static var ref: domkit.CompEncyclopediaItemView;

  static function formatEnrichmentCond(cond: other): <none> {
    var str = "";
    if (cond.light != null) {
      if (cond.light && 1 != 0) {
        // __add__@21
        // __add__@21
        str = str + $Texts.building_farm_light.farm_uv + " ";
      }
      if (cond.light && 2 != 0) {
        // __add__@21
        // __add__@21
        str = str + $Texts.building_farm_light.farm_natural + " ";
      }
      if (cond.light && 4 != 0) {
        // __add__@21
        // __add__@21
        str = str + $Texts.building_farm_light.farm_dark + " ";
      }
    } else {
      if (cond.temperature != null) {
        if (cond.temperature && 1 != 0) {
          // __add__@21
          // __add__@21
          str = str + $Texts.building_farm_temperature.farm_cold + " ";
        }
        if (cond.temperature && 2 != 0) {
          // __add__@21
          // __add__@21
          str = str + $Texts.building_farm_temperature.farm_temperate + " ";
        }
        if (cond.temperature && 4 != 0) {
          // __add__@21
          // __add__@21
          str = str + $Texts.building_farm_temperature.farm_warm + " ";
        }
        if (cond.temperature && 8 != 0) {
          // __add__@21
          // __add__@21
          str = str + $Texts.building_farm_temperature.farm_hot + " ";
        }
      } else {
        if (cond.supplements == null) {
          if (cond.yesNeighborBioTag != null) {
            // __add__@21
            // __add__@21
            str = str + $Texts.farm_plant_neighbor_biotag + ": ";
            if (cond.yesNeighborBioTag && 1 != 0) {
              // __add__@21
              // __add__@21
              str = str + $Texts.farm_plant_biotags.biotag_invasive + " ";
            }
            if (cond.yesNeighborBioTag && 2 != 0) {
              // __add__@21
              // __add__@21
              str = str + $Texts.farm_plant_biotags.biotag_reclusive + " ";
            }
            if (cond.yesNeighborBioTag && 4 != 0) {
              // __add__@21
              // __add__@21
              str = str + $Texts.farm_plant_biotags.biotag_putrescent + " ";
            }
          }
        }
      }
    }
    return str;
  }

  static function __constructor__(win: ui.win.menu.EncyclopediaItemView, item: ui.win.menu.Encyclopedia, parent: st.ItemBase, _: h2d.Object) {
    this.view = win;
    this.item = item;
    // __constructor__@8666
    __constructor__(reg4, parent);
    // getInfo@6670
    var inf = item.getInfo();
    var isResource = false;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var study = <none>(alloc_array([missing expr], 1));
    var tier = null;
    var expectations = null;
    var rareFinds = null;
    var permitReq = null;
    // alloc_array@333
    // <none>@334
    var permitCrafts = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var blueprintCrafts = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var sources = <none>(alloc_array([missing expr], 0));
    var growsInto = null;
    var plantProps = new dynobj@10325();
    // alloc_array@333
    // <none>@334
    var products = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var adjacency = <none>(alloc_array([missing expr], 0));
    var minReq = new dynobj@10325();
    // alloc_array@333
    // <none>@334
    var variants = <none>(alloc_array([missing expr], 0));
    var variantCountStr = null;
    // alloc_array@333
    // <none>@334
    var enrichments = <none>(alloc_array([missing expr], 0));
    var enrichmentCountStr = null;
    // closure : <none>@22870
    var formatAmount = (value: Float, inf: other) -> {
      if (inf.props.depositItem != null) {
        if (inf.timeFactor != null) {
        }
        // fmt@504
        var amount = fmt(3600 * value / 1 * $Const.DepositMiningBaseTime, 2, null, null, null);
        // get@532
        // __add__@21
        return amount + $Data.attribute.byId.get("MiningSpeed").unit;
      }
      // fmt@504
      var str = fmt(value, 2, null, null, null);
      // htmlEscape@16268
      str = htmlEscape("<1", null);
      if (inf.props.geyser != null) {
        // get@532
        // __add__@21
        str = str + $Data.attribute.byId.get("FluidStorage").unit;
      }
      return str;
    };
    // closure : <none>@22871
    var setStudy = study.<none>;
    // check@14
    var ires = if (st.$ItemResource.check(item)) {
      item;
    } else {
      null;
    };
    // check@14
    var iplant = if (st.$ItemPlant.check(item)) {
      item;
    } else {
      null;
    };
    if (ires != null) {
      isResource = true;
      // get@1271
      inf = get(ires.resource);
      if (inf.items.length > 0) {
        if (inf.tier != null) {
        }
        tier = 0;
      }
      // alloc_array@333
      // <none>@334
      expectations = <none>(alloc_array([missing expr], 0));
      // getItemsExpectations@22873
      var exp = getItemsExpectations(inf, true);
      // closure : <none>@22874
      if ((a: other, b: other) -> {
        // math_round@16697
        return math_round(b.amt * 1000 - a.amt * 1000);
      } == null) {
      } else {
        // closure : <none>@22875
      }
      // sort@68
      exp.sort((a: other, b: other) -> {
        // math_round@16697
        return math_round(b.amt * 1000 - a.amt * 1000);
      }.<none>);
      while (exp.length > 0) {
        if (exp.length <= 0) {
          var e = null;
        }
        e = exp.array[0];
        0++;
        // get_game@8357
        // get@1271
        if (get(ires.resource) != null) {
        }
        // isResourceItemKnown@11363
        if (!reg4.get_game().me.progress.isResourceItemKnown(null, e.it)) {
          if (!ui.win.menu.$Encyclopedia.DEBUG) {
            var known = false;
          }
        }
        known = true;
        if (e.isSecondary) {
          if (!known) {
            continue;
          }
          if (rareFinds == null) {
            // alloc_array@333
            // <none>@334
            rareFinds = <none>(alloc_array([missing expr], 0));
          }
          if (e.it == null) {
          }
          // getCache@17608
          // push@64
        }
        var value = formatAmount(e.amt, inf);
        if (e.it == null) {
        }
        // getCache@17608
        // push@64
      }
      if (inf.props.depositItem != null) {
        var it = inf.props.depositItem;
        if (it == null) {
        } else {
          // getCache@17608
        }
        // get_game@8357
        // isItemKnown@11356
        if (!reg4.get_game().me.progress.isItemKnown(it)) {
        }
        if (!ui.win.menu.$Encyclopedia.DEBUG) {
        }
        // push@64
      }
    } else {
      if (iplant != null) {
        // get@2273
        inf = get(iplant.plant);
        var isSeed = if (inf.props.seed != null) {
          true;
        } else {
          false;
        };
        if (inf.duration.min != 0) {
          if (inf.duration.max != 0) {
            plantProps.duration = 3600 * inf.duration.min + inf.duration.max / 2;
            if (isSeed) {
            }
            plantProps.durationTitle = $Texts.farm_plant_duration;
          }
        }
        if (inf.props.bioTag != null) {
          plantProps.bioTag = inf.props.bioTag;
        }
        if (isSeed) {
          if (inf.props.seed == null) {
          } else {
            // getCache@17608
          }
          // get_game@8357
          // isItemKnown@11356
          if (!reg4.get_game().me.progress.isItemKnown(inf.props.seed)) {
          }
          if (!ui.win.menu.$Encyclopedia.DEBUG) {
          }
          plantProps.seed = {item: getCache(inf.props.seed), known: true};
          var missing = false;
          while (inf.props.grownVariants.length > 0) {
            reg50++;
            if (inf.props.grownVariants.length <= 0) {
              var v = null;
            }
            v = inf.props.grownVariants.array[0];
            // get_game@8357
            // isPlantKnown@11369
            if (!reg4.get_game().me.progress.isPlantKnown(v.plant)) {
              if (!ui.win.menu.$Encyclopedia.DEBUG) {
                known = false;
              }
            }
            known = true;
            if (known) {
              // push@64
            }
            missing = true;
          }
          if (missing) {
            // push@64
          }
          while (variants.length > 0) {
            if (variants.length <= 0) {
            }
            0++;
            if (variants.array[0].known) {
              0++;
            }
          }
          // itos@24
          // __alloc__@16
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          variantCountStr = 0 + " / " + inf.props.grownVariants.length;
        } else {
          // findPlantOrigin@21914
          var oid = findPlantOrigin(inf.id);
          if (oid != null) {
            // get_game@8357
            // isPlantKnown@11369
            if (!reg4.get_game().me.progress.isPlantKnown(oid)) {
            }
            if (!ui.win.menu.$Encyclopedia.DEBUG) {
            }
            plantProps.seed = {item: new st.ItemPlant@11614(iplant.plant), known: true};
          }
          if (inf.fruit != null) {
          }
          if (null != null) {
            // get_game@8357
            // isItemKnown@11356
            if (!reg4.get_game().me.progress.isItemKnown(inf.fruit.item)) {
            }
            if (!ui.win.menu.$Encyclopedia.DEBUG) {
            }
            // push@64
          }
          if (inf.extra != null) {
          }
          if (null != null) {
            // get_game@8357
            // isItemKnown@11356
            if (!reg4.get_game().me.progress.isItemKnown(inf.extra.item)) {
            }
            if (!ui.win.menu.$Encyclopedia.DEBUG) {
            }
            // push@64
          }
        }
        if (inf.adjacency.length > 0) {
          while (inf.adjacency.length > 0) {
            reg50++;
            if (inf.adjacency.length <= 0) {
              var adj = null;
            }
            adj = inf.adjacency.array[0];
            // push@64
          }
        }
        if (inf.requires.liquid != null) {
          // alloc_array@333
          // <none>@334
          minReq.liquid = <none>(alloc_array([missing expr], 0));
          while (inf.requires.liquid.length > 0) {
            reg50++;
            if (inf.requires.liquid.length <= 0) {
              var l = null;
            }
            l = inf.requires.liquid.array[0];
            if (l.item == null) {
            }
            // getCache@17608
            // get_game@8357
            // isItemKnown@11356
            if (!reg4.get_game().me.progress.isItemKnown(l.item)) {
              if (!ui.win.menu.$Encyclopedia.DEBUG) {
              }
            }
            // push@64
          }
        }
        if (inf.requires.temperature != null) {
          minReq.temperature = inf.requires.temperature;
        }
        if (inf.requires.light != null) {
          minReq.light = inf.requires.light;
        }
        if (inf.requires.supplements != null) {
          // alloc_array@333
          // <none>@334
          minReq.supplements = <none>(alloc_array([missing expr], 0));
          while (inf.requires.supplements.length > 0) {
            reg50++;
            if (inf.requires.supplements.length <= 0) {
              var s = null;
            }
            s = inf.requires.supplements.array[0];
            if (s.item == null) {
            }
            // getCache@17608
            // get_game@8357
            // isItemKnown@11356
            if (!reg4.get_game().me.progress.isItemKnown(s.item)) {
              if (!ui.win.menu.$Encyclopedia.DEBUG) {
              }
            }
            // push@64
          }
        }
        if (inf.requires.noSupplements != null) {
          // alloc_array@333
          // <none>@334
          minReq.noSupplements = <none>(alloc_array([missing expr], 0));
          while (inf.requires.noSupplements.length > 0) {
            reg50++;
            if (inf.requires.noSupplements.length <= 0) {
              s = null;
            }
            s = inf.requires.noSupplements.array[0];
            if (s.item == null) {
            }
            // getCache@17608
            // get_game@8357
            // isItemKnown@11356
            if (!reg4.get_game().me.progress.isItemKnown(s.item)) {
              if (!ui.win.menu.$Encyclopedia.DEBUG) {
              }
            }
            // push@64
          }
        }
        if (inf.requires.noNeighborBioTag != null) {
          minReq.noNeighborBioTag = inf.requires.noNeighborBioTag;
        }
        missing = false;
        if (inf.enrichments.length > 0) {
          while (inf.enrichments.length > 0) {
            if (inf.enrichments.length <= 0) {
            }
            var idx = 0;
            idx++;
            e = inf.enrichments.array[0];
            // get_game@8357
            // isPlantEnrichmentKnown@11370
            if (!reg4.get_game().me.progress.isPlantEnrichmentKnown(inf.id, idx)) {
              if (!ui.win.menu.$Encyclopedia.DEBUG) {
                known = false;
              }
            }
            known = true;
            if (!known) {
              missing = true;
              continue;
            }
            // get_cond@2313
            switch (get_cond(e).constructorIndex) {
              case 0:
                l = get_cond(e).0;
                // alloc_array@333
                // <none>@334
                while (e.effects.length > 0) {
                  reg110++;
                  if (e.effects.length <= 0) {
                    var ef = null;
                  }
                  ef = e.effects.array[0];
                  // push@64
                }
                new dynobj@10325()["light"] = l;
                // push@64
              case 1:
                var t = get_cond(e).0;
                // alloc_array@333
                // <none>@334
                while (e.effects.length > 0) {
                  reg110++;
                  if (e.effects.length <= 0) {
                    ef = null;
                  }
                  ef = e.effects.array[0];
                  // push@64
                }
                new dynobj@10325()["temperature"] = t;
                // push@64
              case 2:
                var sup = get_cond(e).0;
                // alloc_array@333
                // <none>@334
                while (sup.length > 0) {
                  reg108++;
                  if (sup.length <= 0) {
                    s = null;
                  }
                  s = sup.array[0];
                  if (s.item == null) {
                  }
                  // getCache@17608
                  // get_game@8357
                  // isItemKnown@11356
                  if (!reg4.get_game().me.progress.isItemKnown(s.item)) {
                    if (!ui.win.menu.$Encyclopedia.DEBUG) {
                    }
                  }
                  // push@64
                }
                new dynobj@10325()["supplements"] = <none>(alloc_array([missing expr], 0));
                // alloc_array@333
                // <none>@334
                while (e.effects.length > 0) {
                  reg108++;
                  if (e.effects.length <= 0) {
                    ef = null;
                  }
                  ef = e.effects.array[0];
                  // push@64
                }
                // push@64
              case 3:
                var tag = get_cond(e).0;
                // alloc_array@333
                // <none>@334
                while (e.effects.length > 0) {
                  reg110++;
                  if (e.effects.length <= 0) {
                    ef = null;
                  }
                  ef = e.effects.array[0];
                  // push@64
                }
                new dynobj@10325()["yesNeighborBioTag"] = tag;
                // push@64
            }
          }
        }
        if (missing) {
          // alloc_array@333
          // <none>@334
          // push@64
        }
        while (enrichments.length > 0) {
          if (enrichments.length <= 0) {
          }
          0++;
          if (enrichments.array[0].known) {
            0++;
          }
        }
        // itos@24
        // __alloc__@16
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        enrichmentCountStr = 0 + " / " + inf.enrichments.length;
      } else {
        // getInfo@6670
        inf = item.getInfo();
        while ($Data.craft.all.length > 0) {
          reg50++;
          if ($Data.craft.all.length <= 0) {
            var c = null;
          }
          c = $Data.craft.all.array[0];
          if (c.inputs.length != 0) {
            while (c.outputs.length > 0) {
              reg58++;
              if (c.outputs.length <= 0) {
              }
              if (c.outputs.array[0].item == inf.id) {
                break;
              }
            }
          }
          if (true) {
            continue;
          }
          // get_game@8357
          // isCraftKnownFromBlueprint@11380
          var isBp = reg4.get_game().me.progress.isCraftKnownFromBlueprint(c.id, null, null);
          // get_game@8357
          // isKnownCraft@11381
          if (!reg4.get_game().me.progress.isKnownCraft(c.id, false)) {
            if (!isBp) {
            }
          }
          if (ui.win.menu.$Encyclopedia.DEBUG) {
            if (isBp) {
            }
            // push@64
          }
          if (permitReq == null) {
            // closure : <none>@22876
            var find = (cid: <none>) -> {
              while ($Data.permit.all.length > 0) {
                reg6++;
                if ($Data.permit.all.length <= 0) {
                  var p = null;
                }
                p = $Data.permit.all.array[0];
                if (p.unlocks.craft != null) {
                  if (p.group != 2) {
                    while (p.unlocks.craft.length > 0) {
                      reg7++;
                      if (p.unlocks.craft.length <= 0) {
                        var c = null;
                      }
                      c = p.unlocks.craft.array[0];
                      if (c.craft == cid) {
                        return p;
                      }
                    }
                  }
                }
              }
              return null;
            };
            permitReq = find(c.id);
          }
        }
        while ($Data.resource.all.length > 0) {
          reg50++;
          if ($Data.resource.all.length <= 0) {
            var res = null;
          }
          res = $Data.resource.all.array[0];
          if (res.props.flags && 1 << 5 != 0) {
            continue;
          }
          // get_game@8357
          // isResourceKindScanned@11360
          if (!reg4.get_game().me.progress.isResourceKindScanned(res.id)) {
            if (!ui.win.menu.$Encyclopedia.DEBUG) {
              continue;
            }
          }
          // getKind@6667
          var kind = this.item.getKind();
          // getItemsExpectations@22873
          while (getItemsExpectations(res, null).length > 0) {
            if (getItemsExpectations(res, null).length <= 0) {
              e = null;
            }
            e = getItemsExpectations(res, null).array[0];
            0++;
            if (e.it == kind) {
              // get_game@8357
              // isResourceItemKnown@11363
              if (!reg4.get_game().me.progress.isResourceItemKnown(res.id, kind)) {
              }
              if (ui.win.menu.$Encyclopedia.DEBUG) {
                // push@64
                break;
              }
            }
          }
          // getKind@6667
          if (res.props.depositItem == this.item.getKind()) {
            // push@64
          }
        }
        // closure : <none>@22877
        if ((s1: other, s2: other) -> {
          // dyn_compare@16406
          return dyn_compare(s2.v, s1.v);
        } == null) {
        } else {
          // closure : <none>@22878
        }
        // sort@68
        sources.sort((s1: other, s2: other) -> {
          // dyn_compare@16406
          return dyn_compare(s2.v, s1.v);
        }.<none>);
        // getKind@6667
        setStudy(item.getKind());
        // toPlant@21912
        var plant = toPlant(inf.id);
        if (plant != null) {
          // get_game@8357
          // isPlantKnown@11369
          if (!reg4.get_game().me.progress.isPlantKnown(plant.id)) {
          }
          if (ui.win.menu.$Encyclopedia.DEBUG) {
            growsInto = {item: new st.ItemPlant@11614(iplant.plant), known: true, title: $Texts.farm_plant_grows_into};
          }
        }
      }
    }
    // getDesc@6671
    var desc = item.getDesc();
    var craftConstruction = false;
    while (reg55.length > 0) {
      if (reg55.length <= 0) {
        c = null;
      }
      c = reg55.array[0];
      0++;
      // get_where@1743
      if (get_where(c) != null) {
      }
      if (null == "Workshop_Building") {
        craftConstruction = true;
      }
    }
    if (reg55.length == 0) {
      if (reg55.length == 0) {
        if (permitReq != null) {
        }
      }
    }
    var showNoCraft = if (permitReq.group != 3) {
      true;
    } else {
      false;
    };
    // get_type@1433
    // isTypeMatching@14417
    var isKnowledge = isTypeMatching(get_type(inf), "Knowledge");
    var knowledgeLevels = null;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = desc;
    // <none>@334
    var descs = <none>(alloc_array([missing expr], 1));
    if (isKnowledge) {
      // get_game@8357
      // getKnowledgeLevel@11374
      var level = reg4.get_game().me.progress.getKnowledgeLevel(inf.id);
      var count = 0;
      var subs = 0;
      while ($Data.item.all.length > 0) {
        reg108++;
        if ($Data.item.all.length <= 0) {
          var i = null;
        }
        i = $Data.item.all.array[0];
        // get_type@1433
        // isTypeMatching@14417
        if (isTypeMatching(get_type(i), "Knowledge")) {
          if (i.props.refKnowledge == inf.id) {
            subs++;
            if (i.lootLevel == null) {
              // get_game@8357
              // getKnowledgeLevel@11374
              if (reg4.get_game().me.progress.getKnowledgeLevel(i.id) > 0) {
              }
            }
            if (i.lootLevel != null) {
              if (i.lootLevel <= level) {
              }
            }
            if (false) {
              // unshift@71
              descs.unshift(i.desc);
              count++;
            }
          }
        }
      }
      if (subs > 0) {
        knowledgeLevels = {count: count + 1, max: subs + 1};
      }
    }
    this.itemName = null;
    this.previewContent = null;
    this.tfDesc = null;
    this.itemInfoCont = null;
    this.itemInfo = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("encyclopedia-item-view", reg4, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("encyclopedia-item-view", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwindow top"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "item-name"});
    this.itemName = tmp.obj;
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwindow bottom"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "left"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "top-scene"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = item;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-types", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "info"});
    while (item.<field3>([unknown enum variant]).length > 0) {
      if (item.<field3>([unknown enum variant]).length <= 0) {
        var p = null;
      }
      p = item.<field3>([unknown enum variant]).array[0];
      0++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // appendClasses@3805
      tmp.appendClasses(p.className, null);
      // set_text@8414
    }
    if (!isKnowledge) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "top";
      new dynobj@10325()["id"] = "preview-content";
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.previewContent = tmp.obj;
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = item;
      alloc_array([missing expr], 2)[1] = true;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-scene-viewer", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
      if (tier != null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "tier"});
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = "MiningTier";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        if (tier == null) {
        } else {
          // string@388
        }
        // __add__@21
        // set_text@8414
      }
    }
    if (knowledgeLevels != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "know"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
      if (knowledgeLevels.max > knowledgeLevels.count) {
        // alloc_array@333
        alloc_array([missing expr], 3)[0] = null;
        alloc_array([missing expr], 3)[1] = knowledgeLevels.count;
        alloc_array([missing expr], 3)[2] = knowledgeLevels.max;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("progress-bar", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), null);
      }
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "descs"});
    while (descs.length > 0) {
      if (descs.length <= 0) {
        var d = null;
      }
      d = descs.array[0];
      0++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "desc"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "tf-desc"});
      this.tfDesc = tmp.obj;
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "right gscroll"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gh3";
    new dynobj@10325()["id"] = "item-info-cont";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.itemInfoCont = tmp.obj;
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = item;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-info", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "item-info"});
    this.itemInfo = tmp.obj;
    if (study.length <= 0) {
    }
    if (study.array[0] != null) {
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = item;
      if (study.length <= 0) {
      }
      alloc_array([missing expr], 2)[1] = study.array[0];
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-study", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    }
    if (sources != null) {
    }
    if (null != null) {
      if (null > 0) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "sources"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
        while (sources.length > 0) {
          if (sources.length <= 0) {
            s = null;
          }
          s = sources.array[0];
          0++;
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = s.res;
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
          // set_countStr@15895
          // closure : <none>@22879
          tmp.obj.onClick = s.<none>;
        }
      }
    }
    if (reg55 != null) {
    }
    if (null != null) {
    }
    if (null <= 0) {
    }
    if (showNoCraft) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "recipes"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      if (reg55.length > 1) {
      } else {
        if (craftConstruction) {
        }
      }
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
      if (reg55.length == 0) {
        if (showNoCraft) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "error"});
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          if (permitReq == null) {
          }
          // set_text@8414
          if (permitReq != null) {
            // alloc_array@333
            // <none>@334
            // alloc@626
            // createNew@3842
            tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "permit"});
            // closure capture
            <construct0>().0 = permitReq;
            // closure capture
            <construct0>().1 = this;
            // closure : <none>@22880
            tmp.obj.onClick = (_: other) -> {
              // get_game@8357
              // openPermit@13730
              reg0.1.get_game().ui.openPermit(reg0.0.id);
            };
            // alloc_array@333
            // <none>@334
            // alloc@626
            // createNew@3842
            tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
            // formatPermit@20772
            // set_text@8414
          }
        }
      }
      while (reg55.length > 0) {
        if (reg55.length <= 0) {
          c = null;
        }
        c = reg55.array[0];
        0++;
        // alloc_array@333
        alloc_array([missing expr], 3)[0] = c.id;
        alloc_array([missing expr], 3)[1] = null;
        alloc_array([missing expr], 3)[2] = item;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("craft-recipe", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), null);
      }
    }
    if (reg55 != null) {
    }
    if (null != null) {
      if (null > 0) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "recipes"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        if (reg55.length > 1) {
        }
        // set_text@8414
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
        while (reg55.length > 0) {
          if (reg55.length <= 0) {
            c = null;
          }
          c = reg55.array[0];
          0++;
          // alloc_array@333
          alloc_array([missing expr], 3)[0] = c.id;
          alloc_array([missing expr], 3)[1] = null;
          alloc_array([missing expr], 3)[2] = item;
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("craft-recipe", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), null);
        }
      }
    }
    if (expectations != null) {
    }
    if (null != null) {
      if (null > 0) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "loot"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
        while (expectations.length > 0) {
          if (expectations.length <= 0) {
            e = null;
          }
          e = expectations.array[0];
          0++;
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = e.item;
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
          var __attrib = e.known;
          // set_known@15894
          // initStyle@3802
          tmp.initStyle("known", __attrib);
          if (e.known) {
          }
          // set_countStr@15895
          // closure : <none>@22881
          tmp.obj.onClick = e.<none>;
        }
      }
    }
    if (rareFinds != null) {
    }
    if (null != null) {
      if (null > 0) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "loot"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
        while (rareFinds.length > 0) {
          if (rareFinds.length <= 0) {
            e = null;
          }
          e = rareFinds.array[0];
          0++;
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = e.item;
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
          __attrib = e.known;
          // set_known@15894
          // initStyle@3802
          tmp.initStyle("known", __attrib);
          // closure : <none>@22882
          tmp.obj.onClick = e.<none>;
        }
      }
    }
    if (growsInto != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "growsInto"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = growsInto.item;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      __attrib = growsInto.known;
      // set_known@15894
      // initStyle@3802
      tmp.initStyle("known", __attrib);
      // closure : <none>@22883
      tmp.obj.onClick = growsInto.<none>;
    }
    if (plantProps.seed == null) {
      if (plantProps.duration == null) {
      }
    }
    if (plantProps.bioTag != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "plantProps"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
      if (plantProps.seed != null) {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = plantProps.seed.item;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        __attrib = plantProps.seed.known;
        // set_known@15894
        // initStyle@3802
        tmp.initStyle("known", __attrib);
        // closure : <none>@22884
        tmp.obj.onClick = plantProps.<none>;
      }
      if (plantProps.duration != null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "duration"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "duration-entry"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "name-cont"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "name"});
        // set_text@8414
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "values"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "value-cont"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "value"});
        // formatTime@20759
        // set_text@8414
      }
      if (plantProps.bioTag != null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "biotag"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "biotag-entry"});
        // closure capture
        <construct0>().0 = plantProps.bioTag;
        // closure capture
        <construct0>().1 = reg4;
        // closure : <none>@22885
        tmp.obj.getTipContent = (_: other) -> {
          // getBioTagTip@22837
          return reg0.1.getBioTagTip(reg0.0);
        };
        if (plantProps.bioTag && 1 != 0) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
        }
        if (plantProps.bioTag && 2 != 0) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
        }
        if (plantProps.bioTag && 4 != 0) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
        }
      }
    }
    if (products.length > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "products"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
      while (products.length > 0) {
        if (products.length <= 0) {
          p = null;
        }
        p = products.array[0];
        0++;
        // alloc_array@333
        if (p.item == null) {
        }
        // getCache@17608
        alloc_array([missing expr], 1)[0] = getCache(p.item);
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        __attrib = p.known;
        // set_known@15894
        // initStyle@3802
        tmp.initStyle("known", __attrib);
        // closure : <none>@22886
        tmp.obj.onClick = p.<none>;
      }
    }
    if (adjacency.length > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "adjacency"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
      while (adjacency.length > 0) {
        if (adjacency.length <= 0) {
          var a = null;
        }
        a = adjacency.array[0];
        0++;
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = a.attr;
        alloc_array([missing expr], 2)[1] = a.value;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("attribute", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
      }
    }
    if (minReq.liquid == null) {
      if (minReq.supplements == null) {
        if (minReq.temperature == null) {
        }
      }
    }
    if (minReq.light != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "requirements positive"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
      if (minReq.liquid != null) {
      } else {
        // alloc_array@333
        // <none>@334
      }
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          l = null;
        }
        l = <none>(alloc_array([missing expr], 0)).array[0];
        0++;
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = l.item;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        __attrib = l.known;
        // set_known@15894
        // initStyle@3802
        tmp.initStyle("known", __attrib);
        // closure : <none>@22887
        tmp.obj.onClick = l.<none>;
      }
      if (minReq.supplements != null) {
      } else {
        // alloc_array@333
        // <none>@334
      }
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          s = null;
        }
        s = <none>(alloc_array([missing expr], 0)).array[0];
        0++;
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = s.item;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        __attrib = s.known;
        // set_known@15894
        // initStyle@3802
        tmp.initStyle("known", __attrib);
        // closure : <none>@22888
        tmp.obj.onClick = s.<none>;
      }
      if (minReq.temperature != null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "req temperature"});
        if (minReq.temperature && 1 != 0) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
        }
        if (minReq.temperature && 2 != 0) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
        }
        if (minReq.temperature && 4 != 0) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
        }
        if (minReq.temperature && 8 != 0) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
        }
      }
      if (minReq.light != null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "req light"});
        if (minReq.light && 1 != 0) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
        }
        if (minReq.light && 2 != 0) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
        }
        if (minReq.light && 4 != 0) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
        }
      }
    }
    if (minReq.noSupplements == null) {
    }
    if (minReq.noNeighborBioTag != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "requirements negative"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
      if (minReq.noSupplements != null) {
      } else {
        // alloc_array@333
        // <none>@334
      }
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          s = null;
        }
        s = <none>(alloc_array([missing expr], 0)).array[0];
        0++;
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = s.item;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        __attrib = s.known;
        // set_known@15894
        // initStyle@3802
        tmp.initStyle("known", __attrib);
        // closure : <none>@22889
        tmp.obj.onClick = s.<none>;
      }
      if (minReq.noNeighborBioTag != null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "req nobiotag"});
        if (minReq.noNeighborBioTag && 1 != 0) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
        }
        if (minReq.noNeighborBioTag && 2 != 0) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
        }
        if (minReq.noNeighborBioTag && 4 != 0) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // set_text@8414
        }
      }
    }
    if (reg48.length > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "variants"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
      while (reg48.length > 0) {
        if (reg48.length <= 0) {
          v = null;
        }
        v = reg48.array[0];
        0++;
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = v.item;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        __attrib = v.known;
        // set_known@15894
        // initStyle@3802
        tmp.initStyle("known", __attrib);
        // closure : <none>@22890
        tmp.obj.onClick = v.<none>;
      }
    }
    if (reg48.length > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "enrichments"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
      while (reg48.length > 0) {
        if (reg48.length <= 0) {
          e = null;
        }
        e = reg48.array[0];
        0++;
        if (e.known) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "enrichment-entry"});
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh4"});
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // formatEnrichmentCond@22841
          // set_text@8414
          if (e.cond.supplements != null) {
          }
          // alloc_array@333
          // <none>@334
          while (<none>(alloc_array([missing expr], 0)).length > 0) {
            if (<none>(alloc_array([missing expr], 0)).length <= 0) {
              s = null;
            }
            s = <none>(alloc_array([missing expr], 0)).array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 1)[0] = s.item;
            // <none>@334
            // alloc@626
            // createNew@3842
            tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
            // closure : <none>@22891
            tmp.obj.onClick = s.<none>;
          }
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist effects"});
          while (e.effects.length > 0) {
            if (e.effects.length <= 0) {
              ef = null;
            }
            ef = e.effects.array[0];
            0++;
            // alloc_array@333
            alloc_array([missing expr], 2)[0] = ef.attr;
            alloc_array([missing expr], 2)[1] = ef.value;
            // <none>@334
            // alloc@626
            // createNew@3842
            tmp = createNew("attribute", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
          }
        }
        if (!e.known) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "enrichment-entry"});
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh4"});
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
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist effects"});
          // alloc_array@333
          if ("Unknown" == null) {
          }
          // getCache@17608
          alloc_array([missing expr], 1)[0] = getCache("Unknown");
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
          tmp.obj.showTip = false;
        }
      }
    }
    if (this.itemInfoCont != null) {
      if (this.itemInfo != null) {
        // hasClass@3791
      }
    }
    // setClassKind@3806
    this.dom.setClassKind("type", inf.type);
  }

  function getBioTagTip(_: Int): ui.comp.tip.TitleTip {
    var title = "";
    var desc = "";
    if (biotag && 1 != 0) {
      title = $Texts.farm_plant_biotags.biotag_invasive;
      desc = $Texts.farm_plant_biotag_descs.biotag_invasive;
    } else {
      if (biotag && 2 != 0) {
        title = $Texts.farm_plant_biotags.biotag_reclusive;
        desc = $Texts.farm_plant_biotag_descs.biotag_reclusive;
      } else {
        if (biotag && 4 != 0) {
          title = $Texts.farm_plant_biotags.biotag_putrescent;
          desc = $Texts.farm_plant_biotag_descs.biotag_putrescent;
        }
      }
    }
    return new ui.comp.tip.TitleTip@2945(null, title, desc, null);
  }
}

class ui.win.menu.EncyclopediaFilteredView extends ui.comp.ItemFilteredView {
  var view: ui.win.menu.Encyclopedia;
  static var ref: domkit.CompEncyclopediaFilteredView;

  static function __constructor__(win: ui.win.menu.EncyclopediaFilteredView, items: ui.win.menu.Encyclopedia, parent: hl.types.ArrayObj, _: h2d.Object) {
    this.view = win;
    // __constructor__@15871
    __constructor__(this, items, parent);
    // closure : <none>@22866
    if (this.<none> == null) {
    } else {
      // closure : <none>@21644
    }
    // addHideFilter@15514
    this.addHideFilter(this.<none>.<none>);
    // rebuild@15483
    this.rebuild();
  }

  function buildItem(_: Dynamic): ui.comp.Element {
    var it = _tmp_it;
    var itView = new ui.comp.ItemView@4323(it.it, null, null);
    // closure : <none>@22867
    itView.getTipContent = () -> {
      return null;
    };
    // isItem@6668
    if (it.it.isItem()) {
      // get_game@8357
      // getKind@6667
      // fromKind@1425
      // contains@108
      // set_pinned@15886
    }
    if (it.count == 1) {
      // addClass@3794
      itView.dom.addClass("unknown");
    }
    return itView;
  }

  function init() {
    // init@15870
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("encyclopedia-filtered-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("encyclopedia-filtered-view", null);
    }
  }
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

static function <none>(b: ui.win.menu.Encyclopedia, _: Bool) {
  ui.win.menu.$Encyclopedia.DEBUG = reg1;
  // rebuild@10243
  b.rebuild();
}

static function <none>(itemAmount: ui.win.menu.Encyclopedia, _: st.ItemAmount) {
  // _selectItem@22824
  itemAmount._selectItem(reg1);
}

static function <none>(_: Function, _: Dynamic) {
  reg0(reg1);
}

static function <none>(itemAmount: ui.win.menu.Encyclopedia, _: st.ItemAmount) {
  // isItem@6668
  if (reg1.it.isItem()) {
    // getElement@15516
    // check@14
    if (ui.comp.$ItemView.check(itemAmount.storageCont.getElement(reg1))) {
    }
    // togglePin@15900
    null.togglePin(null);
  }
}

static function <none>(cat: ui.win.menu.Encyclopedia, _: other) {
  // syncCategory@22825
  cat.syncCategory();
}

static function <none>(_: ui.win.menu.Encyclopedia) {
  // doSelectItem@22832
  reg0.doSelectItem(ui.win.menu.$Encyclopedia.saveItem.it);
}

static function <none>() {}

static function <none>(_: other) {
  // scrollToItem@15504
  reg0.1.storageCont.scrollToItem(reg0.0);
  // closure : <none>@22863
  reg0.1.storageCont.onReflowed = () -> {
  };
}

static function <none>(it: ui.win.menu.EncyclopediaFilteredView, _: st.ItemAmount): Bool {
  if (it.nameFilter != null) {
    if (it.nameFilter.text != "") {
      // toLowerCase@1
      // toLowerCase@1
      // indexOf@5
    }
  }
  if (reg1.it.<field6>().toLowerCase().indexOf(it.nameFilter.text.toLowerCase(), null) == -1) {
  }
  return false;
}

static function <none>(): h2d.Object {
  return null;
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.EncyclopediaFilteredView {
  return new ui.win.menu.EncyclopediaFilteredView@14719(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(value: Float, inf: other): <none> {
  if (inf.props.depositItem != null) {
    if (inf.timeFactor != null) {
    }
    // fmt@504
    var amount = fmt(3600 * value / 1 * $Const.DepositMiningBaseTime, 2, null, null, null);
    // get@532
    // __add__@21
    return amount + $Data.attribute.byId.get("MiningSpeed").unit;
  }
  // fmt@504
  var str = fmt(value, 2, null, null, null);
  // htmlEscape@16268
  str = htmlEscape("<1", null);
  if (inf.props.geyser != null) {
    // get@532
    // __add__@21
    str = str + $Data.attribute.byId.get("FluidStorage").unit;
  }
  return str;
}

static function <none>(c: other): Bool {
  if (c.where == "Workshop_Science") {
  }
  return false;
}

static function <none>(k: hl.types.ArrayObj, _: <none>) {
  // closure : <none>@22872
  // getRecipe@20637
  if (k.length <= 0) {
    // __expand@84
    k.__expand(0);
  }
  k.array[0] = getRecipe(reg1, true, (c: other) -> {
    if (c.where == "Workshop_Science") {
    }
    return false;
  });
}

static function <none>(a: other, b: other): Int {
  // math_round@16697
  return math_round(b.amt * 1000 - a.amt * 1000);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(cid: <none>): other {
  while ($Data.permit.all.length > 0) {
    reg6++;
    if ($Data.permit.all.length <= 0) {
      var p = null;
    }
    p = $Data.permit.all.array[0];
    if (p.unlocks.craft != null) {
      if (p.group != 2) {
        while (p.unlocks.craft.length > 0) {
          reg7++;
          if (p.unlocks.craft.length <= 0) {
            var c = null;
          }
          c = p.unlocks.craft.array[0];
          if (c.craft == cid) {
            return p;
          }
        }
      }
    }
  }
  return null;
}

static function <none>(s1: other, s2: other): Int {
  // dyn_compare@16406
  return dyn_compare(s2.v, s1.v);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: other) {
  // selectItem@15831
  selectItem(reg0.res);
}

static function <none>(_: other) {
  // get_game@8357
  // openPermit@13730
  reg0.1.get_game().ui.openPermit(reg0.0.id);
}

static function <none>(_: other) {
  // selectItem@15831
  selectItem(reg0.item);
}

static function <none>(_: other) {
  // selectItem@15831
  selectItem(reg0.item);
}

static function <none>(_: other) {
  // selectItem@15831
  selectItem(reg0.item);
}

static function <none>(_: other) {
  // selectItem@15831
  selectItem(reg0.seed.item);
}

static function <none>(_: other): ui.comp.tip.TitleTip {
  // getBioTagTip@22837
  return reg0.1.getBioTagTip(reg0.0);
}

static function <none>(_: other) {
  if (reg0.item == null) {
  } else {
    // getCache@17608
  }
  // selectItem@15831
  selectItem(getCache(reg0.item));
}

static function <none>(_: other) {
  // selectItem@15831
  selectItem(reg0.item);
}

static function <none>(_: other) {
  // selectItem@15831
  selectItem(reg0.item);
}

static function <none>(_: other) {
  // selectItem@15831
  selectItem(reg0.item);
}

static function <none>(_: other) {
  // selectItem@15831
  selectItem(reg0.item);
}

static function <none>(_: other) {
  // selectItem@15831
  selectItem(reg0.item);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.EncyclopediaItemView {
  return new ui.win.menu.EncyclopediaItemView@14717(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: other) {
  if (!reg0.0.locked) {
    // get_game@8357
    // openPermit@13730
    reg0.1.get_game().ui.openPermit(reg0.0.permit.id);
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.ItemStudy {
  return new ui.win.menu.ItemStudy@16101(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

