// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.System extends ent.SpaceObject {
  var sector: st.Sector;
  var inf: other;
  var planets: hxbit.ArrayProxyData;
  var buildings: hxbit.ArrayProxyData;
  var capsules: hxbit.ArrayProxyData;
  var npcUnits: hxbit.ArrayProxyData;
  var seed: Int;
  var nears: hxbit.ArrayProxyData;
  var serverPlayersMark: Int;
  var temperature: Float;
  var starObj: h3d.scene.Object;
  var starAlpha: Float;
  var nearFlareObj: h3d.scene.Object;
  var nearFlareAlpha: Float;
  var midFlareObj: h3d.scene.Object;
  var midFlareAlpha: Float;
  var farFlareObj: h3d.scene.Object;
  var farFlareAlpha: Float;
  var lightScatteringObject: h3d.scene.Object;
  var lensflareObject: h3d.scene.Object;
  var debrisFx: hrt.prefab.fx.FXAnimation;
  var clientPathways: hl.types.ArrayObj;
  static var LETTERS: hl.types.ArrayObj;
  static var __clid: Int;

  static function calcInteractRadius(s3d: h3d.scene.Scene, e: ent.Entity): Float {
    var camera = s3d.camera;
    if (e.interact != null) {
    }
    // getAbsPos@3919
    var objMat = e.obj.getAbsPos();
    var objPos.x = 0;
    var objPos.y = 0;
    var objPos.z = 0;
    objPos.x = objMat._41;
    objPos.y = objMat._42;
    objPos.z = objMat._43;
    var hRatio = $Const.SystemColliderScreenHeightAmount;
    // math_sqrt@15808
    // math_sin@16701
    var wradius = math_sqrt(objPos.x - camera.pos.x * objPos.x - camera.pos.x + objPos.y - camera.pos.y * objPos.y - camera.pos.y + objPos.z - camera.pos.z * objPos.z - camera.pos.z) * math_sin(camera.fovY / 2) * hRatio;
    // math_sqrt@15808
    // math_sqrt@15808
    // math_sqrt@15808
    var lradius = wradius / math_sqrt(objMat._11 * objMat._11 + objMat._12 * objMat._12 + objMat._13 * objMat._13) * -1;
    return lradius;
  }

  static function __constructor__(sector: ent.System, inf: st.Sector, key: other, _: haxe.io.Bytes) {
    // alloc_array@333
    // <none>@334
    this.clientPathways = <none>(alloc_array([missing expr], 0));
    this.farFlareAlpha = -1;
    this.midFlareAlpha = -1;
    this.nearFlareAlpha = -1;
    this.starAlpha = -1;
    // set_sector@5566
    // set_inf@5569
    // set_databaseKey@5026
    // addSystem@11647
    sector.addSystem(this);
    // resetCurrentServer@5028
    this.resetCurrentServer(true);
    // __constructor__@5522
    __constructor__(this, sector);
    // getClass@15771
    if (getClass(this) == ent.$System) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function hasFTLAttribute(attr: <none>, from: ent.System, to: ent.System): Bool {
    if (from == to) {
      return false;
    }
    // hasAttribute@5546
    if (!from.hasAttribute(attr, to)) {
      // hasAttribute@5546
    }
    if (!to.hasAttribute(attr, from)) {
    }
    return true;
  }

  static function findPathWithLinearDistanceCost(from: ent.System, to: ent.System, nears: Function): hl.types.ArrayObj {
    var getNears = if (nears != null) {
      nears;
    } else {
      // closure : <none>@22518
      (s: ent.System) -> {
        if (s.nears == null) {
          return null;
        }
        return s.nears.array;
      };
    };
    // closure : <none>@22519
    // find@22516
    return find(from, to, {cost: (a: ent.System, b: ent.System) -> {
      // rawDistance@5420
      return a.rawDistance(b) * $Const.DISTANCE_TO_NANOPARSEC;
    }, nears: getNears});
  }

  static function initLetters(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    while (26 > 0) {
      var i = 0;
      i++;
      // fromCharCode@15
      // push@64
    }
    var let = <none>(alloc_array([missing expr], 0));
    var rnd = new hxd.Rand@940(42);
    i = 0;
    while (404 > i) {
      i++;
      rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
      rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
      var p1 = rnd.seed << 16 + rnd.seed2 && 1073741823 % 26;
      rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
      rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
      var p2 = rnd.seed << 16 + rnd.seed2 && 1073741823 % 26;
      if (let.length <= p1) {
        var l = null;
      }
      l = let.array[p1];
      if (let.length <= p2) {
      }
      if (let.length <= p1) {
        // __expand@84
        let.__expand(p1);
      }
      let.array[p1] = let.array[p2];
      if (let.length <= p2) {
        // __expand@84
        let.__expand(p2);
      }
      let.array[p2] = l;
    }
    return let;
  }

  static function findPath(ship: ent.Ship, from: ent.System, to: ent.System, nears: Function): hl.types.ArrayObj {
    var getNears = if (nears != null) {
      nears;
    } else {
      // closure : <none>@22515
      (s: ent.System) -> {
        if (s.nears == null) {
          return null;
        }
        return s.nears.array;
      };
    };
    // closure : <none>@22517
    // find@22516
    return find(from, to, {cost: ship.<none>, nears: getNears});
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.System) {
    if (__this.sector == null) {
    } else {
      if (__this.sector. == null) {
        __this.sector. = __this.sector;
      }
    }
    __ctx.input(__this.sector);
    var v = __this.inf;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      var fbits = 0;
      if (v.genProps != null) {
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
      // addInt@5121
      __ctx.addInt(fbits + 1);
      if (fbits && 1 != 0) {
        v = v.genProps;
        if (v == null) {
          // addByte@5118
          __ctx.addByte(0);
        } else {
          fbits = 0;
          if (v.distance != null) {
            fbits = fbits || 1;
          }
          if (v.seed != null) {
            fbits = fbits || 2;
          }
          // addInt@5121
          __ctx.addInt(fbits + 1);
          if (fbits && 1 != 0) {
            if (v.distance == null) {
              // addByte@5118
              __ctx.addByte(0);
            } else {
              // addByte@5118
              __ctx.addByte(1);
              // addInt@5121
              __ctx.addInt(v.distance);
            }
          }
          if (fbits && 2 != 0) {
            if (v.seed == null) {
              // addByte@5118
              __ctx.addByte(0);
            } else {
              // addByte@5118
              __ctx.addByte(1);
              // addInt@5121
              __ctx.addInt(v.seed);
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
          if (v.attributes != null) {
            fbits = fbits || 1;
          }
          if (v.flags != null) {
            fbits = fbits || 2;
          }
          if (v.layout != null) {
            fbits = fbits || 4;
          }
          if (v.star != null) {
            fbits = fbits || 8;
          }
          if (v.starSize != null) {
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
                if (v.attributes.array[0].target != null) {
                }
                // addInt@5121
                __ctx.addInt(0 || 1 || 2 + 1);
                if (0 || 1 || 2 && 1 != 0) {
                  // addString@5139
                  __ctx.addString(v.attributes.array[0].attribute);
                }
                if (0 || 1 || 2 && 2 != 0) {
                  // addString@5139
                  __ctx.addString(v.attributes.array[0].target);
                }
              }
            }
          }
          if (fbits && 2 != 0) {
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
          if (fbits && 4 != 0) {
            // addString@5139
            __ctx.addString(v.layout);
          }
          if (fbits && 8 != 0) {
            // addString@5139
            __ctx.addString(v.star);
          }
          if (fbits && 16 != 0) {
            if (v.starSize == null) {
              // addByte@5118
              __ctx.addByte(0);
            } else {
              // addByte@5118
              __ctx.addByte(1);
              // addFloat@5124
              __ctx.addFloat(v.starSize);
            }
          }
        }
      }
    }
    if (__this.planets == null) {
    }
    if (__this.planets.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.planets.array.length + 1);
      while (__this.planets.array.length > 0) {
        if (__this.planets.array.length <= 0) {
        }
        0++;
        if (__this.planets.array.array[0] == null) {
        }
        if (__this.planets.array.array[0]. == null) {
          __this.planets.array.array[0]. = __this.planets.array.array[0];
        }
        __ctx.input(__this.planets.array.array[0]);
      }
    }
    if (__this.buildings == null) {
    }
    if (__this.buildings.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.buildings.array.length + 1);
      while (__this.buildings.array.length > 0) {
        if (__this.buildings.array.length <= 0) {
        }
        0++;
        if (__this.buildings.array.array[0] == null) {
        }
        if (__this.buildings.array.array[0]. == null) {
          __this.buildings.array.array[0]. = __this.buildings.array.array[0];
        }
        __ctx.input(__this.buildings.array.array[0]);
      }
    }
    if (__this.capsules == null) {
    }
    if (__this.capsules.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.capsules.array.length + 1);
      while (__this.capsules.array.length > 0) {
        if (__this.capsules.array.length <= 0) {
        }
        0++;
        if (__this.capsules.array.array[0] == null) {
        }
        if (__this.capsules.array.array[0]. == null) {
          __this.capsules.array.array[0]. = __this.capsules.array.array[0];
        }
        __ctx.input(__this.capsules.array.array[0]);
      }
    }
    if (__this.npcUnits == null) {
    }
    if (__this.npcUnits.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.npcUnits.array.length + 1);
      while (__this.npcUnits.array.length > 0) {
        if (__this.npcUnits.array.length <= 0) {
        }
        0++;
        if (__this.npcUnits.array.array[0] == null) {
        }
        if (__this.npcUnits.array.array[0]. == null) {
          __this.npcUnits.array.array[0]. = __this.npcUnits.array.array[0];
        }
        __ctx.input(__this.npcUnits.array.array[0]);
      }
    }
    if (__ctx.visibilityGroups && 1 != 0) {
      // addInt@5121
      __ctx.addInt(__this.seed);
    }
    if (__this.nears == null) {
    }
    if (__this.nears.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.nears.array.length + 1);
      while (__this.nears.array.length > 0) {
        if (__this.nears.array.length <= 0) {
        }
        0++;
        if (__this.nears.array.array[0] == null) {
        }
        if (__this.nears.array.array[0]. == null) {
          __this.nears.array.array[0]. = __this.nears.array.array[0];
        }
        __ctx.input(__this.nears.array.array[0]);
      }
    }
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.System) {
    // set_sector@5566
    // getInt@5133
    var fbits = __ctx.getInt();
    var v0 = if (fbits == 0) {
      null;
    } else {
      fbits--;
      var props_ = null;
      var name_ = null;
      var id_ = null;
      var genProps_ = null;
      if (fbits && 1 != 0) {
        // getInt@5133
        fbits = __ctx.getInt();
        genProps_ = if (fbits == 0) {
          null;
        } else {
          fbits--;
          var seed_ = null;
          var distance_ = null;
          if (fbits && 1 != 0) {
            reg15++;
            __ctx.inPos = reg15;
            // get@351
            distance_ = if (__ctx.input.get(__ctx.inPos) == 0) {
              null;
            } else {
              // getInt@5133
              __ctx.getInt();
            };
          }
          if (fbits && 2 != 0) {
            reg15++;
            __ctx.inPos = reg15;
            // get@351
            seed_ = if (__ctx.input.get(__ctx.inPos) == 0) {
              null;
            } else {
              // getInt@5133
              __ctx.getInt();
            };
          }
          {distance: distance_, seed: seed_};
        };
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
          var starSize_ = null;
          var star_ = null;
          var layout_ = null;
          var flags_ = null;
          var attributes_ = null;
          if (fbits && 1 != 0) {
            // getInt@5133
            if (__ctx.getInt() == 0) {
            } else {
              __ctx.getInt()--;
              // alloc_array@333
              // <none>@334
              while (__ctx.getInt() > 0) {
                reg32++;
                // getInt@5133
                if (__ctx.getInt() == 0) {
                  var e3 = null;
                }
                __ctx.getInt()--;
                if (__ctx.getInt() && 1 != 0) {
                  // getString@5142
                }
                if (__ctx.getInt() && 2 != 0) {
                  // getString@5142
                }
                e3 = {attribute: __ctx.getString(), target: __ctx.getString()};
                if (<none>(alloc_array([missing expr], 0)).length <= 0) {
                  // __expand@84
                  <none>(alloc_array([missing expr], 0)).__expand(0);
                }
                <none>(alloc_array([missing expr], 0)).array[0] = e3;
              }
            }
            attributes_ = <none>(alloc_array([missing expr], 0));
          }
          if (fbits && 2 != 0) {
            reg15++;
            __ctx.inPos = reg15;
            // get@351
            flags_ = if (__ctx.input.get(__ctx.inPos) == 0) {
              null;
            } else {
              // getInt@5133
              var v3 = __ctx.getInt();
              v3;
            };
          }
          if (fbits && 4 != 0) {
            // getString@5142
            layout_ = __ctx.getString();
          }
          if (fbits && 8 != 0) {
            // getString@5142
            v3 = __ctx.getString();
            star_ = v3;
          }
          if (fbits && 16 != 0) {
            reg15++;
            __ctx.inPos = reg15;
            // get@351
            starSize_ = if (__ctx.input.get(__ctx.inPos) == 0) {
              null;
            } else {
              // getFloat@358
              __ctx.inPos = __ctx.inPos + 4;
              __ctx.input.getFloat(__ctx.inPos);
            };
          }
          {attributes: attributes_, flags: flags_, layout: layout_, star: star_, starSize: starSize_};
        };
      }
      {genProps: genProps_, id: id_, name: name_, props: props_};
    };
    // set_inf@5569
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg15++;
        var e0 = __ctx.usedStructs(ent.$Planet, ent.$Planet.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_planets@5572
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg15++;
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
    // set_buildings@5523
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg15++;
        e0 = __ctx.usedStructs(ent.b.$Capsule, ent.b.$Capsule.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_capsules@5577
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg15++;
        e0 = __ctx.usedStructs(ent.$Unit, ent.$Unit.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_npcUnits@5580
    if (__ctx.visibilityGroups && 1 != 0) {
      // getInt@5133
      // set_seed@5583
    } else {
      // set_seed@5583
    }
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg15++;
        e0 = __ctx.usedStructs(ent.$System, ent.$System.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_nears@5586
  }

  function set_buildings(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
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
    if (this.buildings != b) {
      // networkSetBit@5031
      this.networkSetBit(10);
      if (b != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        b.bindHost(this, 10);
      }
    }
    this.buildings = b;
    return b;
  }

  function get_system(): ent.System {
    return this;
  }

  function init() {
    // init@5366
    this.init();
    // calcTemperature@5548
    this.temperature = this.calcTemperature();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      // syncClientPathways@5543
      this.syncClientPathways();
    }
  }

  function initObject() {
    // initObject@5380
    this.initObject();
    if (this.obj != null) {
      this.obj.flags = this.obj.flags && 8192 ^ -1;
    }
    this.starObj = this.obj.cullingCollider("Star");
    this.nearFlareObj = this.obj.cullingCollider("Near");
    this.midFlareObj = this.obj.cullingCollider("Mid");
    this.farFlareObj = this.obj.cullingCollider("Far");
    // set_cullingCollider@3855
    if (this.nearFlareObj != null) {
      // setDepthClamp@22520
      setDepthClamp(this.nearFlareObj, true);
    }
    // setDepthClamp@22520
    setDepthClamp(this.midFlareObj, true);
    // setDepthClamp@22520
    setDepthClamp(this.farFlareObj, true);
    // closure : <none>@22544
    // find@3897
    var covObj = this.obj.find((o: h3d.scene.Object) -> {
      // check@14
      if (prefab.$CoverageObject.check(o)) {
      }
      return null;
    });
    if (covObj != null) {
      if (this.nearFlareObj != null) {
      }
      while (null.length > 0) {
        if (null.length <= 0) {
          var m = null;
        }
        m = null.array[0];
        0++;
        if (m != covObj.material) {
          // addShader@3472
        }
      }
      if (this.midFlareObj != null) {
      }
      while (null.length > 0) {
        if (null.length <= 0) {
          m = null;
        }
        m = null.array[0];
        0++;
        if (m != covObj.material) {
          // addShader@3472
        }
      }
      if (this.farFlareObj != null) {
      }
      while (null.length > 0) {
        if (null.length <= 0) {
          m = null;
        }
        m = null.array[0];
        0++;
        if (m != covObj.material) {
          // addShader@3472
        }
      }
    }
  }

  function loadPrefab(parent: hrt.prefab.Resource, _: h3d.scene.Object) {
    var pr = p.reloadedVersion();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
    }
    if (get_value(st.$State.CURRENT_MODE).0.me.persona.cinematicSystem != null) {
    }
    // get@4782
    if (get_value(st.$State.CURRENT_MODE).0.me.persona.currentSystem != this) {
    }
    pr.get(null, "Near").editorOnly = false;
    // loadPrefab@5377
    this.loadPrefab(p, parent);
  }

  function getModel(): hxd.res.Resource {
    // get_star@1168
    var star = if (get_star(this.inf.props) != null) {
      get_star(this.inf.props);
    } else {
      // get@532
      $Data.planetGen.byId.get("DefaultStar");
    };
    if (star.files.length <= 0) {
    }
    // load@14468
    // toPrefab@11790
    return load(star.files.array[0].file).toPrefab();
  }

  function getCollider(_: h3d.scene.Object): h3d.col.Collider {
    var me = $Game._inst.me;
    if (me.currentShip != null) {
    }
    if (me.persona.cinematicSystem != null) {
    }
    if (this == me.persona.currentSystem) {
      if (me.currentShip == null) {
        return null;
      }
      // isOuterSpace@9112
      if (!me.currentShip.isOuterSpace(null)) {
        return null;
      }
    } else {
      // canReachFTL@5554
      if (!this.canReachFTL(null)) {
        return null;
      }
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    return new h3d.col.Sphere@953(0, 0, 0, [missing expr]);
  }

  function getInteraction(): other {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    var ship = get_value(st.$State.CURRENT_MODE).0.me.currentShip;
    if (ship != null) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      // inSnapZone@13529
    }
    if (true) {
      return null;
    }
    // canReachFTL@5554
    if (!this.canReachFTL(null)) {
      if (ship.cinematicSystem != null) {
      }
      if (ship.currentSystem != this) {
      }
    }
    if (false) {
      return null;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    new dynobj@10325()["maxDistance"] = 1000000000000000000000000000000;
    new dynobj@10325()["action"] = "ActNone";
    if (get_value(st.$State.CURRENT_MODE).0.me.currentShip.planet != null) {
    }
    if (!get_value(st.$State.CURRENT_MODE).0.me.currentShip.planet.<field92>()) {
    }
    new dynobj@10325()["snap"] = !false;
    return new dynobj@10325();
  }

  function makeHud(): h2d.Object {
    // hasAttribute@5546
    if (this.hasAttribute("SystemSecret", null)) {
      return null;
    }
    // canReachFTL@5554
    if (!this.canReachFTL(null)) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      var ship = get_value(st.$State.CURRENT_MODE).0.me.currentShip;
      if (ship != null) {
        if (ship.cinematicSystem != null) {
        }
        if (ship.currentSystem != this) {
        }
      }
      if (true) {
        return null;
      }
    }
    return new ui.comp.hud.SystemHud@14391(this.inf.name, this, null);
  }

  function initHud(_: h2d.Object) {
    // initHud@5400
    this.initHud(content);
    if (this.hud != null) {
      this.hud.offsetZ = 40000;
    }
  }

  function getTip(): h2d.Object {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    var ship = get_value(st.$State.CURRENT_MODE).0.me.currentShip;
    if (ship == null) {
      return null;
    }
    // canReachFTL@5554
    if (!this.canReachFTL(null)) {
      if (ship.cinematicSystem != null) {
      }
      if (ship.currentSystem == this) {
        // isOuterSpace@9112
      }
      if (ship.isOuterSpace(null)) {
      }
    }
    if (false) {
      return null;
    }
    return new ui.comp.tip.FtlTip@14393(this, null, null, null);
  }

  function getName(): <none> {
    return this.inf.name;
  }

  function isCurrentServer(): Bool {
    if (this.databaseFlags && 1024 != 0) {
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
    // isInside@10055
    if (get_value(st.$State.CURRENT_MODE).0.me.persona.isInside()) {
      return false;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
    }
    if (get_value(st.$State.CURRENT_MODE).0.me.persona.cinematicSystem != null) {
    }
    if (this == get_value(st.$State.CURRENT_MODE).0.me.persona.currentSystem) {
      return true;
    }
    // canReachFTL@5554
    if (this.canReachFTL(null)) {
      return true;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
    }
    if (get_value(st.$State.CURRENT_MODE).0.me.persona.cinematicSystem != null) {
    }
    if (get_value(st.$State.CURRENT_MODE).0.me.persona.currentSystem.nears == null) {
    }
    while (get_value(st.$State.CURRENT_MODE).0.me.persona.currentSystem.nears.array.length > 0) {
      reg7++;
      if (get_value(st.$State.CURRENT_MODE).0.me.persona.currentSystem.nears.array.length <= 0) {
        var n = null;
      }
      n = get_value(st.$State.CURRENT_MODE).0.me.persona.currentSystem.nears.array.array[0];
      if (n.nears == null) {
      }
      while (n.nears.array.length > 0) {
        reg25++;
        if (n.nears.array.length <= 0) {
          var n2 = null;
        }
        n2 = n.nears.array.array[0];
        if (n2 == this) {
          return true;
        }
      }
    }
    return false;
  }

  function rawDistanceSq(_: ent.Entity): Float {
    if (to == this) {
      return 0;
    }
    if (to.<field45>() != this) {
    }
    if (to.<field45>() == null) {
      return to.x * to.x + to.y * to.y + to.z * to.z;
    }
    // isOfType@387
    if (isOfType(to, ent.$System)) {
      return to.x - this.x * to.x - this.x + to.y - this.y * to.y - this.y + to.z - this.z * to.z - this.z;
    }
    return to.x + to.<field45>().x - this.x * to.x + to.<field45>().x - this.x + to.y + to.<field45>().y - this.y * to.y + to.<field45>().y - this.y + to.z + to.<field45>().z - this.z * to.z + to.<field45>().z - this.z;
  }

  function syncPosition() {
    if (this.obj != null) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
      }
      if (get_value(st.$State.CURRENT_MODE).0.me.persona.cinematicSystem != null) {
      }
      if (this.obj.x != this.x - get_value(st.$State.CURRENT_MODE).0.me.persona.currentSystem.x) {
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
      this.obj.x = this.x - get_value(st.$State.CURRENT_MODE).0.me.persona.currentSystem.x;
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
      }
      if (get_value(st.$State.CURRENT_MODE).0.me.persona.cinematicSystem != null) {
      }
      if (this.obj.y != this.y - get_value(st.$State.CURRENT_MODE).0.me.persona.currentSystem.y) {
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
      this.obj.y = this.y - get_value(st.$State.CURRENT_MODE).0.me.persona.currentSystem.y;
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
      }
      if (get_value(st.$State.CURRENT_MODE).0.me.persona.cinematicSystem != null) {
      }
      if (this.obj.z != this.z - get_value(st.$State.CURRENT_MODE).0.me.persona.currentSystem.z) {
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
      this.obj.z = this.z - get_value(st.$State.CURRENT_MODE).0.me.persona.currentSystem.z;
    }
  }

  function cull() {}

  function hasServerRegularUpdate(): Bool {
    return true;
  }

  function isWorldState(): Bool {
    return true;
  }

  function rpcSyncClientPathways__impl() {
    // executeLocalRPC@5364
    if (!this.executeLocalRPC(1)) {
      return;
    }
    // syncClientPathways@5543
    this.syncClientPathways();
  }

  function syncClientPathways() {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
    }
    var curSystem = if (get_value(st.$State.CURRENT_MODE).0.me.persona.cinematicSystem != null) {
      get_value(st.$State.CURRENT_MODE).0.me.persona.cinematicSystem;
    } else {
      get_value(st.$State.CURRENT_MODE).0.me.persona.currentSystem;
    };
    if (curSystem != this) {
      while (this.clientPathways.length > 0) {
        if (this.clientPathways.length <= this.clientPathways.length - 1) {
        }
        // remove@5078
        this.clientPathways.array[this.clientPathways.length - 1].remove();
      }
    } else {
      // closure : <none>@22558
      var hasPathwayEntity = this.<none>;
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      // getBases@6909
      while (get_value(st.$State.CURRENT_MODE).0.me.getBases(null).length > 0) {
        if (get_value(st.$State.CURRENT_MODE).0.me.getBases(null).length <= 0) {
          var sb = null;
        }
        sb = get_value(st.$State.CURRENT_MODE).0.me.getBases(null).array[0];
        0++;
        // getDeployedPathways@17394
        var pwa = sb.sharedData.getDeployedPathways();
        while (pwa.length > 0) {
          if (pwa.length <= 0) {
            var pw = null;
          }
          pw = pwa.array[0];
          0++;
          if (pw.system == this) {
            if (!hasPathwayEntity(pw.holder, true)) {
              var pe = new ent.b.PathwayPoint@14377(pw, true);
              // push@64
            }
          }
          // get_system@5483
          if (pw.holder.get_system() == this) {
            if (!hasPathwayEntity(pw.holder, false)) {
              pe = new ent.b.PathwayPoint@14377(pw, false);
              // push@64
            }
          }
        }
      }
    }
  }

  function hasPlayers(): Bool {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    if (this.serverPlayersMark == get_value(st.$State.CURRENT_MODE).0.currentPlayersMark) {
    }
    return false;
  }

  function getAllUnits(): hxbit.ArrayProxyData {
    // copy@22559
    var units = copy(this.npcUnits);
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
      case 1:
    }
    if (get_value(st.$State.CURRENT_MODE).0.state.players == null) {
    }
    while (get_value(st.$State.CURRENT_MODE).0.state.players.array.length > 0) {
      reg15++;
      if (get_value(st.$State.CURRENT_MODE).0.state.players.array.length <= 0) {
        var p = null;
      }
      p = get_value(st.$State.CURRENT_MODE).0.state.players.array.array[0];
      var s = p.currentShip;
      if (s != null) {
        if (s.status == [unknown enum variant]) {
          if (s.cinematicSystem != null) {
          }
          if (s.currentSystem == this) {
          }
        }
      }
      if (false) {
        // push@64
        if (units.obj != null) {
        }
      }
    }
    return units;
  }

  function hasAttribute(to: <none>, _: ent.System): Bool {
    if (this.inf.props.attributes == null) {
      return false;
    }
    while (this.inf.props.attributes.length > 0) {
      reg9++;
      if (this.inf.props.attributes.length <= 0) {
        var at = null;
      }
      at = this.inf.props.attributes.array[0];
      if (at.attribute != a) {
        continue;
      }
      if (to == null) {
        if (at.target == null) {
          return true;
        }
      }
      if (to != null) {
        if (at.target != null) {
          if (at.target == to.inf.id) {
            return true;
          }
        }
      }
    }
    return false;
  }

  function getAttributes(_: ent.System): hl.types.ArrayObj {
    if (this.inf.props.attributes == null) {
      // alloc_array@333
      // <none>@334
      return <none>(alloc_array([missing expr], 0));
    }
    // alloc_array@333
    // <none>@334
    var res = <none>(alloc_array([missing expr], 0));
    while (this.inf.props.attributes.length > 0) {
      reg11++;
      if (this.inf.props.attributes.length <= 0) {
        var at = null;
      }
      at = this.inf.props.attributes.array[0];
      if (to == null) {
        if (at.target == null) {
          // get_attribute@1175
          // push@64
        }
      }
      if (to != null) {
        if (at.target != null) {
          if (at.target == to.inf.id) {
            // get_attribute@1175
            // push@64
          }
        }
      }
    }
    return res;
  }

  function calcTemperature(): Float {
    var min = 0;
    var max = 0;
    // hasAttribute@5546
    if (this.hasAttribute("SystemHot", null)) {
      min = $Const.SystemHotTemperature.min;
      max = $Const.SystemHotTemperature.max;
    }
    var prng = new hxd.Rand@940(this.__uid);
    prng.seed = 36969 * prng.seed && 65535 + prng.seed >> 16;
    prng.seed2 = 18000 * prng.seed2 && 65535 + prng.seed2 >> 16;
    return prng.seed << 16 + prng.seed2 && 1073741823 % 10007 / 10007 * max - min + min;
  }

  function getIdentifier(): <none> {
    var rnd = new hxd.Rand@940(this.__uid);
    // indexOf@75
    var index = this.sector.systems.array.indexOf(this, null);
    var istr = if (26 > index) {
      if (ent.$System.LETTERS.length <= index) {
      }
      ent.$System.LETTERS.array[index];
    } else {
      if (260 > index) {
        // itos@24
        // __alloc__@16
        if (ent.$System.LETTERS.length <= index / 10) {
        }
        // __add__@21
        index % 10 + ent.$System.LETTERS.array[index / 10];
      } else {
        if (676 > index) {
          if (ent.$System.LETTERS.length <= index % 26) {
          }
          if (ent.$System.LETTERS.length <= index / 26) {
          }
          // __add__@21
          ent.$System.LETTERS.array[index % 26] + ent.$System.LETTERS.array[index / 26];
        } else {
          // itos@24
          // __alloc__@16
          // __add__@21
          "" + index;
        };
      };
    };
    rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
    rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
    if (ent.$System.LETTERS.length <= rnd.seed << 16 + rnd.seed2 && 1073741823 % 26) {
    }
    // __add__@21
    rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
    rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
    if (ent.$System.LETTERS.length <= rnd.seed << 16 + rnd.seed2 && 1073741823 % 26) {
    }
    // __add__@21
    // __add__@21
    rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
    rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // __add__@21
    return "[" + ent.$System.LETTERS.array[rnd.seed << 16 + rnd.seed2 && 1073741823 % 26] + ent.$System.LETTERS.array[rnd.seed << 16 + rnd.seed2 && 1073741823 % 26] + "-" + 100 + rnd.seed << 16 + rnd.seed2 && 1073741823 % 900 + istr + "]";
  }

  function getFlareTargetCursor(): Int {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
    }
    // rawDistance@5420
    var dist = get_value(st.$State.CURRENT_MODE).0.me.persona.rawDistance(this);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
    }
    if (get_value(st.$State.CURRENT_MODE).0.me.persona.cinematicSystem != null) {
    }
    if (this != get_value(st.$State.CURRENT_MODE).0.me.persona.currentSystem) {
      // canReachFTL@5554
      if (this.canReachFTL(null)) {
        return 2;
      }
      return 3;
    }
    return 0;
    return 1;
    return 2;
  }

  function updateInteractiveRadius() {
    if (this.interact != null) {
      // check@14
      var sphereShape = if (h3d.col.$Sphere.check(this.interact.shape)) {
        this.interact.shape;
      } else {
        null;
      };
      if (sphereShape != null) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        // calcInteractRadius@11731
        sphereShape.r = calcInteractRadius(get_value(st.$State.CURRENT_MODE).0.s3d, this);
      }
    }
  }

  function computeAttenuationFactor(): Float {
    // getBounds@3903
    var b3d = this.starObj.getBounds(null, null);
    var worldRadius = b3d.xMax - b3d.xMin / 2;
    // getAbsPos@3919
    var worldCenter.x = 0;
    var worldCenter.y = 0;
    var worldCenter.z = 0;
    worldCenter.x = this.starObj.getAbsPos()._41;
    worldCenter.y = this.starObj.getAbsPos()._42;
    worldCenter.z = this.starObj.getAbsPos()._43;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    var cameraRight.x = 0;
    var cameraRight.y = 0;
    var cameraRight.z = 0;
    if (get_value(st.$State.CURRENT_MODE).0.s3d.camera.directions == null) {
      get_value(st.$State.CURRENT_MODE).0.s3d.camera.directions = new h3d.MatrixImpl@649();
    }
    if (get_value(st.$State.CURRENT_MODE).0.s3d.camera.initFlag && 8 == 0) {
      // calcDirections@4116
      get_value(st.$State.CURRENT_MODE).0.s3d.camera.calcDirections();
    }
    cameraRight.x = get_value(st.$State.CURRENT_MODE).0.s3d.camera.directions._21;
    cameraRight.y = get_value(st.$State.CURRENT_MODE).0.s3d.camera.directions._22;
    cameraRight.z = get_value(st.$State.CURRENT_MODE).0.s3d.camera.directions._23;
    var worldRight.x = worldCenter.x + cameraRight.x * worldRadius;
    var worldRight.y = worldCenter.y + cameraRight.y * worldRadius;
    var worldRight.z = worldCenter.z + cameraRight.z * worldRadius;
    var p.w = 1;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    var p.z = worldCenter.x * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._13 + worldCenter.y * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._23 + worldCenter.z * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._33 + p.w * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._43;
    p.w = worldCenter.x * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._14 + worldCenter.y * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._24 + worldCenter.z * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._34 + p.w * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._44;
    var p.x = worldCenter.x * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._11 + worldCenter.y * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._21 + worldCenter.z * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._31 + p.w * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._41;
    var p.y = worldCenter.x * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._12 + worldCenter.y * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._22 + worldCenter.z * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._32 + p.w * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._42;
    return 0;
    var invW = 1 / p.w;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    p.x = p.x * invW + 1 * 0.5 * get_value(st.$State.CURRENT_MODE).0.s2d.width;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    p.y = -p.y * invW + 1 * 0.5 * get_value(st.$State.CURRENT_MODE).0.s2d.height;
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
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    p.x = 0;
    p.y = 0;
    p.z = 0;
    p.x = worldRight.x * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._11 + worldRight.y * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._21 + worldRight.z * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._31 + get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._41 * 1 / worldRight.x * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._14 + worldRight.y * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._24 + worldRight.z * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._34 + get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._44;
    p.y = worldRight.x * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._12 + worldRight.y * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._22 + worldRight.z * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._32 + get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._42 * 1 / worldRight.x * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._14 + worldRight.y * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._24 + worldRight.z * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._34 + get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._44;
    p.z = worldRight.x * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._13 + worldRight.y * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._23 + worldRight.z * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._33 + get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._43 * 1 / worldRight.x * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._14 + worldRight.y * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._24 + worldRight.z * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._34 + get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._44;
    p.x = p.x + 1 * 0.5 * get_value(st.$State.CURRENT_MODE).0.s2d.width;
    p.y = -p.y + 1 * 0.5 * get_value(st.$State.CURRENT_MODE).0.s2d.height;
    // math_round@16697
    p.x = math_round(p.x);
    // math_round@16697
    p.y = math_round(p.y);
    // math_sqrt@15808
    var screenRadius = math_sqrt(p.x - p.x * p.x - p.x + p.y - p.y * p.y - p.y);
    var horizontalFrustrumAlpha = 1;
    var verticalFrustrumAlpha = 1;
    horizontalFrustrumAlpha = p.x + screenRadius / 2 * screenRadius;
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
    horizontalFrustrumAlpha = get_value(st.$State.CURRENT_MODE).0.s2d.width - p.x + screenRadius / 2 * screenRadius;
    verticalFrustrumAlpha = p.y + screenRadius / 2 * screenRadius;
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
    verticalFrustrumAlpha = get_value(st.$State.CURRENT_MODE).0.s2d.height - p.y + screenRadius / 2 * screenRadius;
    return verticalFrustrumAlpha;
    return horizontalFrustrumAlpha;
  }

  function updateFX(_: Float) {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      var game = get_value(st.$State.CURRENT_MODE).0;
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // getFlareTargetCursor@5550
    var target = this.getFlareTargetCursor();
    if (target == 0) {
    }
    if (target == 0) {
    }
    if (this.starAlpha != 0) {
    }
    if (1 > 0) {
    }
    this.starAlpha = this.starAlpha + dt * $Const.StarNearFlareFadeSpeed - dt * $Const.StarNearFlareFadeSpeed;
    if (target == 1) {
    }
    this.nearFlareAlpha = 0;
    if (target == 2) {
    }
    this.midFlareAlpha = 0;
    if (target == 3) {
    }
    if (target == 3) {
    }
    if (this.farFlareAlpha != 0) {
    }
    if (1 > 0) {
    }
    this.farFlareAlpha = this.farFlareAlpha + dt - dt;
    var attenuationFactor = if (target > 1) {
      1;
    } else {
      // computeAttenuationFactor@5552
      this.computeAttenuationFactor();
    };
    // setAlpha@22560
    setAlpha(this.starObj, this.starAlpha, null);
    if (this.nearFlareObj != null) {
      // setAlpha@22560
      setAlpha(this.nearFlareObj, this.nearFlareAlpha * attenuationFactor, null);
    }
    // setAlpha@22560
    setAlpha(this.midFlareObj, this.midFlareAlpha * attenuationFactor, null);
    // setAlpha@22560
    setAlpha(this.farFlareObj, this.farFlareAlpha * attenuationFactor, null);
    if (this.inf.props.starSize != null) {
    }
    var starSize = 60000 * 1;
    if (game.me.currentShip != null) {
    }
    if (game.me.persona.cinematicSystem != null) {
    }
    if (game.me.persona.currentSystem == this) {
    }
    if (this.lightScatteringObject == null) {
      // loadCache@11798
      var res = get_loader().loadCache("assets/gfx/lightScattering.prefab", hrt.prefab.$Resource);
      // loadPrefab@13681
      this.lightScatteringObject = game.cache.loadPrefab(res, null, this.obj);
      // closure : <none>@22561
      // watch@4757
      res.watch(this.<none>);
      if (this.lightScatteringObject.scaleX != this.lightScatteringObject.scaleX * starSize) {
        if (true) {
          this.lightScatteringObject.flags = this.lightScatteringObject.flags || 1;
        } else {
          this.lightScatteringObject.flags = this.lightScatteringObject.flags && 1 ^ -1;
        }
        if (true) {
          if (this.lightScatteringObject.flags && 131072 != 0) {
            this.lightScatteringObject.flags = this.lightScatteringObject.flags || 262144;
          }
        }
      }
      this.lightScatteringObject.scaleX = this.lightScatteringObject.scaleX * starSize;
      if (this.lightScatteringObject.scaleY != this.lightScatteringObject.scaleY * starSize) {
        if (true) {
          this.lightScatteringObject.flags = this.lightScatteringObject.flags || 1;
        } else {
          this.lightScatteringObject.flags = this.lightScatteringObject.flags && 1 ^ -1;
        }
        if (true) {
          if (this.lightScatteringObject.flags && 131072 != 0) {
            this.lightScatteringObject.flags = this.lightScatteringObject.flags || 262144;
          }
        }
      }
      this.lightScatteringObject.scaleY = this.lightScatteringObject.scaleY * starSize;
      if (this.lightScatteringObject.scaleZ != this.lightScatteringObject.scaleZ * starSize) {
        if (true) {
          this.lightScatteringObject.flags = this.lightScatteringObject.flags || 1;
        } else {
          this.lightScatteringObject.flags = this.lightScatteringObject.flags && 1 ^ -1;
        }
        if (true) {
          if (this.lightScatteringObject.flags && 131072 != 0) {
            this.lightScatteringObject.flags = this.lightScatteringObject.flags || 262144;
          }
        }
      }
      this.lightScatteringObject.scaleZ = this.lightScatteringObject.scaleZ * starSize;
      if (true) {
        this.lightScatteringObject.flags = this.lightScatteringObject.flags || 1;
      } else {
        this.lightScatteringObject.flags = this.lightScatteringObject.flags && 1 ^ -1;
      }
      if (true) {
        if (this.lightScatteringObject.flags && 131072 != 0) {
          this.lightScatteringObject.flags = this.lightScatteringObject.flags || 262144;
        }
      }
    } else {
      if (game.me.currentShip != null) {
      }
      if (game.me.persona.cinematicSystem != null) {
      }
      if (game.me.persona.currentSystem != this) {
        if (this.lightScatteringObject != null) {
          if (this.lightScatteringObject != null) {
            if (this.lightScatteringObject.parent != null) {
              // removeChild@3915
              this.lightScatteringObject.parent.removeChild(this.lightScatteringObject);
            }
          }
          this.lightScatteringObject = null;
        }
      }
    }
    if (game.me.currentShip != null) {
    }
    if (game.me.persona.cinematicSystem != null) {
    }
    if (game.me.persona.currentSystem == this) {
    }
    if (this.lensflareObject == null) {
      // loadCache@11798
      res = get_loader().loadCache("assets/gfx/lensflare.prefab", hrt.prefab.$Resource);
      // loadPrefab@13681
      this.lensflareObject = game.cache.loadPrefab(res, null, this.obj);
      // closure : <none>@22562
      // watch@4757
      res.watch(this.<none>);
      if (this.lensflareObject.scaleX != this.lensflareObject.scaleX * starSize) {
        if (true) {
          this.lensflareObject.flags = this.lensflareObject.flags || 1;
        } else {
          this.lensflareObject.flags = this.lensflareObject.flags && 1 ^ -1;
        }
        if (true) {
          if (this.lensflareObject.flags && 131072 != 0) {
            this.lensflareObject.flags = this.lensflareObject.flags || 262144;
          }
        }
      }
      this.lensflareObject.scaleX = this.lensflareObject.scaleX * starSize;
      if (this.lensflareObject.scaleY != this.lensflareObject.scaleY * starSize) {
        if (true) {
          this.lensflareObject.flags = this.lensflareObject.flags || 1;
        } else {
          this.lensflareObject.flags = this.lensflareObject.flags && 1 ^ -1;
        }
        if (true) {
          if (this.lensflareObject.flags && 131072 != 0) {
            this.lensflareObject.flags = this.lensflareObject.flags || 262144;
          }
        }
      }
      this.lensflareObject.scaleY = this.lensflareObject.scaleY * starSize;
      if (this.lensflareObject.scaleZ != this.lensflareObject.scaleZ * starSize) {
        if (true) {
          this.lensflareObject.flags = this.lensflareObject.flags || 1;
        } else {
          this.lensflareObject.flags = this.lensflareObject.flags && 1 ^ -1;
        }
        if (true) {
          if (this.lensflareObject.flags && 131072 != 0) {
            this.lensflareObject.flags = this.lensflareObject.flags || 262144;
          }
        }
      }
      this.lensflareObject.scaleZ = this.lensflareObject.scaleZ * starSize;
      if (true) {
        this.lensflareObject.flags = this.lensflareObject.flags || 1;
      } else {
        this.lensflareObject.flags = this.lensflareObject.flags && 1 ^ -1;
      }
      if (true) {
        if (this.lensflareObject.flags && 131072 != 0) {
          this.lensflareObject.flags = this.lensflareObject.flags || 262144;
        }
      }
    } else {
      if (game.me.currentShip != null) {
      }
      if (game.me.persona.cinematicSystem != null) {
      }
      if (game.me.persona.currentSystem != this) {
        if (this.lensflareObject != null) {
          if (this.lensflareObject != null) {
            if (this.lensflareObject.parent != null) {
              // removeChild@3915
              this.lensflareObject.parent.removeChild(this.lensflareObject);
            }
          }
          this.lensflareObject = null;
        }
      }
    }
    if (game.me.currentShip != null) {
    }
    if (game.me.persona.cinematicSystem != null) {
    }
    if (game.me.persona.currentSystem == this) {
      // hasAttribute@5546
    }
    if (this.hasAttribute("SystemDebris", null)) {
      if (game.me.currentShip != null) {
      } else {
        // getCurrentPlanet@10092
      }
      if (game.me.persona.getCurrentPlanet() == null) {
      }
    }
    if (false) {
    }
    if (this.debrisFx == null) {
      // loadCache@11798
      res = get_loader().loadCache("assets/fx/Ambiant/Meteo/GPU_Asteroids.fx", hrt.prefab.$Resource);
      // loadPrefab@13681
      // toFx@22563
      this.debrisFx = toFx(game.cache.loadPrefab(res, null, this.obj));
    } else {
      if (game.me.currentShip != null) {
      }
      if (game.me.persona.cinematicSystem != null) {
      }
      if (game.me.persona.currentSystem == this) {
        if (game.me.currentShip != null) {
        } else {
          // getCurrentPlanet@10092
        }
        if (game.me.persona.getCurrentPlanet() != null) {
        }
      }
      if (true) {
        if (this.debrisFx != null) {
          if (this.debrisFx != null) {
            if (this.debrisFx.parent != null) {
              // removeChild@3915
              this.debrisFx.parent.removeChild(this.debrisFx);
            }
          }
          this.debrisFx = null;
        }
      }
    }
  }

  function canReachFTL(_: ent.System): Bool {
    if (from == null) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
      }
      if (get_value(st.$State.CURRENT_MODE).0.me.persona.cinematicSystem != null) {
      }
      from = get_value(st.$State.CURRENT_MODE).0.me.persona.currentSystem;
    }
    // indexOf@75
    if (0 > from.nears.array.indexOf(this, null)) {
    }
    if (from != this) {
    }
    return true;
  }

  function canBeTargetedByFTL(_: st.Player): Bool {
    // hasAttribute@5546
    if (this.hasAttribute("SystemSecret", null)) {
      return false;
    }
    var ship = player.currentShip;
    if (ship == null) {
      return false;
    }
    if (player.currentShip != null) {
    }
    if (player.persona.cinematicSystem != null) {
    }
    if (this == player.persona.currentSystem) {
      // isOuterSpace@9112
      return ship.isOuterSpace(null);
    }
    if (player.currentShip != null) {
    }
    if (player.persona.cinematicSystem != null) {
    }
    // canReachFTL@5554
    if (this.canReachFTL(player.persona.currentSystem)) {
      if (ship.planet != null) {
        // rawDistance@5420
        // getOrbitSize@7220
      }
    }
    if (ship.planet.getOrbitSize([unknown enum variant]) <= ship.rawDistance(ship.planet)) {
    }
    return false;
  }

  function reposition(dt: Bool, _: Float) {
    if (this.obj == null) {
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
    var s0 = if (get_value(st.$State.CURRENT_MODE).0.me.persona.cinematicSystem != null) {
      get_value(st.$State.CURRENT_MODE).0.me.persona.cinematicSystem;
    } else {
      get_value(st.$State.CURRENT_MODE).0.me.persona.currentSystem;
    };
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
    }
    // rawDistance@5420
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    var d = this.rawDistance(get_value(st.$State.CURRENT_MODE).0.me.persona) / get_value(st.$State.CURRENT_MODE).0.s3d.camera.zFar;
    // getFlareTargetCursor@5550
    var level = this.getFlareTargetCursor();
    if (mayProject) {
    }
    var project = if (2 <= level) {
      true;
    } else {
      false;
    };
    if (!project) {
      if (this.obj.x != this.x - s0.x) {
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
      this.obj.x = this.x - s0.x;
      if (this.obj.y != this.y - s0.y) {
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
      this.obj.y = this.y - s0.y;
      if (this.obj.z != this.z - s0.z) {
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
      this.obj.z = this.z - s0.z;
      if (this.inf.props.starSize != null) {
      }
      var baseScale = $Const.StarDisplayScale * 1;
    }
    var s = baseScale + d - 0.5 * 2 * $Const.SystemReducedScaleDistance - baseScale;
    if (this.obj.scaleX != s) {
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
    this.obj.scaleX = s;
    if (this.obj.scaleY != s) {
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
    this.obj.scaleY = s;
    if (this.obj.scaleZ != s) {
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
    this.obj.scaleZ = s;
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
    if (this.obj != null) {
      this.obj.flags = this.obj.flags || 2;
    }
    var pos.x = this.x;
    var pos.y = this.y;
    var pos.z = this.z;
    var pos.w = 1;
    pos.x = pos.x - s0.x;
    pos.y = pos.y - s0.y;
    pos.z = pos.z - s0.z;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    pos.x = pos.x + get_value(st.$State.CURRENT_MODE).0.s3d.x;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    pos.y = pos.y + get_value(st.$State.CURRENT_MODE).0.s3d.y;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    pos.z = pos.z + get_value(st.$State.CURRENT_MODE).0.s3d.z;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    pos.z = pos.x * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._13 + pos.y * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._23 + pos.z * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._33 + pos.w * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._43;
    pos.w = pos.x * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._14 + pos.y * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._24 + pos.z * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._34 + pos.w * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._44;
    pos.x = pos.x * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._11 + pos.y * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._21 + pos.z * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._31 + pos.w * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._41;
    pos.y = pos.x * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._12 + pos.y * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._22 + pos.z * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._32 + pos.w * get_value(st.$State.CURRENT_MODE).0.s3d.camera.m._42;
    if (this.obj != null) {
      this.obj.flags = this.obj.flags && 2 ^ -1;
    }
    if (this.obj != null) {
      this.obj.flags = this.obj.flags || 2;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // unproject@4121
    var out = get_value(st.$State.CURRENT_MODE).0.s3d.camera.unproject(pos.x / pos.w, pos.y / pos.w, 1);
    out = new h3d.VectorImpl@664(out.x * $Const.SystemMaxDepthScaleBias, out.y * $Const.SystemMaxDepthScaleBias, out.z * $Const.SystemMaxDepthScaleBias);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (this.obj.x != out.x - get_value(st.$State.CURRENT_MODE).0.s3d.x) {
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
    this.obj.x = out.x - get_value(st.$State.CURRENT_MODE).0.s3d.x;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (this.obj.y != out.y - get_value(st.$State.CURRENT_MODE).0.s3d.y) {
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
    this.obj.y = out.y - get_value(st.$State.CURRENT_MODE).0.s3d.y;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (this.obj.z != out.z - get_value(st.$State.CURRENT_MODE).0.s3d.z) {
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
    this.obj.z = out.z - get_value(st.$State.CURRENT_MODE).0.s3d.z;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
    }
    if (get_value(st.$State.CURRENT_MODE).0.me.persona.cinematicSystem != null) {
    }
    if (get_value(st.$State.CURRENT_MODE).0.me.persona.currentSystem != this) {
      // canReachFTL@5554
    }
    s = if (this.canReachFTL(null)) {
      $Const.SystemReducedScaleDistance;
    } else {
      $Const.SystemFarReducedScaleDistance;
    };
    if (this.obj.scaleX != s) {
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
    this.obj.scaleX = s;
    if (this.obj.scaleY != s) {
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
    this.obj.scaleY = s;
    if (this.obj.scaleZ != s) {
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
    this.obj.scaleZ = s;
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
    // updateInteractiveRadius@5551
    this.updateInteractiveRadius();
    // updateFX@5553
    this.updateFX(dt);
  }

  function getEntryPoint(fromP: ent.System, _: h3d.VectorImpl): other {
    // alloc_bytes@14396
    // allocF64@57
    var bar.z = allocF64(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocF64@57
    var bar.y = allocF64(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocF64@57
    var bar.x = allocF64(alloc_bytes(0), 0);
    if (bar.x.length <= 0) {
      // __expand@196
      bar.x.__expand(0);
    }
    bar.x.bytes[0 << 3] = 0;
    if (bar.y.length <= 0) {
      // __expand@196
      bar.y.__expand(0);
    }
    bar.y.bytes[0 << 3] = 0;
    if (bar.z.length <= 0) {
      // __expand@196
      bar.z.__expand(0);
    }
    bar.z.bytes[0 << 3] = 0;
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = 0;
    0++;
    // allocI32@53
    var c = allocI32(alloc_bytes(4), 1);
    // alloc_bytes@14396
    alloc_bytes(8)[0 << 3] = 0;
    0++;
    // allocF64@57
    var minD = allocF64(alloc_bytes(8), 1);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var nearBody = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = from;
    // closure capture
    <construct0>().1 = c;
    // closure capture
    <construct0>().2 = minD;
    // closure capture
    <construct0>().3 = nearBody;
    // closure capture
    <construct0>().4 = this;
    // closure capture
    <construct0>().5 = bar.x;
    // closure capture
    <construct0>().6 = bar.y;
    // closure capture
    <construct0>().7 = bar.z;
    // closure : <none>@22564
    var nearestBody = (asteroids: other, _: Bool) -> {
      if (asteroids.2.length <= 0) {
        // __expand@196
        asteroids.2.__expand(0);
      }
      asteroids.2.bytes[0 << 3] = 0;
      if (asteroids.3.length <= 0) {
        // __expand@84
        asteroids.3.__expand(0);
      }
      asteroids.3.array[0] = null;
      if (asteroids.1.length <= 0) {
        // __expand@332
        asteroids.1.__expand(0);
      }
      asteroids.1.bytes[0 << 2] = 0;
      if (asteroids.5.length <= 0) {
        // __expand@196
        asteroids.5.__expand(0);
      }
      asteroids.5.bytes[0 << 3] = 0;
      if (asteroids.6.length <= 0) {
        // __expand@196
        asteroids.6.__expand(0);
      }
      asteroids.6.bytes[0 << 3] = 0;
      if (asteroids.7.length <= 0) {
        // __expand@196
        asteroids.7.__expand(0);
      }
      asteroids.7.bytes[0 << 3] = 0;
      if (asteroids.4.planets == null) {
      }
      while (asteroids.4.planets.array.length > 0) {
        reg5++;
        if (asteroids.4.planets.array.length <= 0) {
          var p = null;
        }
        p = asteroids.4.planets.array.array[0];
        if (asteroids.5.length <= 0) {
          // __expand@196
          asteroids.5.__expand(0);
        }
        asteroids.5.bytes[0 << 3] = asteroids.5.bytes[0 << 3] + p.x;
        if (asteroids.6.length <= 0) {
          // __expand@196
          asteroids.6.__expand(0);
        }
        asteroids.6.bytes[0 << 3] = asteroids.6.bytes[0 << 3] + p.y;
        if (asteroids.7.length <= 0) {
          // __expand@196
          asteroids.7.__expand(0);
        }
        asteroids.7.bytes[0 << 3] = asteroids.7.bytes[0 << 3] + p.z;
        if (asteroids.1.length <= 0) {
          // __expand@332
          asteroids.1.__expand(0);
        }
        asteroids.1.bytes[0 << 2]++;
        asteroids.1.bytes[0 << 2] = asteroids.1.bytes[0 << 2];
        // check@14
        if (ent.$Asteroid.check(p)) {
        }
        if (null != null) {
          if (!reg1) {
            continue;
          }
        }
        // rawDistance@5420
        var d = p.rawDistance(asteroids.0);
        if (asteroids.3.length <= 0) {
        }
        if (asteroids.3.array[0] != null) {
          if (asteroids.2.length <= 0) {
          }
        }
        if (asteroids.3.length <= 0) {
          // __expand@84
          asteroids.3.__expand(0);
        }
        asteroids.3.array[0] = p;
        if (asteroids.2.length <= 0) {
          // __expand@196
          asteroids.2.__expand(0);
        }
        asteroids.2.bytes[0 << 3] = d;
      }
      if (asteroids.3.length <= 0) {
      }
      return asteroids.3.array[0];
    };
    if (nearBody.length <= 0) {
    }
    if (nearBody.array[0] == null) {
    }
    if (nearBody.length <= 0) {
    }
    if (nearBody.array[0] == null) {
    } else {
      // math_sqrt@15808
    }
    var dir = new h3d.VectorImpl@664(this.x - from.x + fromP.x * 1 / math_sqrt(0), this.y - from.y + fromP.y * 1 / math_sqrt(0), this.z - from.z + fromP.z * 1 / math_sqrt(0));
    return {qw: new h3d.Quat@656(dir, null).w, qx: new h3d.Quat@656(dir, null).x, qy: new h3d.Quat@656(dir, null).y, qz: new h3d.Quat@656(dir, null).z, x: dir.x * -$Const.EmptySystemEntryDist, y: dir.y * -$Const.EmptySystemEntryDist, z: dir.z * -$Const.EmptySystemEntryDist};
    if (c.length <= 0) {
    }
    if (c.bytes[0 << 2] == 1) {
      if (nearBody.length <= 0) {
      }
      if (bar.x.length <= 0) {
        // __expand@196
        bar.x.__expand(0);
      }
      bar.x.bytes[0 << 3] = from.x + nearBody.array[0].x / 2;
      if (nearBody.length <= 0) {
      }
      if (bar.y.length <= 0) {
        // __expand@196
        bar.y.__expand(0);
      }
      bar.y.bytes[0 << 3] = from.y + nearBody.array[0].y / 2;
      if (nearBody.length <= 0) {
      }
      if (bar.z.length <= 0) {
        // __expand@196
        bar.z.__expand(0);
      }
      bar.z.bytes[0 << 3] = from.z + nearBody.array[0].z / 2;
    } else {
      if (bar.x.length <= 0) {
        // __expand@196
        bar.x.__expand(0);
      }
      if (c.length <= 0) {
      }
      bar.x.bytes[0 << 3] = bar.x.bytes[0 << 3] / c.bytes[0 << 2];
      if (bar.y.length <= 0) {
        // __expand@196
        bar.y.__expand(0);
      }
      if (c.length <= 0) {
      }
      bar.y.bytes[0 << 3] = bar.y.bytes[0 << 3] / c.bytes[0 << 2];
      if (bar.z.length <= 0) {
        // __expand@196
        bar.z.__expand(0);
      }
      if (c.length <= 0) {
      }
      bar.z.bytes[0 << 3] = bar.z.bytes[0 << 3] / c.bytes[0 << 2];
    }
    if (nearBody.length <= 0) {
    }
    // getOrbitSize@7220
    var len = $Const.FTLJumpPlanetProximity / $Const.DISTANCE_TO_NANOPARSEC + nearBody.array[0].getOrbitSize([unknown enum variant]);
    if (nearBody.length <= 0) {
    }
    if (nearBody.length <= 0) {
    }
    if (bar.x.length <= 0) {
    }
    if (nearBody.length <= 0) {
    }
    var _this.x = bar.x.bytes[0 << 3] - nearBody.array[0].x;
    if (bar.y.length <= 0) {
    }
    if (nearBody.length <= 0) {
    }
    var _this.y = bar.y.bytes[0 << 3] - nearBody.array[0].y;
    var _this.z = 0;
    // math_sqrt@15808
    new h3d.VectorImpl@664(fromP.x - nearBody.array[0].x, fromP.y - nearBody.array[0].y, 0).x = new h3d.VectorImpl@664(fromP.x - nearBody.array[0].x, fromP.y - nearBody.array[0].y, 0).x * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(fromP.x - nearBody.array[0].x, fromP.y - nearBody.array[0].y, 0).y = new h3d.VectorImpl@664(fromP.x - nearBody.array[0].x, fromP.y - nearBody.array[0].y, 0).y * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(fromP.x - nearBody.array[0].x, fromP.y - nearBody.array[0].y, 0).z = new h3d.VectorImpl@664(fromP.x - nearBody.array[0].x, fromP.y - nearBody.array[0].y, 0).z * 1 / math_sqrt(0);
    // math_sqrt@15808
    _this.x = _this.x * 1 / math_sqrt(0);
    _this.y = _this.y * 1 / math_sqrt(0);
    _this.z = _this.z * 1 / math_sqrt(0);
    var dot = new h3d.VectorImpl@664(fromP.x - nearBody.array[0].x, fromP.y - nearBody.array[0].y, 0).x * _this.x + new h3d.VectorImpl@664(fromP.x - nearBody.array[0].x, fromP.y - nearBody.array[0].y, 0).y * _this.y + new h3d.VectorImpl@664(fromP.x - nearBody.array[0].x, fromP.y - nearBody.array[0].y, 0).z * _this.z;
    // math_acos@16705
    var angle = math_acos(dot);
    var a = new h3d.VectorImpl@664(new h3d.VectorImpl@664(fromP.x - nearBody.array[0].x, fromP.y - nearBody.array[0].y, 0).x * len, new h3d.VectorImpl@664(fromP.x - nearBody.array[0].x, fromP.y - nearBody.array[0].y, 0).y * len, new h3d.VectorImpl@664(fromP.x - nearBody.array[0].x, fromP.y - nearBody.array[0].y, 0).z * len);
    // R@22614
    a.x = a.x * R(0, 0, reg35 - 3.141592653589793 * $Const.FTLJumpMaxPlanetAngle * -1)._11 + a.y * R(0, 0, reg35 - 3.141592653589793 * $Const.FTLJumpMaxPlanetAngle * -1)._21 + a.z * R(0, 0, reg35 - 3.141592653589793 * $Const.FTLJumpMaxPlanetAngle * -1)._31 + R(0, 0, reg35 - 3.141592653589793 * $Const.FTLJumpMaxPlanetAngle * -1)._41;
    a.y = a.x * R(0, 0, reg35 - 3.141592653589793 * $Const.FTLJumpMaxPlanetAngle * -1)._12 + a.y * R(0, 0, reg35 - 3.141592653589793 * $Const.FTLJumpMaxPlanetAngle * -1)._22 + a.z * R(0, 0, reg35 - 3.141592653589793 * $Const.FTLJumpMaxPlanetAngle * -1)._32 + R(0, 0, reg35 - 3.141592653589793 * $Const.FTLJumpMaxPlanetAngle * -1)._42;
    a.z = a.x * R(0, 0, reg35 - 3.141592653589793 * $Const.FTLJumpMaxPlanetAngle * -1)._13 + a.y * R(0, 0, reg35 - 3.141592653589793 * $Const.FTLJumpMaxPlanetAngle * -1)._23 + a.z * R(0, 0, reg35 - 3.141592653589793 * $Const.FTLJumpMaxPlanetAngle * -1)._33 + R(0, 0, reg35 - 3.141592653589793 * $Const.FTLJumpMaxPlanetAngle * -1)._43;
    // R@22614
    a.x = a.x * R(0, 0, reg35 - 3.141592653589793 * $Const.FTLJumpMinPlanetAngle * -1)._11 + a.y * R(0, 0, reg35 - 3.141592653589793 * $Const.FTLJumpMinPlanetAngle * -1)._21 + a.z * R(0, 0, reg35 - 3.141592653589793 * $Const.FTLJumpMinPlanetAngle * -1)._31 + R(0, 0, reg35 - 3.141592653589793 * $Const.FTLJumpMinPlanetAngle * -1)._41;
    a.y = a.x * R(0, 0, reg35 - 3.141592653589793 * $Const.FTLJumpMinPlanetAngle * -1)._12 + a.y * R(0, 0, reg35 - 3.141592653589793 * $Const.FTLJumpMinPlanetAngle * -1)._22 + a.z * R(0, 0, reg35 - 3.141592653589793 * $Const.FTLJumpMinPlanetAngle * -1)._32 + R(0, 0, reg35 - 3.141592653589793 * $Const.FTLJumpMinPlanetAngle * -1)._42;
    a.z = a.x * R(0, 0, reg35 - 3.141592653589793 * $Const.FTLJumpMinPlanetAngle * -1)._13 + a.y * R(0, 0, reg35 - 3.141592653589793 * $Const.FTLJumpMinPlanetAngle * -1)._23 + a.z * R(0, 0, reg35 - 3.141592653589793 * $Const.FTLJumpMinPlanetAngle * -1)._33 + R(0, 0, reg35 - 3.141592653589793 * $Const.FTLJumpMinPlanetAngle * -1)._43;
    if (nearBody.length <= 0) {
    }
    var dest.x = a.x + nearBody.array[0].x;
    if (nearBody.length <= 0) {
    }
    var dest.y = a.y + nearBody.array[0].y;
    if (nearBody.length <= 0) {
    }
    var dest.z = nearBody.array[0].z;
    // math_sqrt@15808
    dir = new h3d.VectorImpl@664(this.x + dest.x - from.x + fromP.x * 1 / math_sqrt(0), this.y + dest.y - from.y + fromP.y * 1 / math_sqrt(0), this.z + dest.z - from.z + fromP.z * 1 / math_sqrt(0));
    return {qw: new h3d.Quat@656(dir, null).w, qx: new h3d.Quat@656(dir, null).x, qy: new h3d.Quat@656(dir, null).y, qz: new h3d.Quat@656(dir, null).z, x: dest.x, y: dest.y, z: dest.z};
  }

  function getCLID(): Int {
    return ent.$System.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5505
    this.serialize(__ctx);
    // doSerialize@11734
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@5506
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    // push@64
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "distance", opt: true, type: PNull([unknown enum variant])};
    alloc_array([missing expr], 2)[1] = {name: "seed", opt: true, type: PNull([unknown enum variant])};
    // <none>@334
    alloc_array([missing expr], 4)[0] = {name: "genProps", opt: true, type: PObj(<none>(alloc_array([missing expr], 2)))};
    alloc_array([missing expr], 4)[1] = {name: "id", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 4)[2] = {name: "name", opt: true, type: [unknown enum variant]};
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "attribute", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 2)[1] = {name: "target", opt: true, type: [unknown enum variant]};
    // <none>@334
    alloc_array([missing expr], 5)[0] = {name: "attributes", opt: true, type: PArray(PObj(<none>(alloc_array([missing expr], 2))))};
    alloc_array([missing expr], 5)[1] = {name: "flags", opt: true, type: PNull([unknown enum variant])};
    alloc_array([missing expr], 5)[2] = {name: "layout", opt: true, type: [unknown enum variant]};
    alloc_array([missing expr], 5)[3] = {name: "star", opt: true, type: [unknown enum variant]};
    alloc_array([missing expr], 5)[4] = {name: "starSize", opt: true, type: PNull([unknown enum variant])};
    // <none>@334
    alloc_array([missing expr], 4)[3] = {name: "props", opt: false, type: PObj(<none>(alloc_array([missing expr], 5)))};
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
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(ent.$System.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5507
    this.markReferences(mark, from);
    if (this.sector != null) {
      // markReferences@11653
      this.sector.markReferences(mark, from);
    }
    if (this.planets != null) {
      if (this.planets == null) {
      }
      while (this.planets.array.length > 0) {
        reg5++;
        if (this.planets.array.length <= 0) {
          var __val = null;
        }
        __val = this.planets.array.array[0];
        if (__val != null) {
          __val.__bits1(mark, from);
        }
      }
    }
    if (this.buildings != null) {
      if (this.buildings == null) {
      }
      while (this.buildings.array.length > 0) {
        reg5++;
        if (this.buildings.array.length <= 0) {
          __val = null;
        }
        __val = this.buildings.array.array[0];
        if (__val != null) {
          __val.__bits1(mark, from);
        }
      }
    }
    if (this.capsules != null) {
      if (this.capsules == null) {
      }
      while (this.capsules.array.length > 0) {
        reg5++;
        if (this.capsules.array.length <= 0) {
          __val = null;
        }
        __val = this.capsules.array.array[0];
        if (__val != null) {
          // markReferences@19947
          __val.markReferences(mark, from);
        }
      }
    }
    if (this.npcUnits != null) {
      if (this.npcUnits == null) {
      }
      while (this.npcUnits.array.length > 0) {
        reg5++;
        if (this.npcUnits.array.length <= 0) {
          __val = null;
        }
        __val = this.npcUnits.array.array[0];
        if (__val != null) {
          __val.__bits1(mark, from);
        }
      }
    }
    if (this.nears != null) {
      if (this.nears == null) {
      }
      while (this.nears.array.length > 0) {
        reg5++;
        if (this.nears.array.length <= 0) {
          __val = null;
        }
        __val = this.nears.array.array[0];
        if (__val != null) {
          // markReferences@5561
          __val.markReferences(mark, from);
        }
      }
    }
    if (from != null) {
      if (from == null) {
      } else {
        // hi64get@14398
      }
      var groups = hi64get(from, this.__uid);
      if (groups && 1 != 0) {
      }
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@5508
    this.clearReferences(mark);
    if (this.sector != null) {
      if (this.sector.__mark && -2147483648 != 0) {
        // set_sector@5566
      } else {
        // clearReferences@11654
        this.sector.clearReferences(mark);
      }
    }
    var __arr = this.planets;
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
    __arr = this.buildings;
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
          __val.__bits2(mark);
        }
      }
    }
    __arr = this.capsules;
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
          // clearReferences@19948
          __val.clearReferences(mark);
        }
      }
    }
    __arr = this.npcUnits;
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
          __val.__bits2(mark);
        }
      }
    }
    __arr = this.nears;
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
          // clearReferences@5562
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
    // set_planets@5572
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_buildings@5523
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_capsules@5577
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_npcUnits@5580
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_nears@5586
    this.starAlpha = -1;
    this.nearFlareAlpha = -1;
    this.midFlareAlpha = -1;
    this.farFlareAlpha = -1;
    // alloc_array@333
    // <none>@334
    this.clientPathways = <none>(alloc_array([missing expr], 0));
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5509
    this.unserialize(__ctx);
    // doUnserialize@11735
    doUnserialize(__ctx, this);
  }

  function __net_mark_sector(_: st.Sector): st.Sector {
    if (this.sector != v) {
      // networkSetBit@5031
      this.networkSetBit(7);
    }
    return v;
  }

  function set_sector(_: st.Sector): st.Sector {
    if (this.sector != v) {
      // networkSetBit@5031
      this.networkSetBit(7);
    }
    this.sector = v;
    return v;
  }

  function get_networkPropSector(): Int {
    return 7;
  }

  function __net_mark_inf(_: other): other {
    if (this.inf != v) {
      // networkSetBit@5031
      this.networkSetBit(8);
    }
    return v;
  }

  function set_inf(_: other): other {
    if (this.inf != v) {
      // networkSetBit@5031
      this.networkSetBit(8);
    }
    this.inf = v;
    return v;
  }

  function get_networkPropInf(): Int {
    return 8;
  }

  function __net_mark_planets(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.planets != v) {
      // networkSetBit@5031
      this.networkSetBit(9);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 9);
      }
    }
    return v;
  }

  function set_planets(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.planets != v) {
      // networkSetBit@5031
      this.networkSetBit(9);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 9);
      }
    }
    this.planets = v;
    return v;
  }

  function get_networkPropPlanets(): Int {
    return 9;
  }

  function __net_mark_buildings(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.buildings != v) {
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

  function get_networkPropBuildings(): Int {
    return 10;
  }

  function __net_mark_capsules(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.capsules != v) {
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

  function set_capsules(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.capsules != v) {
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
    this.capsules = v;
    return v;
  }

  function get_networkPropCapsules(): Int {
    return 11;
  }

  function __net_mark_npcUnits(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.npcUnits != v) {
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

  function set_npcUnits(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.npcUnits != v) {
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
    this.npcUnits = v;
    return v;
  }

  function get_networkPropNpcUnits(): Int {
    return 12;
  }

  function __net_mark_seed(_: Int): Int {
    if (this.seed != v) {
      // networkSetBit@5031
      this.networkSetBit(13);
    }
    return v;
  }

  function set_seed(_: Int): Int {
    if (this.seed != v) {
      // networkSetBit@5031
      this.networkSetBit(13);
    }
    this.seed = v;
    return v;
  }

  function get_networkPropSeed(): Int {
    return 13;
  }

  function __net_mark_nears(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.nears != v) {
      // networkSetBit@5031
      this.networkSetBit(14);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 14);
      }
    }
    return v;
  }

  function set_nears(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.nears != v) {
      // networkSetBit@5031
      this.networkSetBit(14);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 14);
      }
    }
    this.nears = v;
    return v;
  }

  function get_networkPropNears(): Int {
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

  function rpcSyncClientPathways() {
    if (this.__host != null) {
      if (this.__host.isAuth) {
        if (this. == null) {
          this. = this;
        }
        // beforeRPC@5262
        this.__host.beforeRPC(this, 1);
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
          if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, null)) {
            continue;
          }
          // endRPC@5264
          this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, null));
        }
        return;
      }
    }
    // rpcSyncClientPathways__impl@5542
    this.rpcSyncClientPathways__impl();
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5516
    this.networkFlush(ctx);
    if (b1 && 128 != 0) {
      if (this.sector == null) {
      } else {
        if (this.sector. == null) {
          this.sector. = this.sector;
        }
      }
      ctx.input(this.sector);
    }
    if (b1 && 256 != 0) {
      var v = this.inf;
      if (v == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        var fbits = 0;
        if (v.genProps != null) {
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
        // addInt@5121
        ctx.addInt(fbits + 1);
        if (fbits && 1 != 0) {
          v = v.genProps;
          if (v == null) {
            // addByte@5118
            ctx.addByte(0);
          } else {
            fbits = 0;
            if (v.distance != null) {
              fbits = fbits || 1;
            }
            if (v.seed != null) {
              fbits = fbits || 2;
            }
            // addInt@5121
            ctx.addInt(fbits + 1);
            if (fbits && 1 != 0) {
              if (v.distance == null) {
                // addByte@5118
                ctx.addByte(0);
              } else {
                // addByte@5118
                ctx.addByte(1);
                // addInt@5121
                ctx.addInt(v.distance);
              }
            }
            if (fbits && 2 != 0) {
              if (v.seed == null) {
                // addByte@5118
                ctx.addByte(0);
              } else {
                // addByte@5118
                ctx.addByte(1);
                // addInt@5121
                ctx.addInt(v.seed);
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
            if (v.attributes != null) {
              fbits = fbits || 1;
            }
            if (v.flags != null) {
              fbits = fbits || 2;
            }
            if (v.layout != null) {
              fbits = fbits || 4;
            }
            if (v.star != null) {
              fbits = fbits || 8;
            }
            if (v.starSize != null) {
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
                  if (v.attributes.array[0].target != null) {
                  }
                  // addInt@5121
                  ctx.addInt(0 || 1 || 2 + 1);
                  if (0 || 1 || 2 && 1 != 0) {
                    // addString@5139
                    ctx.addString(v.attributes.array[0].attribute);
                  }
                  if (0 || 1 || 2 && 2 != 0) {
                    // addString@5139
                    ctx.addString(v.attributes.array[0].target);
                  }
                }
              }
            }
            if (fbits && 2 != 0) {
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
            if (fbits && 4 != 0) {
              // addString@5139
              ctx.addString(v.layout);
            }
            if (fbits && 8 != 0) {
              // addString@5139
              ctx.addString(v.star);
            }
            if (fbits && 16 != 0) {
              if (v.starSize == null) {
                // addByte@5118
                ctx.addByte(0);
              } else {
                // addByte@5118
                ctx.addByte(1);
                // addFloat@5124
                ctx.addFloat(v.starSize);
              }
            }
          }
        }
      }
    }
    if (b1 && 512 != 0) {
      if (this.planets == null) {
      }
      if (this.planets.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.planets.array.length + 1);
        while (this.planets.array.length > 0) {
          if (this.planets.array.length <= 0) {
          }
          0++;
          if (this.planets.array.array[0] == null) {
          }
          if (this.planets.array.array[0]. == null) {
            this.planets.array.array[0]. = this.planets.array.array[0];
          }
          ctx.input(this.planets.array.array[0]);
        }
      }
    }
    if (b1 && 1024 != 0) {
      if (this.buildings == null) {
      }
      if (this.buildings.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.buildings.array.length + 1);
        while (this.buildings.array.length > 0) {
          if (this.buildings.array.length <= 0) {
          }
          0++;
          if (this.buildings.array.array[0] == null) {
          }
          if (this.buildings.array.array[0]. == null) {
            this.buildings.array.array[0]. = this.buildings.array.array[0];
          }
          ctx.input(this.buildings.array.array[0]);
        }
      }
    }
    if (b1 && 2048 != 0) {
      if (this.capsules == null) {
      }
      if (this.capsules.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.capsules.array.length + 1);
        while (this.capsules.array.length > 0) {
          if (this.capsules.array.length <= 0) {
          }
          0++;
          if (this.capsules.array.array[0] == null) {
          }
          if (this.capsules.array.array[0]. == null) {
            this.capsules.array.array[0]. = this.capsules.array.array[0];
          }
          ctx.input(this.capsules.array.array[0]);
        }
      }
    }
    if (b1 && 4096 != 0) {
      if (this.npcUnits == null) {
      }
      if (this.npcUnits.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.npcUnits.array.length + 1);
        while (this.npcUnits.array.length > 0) {
          if (this.npcUnits.array.length <= 0) {
          }
          0++;
          if (this.npcUnits.array.array[0] == null) {
          }
          if (this.npcUnits.array.array[0]. == null) {
            this.npcUnits.array.array[0]. = this.npcUnits.array.array[0];
          }
          ctx.input(this.npcUnits.array.array[0]);
        }
      }
    }
    if (b1 && 8192 != 0) {
      // addInt@5121
      ctx.addInt(this.seed);
    }
    if (b1 && 16384 != 0) {
      if (this.nears == null) {
      }
      if (this.nears.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.nears.array.length + 1);
        while (this.nears.array.length > 0) {
          if (this.nears.array.length <= 0) {
          }
          0++;
          if (this.nears.array.array[0] == null) {
          }
          if (this.nears.array.array[0]. == null) {
            this.nears.array.array[0]. = this.nears.array.array[0];
          }
          ctx.input(this.nears.array.array[0]);
        }
      }
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5517
    this.networkSync(ctx);
    if (this.__bits1 && 128 != 0) {
      this.__host.isSyncingProperty = 7;
      // set_sector@5566
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 256 != 0) {
      this.__host.isSyncingProperty = 8;
      // getInt@5133
      var fbits = ctx.getInt();
      var v0 = if (fbits == 0) {
        null;
      } else {
        fbits--;
        var props_ = null;
        var name_ = null;
        var id_ = null;
        var genProps_ = null;
        if (fbits && 1 != 0) {
          // getInt@5133
          fbits = ctx.getInt();
          genProps_ = if (fbits == 0) {
            null;
          } else {
            fbits--;
            var seed_ = null;
            var distance_ = null;
            if (fbits && 1 != 0) {
              reg16++;
              ctx.inPos = reg16;
              // get@351
              distance_ = if (ctx.input.get(ctx.inPos) == 0) {
                null;
              } else {
                // getInt@5133
                ctx.getInt();
              };
            }
            if (fbits && 2 != 0) {
              reg16++;
              ctx.inPos = reg16;
              // get@351
              seed_ = if (ctx.input.get(ctx.inPos) == 0) {
                null;
              } else {
                // getInt@5133
                ctx.getInt();
              };
            }
            {distance: distance_, seed: seed_};
          };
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
            var starSize_ = null;
            var star_ = null;
            var layout_ = null;
            var flags_ = null;
            var attributes_ = null;
            if (fbits && 1 != 0) {
              // getInt@5133
              if (ctx.getInt() == 0) {
              } else {
                ctx.getInt()--;
                // alloc_array@333
                // <none>@334
                while (ctx.getInt() > 0) {
                  reg33++;
                  // getInt@5133
                  if (ctx.getInt() == 0) {
                    var e3 = null;
                  }
                  ctx.getInt()--;
                  if (ctx.getInt() && 1 != 0) {
                    // getString@5142
                  }
                  if (ctx.getInt() && 2 != 0) {
                    // getString@5142
                  }
                  e3 = {attribute: ctx.getString(), target: ctx.getString()};
                  if (<none>(alloc_array([missing expr], 0)).length <= 0) {
                    // __expand@84
                    <none>(alloc_array([missing expr], 0)).__expand(0);
                  }
                  <none>(alloc_array([missing expr], 0)).array[0] = e3;
                }
              }
              attributes_ = <none>(alloc_array([missing expr], 0));
            }
            if (fbits && 2 != 0) {
              reg16++;
              ctx.inPos = reg16;
              // get@351
              flags_ = if (ctx.input.get(ctx.inPos) == 0) {
                null;
              } else {
                // getInt@5133
                var v3 = ctx.getInt();
                v3;
              };
            }
            if (fbits && 4 != 0) {
              // getString@5142
              layout_ = ctx.getString();
            }
            if (fbits && 8 != 0) {
              // getString@5142
              v3 = ctx.getString();
              star_ = v3;
            }
            if (fbits && 16 != 0) {
              reg16++;
              ctx.inPos = reg16;
              // get@351
              starSize_ = if (ctx.input.get(ctx.inPos) == 0) {
                null;
              } else {
                // getFloat@358
                ctx.inPos = ctx.inPos + 4;
                ctx.input.getFloat(ctx.inPos);
              };
            }
            {attributes: attributes_, flags: flags_, layout: layout_, star: star_, starSize: starSize_};
          };
        }
        {genProps: genProps_, id: id_, name: name_, props: props_};
      };
      // set_inf@5569
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 512 != 0) {
      this.__host.isSyncingProperty = 9;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg16++;
          var e0 = ctx.usedStructs(ent.$Planet, ent.$Planet.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_planets@5572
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
          reg16++;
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
      // set_buildings@5523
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
          reg16++;
          e0 = ctx.usedStructs(ent.b.$Capsule, ent.b.$Capsule.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_capsules@5577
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
          reg16++;
          e0 = ctx.usedStructs(ent.$Unit, ent.$Unit.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_npcUnits@5580
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 8192 != 0) {
      this.__host.isSyncingProperty = 13;
      // getInt@5133
      // set_seed@5583
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 16384 != 0) {
      this.__host.isSyncingProperty = 14;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg16++;
          e0 = ctx.usedStructs(ent.$System, ent.$System.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_nears@5586
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5518
    var mask = this.getVisibilityMask(groups) || 24448;
    if (groups && 1 != 0) {
      mask = mask || 8192;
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
    // set_planets@5572
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_buildings@5523
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_capsules@5577
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_npcUnits@5580
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_nears@5586
  }

  function networkRPC(__id: hxbit.NetworkSerializer, __clientResult: Int, _: hxbit.NetworkClient): Bool {
    if (1 > __id) {
      // networkRPC@5103
      return this.networkRPC(__ctx, __id, __clientResult);
    }
    if (__id == 1) {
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
      // rpcSyncClientPathways__impl@5542
      this.rpcSyncClientPathways__impl();
    } else {
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Unknown RPC identifier " + __id)
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@5104
    var schema = this.getRPCSchema();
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
        return "sector";
        return "inf";
        return "planets";
        return "buildings";
        return "capsules";
        return "npcUnits";
        return "seed";
        return "nears";
        return "rpcSyncClientPathways";
    }
  }
}

class ent.$System extends hl.Class {
  var LETTERS: hl.types.ArrayObj;
  var __clid: Int;

  dynamic function calcInteractRadius(e: ent.Entity): Float {
    var camera = s3d.camera;
    if (e.interact != null) {
    }
    // getAbsPos@3919
    var objMat = e.obj.getAbsPos();
    var objPos.x = 0;
    var objPos.y = 0;
    var objPos.z = 0;
    objPos.x = objMat._41;
    objPos.y = objMat._42;
    objPos.z = objMat._43;
    var hRatio = $Const.SystemColliderScreenHeightAmount;
    // math_sqrt@15808
    // math_sin@16701
    var wradius = math_sqrt(objPos.x - camera.pos.x * objPos.x - camera.pos.x + objPos.y - camera.pos.y * objPos.y - camera.pos.y + objPos.z - camera.pos.z * objPos.z - camera.pos.z) * math_sin(camera.fovY / 2) * hRatio;
    // math_sqrt@15808
    // math_sqrt@15808
    // math_sqrt@15808
    var lradius = wradius / math_sqrt(objMat._11 * objMat._11 + objMat._12 * objMat._12 + objMat._13 * objMat._13) * -1;
    return lradius;
  }

  dynamic function __constructor__(inf: st.Sector, key: other, _: haxe.io.Bytes) {
    // alloc_array@333
    // <none>@334
    this.clientPathways = <none>(alloc_array([missing expr], 0));
    this.farFlareAlpha = -1;
    this.midFlareAlpha = -1;
    this.nearFlareAlpha = -1;
    this.starAlpha = -1;
    // set_sector@5566
    // set_inf@5569
    // set_databaseKey@5026
    // addSystem@11647
    sector.addSystem(this);
    // resetCurrentServer@5028
    this.resetCurrentServer(true);
    // __constructor__@5522
    __constructor__(this, sector);
    // getClass@15771
    if (getClass(this) == ent.$System) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function hasFTLAttribute(from: ent.System, to: ent.System): Bool {
    if (from == to) {
      return false;
    }
    // hasAttribute@5546
    if (!from.hasAttribute(attr, to)) {
      // hasAttribute@5546
    }
    if (!to.hasAttribute(attr, from)) {
    }
    return true;
  }

  dynamic function findPathWithLinearDistanceCost(to: ent.System, nears: Function): hl.types.ArrayObj {
    var getNears = if (nears != null) {
      nears;
    } else {
      // closure : <none>@22518
      (s: ent.System) -> {
        if (s.nears == null) {
          return null;
        }
        return s.nears.array;
      };
    };
    // closure : <none>@22519
    // find@22516
    return find(from, to, {cost: (a: ent.System, b: ent.System) -> {
      // rawDistance@5420
      return a.rawDistance(b) * $Const.DISTANCE_TO_NANOPARSEC;
    }, nears: getNears});
  }

  dynamic function initLetters(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    while (26 > 0) {
      var i = 0;
      i++;
      // fromCharCode@15
      // push@64
    }
    var let = <none>(alloc_array([missing expr], 0));
    var rnd = new hxd.Rand@940(42);
    i = 0;
    while (404 > i) {
      i++;
      rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
      rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
      var p1 = rnd.seed << 16 + rnd.seed2 && 1073741823 % 26;
      rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
      rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
      var p2 = rnd.seed << 16 + rnd.seed2 && 1073741823 % 26;
      if (let.length <= p1) {
        var l = null;
      }
      l = let.array[p1];
      if (let.length <= p2) {
      }
      if (let.length <= p1) {
        // __expand@84
        let.__expand(p1);
      }
      let.array[p1] = let.array[p2];
      if (let.length <= p2) {
        // __expand@84
        let.__expand(p2);
      }
      let.array[p2] = l;
    }
    return let;
  }

  dynamic function findPath(from: ent.System, to: ent.System, nears: Function): hl.types.ArrayObj {
    var getNears = if (nears != null) {
      nears;
    } else {
      // closure : <none>@22515
      (s: ent.System) -> {
        if (s.nears == null) {
          return null;
        }
        return s.nears.array;
      };
    };
    // closure : <none>@22517
    // find@22516
    return find(from, to, {cost: ship.<none>, nears: getNears});
  }

  dynamic function doSerialize(__this: ent.System) {
    if (__this.sector == null) {
    } else {
      if (__this.sector. == null) {
        __this.sector. = __this.sector;
      }
    }
    __ctx.input(__this.sector);
    var v = __this.inf;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      var fbits = 0;
      if (v.genProps != null) {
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
      // addInt@5121
      __ctx.addInt(fbits + 1);
      if (fbits && 1 != 0) {
        v = v.genProps;
        if (v == null) {
          // addByte@5118
          __ctx.addByte(0);
        } else {
          fbits = 0;
          if (v.distance != null) {
            fbits = fbits || 1;
          }
          if (v.seed != null) {
            fbits = fbits || 2;
          }
          // addInt@5121
          __ctx.addInt(fbits + 1);
          if (fbits && 1 != 0) {
            if (v.distance == null) {
              // addByte@5118
              __ctx.addByte(0);
            } else {
              // addByte@5118
              __ctx.addByte(1);
              // addInt@5121
              __ctx.addInt(v.distance);
            }
          }
          if (fbits && 2 != 0) {
            if (v.seed == null) {
              // addByte@5118
              __ctx.addByte(0);
            } else {
              // addByte@5118
              __ctx.addByte(1);
              // addInt@5121
              __ctx.addInt(v.seed);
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
          if (v.attributes != null) {
            fbits = fbits || 1;
          }
          if (v.flags != null) {
            fbits = fbits || 2;
          }
          if (v.layout != null) {
            fbits = fbits || 4;
          }
          if (v.star != null) {
            fbits = fbits || 8;
          }
          if (v.starSize != null) {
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
                if (v.attributes.array[0].target != null) {
                }
                // addInt@5121
                __ctx.addInt(0 || 1 || 2 + 1);
                if (0 || 1 || 2 && 1 != 0) {
                  // addString@5139
                  __ctx.addString(v.attributes.array[0].attribute);
                }
                if (0 || 1 || 2 && 2 != 0) {
                  // addString@5139
                  __ctx.addString(v.attributes.array[0].target);
                }
              }
            }
          }
          if (fbits && 2 != 0) {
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
          if (fbits && 4 != 0) {
            // addString@5139
            __ctx.addString(v.layout);
          }
          if (fbits && 8 != 0) {
            // addString@5139
            __ctx.addString(v.star);
          }
          if (fbits && 16 != 0) {
            if (v.starSize == null) {
              // addByte@5118
              __ctx.addByte(0);
            } else {
              // addByte@5118
              __ctx.addByte(1);
              // addFloat@5124
              __ctx.addFloat(v.starSize);
            }
          }
        }
      }
    }
    if (__this.planets == null) {
    }
    if (__this.planets.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.planets.array.length + 1);
      while (__this.planets.array.length > 0) {
        if (__this.planets.array.length <= 0) {
        }
        0++;
        if (__this.planets.array.array[0] == null) {
        }
        if (__this.planets.array.array[0]. == null) {
          __this.planets.array.array[0]. = __this.planets.array.array[0];
        }
        __ctx.input(__this.planets.array.array[0]);
      }
    }
    if (__this.buildings == null) {
    }
    if (__this.buildings.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.buildings.array.length + 1);
      while (__this.buildings.array.length > 0) {
        if (__this.buildings.array.length <= 0) {
        }
        0++;
        if (__this.buildings.array.array[0] == null) {
        }
        if (__this.buildings.array.array[0]. == null) {
          __this.buildings.array.array[0]. = __this.buildings.array.array[0];
        }
        __ctx.input(__this.buildings.array.array[0]);
      }
    }
    if (__this.capsules == null) {
    }
    if (__this.capsules.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.capsules.array.length + 1);
      while (__this.capsules.array.length > 0) {
        if (__this.capsules.array.length <= 0) {
        }
        0++;
        if (__this.capsules.array.array[0] == null) {
        }
        if (__this.capsules.array.array[0]. == null) {
          __this.capsules.array.array[0]. = __this.capsules.array.array[0];
        }
        __ctx.input(__this.capsules.array.array[0]);
      }
    }
    if (__this.npcUnits == null) {
    }
    if (__this.npcUnits.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.npcUnits.array.length + 1);
      while (__this.npcUnits.array.length > 0) {
        if (__this.npcUnits.array.length <= 0) {
        }
        0++;
        if (__this.npcUnits.array.array[0] == null) {
        }
        if (__this.npcUnits.array.array[0]. == null) {
          __this.npcUnits.array.array[0]. = __this.npcUnits.array.array[0];
        }
        __ctx.input(__this.npcUnits.array.array[0]);
      }
    }
    if (__ctx.visibilityGroups && 1 != 0) {
      // addInt@5121
      __ctx.addInt(__this.seed);
    }
    if (__this.nears == null) {
    }
    if (__this.nears.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.nears.array.length + 1);
      while (__this.nears.array.length > 0) {
        if (__this.nears.array.length <= 0) {
        }
        0++;
        if (__this.nears.array.array[0] == null) {
        }
        if (__this.nears.array.array[0]. == null) {
          __this.nears.array.array[0]. = __this.nears.array.array[0];
        }
        __ctx.input(__this.nears.array.array[0]);
      }
    }
  }

  dynamic function doUnserialize(__this: ent.System) {
    // set_sector@5566
    // getInt@5133
    var fbits = __ctx.getInt();
    var v0 = if (fbits == 0) {
      null;
    } else {
      fbits--;
      var props_ = null;
      var name_ = null;
      var id_ = null;
      var genProps_ = null;
      if (fbits && 1 != 0) {
        // getInt@5133
        fbits = __ctx.getInt();
        genProps_ = if (fbits == 0) {
          null;
        } else {
          fbits--;
          var seed_ = null;
          var distance_ = null;
          if (fbits && 1 != 0) {
            reg15++;
            __ctx.inPos = reg15;
            // get@351
            distance_ = if (__ctx.input.get(__ctx.inPos) == 0) {
              null;
            } else {
              // getInt@5133
              __ctx.getInt();
            };
          }
          if (fbits && 2 != 0) {
            reg15++;
            __ctx.inPos = reg15;
            // get@351
            seed_ = if (__ctx.input.get(__ctx.inPos) == 0) {
              null;
            } else {
              // getInt@5133
              __ctx.getInt();
            };
          }
          {distance: distance_, seed: seed_};
        };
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
          var starSize_ = null;
          var star_ = null;
          var layout_ = null;
          var flags_ = null;
          var attributes_ = null;
          if (fbits && 1 != 0) {
            // getInt@5133
            if (__ctx.getInt() == 0) {
            } else {
              __ctx.getInt()--;
              // alloc_array@333
              // <none>@334
              while (__ctx.getInt() > 0) {
                reg32++;
                // getInt@5133
                if (__ctx.getInt() == 0) {
                  var e3 = null;
                }
                __ctx.getInt()--;
                if (__ctx.getInt() && 1 != 0) {
                  // getString@5142
                }
                if (__ctx.getInt() && 2 != 0) {
                  // getString@5142
                }
                e3 = {attribute: __ctx.getString(), target: __ctx.getString()};
                if (<none>(alloc_array([missing expr], 0)).length <= 0) {
                  // __expand@84
                  <none>(alloc_array([missing expr], 0)).__expand(0);
                }
                <none>(alloc_array([missing expr], 0)).array[0] = e3;
              }
            }
            attributes_ = <none>(alloc_array([missing expr], 0));
          }
          if (fbits && 2 != 0) {
            reg15++;
            __ctx.inPos = reg15;
            // get@351
            flags_ = if (__ctx.input.get(__ctx.inPos) == 0) {
              null;
            } else {
              // getInt@5133
              var v3 = __ctx.getInt();
              v3;
            };
          }
          if (fbits && 4 != 0) {
            // getString@5142
            layout_ = __ctx.getString();
          }
          if (fbits && 8 != 0) {
            // getString@5142
            v3 = __ctx.getString();
            star_ = v3;
          }
          if (fbits && 16 != 0) {
            reg15++;
            __ctx.inPos = reg15;
            // get@351
            starSize_ = if (__ctx.input.get(__ctx.inPos) == 0) {
              null;
            } else {
              // getFloat@358
              __ctx.inPos = __ctx.inPos + 4;
              __ctx.input.getFloat(__ctx.inPos);
            };
          }
          {attributes: attributes_, flags: flags_, layout: layout_, star: star_, starSize: starSize_};
        };
      }
      {genProps: genProps_, id: id_, name: name_, props: props_};
    };
    // set_inf@5569
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg15++;
        var e0 = __ctx.usedStructs(ent.$Planet, ent.$Planet.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_planets@5572
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg15++;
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
    // set_buildings@5523
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg15++;
        e0 = __ctx.usedStructs(ent.b.$Capsule, ent.b.$Capsule.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_capsules@5577
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg15++;
        e0 = __ctx.usedStructs(ent.$Unit, ent.$Unit.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_npcUnits@5580
    if (__ctx.visibilityGroups && 1 != 0) {
      // getInt@5133
      // set_seed@5583
    } else {
      // set_seed@5583
    }
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg15++;
        e0 = __ctx.usedStructs(ent.$System, ent.$System.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_nears@5586
  }
}

static function <none>(s: ent.System): hl.types.ArrayObj {
  if (s.nears == null) {
    return null;
  }
  return s.nears.array;
}

static function <none>(a: ent.Ship, b: ent.System, _: ent.System): Float {
  // getTravelCost@9101
  var cost = a.getTravelCost(b, reg2);
  if (0 <= cost) {
    return cost;
  }
  // rawDistance@5420
  return $Const.FTOilStaticCost + $Const.FTOilCostPerNP * b.rawDistance(reg2) * $Const.DISTANCE_TO_NANOPARSEC;
}

static function <none>(s: ent.System): hl.types.ArrayObj {
  if (s.nears == null) {
    return null;
  }
  return s.nears.array;
}

static function <none>(a: ent.System, b: ent.System): Float {
  // rawDistance@5420
  return a.rawDistance(b) * $Const.DISTANCE_TO_NANOPARSEC;
}

static function <none>(o: h3d.scene.Object): prefab.CoverageObject {
  // check@14
  if (prefab.$CoverageObject.check(o)) {
  }
  return null;
}

static function <none>(h: ent.System, toHolder: ent.b.PathwayHolder, _: Bool): Bool {
  while (h.clientPathways.length > 0) {
    if (h.clientPathways.length <= 0) {
      var p = null;
    }
    p = h.clientPathways.array[0];
    0++;
    if (p.holder == toHolder) {
      if (p.toHolder == reg2) {
        return true;
      }
    }
  }
  return false;
}

static function <none>(_: ent.System) {
  if (reg0.lightScatteringObject != null) {
    if (reg0.lightScatteringObject.parent != null) {
      // removeChild@3915
      reg0.lightScatteringObject.parent.removeChild(reg0.lightScatteringObject);
    }
  }
  reg0.lightScatteringObject = null;
}

static function <none>(_: ent.System) {
  if (reg0.lensflareObject != null) {
    if (reg0.lensflareObject.parent != null) {
      // removeChild@3915
      reg0.lensflareObject.parent.removeChild(reg0.lensflareObject);
    }
  }
  reg0.lensflareObject = null;
}

static function <none>(asteroids: other, _: Bool): ent.Planet {
  if (asteroids.2.length <= 0) {
    // __expand@196
    asteroids.2.__expand(0);
  }
  asteroids.2.bytes[0 << 3] = 0;
  if (asteroids.3.length <= 0) {
    // __expand@84
    asteroids.3.__expand(0);
  }
  asteroids.3.array[0] = null;
  if (asteroids.1.length <= 0) {
    // __expand@332
    asteroids.1.__expand(0);
  }
  asteroids.1.bytes[0 << 2] = 0;
  if (asteroids.5.length <= 0) {
    // __expand@196
    asteroids.5.__expand(0);
  }
  asteroids.5.bytes[0 << 3] = 0;
  if (asteroids.6.length <= 0) {
    // __expand@196
    asteroids.6.__expand(0);
  }
  asteroids.6.bytes[0 << 3] = 0;
  if (asteroids.7.length <= 0) {
    // __expand@196
    asteroids.7.__expand(0);
  }
  asteroids.7.bytes[0 << 3] = 0;
  if (asteroids.4.planets == null) {
  }
  while (asteroids.4.planets.array.length > 0) {
    reg5++;
    if (asteroids.4.planets.array.length <= 0) {
      var p = null;
    }
    p = asteroids.4.planets.array.array[0];
    if (asteroids.5.length <= 0) {
      // __expand@196
      asteroids.5.__expand(0);
    }
    asteroids.5.bytes[0 << 3] = asteroids.5.bytes[0 << 3] + p.x;
    if (asteroids.6.length <= 0) {
      // __expand@196
      asteroids.6.__expand(0);
    }
    asteroids.6.bytes[0 << 3] = asteroids.6.bytes[0 << 3] + p.y;
    if (asteroids.7.length <= 0) {
      // __expand@196
      asteroids.7.__expand(0);
    }
    asteroids.7.bytes[0 << 3] = asteroids.7.bytes[0 << 3] + p.z;
    if (asteroids.1.length <= 0) {
      // __expand@332
      asteroids.1.__expand(0);
    }
    asteroids.1.bytes[0 << 2]++;
    asteroids.1.bytes[0 << 2] = asteroids.1.bytes[0 << 2];
    // check@14
    if (ent.$Asteroid.check(p)) {
    }
    if (null != null) {
      if (!reg1) {
        continue;
      }
    }
    // rawDistance@5420
    var d = p.rawDistance(asteroids.0);
    if (asteroids.3.length <= 0) {
    }
    if (asteroids.3.array[0] != null) {
      if (asteroids.2.length <= 0) {
      }
    }
    if (asteroids.3.length <= 0) {
      // __expand@84
      asteroids.3.__expand(0);
    }
    asteroids.3.array[0] = p;
    if (asteroids.2.length <= 0) {
      // __expand@196
      asteroids.2.__expand(0);
    }
    asteroids.2.bytes[0 << 3] = d;
  }
  if (asteroids.3.length <= 0) {
  }
  return asteroids.3.array[0];
}

