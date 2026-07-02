// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.Planet extends ent.SpaceObject {
  var inf: other;
  var instances: hxbit.ArrayProxyData;
  var res: st.PlanetResourceManager;
  var groundBuildings: hxbit.ArrayProxyData;
  var spaceBases: hxbit.ArrayProxyData;
  var emptyShips: hxbit.ArrayProxyData;
  var data: other;
  var staticGenKey: Int;
  var planetObj: prefab.planet.PlanetObject;
  var query: lib.SpaceQuery;
  var beacons: hl.types.ArrayObj;
  var clientGroundBuildings: hl.types.ArrayObj;
  var baseTemperature: Float;
  var fx: hl.types.ArrayObj;
  static var __clid: Int;

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.Planet) {
    var v = __this.inf;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      var fbits = 0;
      if (v.attributes != null) {
        fbits = fbits || 1;
      }
      if (v.id != null) {
        fbits = fbits || 2;
      }
      if (v.name != null) {
        fbits = fbits || 4;
      }
      if (v.props != null) {
        fbits = fbits || 8;
      }
      if (v.resources != null) {
        fbits = fbits || 16;
      }
      // addInt@5121
      __ctx.addInt(fbits + 1);
      if (fbits && 1 != 0) {
        if (v.attributes == null) {
          // addByte@5118
          __ctx.addByte(0);
        } else {
          // addInt@5121
          __ctx.addInt(v.attributes.length + 1);
          while (v.attributes.length > 0) {
            if (v.attributes.length <= 0) {
            }
            0++;
            if (v.attributes.array[0] == null) {
              // addByte@5118
              __ctx.addByte(0);
            }
            if (v.attributes.array[0].attribute != null) {
            }
            if (v.attributes.array[0].value != null) {
            }
            // addInt@5121
            __ctx.addInt(0 || 1 || 2 + 1);
            if (0 || 1 || 2 && 1 != 0) {
              // addString@5139
              __ctx.addString(v.attributes.array[0].attribute);
            }
            if (0 || 1 || 2 && 2 != 0) {
              if (v.attributes.array[0].value == null) {
                // addByte@5118
                __ctx.addByte(0);
              }
              // addByte@5118
              __ctx.addByte(1);
              // addFloat@5124
              __ctx.addFloat(v.attributes.array[0].value);
            }
          }
        }
      }
      if (fbits && 2 != 0) {
        // addString@5139
        __ctx.addString(v.id);
      }
      if (fbits && 4 != 0) {
        // addString@5139
        __ctx.addString(v.name);
      }
      if (fbits && 8 != 0) {
        v = v.props;
        if (v == null) {
          // addByte@5118
          __ctx.addByte(0);
        } else {
          fbits = 0;
          if (v.flags != null) {
            fbits = fbits || 1;
          }
          if (v.poiCount != null) {
            fbits = fbits || 2;
          }
          if (v.prefab != null) {
            fbits = fbits || 4;
          }
          if (v.resourcesPlacementSeed != null) {
            fbits = fbits || 8;
          }
          if (v.scale != null) {
            fbits = fbits || 16;
          }
          // addInt@5121
          __ctx.addInt(fbits + 1);
          if (fbits && 1 != 0) {
            if (v.flags == null) {
              // addByte@5118
              __ctx.addByte(0);
            } else {
              // addByte@5118
              __ctx.addByte(1);
              // addInt@5121
              __ctx.addInt(v.flags);
            }
          }
          if (fbits && 2 != 0) {
            if (v.poiCount == null) {
              // addByte@5118
              __ctx.addByte(0);
            } else {
              // addByte@5118
              __ctx.addByte(1);
              // addInt@5121
              __ctx.addInt(v.poiCount);
            }
          }
          if (fbits && 4 != 0) {
            // addString@5139
            __ctx.addString(v.prefab);
          }
          if (fbits && 8 != 0) {
            if (v.resourcesPlacementSeed == null) {
              // addByte@5118
              __ctx.addByte(0);
            } else {
              // addByte@5118
              __ctx.addByte(1);
              // addInt@5121
              __ctx.addInt(v.resourcesPlacementSeed);
            }
          }
          if (fbits && 16 != 0) {
            if (v.scale == null) {
              // addByte@5118
              __ctx.addByte(0);
            } else {
              // addByte@5118
              __ctx.addByte(1);
              // addFloat@5124
              __ctx.addFloat(v.scale);
            }
          }
        }
      }
      if (fbits && 16 != 0) {
        if (v.resources == null) {
          // addByte@5118
          __ctx.addByte(0);
        } else {
          // addInt@5121
          __ctx.addInt(v.resources.length + 1);
          while (v.resources.length > 0) {
            if (v.resources.length <= 0) {
            }
            0++;
            if (v.resources.array[0] == null) {
              // addByte@5118
              __ctx.addByte(0);
            }
            if (v.resources.array[0].group != null) {
            }
            if (v.resources.array[0].poiIndex != null) {
            }
            if (v.resources.array[0].resource != null) {
            }
            // addInt@5121
            __ctx.addInt(0 || 1 || 2 || 4 + 1);
            if (0 || 1 || 2 || 4 && 1 != 0) {
              // addString@5139
              __ctx.addString(v.resources.array[0].group);
            }
            if (0 || 1 || 2 || 4 && 2 != 0) {
              if (v.resources.array[0].poiIndex == null) {
                // addByte@5118
                __ctx.addByte(0);
              }
              // addByte@5118
              __ctx.addByte(1);
              // addInt@5121
              __ctx.addInt(v.resources.array[0].poiIndex);
            }
            if (0 || 1 || 2 || 4 && 4 != 0) {
              // addString@5139
              __ctx.addString(v.resources.array[0].resource);
            }
          }
        }
      }
    }
    if (__this.instances == null) {
    }
    if (__this.instances.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.instances.array.length + 1);
      while (__this.instances.array.length > 0) {
        if (__this.instances.array.length <= 0) {
        }
        0++;
        // addInt64@5123
        __ctx.addInt64(__this.instances.array.bytes[0 << 3]);
      }
    }
    if (__this.res == null) {
    } else {
      if (__this.res. == null) {
        __this.res. = __this.res;
      }
    }
    __ctx.input(__this.res);
    if (__ctx.visibilityGroups && 8 != 0) {
      if (__this.groundBuildings == null) {
      }
      if (__this.groundBuildings.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.groundBuildings.array.length + 1);
        while (__this.groundBuildings.array.length > 0) {
          if (__this.groundBuildings.array.length <= 0) {
          }
          0++;
          if (__this.groundBuildings.array.array[0] == null) {
          }
          if (__this.groundBuildings.array.array[0]. == null) {
            __this.groundBuildings.array.array[0]. = __this.groundBuildings.array.array[0];
          }
          __ctx.input(__this.groundBuildings.array.array[0]);
        }
      }
    }
    if (__ctx.visibilityGroups && 8 != 0) {
      if (__this.spaceBases == null) {
      }
      if (__this.spaceBases.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.spaceBases.array.length + 1);
        while (__this.spaceBases.array.length > 0) {
          if (__this.spaceBases.array.length <= 0) {
          }
          0++;
          if (__this.spaceBases.array.array[0] == null) {
          }
          if (__this.spaceBases.array.array[0]. == null) {
            __this.spaceBases.array.array[0]. = __this.spaceBases.array.array[0];
          }
          __ctx.input(__this.spaceBases.array.array[0]);
        }
      }
    }
    if (__ctx.visibilityGroups && 8 != 0) {
      if (__this.emptyShips == null) {
      }
      if (__this.emptyShips.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.emptyShips.array.length + 1);
        while (__this.emptyShips.array.length > 0) {
          if (__this.emptyShips.array.length <= 0) {
          }
          0++;
          if (__this.emptyShips.array.array[0] == null) {
          }
          if (__this.emptyShips.array.array[0]. == null) {
            __this.emptyShips.array.array[0]. = __this.emptyShips.array.array[0];
          }
          __ctx.input(__this.emptyShips.array.array[0]);
        }
      }
    }
    v = __this.data;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      fbits = 0;
      if (v.choices != null) {
        fbits = fbits || 1;
      }
      if (v.gradientInfo != null) {
        fbits = fbits || 2;
      }
      if (v.pois != null) {
        fbits = fbits || 4;
      }
      // addInt@5121
      __ctx.addInt(fbits + 1);
      if (fbits && 1 != 0) {
        if (v.choices == null) {
          // addByte@5118
          __ctx.addByte(0);
        } else {
          // addInt@5121
          __ctx.addInt(v.choices.length + 1);
          while (v.choices.length > 0) {
            if (v.choices.length <= 0) {
            }
            0++;
            if (v.choices.array[0] == null) {
              // addByte@5118
              __ctx.addByte(0);
            }
            if (v.choices.array[0].id != null) {
            }
            // addInt@5121
            __ctx.addInt(0 || 1 + 1);
            // addInt@5121
            __ctx.addInt(v.choices.array[0].file);
            // addInt@5121
            __ctx.addInt(v.choices.array[0].group);
            if (0 || 1 && 1 != 0) {
              // addString@5139
              __ctx.addString(v.choices.array[0].id);
            }
            // addInt@5121
            __ctx.addInt(v.choices.array[0].index);
          }
        }
      }
      if (fbits && 2 != 0) {
        v = v.gradientInfo;
        if (v == null) {
          // addByte@5118
          __ctx.addByte(0);
        } else {
          fbits = 0;
          if (v.atmo != null) {
            fbits = fbits || 1;
          }
          if (v.name != null) {
            fbits = fbits || 2;
          }
          if (v.rendererFXVolume != null) {
            fbits = fbits || 4;
          }
          // addInt@5121
          __ctx.addInt(fbits + 1);
          if (fbits && 1 != 0) {
            // addString@5139
            __ctx.addString(v.atmo);
          }
          if (fbits && 2 != 0) {
            // addString@5139
            __ctx.addString(v.name);
          }
          if (fbits && 4 != 0) {
            // addString@5139
            __ctx.addString(v.rendererFXVolume);
          }
        }
      }
      if (fbits && 4 != 0) {
        if (v.pois == null) {
          // addByte@5118
          __ctx.addByte(0);
        } else {
          // addInt@5121
          __ctx.addInt(v.pois.length + 1);
          while (v.pois.length > 0) {
            if (v.pois.length <= 0) {
            }
            0++;
            if (v.pois.array[0] == null) {
              // addByte@5118
              __ctx.addByte(0);
            }
            // addInt@5121
            __ctx.addInt(0 + 1);
            // addFloat@5124
            __ctx.addFloat(v.pois.array[0].hscale);
            // addFloat@5124
            __ctx.addFloat(v.pois.array[0].lat);
            // addFloat@5124
            __ctx.addFloat(v.pois.array[0].lon);
            // addFloat@5124
            __ctx.addFloat(v.pois.array[0].offset);
            // addFloat@5124
            __ctx.addFloat(v.pois.array[0].rot);
            // addFloat@5124
            __ctx.addFloat(v.pois.array[0].size);
          }
        }
      }
      // addInt@5121
      __ctx.addInt(v.uid);
    }
    // addInt@5121
    __ctx.addInt(__this.staticGenKey);
  }

  static function __constructor__(s: ent.Planet, inf: ent.System, data: other, _: other) {
    // alloc_array@333
    // <none>@334
    this.fx = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.clientGroundBuildings = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.beacons = <none>(alloc_array([missing expr], 0));
    this.query = new lib.SpaceQuery@981();
    // __constructor__@5522
    __constructor__(this, s);
    // set_inf@7263
    // set_data@7279
    // set_res@7269
    // getClass@15771
    if (getClass(this) == ent.$Planet) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.Planet) {
    // getInt@5133
    var fbits = __ctx.getInt();
    var v0 = if (fbits == 0) {
      null;
    } else {
      fbits--;
      var resources_ = null;
      var props_ = null;
      var name_ = null;
      var id_ = null;
      var attributes_ = null;
      if (fbits && 1 != 0) {
        // getInt@5133
        if (__ctx.getInt() == 0) {
        } else {
          __ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          while (__ctx.getInt() > 0) {
            reg17++;
            // getInt@5133
            if (__ctx.getInt() == 0) {
              var e2 = null;
            }
            __ctx.getInt()--;
            if (__ctx.getInt() && 1 != 0) {
              // getString@5142
            }
            if (__ctx.getInt() && 2 != 0) {
              reg20++;
              __ctx.inPos = reg20;
              // get@351
              if (__ctx.input.get(__ctx.inPos) == 0) {
              }
              // getFloat@358
              __ctx.inPos = __ctx.inPos + 4;
            }
            e2 = {attribute: __ctx.getString(), value: __ctx.input.getFloat(__ctx.inPos)};
            if (<none>(alloc_array([missing expr], 0)).length <= 0) {
              // __expand@84
              <none>(alloc_array([missing expr], 0)).__expand(0);
            }
            <none>(alloc_array([missing expr], 0)).array[0] = e2;
          }
        }
        attributes_ = <none>(alloc_array([missing expr], 0));
      }
      if (fbits && 2 != 0) {
        // getString@5142
        id_ = __ctx.getString();
      }
      if (fbits && 4 != 0) {
        // getString@5142
        name_ = __ctx.getString();
      }
      if (fbits && 8 != 0) {
        // getInt@5133
        fbits = __ctx.getInt();
        props_ = if (fbits == 0) {
          null;
        } else {
          fbits--;
          var scale_ = null;
          var resourcesPlacementSeed_ = null;
          var prefab_ = null;
          var poiCount_ = null;
          var flags_ = null;
          if (fbits && 1 != 0) {
            reg12++;
            __ctx.inPos = reg12;
            // get@351
            flags_ = if (__ctx.input.get(__ctx.inPos) == 0) {
              null;
            } else {
              // getInt@5133
              var v3 = __ctx.getInt();
              v3;
            };
          }
          if (fbits && 2 != 0) {
            reg12++;
            __ctx.inPos = reg12;
            // get@351
            poiCount_ = if (__ctx.input.get(__ctx.inPos) == 0) {
              null;
            } else {
              // getInt@5133
              __ctx.getInt();
            };
          }
          if (fbits && 4 != 0) {
            // getString@5142
            prefab_ = __ctx.getString();
          }
          if (fbits && 8 != 0) {
            reg12++;
            __ctx.inPos = reg12;
            // get@351
            resourcesPlacementSeed_ = if (__ctx.input.get(__ctx.inPos) == 0) {
              null;
            } else {
              // getInt@5133
              __ctx.getInt();
            };
          }
          if (fbits && 16 != 0) {
            reg12++;
            __ctx.inPos = reg12;
            // get@351
            scale_ = if (__ctx.input.get(__ctx.inPos) == 0) {
              null;
            } else {
              // getFloat@358
              __ctx.inPos = __ctx.inPos + 4;
              __ctx.input.getFloat(__ctx.inPos);
            };
          }
          {flags: flags_, poiCount: poiCount_, prefab: prefab_, resourcesPlacementSeed: resourcesPlacementSeed_, scale: scale_};
        };
      }
      if (fbits && 16 != 0) {
        // getInt@5133
        if (__ctx.getInt() == 0) {
        } else {
          __ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          while (__ctx.getInt() > 0) {
            reg17++;
            // getInt@5133
            if (__ctx.getInt() == 0) {
              e2 = null;
            }
            __ctx.getInt()--;
            if (__ctx.getInt() && 1 != 0) {
              // getString@5142
            }
            if (__ctx.getInt() && 2 != 0) {
              reg20++;
              __ctx.inPos = reg20;
              // get@351
              if (__ctx.input.get(__ctx.inPos) == 0) {
              }
              // getInt@5133
            }
            if (__ctx.getInt() && 4 != 0) {
              // getString@5142
            }
            e2 = {group: __ctx.getString(), poiIndex: __ctx.getInt(), resource: __ctx.getString()};
            if (<none>(alloc_array([missing expr], 0)).length <= 0) {
              // __expand@84
              <none>(alloc_array([missing expr], 0)).__expand(0);
            }
            <none>(alloc_array([missing expr], 0)).array[0] = e2;
          }
        }
        resources_ = <none>(alloc_array([missing expr], 0));
      }
      {attributes: attributes_, id: id_, name: name_, props: props_, resources: resources_};
    };
    // set_inf@7263
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_bytes@14396
      // allocGUID@59
      while (__ctx.getInt() > 0) {
        reg12++;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        var e0 = __ctx.input.getInt64(__ctx.inPos);
        if (allocGUID(alloc_bytes(0), 0).length <= 0) {
          // __expand@128
          allocGUID(alloc_bytes(0), 0).__expand(0);
        }
        allocGUID(alloc_bytes(0), 0).bytes[0 << 3] = e0;
      }
    }
    if (allocGUID(alloc_bytes(0), 0) == null) {
    }
    // set_instances@7266
    // set_res@7269
    if (__ctx.visibilityGroups && 8 != 0) {
      // getInt@5133
      if (__ctx.getInt() == 0) {
      } else {
        __ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (__ctx.getInt() > 0) {
          reg12++;
          e0 = __ctx.usedStructs(ent.$Building, ent.$Building.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_groundBuildings@7272
    } else {
      // set_groundBuildings@7272
    }
    if (__ctx.visibilityGroups && 8 != 0) {
      // getInt@5133
      if (__ctx.getInt() == 0) {
      } else {
        __ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (__ctx.getInt() > 0) {
          reg12++;
          e0 = __ctx.usedStructs(ent.$SpaceBase, ent.$SpaceBase.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_spaceBases@7192
    } else {
      // set_spaceBases@7192
    }
    if (__ctx.visibilityGroups && 8 != 0) {
      // getInt@5133
      if (__ctx.getInt() == 0) {
      } else {
        __ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (__ctx.getInt() > 0) {
          reg12++;
          e0 = __ctx.usedStructs(ent.$Ship, ent.$Ship.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_emptyShips@7193
    } else {
      // set_emptyShips@7193
    }
    // getInt@5133
    fbits = __ctx.getInt();
    if (fbits == 0) {
      // set_data@7279
    } else {
      fbits--;
      var pois_ = null;
      var gradientInfo_ = null;
      var choices_ = null;
      if (fbits && 1 != 0) {
        // getInt@5133
        if (__ctx.getInt() == 0) {
        } else {
          __ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          while (__ctx.getInt() > 0) {
            reg17++;
            // getInt@5133
            if (__ctx.getInt() == 0) {
              var e1 = null;
            }
            __ctx.getInt()--;
            // getInt@5133
            // getInt@5133
            if (__ctx.getInt() && 1 != 0) {
              // getString@5142
            }
            // getInt@5133
            e1 = {file: __ctx.getInt(), group: __ctx.getInt(), id: __ctx.getString(), index: __ctx.getInt()};
            if (<none>(alloc_array([missing expr], 0)).length <= 0) {
              // __expand@84
              <none>(alloc_array([missing expr], 0)).__expand(0);
            }
            <none>(alloc_array([missing expr], 0)).array[0] = e1;
          }
        }
        choices_ = <none>(alloc_array([missing expr], 0));
      }
      if (fbits && 2 != 0) {
        // getInt@5133
        fbits = __ctx.getInt();
        gradientInfo_ = if (fbits == 0) {
          null;
        } else {
          fbits--;
          var rendererFXVolume_ = null;
          name_ = null;
          var atmo_ = null;
          if (fbits && 1 != 0) {
            // getString@5142
            atmo_ = __ctx.getString();
          }
          if (fbits && 2 != 0) {
            // getString@5142
            name_ = __ctx.getString();
          }
          if (fbits && 4 != 0) {
            // getString@5142
            rendererFXVolume_ = __ctx.getString();
          }
          {atmo: atmo_, name: name_, rendererFXVolume: rendererFXVolume_};
        };
      }
      if (fbits && 4 != 0) {
        // getInt@5133
        if (__ctx.getInt() == 0) {
        } else {
          __ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          while (__ctx.getInt() > 0) {
            reg17++;
            // getInt@5133
            if (__ctx.getInt() == 0) {
              e1 = null;
            }
            __ctx.getInt()--;
            // getFloat@358
            __ctx.inPos = __ctx.inPos + 4;
            // getFloat@358
            __ctx.inPos = __ctx.inPos + 4;
            // getFloat@358
            __ctx.inPos = __ctx.inPos + 4;
            // getFloat@358
            __ctx.inPos = __ctx.inPos + 4;
            // getFloat@358
            __ctx.inPos = __ctx.inPos + 4;
            // getFloat@358
            __ctx.inPos = __ctx.inPos + 4;
            e1 = {hscale: __ctx.input.getFloat(__ctx.inPos), lat: __ctx.input.getFloat(__ctx.inPos), lon: __ctx.input.getFloat(__ctx.inPos), offset: __ctx.input.getFloat(__ctx.inPos), rot: __ctx.input.getFloat(__ctx.inPos), size: __ctx.input.getFloat(__ctx.inPos)};
            if (<none>(alloc_array([missing expr], 0)).length <= 0) {
              // __expand@84
              <none>(alloc_array([missing expr], 0)).__expand(0);
            }
            <none>(alloc_array([missing expr], 0)).array[0] = e1;
          }
        }
        pois_ = <none>(alloc_array([missing expr], 0));
      }
      // getInt@5133
      var uid_ = __ctx.getInt();
      // set_data@7279
    }
    // getInt@5133
    // set_staticGenKey@7282
  }

  function set_spaceBases(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.spaceBases != g) {
      // networkSetBit@5031
      this.networkSetBit(11);
      if (g != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        g.bindHost(this, 11);
      }
    }
    this.spaceBases = g;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      get_value(st.$State.CURRENT_MODE).0.physics.dirty = true;
    }
    return this.spaceBases;
  }

  function set_emptyShips(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.emptyShips != e) {
      // networkSetBit@5031
      this.networkSetBit(12);
      if (e != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        e.bindHost(this, 12);
      }
    }
    this.emptyShips = e;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      get_value(st.$State.CURRENT_MODE).0.physics.dirty = true;
    }
    return this.emptyShips;
  }

  function get_isAsteroid(): Bool {
    return false;
  }

  function isWorldState(): Bool {
    return true;
  }

  function getData(): other {
    return this.data;
  }

  function init() {
    // init@5366
    reg1.init();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      if (reg1.spaceBases != null) {
        while (reg1.spaceBases.array.length > 0) {
          reg8--;
          if (reg1.spaceBases.array.length <= reg8) {
          }
          if (reg1.spaceBases.array.array[reg8] == null) {
            // remove@74
            if (reg1.spaceBases.array.remove(reg1.spaceBases.array.array[reg8])) {
              if (reg1.spaceBases.obj != null) {
              }
            }
          }
        }
      }
      if (this.emptyShips != null) {
        while (this.emptyShips.array.length > 0) {
          reg8--;
          if (this.emptyShips.array.length <= reg8) {
          }
          if (this.emptyShips.array.array[reg8] == null) {
            // remove@74
            if (this.emptyShips.array.remove(this.emptyShips.array.array[reg8])) {
              if (this.emptyShips.obj != null) {
              }
            }
          }
        }
      }
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      if (this.inf.props.prefab != null) {
        // load@14468
        // closure : <none>@22414
        // watch@4615
        load(this.inf.props.prefab).watch(this.<none>);
      }
    }
    // calcBaseTemperature@7229
    this.baseTemperature = reg1.calcBaseTemperature();
  }

  function dailyCheck(_: Function) {
    // alloc_array@333
    // <none>@334
    if (this.spaceBases == null) {
    }
    while (this.spaceBases.array.length > 0) {
      reg11++;
      if (this.spaceBases.array.length <= 0) {
        var s = null;
      }
      s = this.spaceBases.array.array[0];
      // push@64
    }
    var abandoned = <none>(alloc_array([missing expr], 0));
    while (abandoned.length > 5) {
      // random@386
      if (abandoned.length <= random(abandoned.length)) {
        s = null;
      }
      s = abandoned.array[random(abandoned.length)];
      // remove@74
      // get_value@15807
      switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
        case 0:
        case 1:
      }
      // remove@5078
      s.remove();
    }
  }

  function hasServerRegularUpdate(): Bool {
    return true;
  }

  function allowAccess(_: st.Player): Bool {
    return true;
  }

  function initInteractive() {}

  function getPreloads(_: other): hl.types.ArrayObj {
    // getPreloads@5374
    var arr = this.getPreloads(when);
    // getPotentialList@8062
    while (this.res.getPotentialList(null, null, null).length > 0) {
      if (this.res.getPotentialList(null, null, null).length <= 0) {
        var r = null;
      }
      r = this.res.getPotentialList(null, null, null).array[0];
      0++;
      // get@532
      var inf = $Data.resource.byId.get(r);
      var vis = inf.visuals;
      if (vis.models != null) {
      }
      // alloc_array@333
      // <none>@334
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        reg10++;
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          var v = null;
        }
        v = <none>(alloc_array([missing expr], 0)).array[0];
        // load@14468
        // push@64
      }
      if (vis.model != null) {
        // load@14468
        // push@64
      }
    }
    return arr;
  }

  function serverRegularUpdate(_: Float) {
    // get_system@5483
    // hasPlayers@5544
    if (!this.get_system().hasPlayers()) {
      return;
    }
    if (this.emptyShips.array.length > 20) {
      // get_value@15807
      switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
        case 0:
        case 1:
      }
      var delay = get_value(st.$State.CURRENT_MODE).0.state.time - $Const.HOUR;
      if (this.emptyShips == null) {
      }
      while (this.emptyShips.array.length > 0) {
        reg10++;
        if (this.emptyShips.array.length <= 0) {
          var s = null;
        }
        s = this.emptyShips.array.array[0];
        if (s != null) {
          if (s.lastUser != null) {
          }
        }
        if (!s.lastUser.connected) {
          // remove@74
          if (this.emptyShips.array.remove(s)) {
            if (this.emptyShips.obj != null) {
            }
          }
          break;
        }
      }
    }
  }

  function getModel(): hxd.res.Resource {
    return new logic.gen.PlanetGenPrefab@14308(this.data);
  }

  function makeHud(): h2d.Object {
    return new ui.comp.hud.SpaceObjectHud@12247(null, this.getName(), this, [missing expr], null);
  }

  function initObject() {
    // initObject@5380
    this.initObject();
    // closure : <none>@22419
    // find@3897
    this.planetObj = this.obj.find((o: h3d.scene.Object) -> {
      // check@14
      if (prefab.planet.$PlanetObject.check(o)) {
      }
      return null;
    });
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (get_value(st.$State.CURRENT_MODE).0.ctrl != null) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (get_value(st.$State.CURRENT_MODE).0.ctrl == get_value(st.$State.CURRENT_MODE).0.persoCtrl) {
      }
    }
    if (false) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (get_value(st.$State.CURRENT_MODE).0.me.persona.location != null) {
      }
    }
    if (false) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (get_value(st.$State.CURRENT_MODE).0.me.persona.location.constructorIndex == 2) {
        var p = get_value(st.$State.CURRENT_MODE).0.me.persona.location.0;
        if (p == this) {
          // walking@7362
          this.planetObj.walking(true);
        }
      }
    }
    if ($Main.PREFS.debugResources) {
      if (this.planetObj != null) {
        var g = new h3d.scene.Graphics@2284(this.obj);
        // set_castShadows@4571
        while (this.planetObj.planetPrefab.stamps.length > 0) {
          if (this.planetObj.planetPrefab.stamps.length <= 0) {
            p = null;
          }
          p = this.planetObj.planetPrefab.stamps.array[0];
          0++;
          // getSize@7218
          // math_sin@16701
          // math_cos@16700
          var pos.x = this.getSize() * math_sin(p.latitude * 3.141592653589793) * math_cos(p.longitude * 3.141592653589793 * 2);
          // math_sin@16701
          // math_sin@16701
          var pos.y = this.getSize() * math_sin(p.latitude * 3.141592653589793) * math_sin(p.longitude * 3.141592653589793 * 2);
          // math_cos@16700
          var pos.z = this.getSize() * math_cos(p.latitude * 3.141592653589793);
          // moveTo@4451
          g.moveTo(pos.x, pos.y, pos.z);
          // lineStyle@4447
          g.lineStyle(1, 16776960, null);
          // lineTo@4453
          g.lineTo(pos.x * 1.5, pos.y * 1.5, pos.z * 1.5);
        }
      }
    }
    // closure : <none>@22420
    // findAll@3898
    this.fx = this.obj.findAll((o: h3d.scene.Object) -> {
      // check@14
      if (hrt.prefab.fx.$FXAnimation.check(o)) {
      }
      return null;
    }, null);
  }

  function initCullingCollider(_: h3d.scene.Object) {
    while (o.children.length > 0) {
      if (o.children.length <= 0) {
        var c = null;
      }
      c = o.children.array[0];
      0++;
      // isOfType@387
      if (isOfType(c, prefab.planet.$PlanetObject)) {
        continue;
      }
      // initCullingCollider@5381
      this.initCullingCollider(c);
    }
  }

  function initHud(_: h2d.Object) {
    // initHud@5400
    this.initHud(content);
    if (this.hud != null) {
      if (this.hud.isGalaxy) {
        this.hud.offsetX = 0;
      } else {
        this.hud.offsetZ = 0;
      }
    }
  }

  function playerVisibility(from: other, _: st.Player): Bool {
    if (group == [unknown enum variant]) {
      if (from.currentShip != null) {
      }
      if (from.persona.cinematicSystem != null) {
      }
      // get_system@5483
      if (from.persona.currentSystem != this.get_system()) {
        return false;
      }
      if (from.persona.location.constructorIndex == 3) {
        var b = from.persona.location.0;
        if (b.planet == this) {
          return true;
        }
      }
      if (from.currentShip != null) {
      }
      // rawDistance@5420
      // getOrbitSize@7220
    }
    return false;
    // playerVisibility@5489
    return this.playerVisibility(group, from);
  }

  function getName(): <none> {
    if (this.inf.name != null) {
      return this.inf.name;
    }
    var index = 1;
    // get_system@5483
    if (this.get_system().planets == null) {
    }
    while (this.get_system().planets.array.length > 0) {
      reg10++;
      if (this.get_system().planets.array.length <= 0) {
        var p = null;
      }
      p = this.get_system().planets.array.array[0];
      if (p.<field92>()) {
        continue;
      }
      if (p == this) {
        break;
      }
      index++;
    }
    // get_system@5483
    // __add__@21
    // toRoman@502
    // __add__@21
    return this.get_system().inf.name + " " + toRoman(index);
  }

  function getInstanceEntrance(opt: <none>, _: other): ent.b.InstanceEntrance {
    if (opt == null) {
    }
    if (this.groundBuildings == null) {
    }
    while (this.groundBuildings.array.length > 0) {
      reg9++;
      if (this.groundBuildings.array.length <= 0) {
        var b2 = null;
      }
      b2 = this.groundBuildings.array.array[0];
      // check@14
      if (ent.b.$InstanceEntrance.check(b2)) {
        var ent = b2;
      }
      ent = null;
      if (ent != null) {
        // fromKind@811
        if (ent.instanceType == fromKind(kind)) {
          return ent;
        }
      }
    }
    if (true) {
      return null;
    }
    if (this.instances != null) {
      // fromKind@811
      // indexOf@110
      if (0 > this.instances.array.indexOf(fromKind(kind), null)) {
      }
    }
    if (true) {
      // string@388
      // __add__@21
      if (kind == null) {
      }
      // __add__@21
      // thrown@23
      throw thrown(string(this) + " has no instance " + kind)
    }
    ent = new ent.b.InstanceEntrance@1132(this, fromKind(kind));
    // push@64
    if (this.groundBuildings.obj != null) {
    }
    // setOrbit@5624
    setOrbit(ent, this, 0, 0, 0);
    return ent;
  }

  function getPOIName(_: Int): <none> {
    // getPOIs@8054
    var p = if (this.res.getPOIs().length <= index) {
      null;
    } else {
      this.res.getPOIs().array[index];
    };
    // get_poiIndicator@972
    var inf = if (get_poiIndicator(p.inf.props) != null) {
      get_poiIndicator(p.inf.props);
    } else {
      // get@532
      $Data.resource.byId.get("BalisePOI");
    };
    return inf.name;
  }

  function hasAttribute(_: <none>): Bool {
    // findAttribute@7214
    if (this.findAttribute(att) != null) {
    }
    return false;
  }

  function findAttribute(_: <none>): other {
    while (this.inf.attributes.length > 0) {
      reg5++;
      if (this.inf.attributes.length <= 0) {
        var a = null;
      }
      a = this.inf.attributes.array[0];
      if (a.attribute == att) {
        return a;
      }
    }
    return null;
  }

  function hasResource(allowPOI: <none>, _: other): Bool {
    allowPOI = if (allowPOI == null) {
      true;
    } else {
      allowPOI;
    };
    // hasResource@8061
    return this.res.hasResource(r, null);
  }

  function clientGetResources(_: <none>): hl.types.ArrayObj {
    // clientGetResources@8063
    return this.res.clientGetResources(r);
  }

  function rayIntersects(_: h3d.col.Ray): Bool {
    var sp.x = this.x;
    var sp.y = this.y;
    var sp.z = this.z;
    // getSize@7218
    var sp.r = this.getSize();
    // math_sqrt@15808
    return false;
  }

  function getSize(): Float {
    if (this.inf.props.scale != null) {
    }
    return $Const.PlanetReferenceSize * 1;
  }

  function getMassInfo(_: ent.Unit): other {
    var ms = unit.<field103>() + unit.inLiquidRatio * unit.<field104>() - unit.<field103>();
    // getSize@7218
    // getOrbitSize@7220
    return {innerRay: this.getOrbitSize([unknown enum variant]), ray: this.getSize() + $Const.ShipPlanetMassRay, speed: ms};
  }

  function getOrbitSize(_: other): Float {
    // getSize@7218
    switch (kind.constructorIndex) {
      case 0:
      case 1:
    }
    return this.getSize() + $Const.OrbitDistance + 0;
  }

  function findNearestSpaceBase(filter: ent.Entity, _: Function): ent.SpaceBase {
    if (this.spaceBases == null) {
      return null;
    }
    var filtered = if (filter == null) {
      if (this.spaceBases == null) {
        null;
      } else {
        this.spaceBases.array;
      };
    } else {
      if (filter == null) {
      } else {
        // closure : <none>@22422
      }
      // filter@22421
      filter(this.spaceBases, filter.<none>);
    };
    while (filtered.length > 0) {
      if (filtered.length <= 0) {
      }
      0++;
      if (null != null) {
        if (!null(filtered.array[0])) {
          continue;
        }
      }
      // rawDistanceSq@5421
    }
    return filtered.array[0];
  }

  function findNearestSpaceBaseOfPos(filter: h3d.VectorImpl, _: Function): ent.SpaceBase {
    if (this.spaceBases == null) {
      return null;
    }
    var filtered = if (filter == null) {
      if (this.spaceBases == null) {
        null;
      } else {
        this.spaceBases.array;
      };
    } else {
      if (filter == null) {
      } else {
        // closure : <none>@22422
      }
      // filter@22421
      filter(this.spaceBases, filter.<none>);
    };
    while (filtered.length > 0) {
      if (filtered.length <= 0) {
      }
      0++;
      if (null != null) {
        if (!null(filtered.array[0])) {
          continue;
        }
      }
    }
    return filtered.array[0];
  }

  function getLightDotFromDir(_: h3d.VectorImpl): Float {
    var starPosition.x = 0;
    var starPosition.y = 0;
    var starPosition.z = 0;
    // math_sqrt@15808
    var _this.x = starPosition.x - this.x * 1 / math_sqrt(0);
    var _this.y = starPosition.y - this.y * 1 / math_sqrt(0);
    var _this.z = starPosition.z - this.z * 1 / math_sqrt(0);
    return _this.x * dir.x + _this.y * dir.y + _this.z * dir.z;
  }

  function getLightDotFromPos(lon: Float, _: Float): Float {
    // getLightDotFromDir@7223
    return this.getLightDotFromDir(new h3d.VectorImpl@664([missing expr] * [missing expr], [missing expr] * [missing expr], [missing expr]));
  }

  function getSunLight(lon: Float, alt: Float, _: Float): Float {
    // math_sin@16701
    // math_cos@16700
    // math_sin@16701
    // math_sin@16701
    // math_cos@16700
    // getSunLightAtPosition@7227
    return this.getSunLightAtPosition(this.x + alt * math_sin(lat) * math_cos(lon), this.y + alt * math_sin(lat) * math_sin(lon), this.z + alt * math_cos(lat));
  }

  function getSunLightAtPositionV(_: h3d.VectorImpl): Float {
    // getSunLightAtPosition@7227
    return this.getSunLightAtPosition(pos.x, pos.y, pos.z);
  }

  function getSunLightAtPosition(testY: Float, testZ: Float, _: Float): Float {
    var starPosition.x = 0;
    var starPosition.y = 0;
    var starPosition.z = 0;
    var _this.x = testX - this.x;
    var _this.y = testY - this.y;
    var _this.z = testZ - this.z;
    // math_sqrt@15808
    var dirFromPlanet.x = _this.x * 1 / math_sqrt(0);
    var dirFromPlanet.y = _this.y * 1 / math_sqrt(0);
    var dirFromPlanet.z = _this.z * 1 / math_sqrt(0);
    // math_sqrt@15808
    _this.x = starPosition.x - this.x * 1 / math_sqrt(0);
    _this.y = starPosition.y - this.y * 1 / math_sqrt(0);
    _this.z = starPosition.z - this.z * 1 / math_sqrt(0);
    var lightDot = _this.x * dirFromPlanet.x + _this.y * dirFromPlanet.y + _this.z * dirFromPlanet.z;
    var lightDotFactor = $Const.LightInfoFormula_LightDotFactor;
    // getSize@7218
    var planetRadius = this.getSize();
    // math_sqrt@15808
    var distToCenter = math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    // math_acos@16705
    var heightLight = 2 * math_acos(planetRadius / distToCenter) / 3.141592653589793;
    heightLight = 0;
    var heightLightFactor = $Const.LightInfoFormula_HeightLightFactor;
    var result = lightDot * lightDotFactor + heightLight * heightLightFactor;
    return -1;
    return 1;
    return result;
  }

  function getRenderShadow(_: h3d.VectorImpl): Float {
    var planetCenter.x = this.x;
    var planetCenter.y = this.y;
    var planetCenter.z = this.z;
    // math_sqrt@15808
    var _this.x = pos.x * 1 / math_sqrt(0);
    var _this.y = pos.y * 1 / math_sqrt(0);
    var _this.z = pos.z * 1 / math_sqrt(0);
    // getSize@7218
    var planetRadius = this.getSize();
    var far = planetRadius * 2;
    // math_sqrt@15808
    var surfaceDist = math_sqrt(planetCenter.x - pos.x * planetCenter.x - pos.x + planetCenter.y - pos.y * planetCenter.y - pos.y + planetCenter.z - pos.z * planetCenter.z - pos.z) - planetRadius;
    var alpha = 0;
    alpha = 1;
    alpha = far - surfaceDist / far - planetRadius;
    var dot = _this.x * planetCenter.x - pos.x + _this.y * planetCenter.y - pos.y + _this.z * planetCenter.z - pos.z;
    return 0;
    return 1;
    var ray = new h3d.col.Ray@1406();
    ray.px = pos.x;
    ray.py = pos.y;
    ray.pz = pos.z;
    ray.lx = -_this.x;
    ray.ly = -_this.y;
    ray.lz = -_this.z;
    var sphere = new h3d.col.Sphere@953(null, null, null, null);
    sphere = new h3d.col.Sphere@953(ray, false);
    return alpha;
    return 0;
  }

  function calcBaseTemperature(): Float {
    // getTemperatureAttribute@7230
    // get@532
    var range = $Data.attribute.byId.get(this.getTemperatureAttribute()).props.tempRange;
    var prng = new hxd.Rand@940(this.__uid);
    prng.seed = 36969 * prng.seed && 65535 + prng.seed >> 16;
    prng.seed2 = 18000 * prng.seed2 && 65535 + prng.seed2 >> 16;
    return prng.seed << 16 + prng.seed2 && 1073741823 % 10007 / 10007 * range.max - range.min + range.min;
  }

  function getTemperatureAttribute(): <none> {
    while (this.inf.attributes.length > 0) {
      reg4++;
      if (this.inf.attributes.length <= 0) {
        var a = null;
      }
      a = this.inf.attributes.array[0];
      // get_attribute@1418
      if (get_attribute(a).props.tempRange != null) {
        return a.attribute;
      }
    }
    return "PlanetTemperate";
  }

  function isTemperate(): Bool {
    // getTemperatureAttribute@7230
    if (this.getTemperatureAttribute() == "PlanetTemperate") {
    }
    return false;
  }

  function getTemperature(lon: Float, alt: Float, _: Float): Float {
    // getSize@7218
    var atmoDensity = 0;
    atmoDensity = 1;
    atmoDensity = alt - this.getSize() / $Const.OrbitWidth;
    atmoDensity = atmoDensity * atmoDensity;
    var minLight = $Const.PlanetExternalTemperatureDarknessLight.min;
    var maxLight = $Const.PlanetExternalTemperatureDarknessLight.max;
    var light = minLight;
    light = maxLight;
    light = this.getSunLight(lat, lon, alt);
    light = light - minLight * 2 / maxLight - minLight - 1;
    // math_pow@620
    var darkness = math_pow(light * light * light - 3 + 2 / 4, $Const.PlanetExternalTemperatureDarknessPower);
    var threshold = $Const.PlanetExternalTemperatureThreshold;
    var altOffset = $Const.PlanetExternalTemperatureAltitudeOffset;
    var darkOffset = $Const.PlanetExternalTemperatureDarknessOffset;
    return this.baseTemperature - altOffset * atmoDensity + darkOffset * darkness;
    return this.baseTemperature + altOffset * atmoDensity + darkOffset * darkness;
    return this.baseTemperature;
  }

  function getPressure(_: Float): Float {
    if (alt <= 0) {
      // hasWater@7234
    }
    if (!this.hasWater()) {
      return 1;
    }
    return 1 - alt / $Const.MetersPerPressureUnderwater;
  }

  function hasWater(): Bool {
    // hasAttribute@7213
    if (!this.hasAttribute("PlanetWater")) {
      // hasAttribute@7213
      if (!this.hasAttribute("PlanetWaterLow")) {
        // hasAttribute@7213
      }
    }
    if (!this.hasAttribute("PlanetWaterHigh")) {
    }
    return true;
  }

  function getWaterLiquid(): <none> {
    // hasWater@7234
    if (!this.hasWater()) {
      return null;
    }
    return "Water_Brine";
  }

  function getAttributeValue(_: <none>): Float {
    // findAttribute@7214
    var attributeInstance = this.findAttribute(kind);
    if (attributeInstance == null) {
      return 0;
    }
    if (attributeInstance.value != null) {
      return attributeInstance.value;
    }
    // get@532
    var attribute = $Data.attribute.byId.get(kind);
    if (attribute.props.baseValue != null) {
      return attribute.props.baseValue;
    }
    return 0;
  }

  function getRadioactivityBackground(): Float {
    // getAttributeValue@7236
    return this.getAttributeValue("PlanetRadioactive");
  }

  function update(_: Float) {
    // update@5406
    this.update(dt);
    // clientUpdate@8052
    this.res.clientUpdate();
    if (this.planetObj != null) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (get_value(st.$State.CURRENT_MODE).0.ctrl != null) {
      }
      if (get_value(st.$State.CURRENT_MODE).0.ctrl.currentInput()) {
      }
      if (!false) {
        this.planetObj.flags = this.planetObj.flags || 2;
      } else {
        this.planetObj.flags = this.planetObj.flags && 2 ^ -1;
      }
    }
    // updateFx@7242
    this.updateFx();
  }

  function hasPhysics(): Bool {
    return true;
  }

  function registerPhysics(modeMesh: logic.CollisionManager, _: Bool) {
    // registerPhysics@5440
    this.registerPhysics(physics, modeMesh);
    if (this.groundBuildings != null) {
      if (this.groundBuildings == null) {
      }
      while (this.groundBuildings.array.length > 0) {
        reg10++;
        if (this.groundBuildings.array.length <= 0) {
          var b = null;
        }
        b = this.groundBuildings.array.array[0];
        // appendPhysics@5438
        b.appendPhysics(physics);
      }
    }
    if (this.spaceBases != null) {
      if (this.spaceBases == null) {
      }
      while (this.spaceBases.array.length > 0) {
        reg10++;
        if (this.spaceBases.array.length <= 0) {
          var s = null;
        }
        s = this.spaceBases.array.array[0];
        if (s.buildings == null) {
        }
        while (s.buildings.array.length > 0) {
          reg11++;
          if (s.buildings.array.length <= 0) {
            b = null;
          }
          b = s.buildings.array.array[0];
          // appendPhysics@5438
          b.appendPhysics(physics);
        }
      }
    }
    if (this.clientGroundBuildings != null) {
      while (this.clientGroundBuildings.length > 0) {
        if (this.clientGroundBuildings.length <= 0) {
          b = null;
        }
        b = this.clientGroundBuildings.array[0];
        0++;
        // appendPhysics@5438
        b.appendPhysics(physics);
      }
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // thrown@23
      throw thrown("Calling client-only API on server")
    }
    if (this.res.clientResources != null) {
    }
    if (this.res.resources == null) {
      // alloc_array@333
      // <none>@334
    }
    while (this.res.clientResources.length > 0) {
      if (this.res.clientResources.length <= 0) {
        var r = null;
      }
      r = this.res.clientResources.array[0];
      0++;
      // appendPhysics@5438
      r.appendPhysics(physics);
    }
    physics.planet = this;
    if (this.emptyShips != null) {
      if (this.emptyShips == null) {
      }
      while (this.emptyShips.array.length > 0) {
        reg10++;
        if (this.emptyShips.array.length <= 0) {
          s = null;
        }
        s = this.emptyShips.array.array[0];
        if (s == null) {
          // __add__@21
          new dynobj@10325()["fileName"] = "src/lib/Error.hx";
          new dynobj@10325()["lineNumber"] = 101;
          new dynobj@10325()["className"] = "lib.Error";
          new dynobj@10325()["methodName"] = "logError";
          trace("[ERROR] " + "Found empty ship");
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
          logError("spacecraft", getVersion(), "Found empty ship", false, new dynobj@10325(), null, null);
          continue;
        }
        if (s.status.constructorIndex == 2) {
          var p = s.status.0;
          if (p == this) {
            // appendPhysics@5438
            s.appendPhysics(physics);
          }
        }
      }
    }
  }

  function getFXRatio(): Float {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
    }
    // rawDistance@5420
    // getSize@7218
    var pdist = this.rawDistance(get_value(st.$State.CURRENT_MODE).0.me.persona) - this.getSize();
    return $Const.PlanetFXTop - pdist / $Const.PlanetFXTop - $Const.PlanetFXBottom;
  }

  function updateFx() {
    var fxRatio = this.getFXRatio();
    fxRatio = 0;
    fxRatio = 1;
    var hasFx = true;
    hasFx = false;
    while (this.fx.length > 0) {
      if (this.fx.length <= 0) {
        var fx = null;
      }
      fx = this.fx.array[0];
      0++;
      if (!hasFx) {
        fx.flags = fx.flags || 8192;
      }
      fx.flags = fx.flags && 8192 ^ -1;
      if (hasFx) {
        fx.flags = fx.flags || 2;
      }
      fx.flags = fx.flags && 2 ^ -1;
      // closure : <none>@22476
      // findAll@3898
      while (fx.findAll((o: h3d.scene.Object) -> {
        // check@14
        if (hrt.prefab.fx.gpuemitter.$GPUEmitterObject.check(o)) {
        }
        return null;
      }, null).length > 0) {
        if (fx.findAll((o: h3d.scene.Object) -> {
          // check@14
          if (hrt.prefab.fx.gpuemitter.$GPUEmitterObject.check(o)) {
          }
          return null;
        }, null).length <= 0) {
          var gpuEmitter = null;
        }
        gpuEmitter = fx.findAll((o: h3d.scene.Object) -> {
          // check@14
          if (hrt.prefab.fx.gpuemitter.$GPUEmitterObject.check(o)) {
          }
          return null;
        }, null).array[0];
        0++;
        // set_gameplayRate@22423
      }
    }
  }

  function drawDebug() {
    // isEnabled@22117
    if (isEnabled(7)) {
      // getSize@7218
      var northPole = new h3d.VectorImpl@664(this.x + this.getSize() * [missing expr] * [missing expr], this.y + this.getSize() * [missing expr] * [missing expr], this.z + this.getSize() * [missing expr]);
      // getSize@7218
      // getSize@7218
      var southPole = new h3d.VectorImpl@664(this.x + this.getSize() * [missing expr] * [missing expr], this.y + this.getSize() * [missing expr] * [missing expr], this.z + this.getSize() * [missing expr]);
      // For@22501
      // drawSTID@22503
      drawSTID(this, "north", Vector(northPole, new h3d.VectorImpl@664(northPole.x - this.x * 2, northPole.y - this.y * 2, northPole.z - this.z * 2), null), For(7));
      // For@22501
      // Green@22491
      // drawSTID@22503
      drawSTID(this, "south", Vector(southPole, new h3d.VectorImpl@664(southPole.x - this.x * 2, southPole.y - this.y * 2, southPole.z - this.z * 2), null), For(7).Green());
    }
  }

  function getNorthPoleCoords(): other {
    // getSize@7218
    return {alt: this.getSize(), lat: 0, lon: 0};
  }

  function getSouthPoleCoords(): other {
    var northCoords.lat = 0;
    var northCoords.lon = 0;
    // getSize@7218
    var northCoords.alt = this.getSize();
    // getSize@7218
    return {alt: this.getSize(), lat: 3.141592653589793 - northCoords.lat, lon: northCoords.lon + 3.141592653589793 % 6.283185307179586};
  }

  function getNorthPolePosition(): h3d.VectorImpl {
    // getSize@7218
    return new h3d.VectorImpl@664(this.x + this.getSize() * [missing expr] * [missing expr], this.y + this.getSize() * [missing expr] * [missing expr], this.z + this.getSize() * [missing expr]);
  }

  function getSouthPolePosition(): h3d.VectorImpl {
    // getSize@7218
    // getSize@7218
    return new h3d.VectorImpl@664(this.x + this.getSize() * [missing expr] * [missing expr], this.y + this.getSize() * [missing expr] * [missing expr], this.z + this.getSize() * [missing expr]);
  }

  function getGroundColorAt(_: h3d.VectorImpl): Int {
    // getOrbitCoordinatesFromPos@5497
    var coord = this.getOrbitCoordinatesFromPos(systemPos);
    if (this.planetObj != null) {
      // getGroundColorLatLon@7387
      return this.planetObj.getGroundColorLatLon(coord.lat, coord.lon);
    }
    return 0;
  }

  function getGroundMaterials(_: h3d.VectorImpl): h3d.Vector4Impl {
    // getOrbitCoordinatesFromPos@5497
    var coord = this.getOrbitCoordinatesFromPos(systemPos);
    if (this.planetObj != null) {
      // getMaterialsLatLon@7383
      return this.planetObj.getMaterialsLatLon(coord.lat, coord.lon);
    }
    return new h3d.Vector4Impl@323(0, 0, 0, 1);
  }

  function getGroundGradientAt(_: h3d.VectorImpl): other {
    // getOrbitCoordinatesFromPos@5497
    var coord = this.getOrbitCoordinatesFromPos(systemPos);
    if (this.planetObj != null) {
      // getGroundGradientAt@7373
      return this.planetObj.getGroundGradientAt(coord.lat, coord.lon);
    }
    return getDefaultGradientData();
  }

  function getGroundTypeAt(_: h3d.VectorImpl): Int {
    // getOrbitCoordinatesFromPos@5497
    var coord = this.getOrbitCoordinatesFromPos(systemPos);
    if (this.planetObj != null) {
      // getGroundMaterialAt@7386
    }
    if (null != null) {
      return null;
    }
    return 2;
  }

  function adminForceRegen__impl(_: other): Bool {
    genResources = if (genResources == null) {
      true;
    } else {
      genResources;
    };
    // checkAdminAccess@5069
    this.checkAdminAccess();
    // generate@22513
    // set_data@7279
    // set_resSignature@8110
    if (genResources) {
      // checkResourcesChanges@8067
      this.res.checkResourcesChanges();
      // generate@8060
    }
    return true;
  }

  function adminForceRegenResources__impl() {
    // checkAdminAccess@5069
    this.checkAdminAccess();
    // set_resSignature@8110
    // checkResourcesChanges@8067
    this.res.checkResourcesChanges();
    // generate@8060
  }

  function syncBeacons(_: hl.types.ArrayObj) {
    var old = this.beacons;
    // alloc_array@333
    // <none>@334
    this.beacons = <none>(alloc_array([missing expr], 0));
    while (bcs.length > 0) {
      if (bcs.length <= 0) {
        var b = null;
      }
      b = bcs.array[0];
      0++;
      if (b.target != this) {
        if (b.target != null) {
        }
        if (null != this) {
        }
      }
      if (false) {
        continue;
      }
      var found = false;
      while (old.length > 0) {
        if (old.length <= 0) {
          var be = null;
        }
        be = old.array[0];
        0++;
        if (be.data == b) {
          // remove@74
          // push@64
          found = true;
        }
      }
      if (!found) {
        be = new ent.ux.Beacon@14296(this, b);
        // push@64
      }
    }
    while (old.length > 0) {
      if (old.length <= 0) {
        b = null;
      }
      b = old.array[0];
      0++;
      // remove@5078
      b.remove();
    }
  }

  function getCLID(): Int {
    return ent.$Planet.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5505
    this.serialize(__ctx);
    // doSerialize@11269
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@5506
    var schema = this.getSerializeSchema(true);
    // push@64
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "attribute", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 2)[1] = {name: "value", opt: true, type: PNull([unknown enum variant])};
    // <none>@334
    alloc_array([missing expr], 5)[0] = {name: "attributes", opt: false, type: PArray(PObj(<none>(alloc_array([missing expr], 2))))};
    alloc_array([missing expr], 5)[1] = {name: "id", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 5)[2] = {name: "name", opt: true, type: [unknown enum variant]};
    // alloc_array@333
    alloc_array([missing expr], 5)[0] = {name: "flags", opt: true, type: PNull([unknown enum variant])};
    alloc_array([missing expr], 5)[1] = {name: "poiCount", opt: true, type: PNull([unknown enum variant])};
    alloc_array([missing expr], 5)[2] = {name: "prefab", opt: true, type: [unknown enum variant]};
    alloc_array([missing expr], 5)[3] = {name: "resourcesPlacementSeed", opt: true, type: PNull([unknown enum variant])};
    alloc_array([missing expr], 5)[4] = {name: "scale", opt: true, type: PNull([unknown enum variant])};
    // <none>@334
    alloc_array([missing expr], 5)[3] = {name: "props", opt: false, type: PObj(<none>(alloc_array([missing expr], 5)))};
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "group", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[1] = {name: "poiIndex", opt: true, type: PNull([unknown enum variant])};
    alloc_array([missing expr], 3)[2] = {name: "resource", opt: true, type: [unknown enum variant]};
    // <none>@334
    alloc_array([missing expr], 5)[4] = {name: "resources", opt: false, type: PArray(PObj(<none>(alloc_array([missing expr], 3))))};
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
    // push@64
    // push@64
    // push@64
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = {name: "file", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 4)[1] = {name: "group", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 4)[2] = {name: "id", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 4)[3] = {name: "index", opt: false, type: [unknown enum variant]};
    // <none>@334
    alloc_array([missing expr], 4)[0] = {name: "choices", opt: false, type: PArray(PObj(<none>(alloc_array([missing expr], 4))))};
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "atmo", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[1] = {name: "name", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "rendererFXVolume", opt: false, type: [unknown enum variant]};
    // <none>@334
    alloc_array([missing expr], 4)[1] = {name: "gradientInfo", opt: false, type: PObj(<none>(alloc_array([missing expr], 3)))};
    // alloc_array@333
    alloc_array([missing expr], 6)[0] = {name: "hscale", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 6)[1] = {name: "lat", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 6)[2] = {name: "lon", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 6)[3] = {name: "offset", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 6)[4] = {name: "rot", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 6)[5] = {name: "size", opt: false, type: [unknown enum variant]};
    // <none>@334
    alloc_array([missing expr], 4)[2] = {name: "pois", opt: false, type: PArray(PObj(<none>(alloc_array([missing expr], 6))))};
    alloc_array([missing expr], 4)[3] = {name: "uid", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(ent.$Planet.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5507
    this.markReferences(mark, from);
    if (this.res != null) {
      // markReferences@8102
      this.res.markReferences(mark, from);
    }
    if (from == null) {
      if (this.groundBuildings != null) {
        if (this.groundBuildings == null) {
        }
        while (this.groundBuildings.array.length > 0) {
          reg5++;
          if (this.groundBuildings.array.length <= 0) {
            var __val = null;
          }
          __val = this.groundBuildings.array.array[0];
          if (__val != null) {
            __val.__bits1(mark, from);
          }
        }
      }
      if (this.spaceBases != null) {
        if (this.spaceBases == null) {
        }
        while (this.spaceBases.array.length > 0) {
          reg5++;
          if (this.spaceBases.array.length <= 0) {
            __val = null;
          }
          __val = this.spaceBases.array.array[0];
          if (__val != null) {
            // markReferences@17197
            __val.markReferences(mark, from);
          }
        }
      }
      if (this.emptyShips != null) {
        if (this.emptyShips == null) {
        }
        while (this.emptyShips.array.length > 0) {
          reg5++;
          if (this.emptyShips.array.length <= 0) {
            __val = null;
          }
          __val = this.emptyShips.array.array[0];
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
      if (groups && 8 != 0) {
        if (this.groundBuildings != null) {
          if (this.groundBuildings == null) {
          }
          while (this.groundBuildings.array.length > 0) {
            reg6++;
            if (this.groundBuildings.array.length <= 0) {
              __val = null;
            }
            __val = this.groundBuildings.array.array[0];
            if (__val != null) {
              __val.__bits1(mark, from);
            }
          }
        }
        if (this.spaceBases != null) {
          if (this.spaceBases == null) {
          }
          while (this.spaceBases.array.length > 0) {
            reg6++;
            if (this.spaceBases.array.length <= 0) {
              __val = null;
            }
            __val = this.spaceBases.array.array[0];
            if (__val != null) {
              // markReferences@17197
              __val.markReferences(mark, from);
            }
          }
        }
        if (this.emptyShips != null) {
          if (this.emptyShips == null) {
          }
          while (this.emptyShips.array.length > 0) {
            reg6++;
            if (this.emptyShips.array.length <= 0) {
              __val = null;
            }
            __val = this.emptyShips.array.array[0];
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
    // clearReferences@5508
    this.clearReferences(mark);
    if (this.res != null) {
      if (this.res.__mark && -2147483648 != 0) {
        // set_res@7269
      } else {
        // clearReferences@8103
        this.res.clearReferences(mark);
      }
    }
    var __arr = this.groundBuildings;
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
          if (__val.__mark && -2147483648 != 0) {
            if (__arr.array.length <= i) {
              // __expand@84
              __arr.array.__expand(i);
            }
            __arr.array.array[i] = null;
            if (__arr.obj != null) {
            }
          }
          __val.__bits2(mark);
        }
      }
    }
    __arr = this.spaceBases;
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
          // clearReferences@17198
          __val.clearReferences(mark);
        }
      }
    }
    __arr = this.emptyShips;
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
  }

  function unserializeInit() {
    // unserializeInit@5452
    this.unserializeInit();
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_groundBuildings@7272
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_spaceBases@7192
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_emptyShips@7193
    this.query = new lib.SpaceQuery@981();
    // alloc_array@333
    // <none>@334
    this.beacons = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.clientGroundBuildings = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.fx = <none>(alloc_array([missing expr], 0));
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5509
    this.unserialize(__ctx);
    // doUnserialize@11270
    doUnserialize(__ctx, this);
  }

  function __net_mark_inf(_: other): other {
    if (this.inf != v) {
      // networkSetBit@5031
      this.networkSetBit(7);
    }
    return v;
  }

  function set_inf(_: other): other {
    if (this.inf != v) {
      // networkSetBit@5031
      this.networkSetBit(7);
    }
    this.inf = v;
    return v;
  }

  function get_networkPropInf(): Int {
    return 7;
  }

  function __net_mark_instances(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.instances != v) {
      // networkSetBit@5031
      this.networkSetBit(8);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 8);
      }
    }
    return v;
  }

  function set_instances(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.instances != v) {
      // networkSetBit@5031
      this.networkSetBit(8);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 8);
      }
    }
    this.instances = v;
    return v;
  }

  function get_networkPropInstances(): Int {
    return 8;
  }

  function __net_mark_res(_: st.PlanetResourceManager): st.PlanetResourceManager {
    if (this.res != v) {
      // networkSetBit@5031
      this.networkSetBit(9);
    }
    return v;
  }

  function set_res(_: st.PlanetResourceManager): st.PlanetResourceManager {
    if (this.res != v) {
      // networkSetBit@5031
      this.networkSetBit(9);
    }
    this.res = v;
    return v;
  }

  function get_networkPropRes(): Int {
    return 9;
  }

  function __net_mark_groundBuildings(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.groundBuildings != v) {
      // networkSetBit@5031
      this.networkSetBit(10);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 10);
      }
    }
    return v;
  }

  function set_groundBuildings(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.groundBuildings != v) {
      // networkSetBit@5031
      this.networkSetBit(10);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 10);
      }
    }
    this.groundBuildings = v;
    return v;
  }

  function get_networkPropGroundBuildings(): Int {
    return 10;
  }

  function __net_mark_spaceBases(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.spaceBases != v) {
      // networkSetBit@5031
      this.networkSetBit(11);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 11);
      }
    }
    return v;
  }

  function get_networkPropSpaceBases(): Int {
    return 11;
  }

  function __net_mark_emptyShips(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.emptyShips != v) {
      // networkSetBit@5031
      this.networkSetBit(12);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 12);
      }
    }
    return v;
  }

  function get_networkPropEmptyShips(): Int {
    return 12;
  }

  function __net_mark_data(_: other): other {
    if (this.data != v) {
      // networkSetBit@5031
      this.networkSetBit(13);
    }
    return v;
  }

  function set_data(_: other): other {
    if (this.data != v) {
      // networkSetBit@5031
      this.networkSetBit(13);
    }
    this.data = v;
    return v;
  }

  function get_networkPropData(): Int {
    return 13;
  }

  function __net_mark_staticGenKey(_: Int): Int {
    if (this.staticGenKey != v) {
      // networkSetBit@5031
      this.networkSetBit(14);
    }
    return v;
  }

  function set_staticGenKey(_: Int): Int {
    if (this.staticGenKey != v) {
      // networkSetBit@5031
      this.networkSetBit(14);
    }
    this.staticGenKey = v;
    return v;
  }

  function get_networkPropStaticGenKey(): Int {
    return 14;
  }

  function networkSetBitCond(_: Int) {
    switch (b) {
      default:
        // networkSetBitCond@5515
        this.networkSetBitCond(b);
      case 7:
        // networkSetBit@5031
        this.networkSetBit(7);
      case 8:
        // networkSetBit@5031
        this.networkSetBit(8);
      case 9:
        // networkSetBit@5031
        this.networkSetBit(9);
      case 10:
        // networkSetBit@5031
        this.networkSetBit(10);
      case 11:
        // networkSetBit@5031
        this.networkSetBit(11);
      case 12:
        // networkSetBit@5031
        this.networkSetBit(12);
      case 13:
        // networkSetBit@5031
        this.networkSetBit(13);
      case 14:
        // networkSetBit@5031
        this.networkSetBit(14);
    }
  }

  function adminForceRegen(onResult: other, _: Function) {
    genResources = if (genResources == null) {
      true;
    } else {
      genResources;
    };
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 1, this.__host.self.ownerObject)) {
        var fieldName = this.networkGetName(1, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 1);
      // closure : <none>@22514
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, onResult.<none>.<none>)) {
          continue;
        }
        // addBool@5126
        this.__host.clients.array[0].ctx.addBool(genResources);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, onResult.<none>.<none>));
      }
      return;
    }
    // adminForceRegen__impl@7252
    var _v = this.adminForceRegen__impl(genResources);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function adminForceRegenResources() {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 2, this.__host.self.ownerObject)) {
        var fieldName = this.networkGetName(2, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 2);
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, null)) {
          continue;
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, null));
      }
      return;
    }
    // adminForceRegenResources__impl@7253
    this.adminForceRegenResources__impl();
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5516
    this.networkFlush(ctx);
    if (b1 && 128 != 0) {
      var v = this.inf;
      if (v == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        var fbits = 0;
        if (v.attributes != null) {
          fbits = fbits || 1;
        }
        if (v.id != null) {
          fbits = fbits || 2;
        }
        if (v.name != null) {
          fbits = fbits || 4;
        }
        if (v.props != null) {
          fbits = fbits || 8;
        }
        if (v.resources != null) {
          fbits = fbits || 16;
        }
        // addInt@5121
        ctx.addInt(fbits + 1);
        if (fbits && 1 != 0) {
          if (v.attributes == null) {
            // addByte@5118
            ctx.addByte(0);
          } else {
            // addInt@5121
            ctx.addInt(v.attributes.length + 1);
            while (v.attributes.length > 0) {
              if (v.attributes.length <= 0) {
              }
              0++;
              if (v.attributes.array[0] == null) {
                // addByte@5118
                ctx.addByte(0);
              }
              if (v.attributes.array[0].attribute != null) {
              }
              if (v.attributes.array[0].value != null) {
              }
              // addInt@5121
              ctx.addInt(0 || 1 || 2 + 1);
              if (0 || 1 || 2 && 1 != 0) {
                // addString@5139
                ctx.addString(v.attributes.array[0].attribute);
              }
              if (0 || 1 || 2 && 2 != 0) {
                if (v.attributes.array[0].value == null) {
                  // addByte@5118
                  ctx.addByte(0);
                }
                // addByte@5118
                ctx.addByte(1);
                // addFloat@5124
                ctx.addFloat(v.attributes.array[0].value);
              }
            }
          }
        }
        if (fbits && 2 != 0) {
          // addString@5139
          ctx.addString(v.id);
        }
        if (fbits && 4 != 0) {
          // addString@5139
          ctx.addString(v.name);
        }
        if (fbits && 8 != 0) {
          v = v.props;
          if (v == null) {
            // addByte@5118
            ctx.addByte(0);
          } else {
            fbits = 0;
            if (v.flags != null) {
              fbits = fbits || 1;
            }
            if (v.poiCount != null) {
              fbits = fbits || 2;
            }
            if (v.prefab != null) {
              fbits = fbits || 4;
            }
            if (v.resourcesPlacementSeed != null) {
              fbits = fbits || 8;
            }
            if (v.scale != null) {
              fbits = fbits || 16;
            }
            // addInt@5121
            ctx.addInt(fbits + 1);
            if (fbits && 1 != 0) {
              if (v.flags == null) {
                // addByte@5118
                ctx.addByte(0);
              } else {
                // addByte@5118
                ctx.addByte(1);
                // addInt@5121
                ctx.addInt(v.flags);
              }
            }
            if (fbits && 2 != 0) {
              if (v.poiCount == null) {
                // addByte@5118
                ctx.addByte(0);
              } else {
                // addByte@5118
                ctx.addByte(1);
                // addInt@5121
                ctx.addInt(v.poiCount);
              }
            }
            if (fbits && 4 != 0) {
              // addString@5139
              ctx.addString(v.prefab);
            }
            if (fbits && 8 != 0) {
              if (v.resourcesPlacementSeed == null) {
                // addByte@5118
                ctx.addByte(0);
              } else {
                // addByte@5118
                ctx.addByte(1);
                // addInt@5121
                ctx.addInt(v.resourcesPlacementSeed);
              }
            }
            if (fbits && 16 != 0) {
              if (v.scale == null) {
                // addByte@5118
                ctx.addByte(0);
              } else {
                // addByte@5118
                ctx.addByte(1);
                // addFloat@5124
                ctx.addFloat(v.scale);
              }
            }
          }
        }
        if (fbits && 16 != 0) {
          if (v.resources == null) {
            // addByte@5118
            ctx.addByte(0);
          } else {
            // addInt@5121
            ctx.addInt(v.resources.length + 1);
            while (v.resources.length > 0) {
              if (v.resources.length <= 0) {
              }
              0++;
              if (v.resources.array[0] == null) {
                // addByte@5118
                ctx.addByte(0);
              }
              if (v.resources.array[0].group != null) {
              }
              if (v.resources.array[0].poiIndex != null) {
              }
              if (v.resources.array[0].resource != null) {
              }
              // addInt@5121
              ctx.addInt(0 || 1 || 2 || 4 + 1);
              if (0 || 1 || 2 || 4 && 1 != 0) {
                // addString@5139
                ctx.addString(v.resources.array[0].group);
              }
              if (0 || 1 || 2 || 4 && 2 != 0) {
                if (v.resources.array[0].poiIndex == null) {
                  // addByte@5118
                  ctx.addByte(0);
                }
                // addByte@5118
                ctx.addByte(1);
                // addInt@5121
                ctx.addInt(v.resources.array[0].poiIndex);
              }
              if (0 || 1 || 2 || 4 && 4 != 0) {
                // addString@5139
                ctx.addString(v.resources.array[0].resource);
              }
            }
          }
        }
      }
    }
    if (b1 && 256 != 0) {
      if (this.instances == null) {
      }
      if (this.instances.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.instances.array.length + 1);
        while (this.instances.array.length > 0) {
          if (this.instances.array.length <= 0) {
          }
          0++;
          // addInt64@5123
          ctx.addInt64(this.instances.array.bytes[0 << 3]);
        }
      }
    }
    if (b1 && 512 != 0) {
      if (this.res == null) {
      } else {
        if (this.res. == null) {
          this.res. = this.res;
        }
      }
      ctx.input(this.res);
    }
    if (b1 && 1024 != 0) {
      if (this.groundBuildings == null) {
      }
      if (this.groundBuildings.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.groundBuildings.array.length + 1);
        while (this.groundBuildings.array.length > 0) {
          if (this.groundBuildings.array.length <= 0) {
          }
          0++;
          if (this.groundBuildings.array.array[0] == null) {
          }
          if (this.groundBuildings.array.array[0]. == null) {
            this.groundBuildings.array.array[0]. = this.groundBuildings.array.array[0];
          }
          ctx.input(this.groundBuildings.array.array[0]);
        }
      }
    }
    if (b1 && 2048 != 0) {
      if (this.spaceBases == null) {
      }
      if (this.spaceBases.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.spaceBases.array.length + 1);
        while (this.spaceBases.array.length > 0) {
          if (this.spaceBases.array.length <= 0) {
          }
          0++;
          if (this.spaceBases.array.array[0] == null) {
          }
          if (this.spaceBases.array.array[0]. == null) {
            this.spaceBases.array.array[0]. = this.spaceBases.array.array[0];
          }
          ctx.input(this.spaceBases.array.array[0]);
        }
      }
    }
    if (b1 && 4096 != 0) {
      if (this.emptyShips == null) {
      }
      if (this.emptyShips.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.emptyShips.array.length + 1);
        while (this.emptyShips.array.length > 0) {
          if (this.emptyShips.array.length <= 0) {
          }
          0++;
          if (this.emptyShips.array.array[0] == null) {
          }
          if (this.emptyShips.array.array[0]. == null) {
            this.emptyShips.array.array[0]. = this.emptyShips.array.array[0];
          }
          ctx.input(this.emptyShips.array.array[0]);
        }
      }
    }
    if (b1 && 8192 != 0) {
      v = this.data;
      if (v == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        fbits = 0;
        if (v.choices != null) {
          fbits = fbits || 1;
        }
        if (v.gradientInfo != null) {
          fbits = fbits || 2;
        }
        if (v.pois != null) {
          fbits = fbits || 4;
        }
        // addInt@5121
        ctx.addInt(fbits + 1);
        if (fbits && 1 != 0) {
          if (v.choices == null) {
            // addByte@5118
            ctx.addByte(0);
          } else {
            // addInt@5121
            ctx.addInt(v.choices.length + 1);
            while (v.choices.length > 0) {
              if (v.choices.length <= 0) {
              }
              0++;
              if (v.choices.array[0] == null) {
                // addByte@5118
                ctx.addByte(0);
              }
              if (v.choices.array[0].id != null) {
              }
              // addInt@5121
              ctx.addInt(0 || 1 + 1);
              // addInt@5121
              ctx.addInt(v.choices.array[0].file);
              // addInt@5121
              ctx.addInt(v.choices.array[0].group);
              if (0 || 1 && 1 != 0) {
                // addString@5139
                ctx.addString(v.choices.array[0].id);
              }
              // addInt@5121
              ctx.addInt(v.choices.array[0].index);
            }
          }
        }
        if (fbits && 2 != 0) {
          v = v.gradientInfo;
          if (v == null) {
            // addByte@5118
            ctx.addByte(0);
          } else {
            fbits = 0;
            if (v.atmo != null) {
              fbits = fbits || 1;
            }
            if (v.name != null) {
              fbits = fbits || 2;
            }
            if (v.rendererFXVolume != null) {
              fbits = fbits || 4;
            }
            // addInt@5121
            ctx.addInt(fbits + 1);
            if (fbits && 1 != 0) {
              // addString@5139
              ctx.addString(v.atmo);
            }
            if (fbits && 2 != 0) {
              // addString@5139
              ctx.addString(v.name);
            }
            if (fbits && 4 != 0) {
              // addString@5139
              ctx.addString(v.rendererFXVolume);
            }
          }
        }
        if (fbits && 4 != 0) {
          if (v.pois == null) {
            // addByte@5118
            ctx.addByte(0);
          } else {
            // addInt@5121
            ctx.addInt(v.pois.length + 1);
            while (v.pois.length > 0) {
              if (v.pois.length <= 0) {
              }
              0++;
              if (v.pois.array[0] == null) {
                // addByte@5118
                ctx.addByte(0);
              }
              // addInt@5121
              ctx.addInt(0 + 1);
              // addFloat@5124
              ctx.addFloat(v.pois.array[0].hscale);
              // addFloat@5124
              ctx.addFloat(v.pois.array[0].lat);
              // addFloat@5124
              ctx.addFloat(v.pois.array[0].lon);
              // addFloat@5124
              ctx.addFloat(v.pois.array[0].offset);
              // addFloat@5124
              ctx.addFloat(v.pois.array[0].rot);
              // addFloat@5124
              ctx.addFloat(v.pois.array[0].size);
            }
          }
        }
        // addInt@5121
        ctx.addInt(v.uid);
      }
    }
    if (b1 && 16384 != 0) {
      // addInt@5121
      ctx.addInt(this.staticGenKey);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5517
    this.networkSync(ctx);
    if (this.__bits1 && 128 != 0) {
      this.__host.isSyncingProperty = 7;
      // getInt@5133
      var fbits = ctx.getInt();
      var v0 = if (fbits == 0) {
        null;
      } else {
        fbits--;
        var resources_ = null;
        var props_ = null;
        var name_ = null;
        var id_ = null;
        var attributes_ = null;
        if (fbits && 1 != 0) {
          // getInt@5133
          if (ctx.getInt() == 0) {
          } else {
            ctx.getInt()--;
            // alloc_array@333
            // <none>@334
            while (ctx.getInt() > 0) {
              reg18++;
              // getInt@5133
              if (ctx.getInt() == 0) {
                var e2 = null;
              }
              ctx.getInt()--;
              if (ctx.getInt() && 1 != 0) {
                // getString@5142
              }
              if (ctx.getInt() && 2 != 0) {
                reg21++;
                ctx.inPos = reg21;
                // get@351
                if (ctx.input.get(ctx.inPos) == 0) {
                }
                // getFloat@358
                ctx.inPos = ctx.inPos + 4;
              }
              e2 = {attribute: ctx.getString(), value: ctx.input.getFloat(ctx.inPos)};
              if (<none>(alloc_array([missing expr], 0)).length <= 0) {
                // __expand@84
                <none>(alloc_array([missing expr], 0)).__expand(0);
              }
              <none>(alloc_array([missing expr], 0)).array[0] = e2;
            }
          }
          attributes_ = <none>(alloc_array([missing expr], 0));
        }
        if (fbits && 2 != 0) {
          // getString@5142
          id_ = ctx.getString();
        }
        if (fbits && 4 != 0) {
          // getString@5142
          name_ = ctx.getString();
        }
        if (fbits && 8 != 0) {
          // getInt@5133
          fbits = ctx.getInt();
          props_ = if (fbits == 0) {
            null;
          } else {
            fbits--;
            var scale_ = null;
            var resourcesPlacementSeed_ = null;
            var prefab_ = null;
            var poiCount_ = null;
            var flags_ = null;
            if (fbits && 1 != 0) {
              reg13++;
              ctx.inPos = reg13;
              // get@351
              flags_ = if (ctx.input.get(ctx.inPos) == 0) {
                null;
              } else {
                // getInt@5133
                var v3 = ctx.getInt();
                v3;
              };
            }
            if (fbits && 2 != 0) {
              reg13++;
              ctx.inPos = reg13;
              // get@351
              poiCount_ = if (ctx.input.get(ctx.inPos) == 0) {
                null;
              } else {
                // getInt@5133
                ctx.getInt();
              };
            }
            if (fbits && 4 != 0) {
              // getString@5142
              prefab_ = ctx.getString();
            }
            if (fbits && 8 != 0) {
              reg13++;
              ctx.inPos = reg13;
              // get@351
              resourcesPlacementSeed_ = if (ctx.input.get(ctx.inPos) == 0) {
                null;
              } else {
                // getInt@5133
                ctx.getInt();
              };
            }
            if (fbits && 16 != 0) {
              reg13++;
              ctx.inPos = reg13;
              // get@351
              scale_ = if (ctx.input.get(ctx.inPos) == 0) {
                null;
              } else {
                // getFloat@358
                ctx.inPos = ctx.inPos + 4;
                ctx.input.getFloat(ctx.inPos);
              };
            }
            {flags: flags_, poiCount: poiCount_, prefab: prefab_, resourcesPlacementSeed: resourcesPlacementSeed_, scale: scale_};
          };
        }
        if (fbits && 16 != 0) {
          // getInt@5133
          if (ctx.getInt() == 0) {
          } else {
            ctx.getInt()--;
            // alloc_array@333
            // <none>@334
            while (ctx.getInt() > 0) {
              reg18++;
              // getInt@5133
              if (ctx.getInt() == 0) {
                e2 = null;
              }
              ctx.getInt()--;
              if (ctx.getInt() && 1 != 0) {
                // getString@5142
              }
              if (ctx.getInt() && 2 != 0) {
                reg21++;
                ctx.inPos = reg21;
                // get@351
                if (ctx.input.get(ctx.inPos) == 0) {
                }
                // getInt@5133
              }
              if (ctx.getInt() && 4 != 0) {
                // getString@5142
              }
              e2 = {group: ctx.getString(), poiIndex: ctx.getInt(), resource: ctx.getString()};
              if (<none>(alloc_array([missing expr], 0)).length <= 0) {
                // __expand@84
                <none>(alloc_array([missing expr], 0)).__expand(0);
              }
              <none>(alloc_array([missing expr], 0)).array[0] = e2;
            }
          }
          resources_ = <none>(alloc_array([missing expr], 0));
        }
        {attributes: attributes_, id: id_, name: name_, props: props_, resources: resources_};
      };
      // set_inf@7263
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 256 != 0) {
      this.__host.isSyncingProperty = 8;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_bytes@14396
        // allocGUID@59
        while (ctx.getInt() > 0) {
          reg13++;
          // getInt64@362
          ctx.inPos = ctx.inPos + 8;
          var e0 = ctx.input.getInt64(ctx.inPos);
          if (allocGUID(alloc_bytes(0), 0).length <= 0) {
            // __expand@128
            allocGUID(alloc_bytes(0), 0).__expand(0);
          }
          allocGUID(alloc_bytes(0), 0).bytes[0 << 3] = e0;
        }
      }
      if (allocGUID(alloc_bytes(0), 0) == null) {
      }
      // set_instances@7266
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 512 != 0) {
      this.__host.isSyncingProperty = 9;
      // set_res@7269
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 1024 != 0) {
      this.__host.isSyncingProperty = 10;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg13++;
          e0 = ctx.usedStructs(ent.$Building, ent.$Building.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_groundBuildings@7272
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 2048 != 0) {
      this.__host.isSyncingProperty = 11;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg13++;
          e0 = ctx.usedStructs(ent.$SpaceBase, ent.$SpaceBase.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_spaceBases@7192
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 4096 != 0) {
      this.__host.isSyncingProperty = 12;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg13++;
          e0 = ctx.usedStructs(ent.$Ship, ent.$Ship.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_emptyShips@7193
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 8192 != 0) {
      this.__host.isSyncingProperty = 13;
      // getInt@5133
      fbits = ctx.getInt();
      if (fbits == 0) {
        // set_data@7279
      } else {
        fbits--;
        var pois_ = null;
        var gradientInfo_ = null;
        var choices_ = null;
        if (fbits && 1 != 0) {
          // getInt@5133
          if (ctx.getInt() == 0) {
          } else {
            ctx.getInt()--;
            // alloc_array@333
            // <none>@334
            while (ctx.getInt() > 0) {
              reg18++;
              // getInt@5133
              if (ctx.getInt() == 0) {
                var e1 = null;
              }
              ctx.getInt()--;
              // getInt@5133
              // getInt@5133
              if (ctx.getInt() && 1 != 0) {
                // getString@5142
              }
              // getInt@5133
              e1 = {file: ctx.getInt(), group: ctx.getInt(), id: ctx.getString(), index: ctx.getInt()};
              if (<none>(alloc_array([missing expr], 0)).length <= 0) {
                // __expand@84
                <none>(alloc_array([missing expr], 0)).__expand(0);
              }
              <none>(alloc_array([missing expr], 0)).array[0] = e1;
            }
          }
          choices_ = <none>(alloc_array([missing expr], 0));
        }
        if (fbits && 2 != 0) {
          // getInt@5133
          fbits = ctx.getInt();
          gradientInfo_ = if (fbits == 0) {
            null;
          } else {
            fbits--;
            var rendererFXVolume_ = null;
            name_ = null;
            var atmo_ = null;
            if (fbits && 1 != 0) {
              // getString@5142
              atmo_ = ctx.getString();
            }
            if (fbits && 2 != 0) {
              // getString@5142
              name_ = ctx.getString();
            }
            if (fbits && 4 != 0) {
              // getString@5142
              rendererFXVolume_ = ctx.getString();
            }
            {atmo: atmo_, name: name_, rendererFXVolume: rendererFXVolume_};
          };
        }
        if (fbits && 4 != 0) {
          // getInt@5133
          if (ctx.getInt() == 0) {
          } else {
            ctx.getInt()--;
            // alloc_array@333
            // <none>@334
            while (ctx.getInt() > 0) {
              reg18++;
              // getInt@5133
              if (ctx.getInt() == 0) {
                e1 = null;
              }
              ctx.getInt()--;
              // getFloat@358
              ctx.inPos = ctx.inPos + 4;
              // getFloat@358
              ctx.inPos = ctx.inPos + 4;
              // getFloat@358
              ctx.inPos = ctx.inPos + 4;
              // getFloat@358
              ctx.inPos = ctx.inPos + 4;
              // getFloat@358
              ctx.inPos = ctx.inPos + 4;
              // getFloat@358
              ctx.inPos = ctx.inPos + 4;
              e1 = {hscale: ctx.input.getFloat(ctx.inPos), lat: ctx.input.getFloat(ctx.inPos), lon: ctx.input.getFloat(ctx.inPos), offset: ctx.input.getFloat(ctx.inPos), rot: ctx.input.getFloat(ctx.inPos), size: ctx.input.getFloat(ctx.inPos)};
              if (<none>(alloc_array([missing expr], 0)).length <= 0) {
                // __expand@84
                <none>(alloc_array([missing expr], 0)).__expand(0);
              }
              <none>(alloc_array([missing expr], 0)).array[0] = e1;
            }
          }
          pois_ = <none>(alloc_array([missing expr], 0));
        }
        // getInt@5133
        var uid_ = ctx.getInt();
        // set_data@7279
      }
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 16384 != 0) {
      this.__host.isSyncingProperty = 14;
      // getInt@5133
      // set_staticGenKey@7282
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5518
    var mask = this.getVisibilityMask(groups) || 25472;
    if (groups && 8 != 0) {
      mask = mask || 7168;
    }
    return mask;
  }

  function networkInitProxys() {
    // networkInitProxys@5014
    this.networkInitProxys();
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_groundBuildings@7272
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_spaceBases@7192
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_emptyShips@7193
  }

  function networkRPC(__id: hxbit.NetworkSerializer, __clientResult: Int, _: hxbit.NetworkClient): Bool {
    if (1 > __id) {
      // networkRPC@5103
      return this.networkRPC(__ctx, __id, __clientResult);
    }
    switch (__id) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Unknown RPC identifier " + __id)
        var genResources = null;
        reg6++;
        __ctx.inPos = reg6;
        // get@351
        if (__ctx.input.get(__ctx.inPos) != 0) {
        }
        genResources = false;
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
            // networkAllow@5488
          }
        }
        if (!this.networkAllow(1, 1, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminForceRegen__impl@7252
        var result = this.adminForceRegen__impl(genResources);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 2:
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
            // networkAllow@5488
          }
        }
        if (!this.networkAllow(1, 2, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminForceRegenResources__impl@7253
        this.adminForceRegenResources__impl();
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@5104
    var schema = this.getRPCSchema();
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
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
    if (7 > id) {
      // networkGetName@5519
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    switch (id) {
      default:
        return null;
        return "inf";
        return "instances";
        return "res";
        return "groundBuildings";
        return "spaceBases";
        return "emptyShips";
        return "data";
        return "staticGenKey";
        return "adminForceRegen";
        return "adminForceRegenResources";
    }
  }
}

class ent.$Planet extends hl.Class {
  var __clid: Int;

  dynamic function doSerialize(__this: ent.Planet) {
    var v = __this.inf;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      var fbits = 0;
      if (v.attributes != null) {
        fbits = fbits || 1;
      }
      if (v.id != null) {
        fbits = fbits || 2;
      }
      if (v.name != null) {
        fbits = fbits || 4;
      }
      if (v.props != null) {
        fbits = fbits || 8;
      }
      if (v.resources != null) {
        fbits = fbits || 16;
      }
      // addInt@5121
      __ctx.addInt(fbits + 1);
      if (fbits && 1 != 0) {
        if (v.attributes == null) {
          // addByte@5118
          __ctx.addByte(0);
        } else {
          // addInt@5121
          __ctx.addInt(v.attributes.length + 1);
          while (v.attributes.length > 0) {
            if (v.attributes.length <= 0) {
            }
            0++;
            if (v.attributes.array[0] == null) {
              // addByte@5118
              __ctx.addByte(0);
            }
            if (v.attributes.array[0].attribute != null) {
            }
            if (v.attributes.array[0].value != null) {
            }
            // addInt@5121
            __ctx.addInt(0 || 1 || 2 + 1);
            if (0 || 1 || 2 && 1 != 0) {
              // addString@5139
              __ctx.addString(v.attributes.array[0].attribute);
            }
            if (0 || 1 || 2 && 2 != 0) {
              if (v.attributes.array[0].value == null) {
                // addByte@5118
                __ctx.addByte(0);
              }
              // addByte@5118
              __ctx.addByte(1);
              // addFloat@5124
              __ctx.addFloat(v.attributes.array[0].value);
            }
          }
        }
      }
      if (fbits && 2 != 0) {
        // addString@5139
        __ctx.addString(v.id);
      }
      if (fbits && 4 != 0) {
        // addString@5139
        __ctx.addString(v.name);
      }
      if (fbits && 8 != 0) {
        v = v.props;
        if (v == null) {
          // addByte@5118
          __ctx.addByte(0);
        } else {
          fbits = 0;
          if (v.flags != null) {
            fbits = fbits || 1;
          }
          if (v.poiCount != null) {
            fbits = fbits || 2;
          }
          if (v.prefab != null) {
            fbits = fbits || 4;
          }
          if (v.resourcesPlacementSeed != null) {
            fbits = fbits || 8;
          }
          if (v.scale != null) {
            fbits = fbits || 16;
          }
          // addInt@5121
          __ctx.addInt(fbits + 1);
          if (fbits && 1 != 0) {
            if (v.flags == null) {
              // addByte@5118
              __ctx.addByte(0);
            } else {
              // addByte@5118
              __ctx.addByte(1);
              // addInt@5121
              __ctx.addInt(v.flags);
            }
          }
          if (fbits && 2 != 0) {
            if (v.poiCount == null) {
              // addByte@5118
              __ctx.addByte(0);
            } else {
              // addByte@5118
              __ctx.addByte(1);
              // addInt@5121
              __ctx.addInt(v.poiCount);
            }
          }
          if (fbits && 4 != 0) {
            // addString@5139
            __ctx.addString(v.prefab);
          }
          if (fbits && 8 != 0) {
            if (v.resourcesPlacementSeed == null) {
              // addByte@5118
              __ctx.addByte(0);
            } else {
              // addByte@5118
              __ctx.addByte(1);
              // addInt@5121
              __ctx.addInt(v.resourcesPlacementSeed);
            }
          }
          if (fbits && 16 != 0) {
            if (v.scale == null) {
              // addByte@5118
              __ctx.addByte(0);
            } else {
              // addByte@5118
              __ctx.addByte(1);
              // addFloat@5124
              __ctx.addFloat(v.scale);
            }
          }
        }
      }
      if (fbits && 16 != 0) {
        if (v.resources == null) {
          // addByte@5118
          __ctx.addByte(0);
        } else {
          // addInt@5121
          __ctx.addInt(v.resources.length + 1);
          while (v.resources.length > 0) {
            if (v.resources.length <= 0) {
            }
            0++;
            if (v.resources.array[0] == null) {
              // addByte@5118
              __ctx.addByte(0);
            }
            if (v.resources.array[0].group != null) {
            }
            if (v.resources.array[0].poiIndex != null) {
            }
            if (v.resources.array[0].resource != null) {
            }
            // addInt@5121
            __ctx.addInt(0 || 1 || 2 || 4 + 1);
            if (0 || 1 || 2 || 4 && 1 != 0) {
              // addString@5139
              __ctx.addString(v.resources.array[0].group);
            }
            if (0 || 1 || 2 || 4 && 2 != 0) {
              if (v.resources.array[0].poiIndex == null) {
                // addByte@5118
                __ctx.addByte(0);
              }
              // addByte@5118
              __ctx.addByte(1);
              // addInt@5121
              __ctx.addInt(v.resources.array[0].poiIndex);
            }
            if (0 || 1 || 2 || 4 && 4 != 0) {
              // addString@5139
              __ctx.addString(v.resources.array[0].resource);
            }
          }
        }
      }
    }
    if (__this.instances == null) {
    }
    if (__this.instances.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.instances.array.length + 1);
      while (__this.instances.array.length > 0) {
        if (__this.instances.array.length <= 0) {
        }
        0++;
        // addInt64@5123
        __ctx.addInt64(__this.instances.array.bytes[0 << 3]);
      }
    }
    if (__this.res == null) {
    } else {
      if (__this.res. == null) {
        __this.res. = __this.res;
      }
    }
    __ctx.input(__this.res);
    if (__ctx.visibilityGroups && 8 != 0) {
      if (__this.groundBuildings == null) {
      }
      if (__this.groundBuildings.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.groundBuildings.array.length + 1);
        while (__this.groundBuildings.array.length > 0) {
          if (__this.groundBuildings.array.length <= 0) {
          }
          0++;
          if (__this.groundBuildings.array.array[0] == null) {
          }
          if (__this.groundBuildings.array.array[0]. == null) {
            __this.groundBuildings.array.array[0]. = __this.groundBuildings.array.array[0];
          }
          __ctx.input(__this.groundBuildings.array.array[0]);
        }
      }
    }
    if (__ctx.visibilityGroups && 8 != 0) {
      if (__this.spaceBases == null) {
      }
      if (__this.spaceBases.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.spaceBases.array.length + 1);
        while (__this.spaceBases.array.length > 0) {
          if (__this.spaceBases.array.length <= 0) {
          }
          0++;
          if (__this.spaceBases.array.array[0] == null) {
          }
          if (__this.spaceBases.array.array[0]. == null) {
            __this.spaceBases.array.array[0]. = __this.spaceBases.array.array[0];
          }
          __ctx.input(__this.spaceBases.array.array[0]);
        }
      }
    }
    if (__ctx.visibilityGroups && 8 != 0) {
      if (__this.emptyShips == null) {
      }
      if (__this.emptyShips.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.emptyShips.array.length + 1);
        while (__this.emptyShips.array.length > 0) {
          if (__this.emptyShips.array.length <= 0) {
          }
          0++;
          if (__this.emptyShips.array.array[0] == null) {
          }
          if (__this.emptyShips.array.array[0]. == null) {
            __this.emptyShips.array.array[0]. = __this.emptyShips.array.array[0];
          }
          __ctx.input(__this.emptyShips.array.array[0]);
        }
      }
    }
    v = __this.data;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      fbits = 0;
      if (v.choices != null) {
        fbits = fbits || 1;
      }
      if (v.gradientInfo != null) {
        fbits = fbits || 2;
      }
      if (v.pois != null) {
        fbits = fbits || 4;
      }
      // addInt@5121
      __ctx.addInt(fbits + 1);
      if (fbits && 1 != 0) {
        if (v.choices == null) {
          // addByte@5118
          __ctx.addByte(0);
        } else {
          // addInt@5121
          __ctx.addInt(v.choices.length + 1);
          while (v.choices.length > 0) {
            if (v.choices.length <= 0) {
            }
            0++;
            if (v.choices.array[0] == null) {
              // addByte@5118
              __ctx.addByte(0);
            }
            if (v.choices.array[0].id != null) {
            }
            // addInt@5121
            __ctx.addInt(0 || 1 + 1);
            // addInt@5121
            __ctx.addInt(v.choices.array[0].file);
            // addInt@5121
            __ctx.addInt(v.choices.array[0].group);
            if (0 || 1 && 1 != 0) {
              // addString@5139
              __ctx.addString(v.choices.array[0].id);
            }
            // addInt@5121
            __ctx.addInt(v.choices.array[0].index);
          }
        }
      }
      if (fbits && 2 != 0) {
        v = v.gradientInfo;
        if (v == null) {
          // addByte@5118
          __ctx.addByte(0);
        } else {
          fbits = 0;
          if (v.atmo != null) {
            fbits = fbits || 1;
          }
          if (v.name != null) {
            fbits = fbits || 2;
          }
          if (v.rendererFXVolume != null) {
            fbits = fbits || 4;
          }
          // addInt@5121
          __ctx.addInt(fbits + 1);
          if (fbits && 1 != 0) {
            // addString@5139
            __ctx.addString(v.atmo);
          }
          if (fbits && 2 != 0) {
            // addString@5139
            __ctx.addString(v.name);
          }
          if (fbits && 4 != 0) {
            // addString@5139
            __ctx.addString(v.rendererFXVolume);
          }
        }
      }
      if (fbits && 4 != 0) {
        if (v.pois == null) {
          // addByte@5118
          __ctx.addByte(0);
        } else {
          // addInt@5121
          __ctx.addInt(v.pois.length + 1);
          while (v.pois.length > 0) {
            if (v.pois.length <= 0) {
            }
            0++;
            if (v.pois.array[0] == null) {
              // addByte@5118
              __ctx.addByte(0);
            }
            // addInt@5121
            __ctx.addInt(0 + 1);
            // addFloat@5124
            __ctx.addFloat(v.pois.array[0].hscale);
            // addFloat@5124
            __ctx.addFloat(v.pois.array[0].lat);
            // addFloat@5124
            __ctx.addFloat(v.pois.array[0].lon);
            // addFloat@5124
            __ctx.addFloat(v.pois.array[0].offset);
            // addFloat@5124
            __ctx.addFloat(v.pois.array[0].rot);
            // addFloat@5124
            __ctx.addFloat(v.pois.array[0].size);
          }
        }
      }
      // addInt@5121
      __ctx.addInt(v.uid);
    }
    // addInt@5121
    __ctx.addInt(__this.staticGenKey);
  }

  dynamic function __constructor__(inf: ent.System, data: other, _: other) {
    // alloc_array@333
    // <none>@334
    this.fx = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.clientGroundBuildings = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.beacons = <none>(alloc_array([missing expr], 0));
    this.query = new lib.SpaceQuery@981();
    // __constructor__@5522
    __constructor__(this, s);
    // set_inf@7263
    // set_data@7279
    // set_res@7269
    // getClass@15771
    if (getClass(this) == ent.$Planet) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doUnserialize(__this: ent.Planet) {
    // getInt@5133
    var fbits = __ctx.getInt();
    var v0 = if (fbits == 0) {
      null;
    } else {
      fbits--;
      var resources_ = null;
      var props_ = null;
      var name_ = null;
      var id_ = null;
      var attributes_ = null;
      if (fbits && 1 != 0) {
        // getInt@5133
        if (__ctx.getInt() == 0) {
        } else {
          __ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          while (__ctx.getInt() > 0) {
            reg17++;
            // getInt@5133
            if (__ctx.getInt() == 0) {
              var e2 = null;
            }
            __ctx.getInt()--;
            if (__ctx.getInt() && 1 != 0) {
              // getString@5142
            }
            if (__ctx.getInt() && 2 != 0) {
              reg20++;
              __ctx.inPos = reg20;
              // get@351
              if (__ctx.input.get(__ctx.inPos) == 0) {
              }
              // getFloat@358
              __ctx.inPos = __ctx.inPos + 4;
            }
            e2 = {attribute: __ctx.getString(), value: __ctx.input.getFloat(__ctx.inPos)};
            if (<none>(alloc_array([missing expr], 0)).length <= 0) {
              // __expand@84
              <none>(alloc_array([missing expr], 0)).__expand(0);
            }
            <none>(alloc_array([missing expr], 0)).array[0] = e2;
          }
        }
        attributes_ = <none>(alloc_array([missing expr], 0));
      }
      if (fbits && 2 != 0) {
        // getString@5142
        id_ = __ctx.getString();
      }
      if (fbits && 4 != 0) {
        // getString@5142
        name_ = __ctx.getString();
      }
      if (fbits && 8 != 0) {
        // getInt@5133
        fbits = __ctx.getInt();
        props_ = if (fbits == 0) {
          null;
        } else {
          fbits--;
          var scale_ = null;
          var resourcesPlacementSeed_ = null;
          var prefab_ = null;
          var poiCount_ = null;
          var flags_ = null;
          if (fbits && 1 != 0) {
            reg12++;
            __ctx.inPos = reg12;
            // get@351
            flags_ = if (__ctx.input.get(__ctx.inPos) == 0) {
              null;
            } else {
              // getInt@5133
              var v3 = __ctx.getInt();
              v3;
            };
          }
          if (fbits && 2 != 0) {
            reg12++;
            __ctx.inPos = reg12;
            // get@351
            poiCount_ = if (__ctx.input.get(__ctx.inPos) == 0) {
              null;
            } else {
              // getInt@5133
              __ctx.getInt();
            };
          }
          if (fbits && 4 != 0) {
            // getString@5142
            prefab_ = __ctx.getString();
          }
          if (fbits && 8 != 0) {
            reg12++;
            __ctx.inPos = reg12;
            // get@351
            resourcesPlacementSeed_ = if (__ctx.input.get(__ctx.inPos) == 0) {
              null;
            } else {
              // getInt@5133
              __ctx.getInt();
            };
          }
          if (fbits && 16 != 0) {
            reg12++;
            __ctx.inPos = reg12;
            // get@351
            scale_ = if (__ctx.input.get(__ctx.inPos) == 0) {
              null;
            } else {
              // getFloat@358
              __ctx.inPos = __ctx.inPos + 4;
              __ctx.input.getFloat(__ctx.inPos);
            };
          }
          {flags: flags_, poiCount: poiCount_, prefab: prefab_, resourcesPlacementSeed: resourcesPlacementSeed_, scale: scale_};
        };
      }
      if (fbits && 16 != 0) {
        // getInt@5133
        if (__ctx.getInt() == 0) {
        } else {
          __ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          while (__ctx.getInt() > 0) {
            reg17++;
            // getInt@5133
            if (__ctx.getInt() == 0) {
              e2 = null;
            }
            __ctx.getInt()--;
            if (__ctx.getInt() && 1 != 0) {
              // getString@5142
            }
            if (__ctx.getInt() && 2 != 0) {
              reg20++;
              __ctx.inPos = reg20;
              // get@351
              if (__ctx.input.get(__ctx.inPos) == 0) {
              }
              // getInt@5133
            }
            if (__ctx.getInt() && 4 != 0) {
              // getString@5142
            }
            e2 = {group: __ctx.getString(), poiIndex: __ctx.getInt(), resource: __ctx.getString()};
            if (<none>(alloc_array([missing expr], 0)).length <= 0) {
              // __expand@84
              <none>(alloc_array([missing expr], 0)).__expand(0);
            }
            <none>(alloc_array([missing expr], 0)).array[0] = e2;
          }
        }
        resources_ = <none>(alloc_array([missing expr], 0));
      }
      {attributes: attributes_, id: id_, name: name_, props: props_, resources: resources_};
    };
    // set_inf@7263
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_bytes@14396
      // allocGUID@59
      while (__ctx.getInt() > 0) {
        reg12++;
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        var e0 = __ctx.input.getInt64(__ctx.inPos);
        if (allocGUID(alloc_bytes(0), 0).length <= 0) {
          // __expand@128
          allocGUID(alloc_bytes(0), 0).__expand(0);
        }
        allocGUID(alloc_bytes(0), 0).bytes[0 << 3] = e0;
      }
    }
    if (allocGUID(alloc_bytes(0), 0) == null) {
    }
    // set_instances@7266
    // set_res@7269
    if (__ctx.visibilityGroups && 8 != 0) {
      // getInt@5133
      if (__ctx.getInt() == 0) {
      } else {
        __ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (__ctx.getInt() > 0) {
          reg12++;
          e0 = __ctx.usedStructs(ent.$Building, ent.$Building.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_groundBuildings@7272
    } else {
      // set_groundBuildings@7272
    }
    if (__ctx.visibilityGroups && 8 != 0) {
      // getInt@5133
      if (__ctx.getInt() == 0) {
      } else {
        __ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (__ctx.getInt() > 0) {
          reg12++;
          e0 = __ctx.usedStructs(ent.$SpaceBase, ent.$SpaceBase.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_spaceBases@7192
    } else {
      // set_spaceBases@7192
    }
    if (__ctx.visibilityGroups && 8 != 0) {
      // getInt@5133
      if (__ctx.getInt() == 0) {
      } else {
        __ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (__ctx.getInt() > 0) {
          reg12++;
          e0 = __ctx.usedStructs(ent.$Ship, ent.$Ship.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_emptyShips@7193
    } else {
      // set_emptyShips@7193
    }
    // getInt@5133
    fbits = __ctx.getInt();
    if (fbits == 0) {
      // set_data@7279
    } else {
      fbits--;
      var pois_ = null;
      var gradientInfo_ = null;
      var choices_ = null;
      if (fbits && 1 != 0) {
        // getInt@5133
        if (__ctx.getInt() == 0) {
        } else {
          __ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          while (__ctx.getInt() > 0) {
            reg17++;
            // getInt@5133
            if (__ctx.getInt() == 0) {
              var e1 = null;
            }
            __ctx.getInt()--;
            // getInt@5133
            // getInt@5133
            if (__ctx.getInt() && 1 != 0) {
              // getString@5142
            }
            // getInt@5133
            e1 = {file: __ctx.getInt(), group: __ctx.getInt(), id: __ctx.getString(), index: __ctx.getInt()};
            if (<none>(alloc_array([missing expr], 0)).length <= 0) {
              // __expand@84
              <none>(alloc_array([missing expr], 0)).__expand(0);
            }
            <none>(alloc_array([missing expr], 0)).array[0] = e1;
          }
        }
        choices_ = <none>(alloc_array([missing expr], 0));
      }
      if (fbits && 2 != 0) {
        // getInt@5133
        fbits = __ctx.getInt();
        gradientInfo_ = if (fbits == 0) {
          null;
        } else {
          fbits--;
          var rendererFXVolume_ = null;
          name_ = null;
          var atmo_ = null;
          if (fbits && 1 != 0) {
            // getString@5142
            atmo_ = __ctx.getString();
          }
          if (fbits && 2 != 0) {
            // getString@5142
            name_ = __ctx.getString();
          }
          if (fbits && 4 != 0) {
            // getString@5142
            rendererFXVolume_ = __ctx.getString();
          }
          {atmo: atmo_, name: name_, rendererFXVolume: rendererFXVolume_};
        };
      }
      if (fbits && 4 != 0) {
        // getInt@5133
        if (__ctx.getInt() == 0) {
        } else {
          __ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          while (__ctx.getInt() > 0) {
            reg17++;
            // getInt@5133
            if (__ctx.getInt() == 0) {
              e1 = null;
            }
            __ctx.getInt()--;
            // getFloat@358
            __ctx.inPos = __ctx.inPos + 4;
            // getFloat@358
            __ctx.inPos = __ctx.inPos + 4;
            // getFloat@358
            __ctx.inPos = __ctx.inPos + 4;
            // getFloat@358
            __ctx.inPos = __ctx.inPos + 4;
            // getFloat@358
            __ctx.inPos = __ctx.inPos + 4;
            // getFloat@358
            __ctx.inPos = __ctx.inPos + 4;
            e1 = {hscale: __ctx.input.getFloat(__ctx.inPos), lat: __ctx.input.getFloat(__ctx.inPos), lon: __ctx.input.getFloat(__ctx.inPos), offset: __ctx.input.getFloat(__ctx.inPos), rot: __ctx.input.getFloat(__ctx.inPos), size: __ctx.input.getFloat(__ctx.inPos)};
            if (<none>(alloc_array([missing expr], 0)).length <= 0) {
              // __expand@84
              <none>(alloc_array([missing expr], 0)).__expand(0);
            }
            <none>(alloc_array([missing expr], 0)).array[0] = e1;
          }
        }
        pois_ = <none>(alloc_array([missing expr], 0));
      }
      // getInt@5133
      var uid_ = __ctx.getInt();
      // set_data@7279
    }
    // getInt@5133
    // set_staticGenKey@7282
  }
}

static function <none>(b: ent.Planet, _: Bool) {
  // initObject@7206
  b.initObject();
}

static function <none>(_: ent.Planet) {
  if (!get_isAdmin()) {
    return;
  }
  // get_value@15807
  if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
  } else {
    // thrown@23
    throw thrown("Can't access game on server")
  }
  if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
  }
  if (null == reg0) {
  }
  // closure : <none>@22415
  // adminForceRegen@7285
  reg0.adminForceRegen(false, reg0.<none>);
}

static function <none>(o: h3d.scene.Object): prefab.planet.PlanetObject {
  // check@14
  if (prefab.planet.$PlanetObject.check(o)) {
  }
  return null;
}

static function <none>(o: h3d.scene.Object): hrt.prefab.fx.FXAnimation {
  // check@14
  if (hrt.prefab.fx.$FXAnimation.check(o)) {
  }
  return null;
}

static function <none>(_: Function, _: Dynamic): Bool {
  return reg0(reg1);
}

static function <none>(o: h3d.scene.Object): hrt.prefab.fx.gpuemitter.GPUEmitterObject {
  // check@14
  if (hrt.prefab.fx.gpuemitter.$GPUEmitterObject.check(o)) {
  }
  return null;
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

