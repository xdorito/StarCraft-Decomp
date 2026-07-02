// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.$ShipObject extends hl.Class {
  var createObjectFromData_damageableMaterials: haxe.ds.StringMap;
  var ENGINES_OBJ_NAME: <none>;
  var ENGINE_FX_NAME: <none>;
  var TRAILS_OBJ_NAME: <none>;
  var FLARE_FX_NAME: <none>;
  var SEAT_ANCHOR_NAME: <none>;

  dynamic function applyDecalScale(uniformScale: Float, stretch: Float, thickness: Float) {
    var v = 1 + stretch * $Const.ScaleRatioMax - 1;
    // math_sqrt@15808
    var k = uniformScale * math_sqrt(v);
    if (obj.scaleX != k) {
      if (true) {
        obj.flags = obj.flags || 1;
      } else {
        obj.flags = obj.flags && 1 ^ -1;
      }
      if (true) {
        if (obj.flags && 131072 != 0) {
          obj.flags = obj.flags || 262144;
        }
      }
    }
    obj.scaleX = k;
    if (obj.scaleY != uniformScale) {
      if (true) {
        obj.flags = obj.flags || 1;
      } else {
        obj.flags = obj.flags && 1 ^ -1;
      }
      if (true) {
        if (obj.flags && 131072 != 0) {
          obj.flags = obj.flags || 262144;
        }
      }
    }
    obj.scaleY = uniformScale;
    if (obj.scaleY != k) {
      if (true) {
        obj.flags = obj.flags || 1;
      } else {
        obj.flags = obj.flags && 1 ^ -1;
      }
      if (true) {
        if (obj.flags && 131072 != 0) {
          obj.flags = obj.flags || 262144;
        }
      }
    }
    obj.scaleY = k;
    if (obj.scaleX != uniformScale) {
      if (true) {
        obj.flags = obj.flags || 1;
      } else {
        obj.flags = obj.flags && 1 ^ -1;
      }
      if (true) {
        if (obj.flags && 131072 != 0) {
          obj.flags = obj.flags || 262144;
        }
      }
    }
    obj.scaleX = uniformScale;
    if (obj.scaleZ != thickness) {
      if (true) {
        obj.flags = obj.flags || 1;
      } else {
        obj.flags = obj.flags && 1 ^ -1;
      }
      if (true) {
        if (obj.flags && 131072 != 0) {
          obj.flags = obj.flags || 262144;
        }
      }
    }
    obj.scaleZ = thickness;
  }

  dynamic function getDecalByName(): hrt.prefab.Prefab {
    if (getDecalsList() != null) {
      return getDecalsList().<field11>(hrt.prefab.$Prefab, name, null);
    }
    return null;
  }

  dynamic function hasUxType(): Bool {
    // getUxType@23377
    if (getUxType(kind) != null) {
    }
    return false;
  }

  dynamic function applyCustomMaterial(customMaterial: <none>) {
    // get@532
    var materialName = $Data.custo.byId.get(customMaterial).props.materialName;
    // load@14468
    // toPrefab@11790
    var materialLibrary = load($Const.ShipMaterialsPrefab).toPrefab();
    while (obj.children(null, null).length > 0) {
      if (obj.children(null, null).length <= 0) {
        var m = null;
      }
      m = obj.children(null, null).array[0];
      0++;
      // isCustomizableMaterial@23379
      if (isCustomizableMaterial(m.name, null)) {
        // closure : <none>@25502
      }
    }
  }

  dynamic function cleanPart() {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var findRec = <none>(alloc_array([missing expr], 1));
    // closure : <none>@25491
    if (findRec.length <= 0) {
      // __expand@84
      findRec.__expand(0);
    }
    findRec.array[0] = findRec.<none>;
    if (findRec.length <= 0) {
    }
    findRec.array[0](obj);
  }

  dynamic function __constructor__(modelPath: st.dat.Ship, shared: <none>, parent: hrt.prefab.ContextShared, _: h3d.scene.Object) {
    this.damageCache = 0;
    // alloc_array@333
    // <none>@334
    this.damageShaders = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.collideBoxes = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.trails = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.thrustersFX = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.lightParts = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.tools = <none>(alloc_array([missing expr], 0));
    // __constructor__@3962
    __constructor__(this, parent);
    this.data = data;
    this.modelPath = modelPath;
    if (this.data != null) {
      if (this.data.kind == null) {
      }
      // __add__@21
      // createObjectFromData@23371
      this.tools = createObjectFromData(this.data, "ShipObject_" + this.data.kind, shared).tools;
      this.lightParts = createObjectFromData(this.data, "ShipObject_" + this.data.kind, shared).lightParts;
      this.collideBoxes = createObjectFromData(this.data, "ShipObject_" + this.data.kind, shared).collideBoxes;
      this.collideBox = createObjectFromData(this.data, "ShipObject_" + this.data.kind, shared).collideBox;
      this.damageShaders = createObjectFromData(this.data, "ShipObject_" + this.data.kind, shared).damageShaders;
      this.cockpit = createObjectFromData(this.data, "ShipObject_" + this.data.kind, shared).cockpit;
      this.cockpitCameraAnchor = createObjectFromData(this.data, "ShipObject_" + this.data.kind, shared).cockpitCameraAnchor;
      // addChild@3909
      reg19.addChild(createObjectFromData(this.data, "ShipObject_" + this.data.kind, shared).obj);
    } else {
      if (this.modelPath != null) {
        // load@11797
        // toPrefab@11790
        if (shared == null) {
          // fromObject3D@14418
        } else {
          shared.current3d = new h3d.scene.Object@653(null);
          shared.current3d = shared.current3d;
        }
        // addChild@3909
        reg19.addChild(new h3d.scene.Object@653(null));
        // alloc_array@333
        // <none>@334
        this.tools = <none>(alloc_array([missing expr], 0));
        // alloc_array@333
        // <none>@334
        this.lightParts = <none>(alloc_array([missing expr], 0));
        // alloc_array@333
        // <none>@334
        this.collideBoxes = <none>(alloc_array([missing expr], 0));
        this.collideBox = null;
      }
    }
    while (this.tools.length > 0) {
      if (this.tools.length <= 0) {
      }
      0++;
      if (this.tools.array[0].obj.getObjectByName(prefab.$ShipObject.FLARE_FX_NAME) != null) {
        // closure : <none>@25517
        if (this.tools.array[0].obj.getObjectByName(prefab.$ShipObject.FLARE_FX_NAME).find((c: Dynamic) -> {
          // isOfType@387
          if (isOfType(c, hrt.prefab.fx.$FXAnimation)) {
            return c;
          }
          return null;
        }) != null) {
          // push@64
        }
      }
      if (this.tools.array[0].obj.cullingCollider(prefab.$ShipObject.ENGINES_OBJ_NAME) != null) {
        while (this.tools.array[0].obj.cullingCollider(prefab.$ShipObject.ENGINES_OBJ_NAME).children.length > 0) {
          reg46++;
          if (this.tools.array[0].obj.cullingCollider(prefab.$ShipObject.ENGINES_OBJ_NAME).children.length <= 0) {
          }
          if (this.tools.array[0].obj.cullingCollider(prefab.$ShipObject.ENGINES_OBJ_NAME).children.array[0].cullingCollider(prefab.$ShipObject.ENGINE_FX_NAME) != null) {
            // closure : <none>@25518
            if (this.tools.array[0].obj.cullingCollider(prefab.$ShipObject.ENGINES_OBJ_NAME).children.array[0].cullingCollider(prefab.$ShipObject.ENGINE_FX_NAME).find((c: Dynamic) -> {
              // isOfType@387
              if (isOfType(c, hrt.prefab.fx.$FXAnimation)) {
                return c;
              }
              return null;
            }) != null) {
              // push@64
            }
          }
        }
      }
      while (this.tools.array[0].obj.children.length > 0) {
        reg46++;
        if (this.tools.array[0].obj.children.length <= 0) {
        }
        // toLowerCase@1
        if (this.tools.array[0].obj.children.array[0].name.toLowerCase() == prefab.$ShipObject.TRAILS_OBJ_NAME) {
          // check@14
          if (hrt.prefab.l3d.$TrailObj.check(this.tools.array[0].obj.children.array[0])) {
          }
          // push@64
        }
      }
    }
  }

  dynamic function applyDecals(obj: h3d.scene.Object) {
    // alloc_array@333
    // <none>@334
    if (data.decals == null) {
    }
    while (data.decals.array.length > 0) {
      reg11++;
      if (data.decals.array.length <= 0) {
        var d = null;
      }
      d = data.decals.array.array[0];
      // push@64
    }
    var decals = <none>(alloc_array([missing expr], 0));
    // closure : <none>@25499
    if ((a: st.dat.Decal, b: st.dat.Decal) -> {
      if (b.layerIndex > a.layerIndex) {
        return -1;
      }
      return 1;
    } == null) {
    } else {
      // closure : <none>@25500
    }
    // sort@68
    decals.sort((a: st.dat.Decal, b: st.dat.Decal) -> {
      if (b.layerIndex > a.layerIndex) {
        return -1;
      }
      return 1;
    }.<none>);
    var decalsContainer = new h3d.scene.Object@653(obj);
    decalsContainer.name = "decals";
    while (decals.length > 0) {
      if (decals.length <= 0) {
        d = null;
      }
      d = decals.array[0];
      0++;
      var decal = new h3d.scene.Object@653(decalsContainer);
      var mesh = new h3d.scene.pbr.Decal@16957(defaultUnitCube(), null, decal);
      mesh.flags = mesh.flags || 512;
      var shader = new h3d.shader.pbr.DecalPBR@2910();
      // get@2123
      if (get(d.pack) != null) {
      }
      // loadTexture@15158
      shader.albedoTexture__ = loadTexture(null, d.decalIndex);
      shader.fadePower__ = 1;
      shader.fadeStart__ = 1;
      shader.fadeEnd__ = 1;
      shader.albedoStrength__ = 1;
      shader.normalStrength__ = 0;
      shader.pbrStrength__ = 0;
      shader.emissiveStrength__ = 1;
      shader.constModified = true;
      shader.USE_NORMAL_FADE__ = false;
      shader.constModified = true;
      shader.USE_ALBEDO__ = true;
      shader.constModified = true;
      shader.CENTERED__ = true;
      // addShader@3472
      // setPassName@3465
      mesh.material.passes.setPassName("decal");
      // setBlendMode@3467
      mesh.material.passes.setBlendMode([unknown enum variant]);
      // set_depthWrite@3495
      // set_castShadows@4571
      var stencil = new h3d.mat.Stencil@688();
      // setOp@3510
      stencil.setOp([unknown enum variant], [unknown enum variant], [unknown enum variant]);
      // setFunc@3511
      setFunc(stencil, [unknown enum variant], 8, 8, 0);
      mesh.material.passes.stencil = stencil;
      if (d.color != null) {
        mesh.material.mshader.color__.x = -16777216 || d.color >> 16 && 255 / 255;
        mesh.material.mshader.color__.y = -16777216 || d.color >> 8 && 255 / 255;
        mesh.material.mshader.color__.z = -16777216 || d.color && 255 / 255;
        mesh.material.mshader.color__.w = -16777216 || d.color >> 24 / 255;
      }
      if (d.rotation != null) {
        if (d.normal != null) {
          // applyDecalRotation@23381
          applyDecalRotation(decal, d.rotation.z, new h3d.VectorImpl@664(d.normal.x, d.normal.y, d.normal.z));
        }
      }
      if (d.scale != null) {
        // applyDecalScale@23380
        applyDecalScale(decal, d.scale.x, d.scale.y, d.scale.z);
      }
      if (decal.x != d.position.x) {
        if (true) {
          decal.flags = decal.flags || 1;
        }
        decal.flags = decal.flags && 1 ^ -1;
        if (true) {
          if (decal.flags && 131072 != 0) {
            decal.flags = decal.flags || 262144;
          }
        }
      }
      decal.x = d.position.x;
      if (decal.y != d.position.y) {
        if (true) {
          decal.flags = decal.flags || 1;
        }
        decal.flags = decal.flags && 1 ^ -1;
        if (true) {
          if (decal.flags && 131072 != 0) {
            decal.flags = decal.flags || 262144;
          }
        }
      }
      decal.y = d.position.y;
      if (decal.z != d.position.z) {
        if (true) {
          decal.flags = decal.flags || 1;
        }
        decal.flags = decal.flags && 1 ^ -1;
        if (true) {
          if (decal.flags && 131072 != 0) {
            decal.flags = decal.flags || 262144;
          }
        }
      }
      decal.z = d.position.z;
    }
  }

  dynamic function createPieceObject(shared: hrt.prefab.ContextShared): h3d.scene.Object {
    // getModel@10819
    var res = p.getModel();
    if (res == null) {
      // thrown@23
      throw thrown("No model defined")
    }
    var o = new h3d.scene.Object@653(null);
    // get_extension@3432
    if (res.entry.get_extension() == "prefab") {
      // toPrefab@11790
      p = res.toPrefab().reloadedVersion();
      if (shared == null) {
        // fromObject3D@14418
      } else {
        var old3d = shared.current3d;
        shared.current3d = o;
        shared.current3d = old3d;
      }
    } else {
      // string@388
      // __add__@21
      // thrown@23
      throw thrown("Unsupported model " + string(res))
    }
    o.flags = o.flags || 1024;
    // getKind@10820
    if (p.getKind() == null) {
    }
    // __add__@21
    o.name = "ShipPiece_" + p.getKind();
    // cleanPart@23373
    cleanPart(o);
    return o;
  }

  dynamic function createObjectFromData(objName: <none>, shared: hrt.prefab.ContextShared): other {
    var obj = new h3d.scene.Object@653(null);
    obj.name = objName;
    // alloc_array@333
    // <none>@334
    var tools = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var lightParts = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var collideBoxes = <none>(alloc_array([missing expr], 0));
    var collideBox = new h3d.col.Bounds@672();
    var cockpit = null;
    var cockpitCameraAnchor = null;
    // alloc_array@333
    // <none>@334
    var damageShaders = <none>(alloc_array([missing expr], 0));
    // loadCache@11798
    // to@4787
    var damageShaderRes = get_loader().loadCache("assets/Materials_Library/MaterialLibrary_VFX/Shaders/damage.shgraph", hrt.prefab.$Resource).reloadedVersion().to(hrt.shgraph.$ShaderGraph);
    var inverseNormals = new shaders.FlipBackFaceTangent@16953();
    if (data.pieces == null) {
    }
    while (data.pieces.array.length > 0) {
      reg30++;
      if (data.pieces.array.length <= 0) {
        var p = null;
      }
      p = data.pieces.array.array[0];
      // createPieceObject@23372
      var pobj = createPieceObject(p, shared);
      // addChild@3909
      obj.addChild(pobj);
      if (p.customMaterial != 0) {
        // get@2123
        if (get(p.customMaterial) != null) {
        }
        // applyCustomMaterial@21710
        applyCustomMaterial(pobj, null);
      }
      if (p.primaryColor != 0) {
        // applyMaterialColor@21711
        applyMaterialColor(pobj, p.primaryColor, null);
      }
      if (p.secondaryColor != 0) {
        // applyMaterialColor@21711
        applyMaterialColor(pobj, p.secondaryColor, true);
      }
      if (pobj.x != p.position.x) {
        if (true) {
          pobj.flags = pobj.flags || 1;
        }
        pobj.flags = pobj.flags && 1 ^ -1;
        if (true) {
          if (pobj.flags && 131072 != 0) {
            pobj.flags = pobj.flags || 262144;
          }
        }
      }
      pobj.x = p.position.x;
      if (pobj.y != p.position.y) {
        if (true) {
          pobj.flags = pobj.flags || 1;
        }
        pobj.flags = pobj.flags && 1 ^ -1;
        if (true) {
          if (pobj.flags && 131072 != 0) {
            pobj.flags = pobj.flags || 262144;
          }
        }
      }
      pobj.y = p.position.y;
      if (pobj.z != p.position.z) {
        if (true) {
          pobj.flags = pobj.flags || 1;
        }
        pobj.flags = pobj.flags && 1 ^ -1;
        if (true) {
          if (pobj.flags && 131072 != 0) {
            pobj.flags = pobj.flags || 262144;
          }
        }
      }
      pobj.z = p.position.z;
      if (p.rotation != null) {
        // setRotation@3948
        pobj.setRotation(p.rotation.x, p.rotation.y, p.rotation.z);
      }
      if (p.options && 1 != 0) {
        if (pobj.scaleX != -1) {
          if (true) {
            pobj.flags = pobj.flags || 1;
          }
          pobj.flags = pobj.flags && 1 ^ -1;
          if (true) {
            if (pobj.flags && 131072 != 0) {
              pobj.flags = pobj.flags || 262144;
            }
          }
        }
        pobj.scaleX = -1;
      }
      if (p.options && 2 != 0) {
        if (pobj.scaleY != -1) {
          if (true) {
            pobj.flags = pobj.flags || 1;
          }
          pobj.flags = pobj.flags && 1 ^ -1;
          if (true) {
            if (pobj.flags && 131072 != 0) {
              pobj.flags = pobj.flags || 262144;
            }
          }
        }
        pobj.scaleY = -1;
      }
      if (p.options && 4 != 0) {
        if (pobj.scaleZ != -1) {
          if (true) {
            pobj.flags = pobj.flags || 1;
          }
          pobj.flags = pobj.flags && 1 ^ -1;
          if (true) {
            if (pobj.flags && 131072 != 0) {
              pobj.flags = pobj.flags || 262144;
            }
          }
        }
        pobj.scaleZ = -1;
      }
      while (pobj.children(null, null).length > 0) {
        if (pobj.children(null, null).length <= 0) {
          var m = null;
        }
        m = pobj.children(null, null).array[0];
        0++;
        if (m.name == null) {
          continue;
        }
        // set_culling@3494
        // addShader@3472
      }
      var piece = pobj.cullingCollider("part");
      if (piece != null) {
        if (p.subRotation != null) {
          // setRotation@3948
          piece.setRotation(p.subRotation.x, p.subRotation.y, p.subRotation.z);
        }
        if (p.subTranslation != null) {
          if (piece.x != piece.x + p.subTranslation.x) {
            if (true) {
              piece.flags = piece.flags || 1;
            }
            piece.flags = piece.flags && 1 ^ -1;
            if (true) {
              if (piece.flags && 131072 != 0) {
                piece.flags = piece.flags || 262144;
              }
            }
          }
          piece.x = piece.x + p.subTranslation.x;
          if (piece.y != piece.y + p.subTranslation.y) {
            if (true) {
              piece.flags = piece.flags || 1;
            }
            piece.flags = piece.flags && 1 ^ -1;
            if (true) {
              if (piece.flags && 131072 != 0) {
                piece.flags = piece.flags || 262144;
              }
            }
          }
          piece.y = piece.y + p.subTranslation.y;
          if (piece.z != piece.z + p.subTranslation.z) {
            if (true) {
              piece.flags = piece.flags || 1;
            }
            piece.flags = piece.flags && 1 ^ -1;
            if (true) {
              if (piece.flags && 131072 != 0) {
                piece.flags = piece.flags || 262144;
              }
            }
          }
          piece.z = piece.z + p.subTranslation.z;
        }
      }
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var markRec = <none>(alloc_array([missing expr], 1));
      // closure : <none>@25490
      if (markRec.length <= 0) {
        // __expand@84
        markRec.__expand(0);
      }
      markRec.array[0] = markRec.<none>;
      if (markRec.length <= 0) {
      }
      markRec.array[0](pobj, false);
      // getKind@10820
      // hasUxType@23378
      if (hasUxType(p.getKind())) {
        // getKind@10820
        if (0 > p.id) {
          // thrown@23
          throw thrown("Invalid piece ID")
        }
        // push@64
      }
      if (piece != null) {
      }
      // getBounds@3903
      var box = pobj.getBounds(null, null);
      // push@64
      collideBox.xMin = box.xMin;
      collideBox.xMax = box.xMax;
      collideBox.yMin = box.yMin;
      collideBox.yMax = box.yMax;
      collideBox.zMin = box.zMin;
      collideBox.zMax = box.zMax;
      // getKind@10820
      // isItemOfType@20588
      if (isItemOfType(p.getKind(), "ShipLight")) {
        // getKind@10820
        if (0 > p.id) {
          // thrown@23
          throw thrown("Invalid piece ID")
        }
        // push@64
      }
      // getKind@10820
      // isItemOfType@20588
      if (isItemOfType(p.getKind(), "ShipCockpit")) {
        cockpit = reg63;
        cockpitCameraAnchor = cockpit.cullingCollider("camera_anchor");
        if (cockpitCameraAnchor == null) {
          // getKind@10820
          if (p.getKind() == null) {
          }
          // __add__@21
          new dynobj@10325()["fileName"] = "src/prefab/Ship.hx";
          new dynobj@10325()["lineNumber"] = 267;
          new dynobj@10325()["className"] = "prefab.ShipObject";
          new dynobj@10325()["methodName"] = "createObjectFromData";
          trace("WARNING: No camera anchor in cockpit piece " + p.getKind());
          cockpitCameraAnchor = cockpit;
        }
      }
      var damageShader = null;
      while (cockpitCameraAnchor.children(null, null).length > 0) {
        if (cockpitCameraAnchor.children(null, null).length <= 0) {
          m = null;
        }
        m = cockpitCameraAnchor.children(null, null).array[0];
        0++;
        var stencil = new h3d.mat.Stencil@688();
        // setOp@3510
        stencil.setOp([unknown enum variant], [unknown enum variant], [unknown enum variant]);
        // getKind@10820
        // isItemOfType@20588
        if (isItemOfType(p.getKind(), "ShipTool")) {
        }
        // setFunc@3511
        setFunc(stencil, [unknown enum variant], 8, 0, 8);
        m.passes.stencil = stencil;
        if (prefab.$ShipObject.createObjectFromData_damageableMaterials["exists"](m.name)) {
          if (damageShader == null) {
            // makeShaderInstance@25442
            damageShader = damageShaderRes.makeShaderInstance();
            // push@64
            // setVariable@21659
            // getRelPos@3920
            var positionInShip = new h3d.VectorImpl@664(0, 0, 0);
            positionInShip.x = cockpitCameraAnchor.getRelPos(obj)._41;
            positionInShip.y = cockpitCameraAnchor.getRelPos(obj)._42;
            positionInShip.z = cockpitCameraAnchor.getRelPos(obj)._43;
            // setVariable@21659
          }
          // addShader@3472
        }
      }
    }
    // get@532
    // applyEngineColors@23382
    applyEngineColors(obj, $Data.custo.byId.get("ShipTrail_Default"));
    // applyDecals@23374
    applyDecals(data, obj);
    return {cockpit: cockpit, cockpitCameraAnchor: cockpitCameraAnchor, collideBox: collideBox, collideBoxes: collideBoxes, damageShaders: damageShaders, lightParts: lightParts, obj: obj, tools: tools};
  }

  dynamic function getDecalsList(): hrt.prefab.Prefab {
    var path = "assets/Materials_Library/MaterialLibrary_EditShipDecals/EditShipDecals.prefab";
    // load@11797
    // toPrefab@11790
    var res = hxd.res.$Loader.currentInstance.load(path).toPrefab();
    try {
      return res.reloadedVersion();
    }
    // __add__@21
    // thrown@23
    throw thrown("can't access " + res.entry.name)
  }

  dynamic function applyMaterialColor(color: Int, secondary: other) {
    if (secondary == null) {
    }
    while (obj.children(null, null).length > 0) {
      if (obj.children(null, null).length <= 0) {
        var m = null;
      }
      m = obj.children(null, null).array[0];
      0++;
      // isCustomizableMaterial@23379
      if (isCustomizableMaterial(m.name, false)) {
        m.mshader.color__.x = color >> 16 && 255 / 255;
        m.mshader.color__.y = color >> 8 && 255 / 255;
        m.mshader.color__.z = color && 255 / 255;
        m.mshader.color__.w = color >> 24 / 255;
      }
    }
  }

  dynamic function applyDecalRotation(rotation: Float, normal: h3d.VectorImpl) {
    var m = new h3d.MatrixImpl@649();
    // math_sqrt@15808
    if (normal.x != 0) {
      new h3d.VectorImpl@664(0, 0, 0).y = 1;
    } else {
      new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).x = 1;
    }
    m._11 = new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).x;
    m._12 = new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).y;
    m._13 = new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).z;
    m._14 = 0;
    m._21 = new h3d.VectorImpl@664(normal.y * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).z - normal.z * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).y, normal.z * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).x - normal.x * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).z, normal.x * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).y - normal.y * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).x).x;
    m._22 = new h3d.VectorImpl@664(normal.y * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).z - normal.z * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).y, normal.z * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).x - normal.x * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).z, normal.x * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).y - normal.y * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).x).y;
    m._23 = new h3d.VectorImpl@664(normal.y * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).z - normal.z * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).y, normal.z * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).x - normal.x * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).z, normal.x * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).y - normal.y * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).x).z;
    m._24 = 0;
    m._31 = normal.x * 1 / math_sqrt(0);
    m._32 = normal.y * 1 / math_sqrt(0);
    m._33 = normal.z * 1 / math_sqrt(0);
    m._34 = 0;
    m._41 = 0;
    m._42 = 0;
    m._43 = 0;
    m._44 = 1;
    // prependRotation@4165
    m.prependRotation(0, 0, rotation);
    // getEulerAngles@4187
    var a = m.getEulerAngles();
    // setRotation@3948
    obj.setRotation(a.x, a.y, a.z);
  }

  dynamic function getUxType(): other {
    // get@532
    var inf = $Data.item.byId.get(kind);
    return inf.props.uxType;
  }

  dynamic function applyEngineColors(trailInfo: other) {
    if (trailInfo == null) {
      return;
    }
    var data = trailInfo.props.trailData;
    if (data == null) {
      return;
    }
    // alloc_array@333
    // <none>@334
    var fxs = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var getFxsRec = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = fxs;
    // closure capture
    <construct0>().1 = getFxsRec;
    // closure : <none>@25503
    if (getFxsRec.length <= 0) {
      // __expand@84
      getFxsRec.__expand(0);
    }
    getFxsRec.array[0] = (o: other, _: h3d.scene.Object) -> {
      var flareFx = reg1.cullingCollider(prefab.$ShipObject.FLARE_FX_NAME);
      if (flareFx != null) {
        // push@64
      }
      var engines = reg1.cullingCollider(prefab.$ShipObject.ENGINES_OBJ_NAME);
      if (engines != null) {
        while (engines.children.length > 0) {
          reg12++;
          if (engines.children.length <= 0) {
            var e = null;
          }
          e = engines.children.array[0];
          var engineFx = e.cullingCollider(prefab.$ShipObject.ENGINE_FX_NAME);
          if (engineFx != null) {
            // push@64
          }
        }
      }
      // closure : <none>@25504
      // findAll@3898
      var trails = reg1.findAll((c: h3d.scene.Object) -> {
        // check@14
        if (hrt.prefab.l3d.$TrailObj.check(c)) {
        }
        return null;
      }, null);
      while (trails.length > 0) {
        if (trails.length <= 0) {
          var t = null;
        }
        t = trails.array[0];
        0++;
        // push@64
      }
      while (reg1.children.length > 0) {
        reg12++;
        if (reg1.children.length <= 0) {
          o = null;
        }
        o = reg1.children.array[0];
        if (o.1.length <= 0) {
        }
        o.1.array[0](o);
      }
    };
    if (getFxsRec.length <= 0) {
    }
    getFxsRec.array[0](obj);
    while (data.length > 0) {
      reg16++;
      if (data.length <= 0) {
        var d = null;
      }
      d = data.array[0];
      while (fxs.length > 0) {
        if (fxs.length <= 0) {
          var fx = null;
        }
        fx = fxs.array[0];
        0++;
        if (d.gradient != null) {
          // textureFromCDB@21120
          while (fx.children(null, null).length > 0) {
            if (fx.children(null, null).length <= 0) {
            }
            0++;
            while (fx.children(null, null).array[0].passes.shaders != fx.children(null, null).array[0].passes.parentShaders) {
              // check@14
              if (hxsl.$DynamicShader.check(fx.children(null, null).array[0].passes.shaders.s)) {
              }
              if (null == null) {
                continue;
              }
              if (_Data.$Custo_props_trailData_shaderName_Impl_.NAMES.length <= d.shaderName) {
              }
              if (null.instanceName == _Data.$Custo_props_trailData_shaderName_Impl_.NAMES.array[d.shaderName]) {
                // setVariable@21659
                // setVariable@21659
              }
            }
          }
          break;
        }
        if (d.color != null) {
          while (fx.children(null, null).length > 0) {
            if (fx.children(null, null).length <= 0) {
            }
            0++;
            while (fx.children(null, null).array[0].passes.shaders != fx.children(null, null).array[0].passes.parentShaders) {
              // check@14
              if (hxsl.$DynamicShader.check(fx.children(null, null).array[0].passes.shaders.s)) {
              }
              if (null == null) {
                continue;
              }
              if (_Data.$Custo_props_trailData_shaderName_Impl_.NAMES.length <= d.shaderName) {
              }
              if (null.instanceName == _Data.$Custo_props_trailData_shaderName_Impl_.NAMES.array[d.shaderName]) {
                // check@14
                if (shaders.utils.$ColorSet.check(fx.children(null, null).array[0].passes.shaders.s)) {
                }
                if (null != null) {
                  null.color__.x = d.color >> 16 && 255 / 255;
                  null.color__.y = d.color >> 8 && 255 / 255;
                  null.color__.z = d.color && 255 / 255;
                }
              }
            }
          }
        }
      }
    }
  }

  dynamic function isCustomizableMaterial(secondary: other): Bool {
    if (secondary == null) {
    }
    if (name == null) {
      return false;
    }
    var names = if (false) {
      $Const.EDITOR_SECONDARY_MATERIAL;
    } else {
      $Const.EDITOR_PRIMARY_MATERIAL;
    };
    while (names.length > 0) {
      if (names.length <= 0) {
        var n = null;
      }
      n = names.array[0];
      0++;
      // toLowerCase@1
      // toLowerCase@1
      // indexOf@5
      if (name.toLowerCase().indexOf(n.toLowerCase(), null) != -1) {
        return true;
      }
    }
    return false;
  }
}

class prefab.ShipObject extends h3d.scene.Object {
  var data: st.dat.Ship;
  var modelPath: <none>;
  var tools: hl.types.ArrayObj;
  var lightParts: hl.types.ArrayObj;
  var thrustersFX: hl.types.ArrayObj;
  var trails: hl.types.ArrayObj;
  var cockpit: h3d.scene.Object;
  var cockpitCameraAnchor: h3d.scene.Object;
  var batcher: h3d.scene.Batcher;
  var localBounds: h3d.col.Bounds;
  var collideBoxes: hl.types.ArrayObj;
  var collideBox: h3d.col.Bounds;
  var damageShaders: hl.types.ArrayObj;
  var damageCache: Float;
  static var createObjectFromData_damageableMaterials: haxe.ds.StringMap;
  static var ENGINES_OBJ_NAME: <none>;
  static var ENGINE_FX_NAME: <none>;
  static var TRAILS_OBJ_NAME: <none>;
  static var FLARE_FX_NAME: <none>;
  static var SEAT_ANCHOR_NAME: <none>;

  static function applyDecalScale(obj: h3d.scene.Object, uniformScale: Float, stretch: Float, thickness: Float) {
    var v = 1 + stretch * $Const.ScaleRatioMax - 1;
    // math_sqrt@15808
    var k = uniformScale * math_sqrt(v);
    if (obj.scaleX != k) {
      if (true) {
        obj.flags = obj.flags || 1;
      } else {
        obj.flags = obj.flags && 1 ^ -1;
      }
      if (true) {
        if (obj.flags && 131072 != 0) {
          obj.flags = obj.flags || 262144;
        }
      }
    }
    obj.scaleX = k;
    if (obj.scaleY != uniformScale) {
      if (true) {
        obj.flags = obj.flags || 1;
      } else {
        obj.flags = obj.flags && 1 ^ -1;
      }
      if (true) {
        if (obj.flags && 131072 != 0) {
          obj.flags = obj.flags || 262144;
        }
      }
    }
    obj.scaleY = uniformScale;
    if (obj.scaleY != k) {
      if (true) {
        obj.flags = obj.flags || 1;
      } else {
        obj.flags = obj.flags && 1 ^ -1;
      }
      if (true) {
        if (obj.flags && 131072 != 0) {
          obj.flags = obj.flags || 262144;
        }
      }
    }
    obj.scaleY = k;
    if (obj.scaleX != uniformScale) {
      if (true) {
        obj.flags = obj.flags || 1;
      } else {
        obj.flags = obj.flags && 1 ^ -1;
      }
      if (true) {
        if (obj.flags && 131072 != 0) {
          obj.flags = obj.flags || 262144;
        }
      }
    }
    obj.scaleX = uniformScale;
    if (obj.scaleZ != thickness) {
      if (true) {
        obj.flags = obj.flags || 1;
      } else {
        obj.flags = obj.flags && 1 ^ -1;
      }
      if (true) {
        if (obj.flags && 131072 != 0) {
          obj.flags = obj.flags || 262144;
        }
      }
    }
    obj.scaleZ = thickness;
  }

  static function getDecalByName(name: <none>): hrt.prefab.Prefab {
    if (getDecalsList() != null) {
      return getDecalsList().<field11>(hrt.prefab.$Prefab, name, null);
    }
    return null;
  }

  static function hasUxType(kind: <none>): Bool {
    // getUxType@23377
    if (getUxType(kind) != null) {
    }
    return false;
  }

  static function applyCustomMaterial(obj: h3d.scene.Object, customMaterial: <none>) {
    // get@532
    var materialName = $Data.custo.byId.get(customMaterial).props.materialName;
    // load@14468
    // toPrefab@11790
    var materialLibrary = load($Const.ShipMaterialsPrefab).toPrefab();
    while (obj.children(null, null).length > 0) {
      if (obj.children(null, null).length <= 0) {
        var m = null;
      }
      m = obj.children(null, null).array[0];
      0++;
      // isCustomizableMaterial@23379
      if (isCustomizableMaterial(m.name, null)) {
        // closure : <none>@25502
      }
    }
  }

  static function cleanPart(obj: h3d.scene.Object) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var findRec = <none>(alloc_array([missing expr], 1));
    // closure : <none>@25491
    if (findRec.length <= 0) {
      // __expand@84
      findRec.__expand(0);
    }
    findRec.array[0] = findRec.<none>;
    if (findRec.length <= 0) {
    }
    findRec.array[0](obj);
  }

  static function __constructor__(data: prefab.ShipObject, modelPath: st.dat.Ship, shared: <none>, parent: hrt.prefab.ContextShared, _: h3d.scene.Object) {
    this.damageCache = 0;
    // alloc_array@333
    // <none>@334
    this.damageShaders = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.collideBoxes = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.trails = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.thrustersFX = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.lightParts = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.tools = <none>(alloc_array([missing expr], 0));
    // __constructor__@3962
    __constructor__(this, parent);
    this.data = data;
    this.modelPath = modelPath;
    if (this.data != null) {
      if (this.data.kind == null) {
      }
      // __add__@21
      // createObjectFromData@23371
      this.tools = createObjectFromData(this.data, "ShipObject_" + this.data.kind, shared).tools;
      this.lightParts = createObjectFromData(this.data, "ShipObject_" + this.data.kind, shared).lightParts;
      this.collideBoxes = createObjectFromData(this.data, "ShipObject_" + this.data.kind, shared).collideBoxes;
      this.collideBox = createObjectFromData(this.data, "ShipObject_" + this.data.kind, shared).collideBox;
      this.damageShaders = createObjectFromData(this.data, "ShipObject_" + this.data.kind, shared).damageShaders;
      this.cockpit = createObjectFromData(this.data, "ShipObject_" + this.data.kind, shared).cockpit;
      this.cockpitCameraAnchor = createObjectFromData(this.data, "ShipObject_" + this.data.kind, shared).cockpitCameraAnchor;
      // addChild@3909
      reg19.addChild(createObjectFromData(this.data, "ShipObject_" + this.data.kind, shared).obj);
    } else {
      if (this.modelPath != null) {
        // load@11797
        // toPrefab@11790
        if (shared == null) {
          // fromObject3D@14418
        } else {
          shared.current3d = new h3d.scene.Object@653(null);
          shared.current3d = shared.current3d;
        }
        // addChild@3909
        reg19.addChild(new h3d.scene.Object@653(null));
        // alloc_array@333
        // <none>@334
        this.tools = <none>(alloc_array([missing expr], 0));
        // alloc_array@333
        // <none>@334
        this.lightParts = <none>(alloc_array([missing expr], 0));
        // alloc_array@333
        // <none>@334
        this.collideBoxes = <none>(alloc_array([missing expr], 0));
        this.collideBox = null;
      }
    }
    while (this.tools.length > 0) {
      if (this.tools.length <= 0) {
      }
      0++;
      if (this.tools.array[0].obj.getObjectByName(prefab.$ShipObject.FLARE_FX_NAME) != null) {
        // closure : <none>@25517
        if (this.tools.array[0].obj.getObjectByName(prefab.$ShipObject.FLARE_FX_NAME).find((c: Dynamic) -> {
          // isOfType@387
          if (isOfType(c, hrt.prefab.fx.$FXAnimation)) {
            return c;
          }
          return null;
        }) != null) {
          // push@64
        }
      }
      if (this.tools.array[0].obj.cullingCollider(prefab.$ShipObject.ENGINES_OBJ_NAME) != null) {
        while (this.tools.array[0].obj.cullingCollider(prefab.$ShipObject.ENGINES_OBJ_NAME).children.length > 0) {
          reg46++;
          if (this.tools.array[0].obj.cullingCollider(prefab.$ShipObject.ENGINES_OBJ_NAME).children.length <= 0) {
          }
          if (this.tools.array[0].obj.cullingCollider(prefab.$ShipObject.ENGINES_OBJ_NAME).children.array[0].cullingCollider(prefab.$ShipObject.ENGINE_FX_NAME) != null) {
            // closure : <none>@25518
            if (this.tools.array[0].obj.cullingCollider(prefab.$ShipObject.ENGINES_OBJ_NAME).children.array[0].cullingCollider(prefab.$ShipObject.ENGINE_FX_NAME).find((c: Dynamic) -> {
              // isOfType@387
              if (isOfType(c, hrt.prefab.fx.$FXAnimation)) {
                return c;
              }
              return null;
            }) != null) {
              // push@64
            }
          }
        }
      }
      while (this.tools.array[0].obj.children.length > 0) {
        reg46++;
        if (this.tools.array[0].obj.children.length <= 0) {
        }
        // toLowerCase@1
        if (this.tools.array[0].obj.children.array[0].name.toLowerCase() == prefab.$ShipObject.TRAILS_OBJ_NAME) {
          // check@14
          if (hrt.prefab.l3d.$TrailObj.check(this.tools.array[0].obj.children.array[0])) {
          }
          // push@64
        }
      }
    }
  }

  static function applyDecals(data: st.dat.Ship, obj: h3d.scene.Object) {
    // alloc_array@333
    // <none>@334
    if (data.decals == null) {
    }
    while (data.decals.array.length > 0) {
      reg11++;
      if (data.decals.array.length <= 0) {
        var d = null;
      }
      d = data.decals.array.array[0];
      // push@64
    }
    var decals = <none>(alloc_array([missing expr], 0));
    // closure : <none>@25499
    if ((a: st.dat.Decal, b: st.dat.Decal) -> {
      if (b.layerIndex > a.layerIndex) {
        return -1;
      }
      return 1;
    } == null) {
    } else {
      // closure : <none>@25500
    }
    // sort@68
    decals.sort((a: st.dat.Decal, b: st.dat.Decal) -> {
      if (b.layerIndex > a.layerIndex) {
        return -1;
      }
      return 1;
    }.<none>);
    var decalsContainer = new h3d.scene.Object@653(obj);
    decalsContainer.name = "decals";
    while (decals.length > 0) {
      if (decals.length <= 0) {
        d = null;
      }
      d = decals.array[0];
      0++;
      var decal = new h3d.scene.Object@653(decalsContainer);
      var mesh = new h3d.scene.pbr.Decal@16957(defaultUnitCube(), null, decal);
      mesh.flags = mesh.flags || 512;
      var shader = new h3d.shader.pbr.DecalPBR@2910();
      // get@2123
      if (get(d.pack) != null) {
      }
      // loadTexture@15158
      shader.albedoTexture__ = loadTexture(null, d.decalIndex);
      shader.fadePower__ = 1;
      shader.fadeStart__ = 1;
      shader.fadeEnd__ = 1;
      shader.albedoStrength__ = 1;
      shader.normalStrength__ = 0;
      shader.pbrStrength__ = 0;
      shader.emissiveStrength__ = 1;
      shader.constModified = true;
      shader.USE_NORMAL_FADE__ = false;
      shader.constModified = true;
      shader.USE_ALBEDO__ = true;
      shader.constModified = true;
      shader.CENTERED__ = true;
      // addShader@3472
      // setPassName@3465
      mesh.material.passes.setPassName("decal");
      // setBlendMode@3467
      mesh.material.passes.setBlendMode([unknown enum variant]);
      // set_depthWrite@3495
      // set_castShadows@4571
      var stencil = new h3d.mat.Stencil@688();
      // setOp@3510
      stencil.setOp([unknown enum variant], [unknown enum variant], [unknown enum variant]);
      // setFunc@3511
      setFunc(stencil, [unknown enum variant], 8, 8, 0);
      mesh.material.passes.stencil = stencil;
      if (d.color != null) {
        mesh.material.mshader.color__.x = -16777216 || d.color >> 16 && 255 / 255;
        mesh.material.mshader.color__.y = -16777216 || d.color >> 8 && 255 / 255;
        mesh.material.mshader.color__.z = -16777216 || d.color && 255 / 255;
        mesh.material.mshader.color__.w = -16777216 || d.color >> 24 / 255;
      }
      if (d.rotation != null) {
        if (d.normal != null) {
          // applyDecalRotation@23381
          applyDecalRotation(decal, d.rotation.z, new h3d.VectorImpl@664(d.normal.x, d.normal.y, d.normal.z));
        }
      }
      if (d.scale != null) {
        // applyDecalScale@23380
        applyDecalScale(decal, d.scale.x, d.scale.y, d.scale.z);
      }
      if (decal.x != d.position.x) {
        if (true) {
          decal.flags = decal.flags || 1;
        }
        decal.flags = decal.flags && 1 ^ -1;
        if (true) {
          if (decal.flags && 131072 != 0) {
            decal.flags = decal.flags || 262144;
          }
        }
      }
      decal.x = d.position.x;
      if (decal.y != d.position.y) {
        if (true) {
          decal.flags = decal.flags || 1;
        }
        decal.flags = decal.flags && 1 ^ -1;
        if (true) {
          if (decal.flags && 131072 != 0) {
            decal.flags = decal.flags || 262144;
          }
        }
      }
      decal.y = d.position.y;
      if (decal.z != d.position.z) {
        if (true) {
          decal.flags = decal.flags || 1;
        }
        decal.flags = decal.flags && 1 ^ -1;
        if (true) {
          if (decal.flags && 131072 != 0) {
            decal.flags = decal.flags || 262144;
          }
        }
      }
      decal.z = d.position.z;
    }
  }

  static function createPieceObject(p: st.dat.Piece, shared: hrt.prefab.ContextShared): h3d.scene.Object {
    // getModel@10819
    var res = p.getModel();
    if (res == null) {
      // thrown@23
      throw thrown("No model defined")
    }
    var o = new h3d.scene.Object@653(null);
    // get_extension@3432
    if (res.entry.get_extension() == "prefab") {
      // toPrefab@11790
      p = res.toPrefab().reloadedVersion();
      if (shared == null) {
        // fromObject3D@14418
      } else {
        var old3d = shared.current3d;
        shared.current3d = o;
        shared.current3d = old3d;
      }
    } else {
      // string@388
      // __add__@21
      // thrown@23
      throw thrown("Unsupported model " + string(res))
    }
    o.flags = o.flags || 1024;
    // getKind@10820
    if (p.getKind() == null) {
    }
    // __add__@21
    o.name = "ShipPiece_" + p.getKind();
    // cleanPart@23373
    cleanPart(o);
    return o;
  }

  static function createObjectFromData(data: st.dat.Ship, objName: <none>, shared: hrt.prefab.ContextShared): other {
    var obj = new h3d.scene.Object@653(null);
    obj.name = objName;
    // alloc_array@333
    // <none>@334
    var tools = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var lightParts = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var collideBoxes = <none>(alloc_array([missing expr], 0));
    var collideBox = new h3d.col.Bounds@672();
    var cockpit = null;
    var cockpitCameraAnchor = null;
    // alloc_array@333
    // <none>@334
    var damageShaders = <none>(alloc_array([missing expr], 0));
    // loadCache@11798
    // to@4787
    var damageShaderRes = get_loader().loadCache("assets/Materials_Library/MaterialLibrary_VFX/Shaders/damage.shgraph", hrt.prefab.$Resource).reloadedVersion().to(hrt.shgraph.$ShaderGraph);
    var inverseNormals = new shaders.FlipBackFaceTangent@16953();
    if (data.pieces == null) {
    }
    while (data.pieces.array.length > 0) {
      reg30++;
      if (data.pieces.array.length <= 0) {
        var p = null;
      }
      p = data.pieces.array.array[0];
      // createPieceObject@23372
      var pobj = createPieceObject(p, shared);
      // addChild@3909
      obj.addChild(pobj);
      if (p.customMaterial != 0) {
        // get@2123
        if (get(p.customMaterial) != null) {
        }
        // applyCustomMaterial@21710
        applyCustomMaterial(pobj, null);
      }
      if (p.primaryColor != 0) {
        // applyMaterialColor@21711
        applyMaterialColor(pobj, p.primaryColor, null);
      }
      if (p.secondaryColor != 0) {
        // applyMaterialColor@21711
        applyMaterialColor(pobj, p.secondaryColor, true);
      }
      if (pobj.x != p.position.x) {
        if (true) {
          pobj.flags = pobj.flags || 1;
        }
        pobj.flags = pobj.flags && 1 ^ -1;
        if (true) {
          if (pobj.flags && 131072 != 0) {
            pobj.flags = pobj.flags || 262144;
          }
        }
      }
      pobj.x = p.position.x;
      if (pobj.y != p.position.y) {
        if (true) {
          pobj.flags = pobj.flags || 1;
        }
        pobj.flags = pobj.flags && 1 ^ -1;
        if (true) {
          if (pobj.flags && 131072 != 0) {
            pobj.flags = pobj.flags || 262144;
          }
        }
      }
      pobj.y = p.position.y;
      if (pobj.z != p.position.z) {
        if (true) {
          pobj.flags = pobj.flags || 1;
        }
        pobj.flags = pobj.flags && 1 ^ -1;
        if (true) {
          if (pobj.flags && 131072 != 0) {
            pobj.flags = pobj.flags || 262144;
          }
        }
      }
      pobj.z = p.position.z;
      if (p.rotation != null) {
        // setRotation@3948
        pobj.setRotation(p.rotation.x, p.rotation.y, p.rotation.z);
      }
      if (p.options && 1 != 0) {
        if (pobj.scaleX != -1) {
          if (true) {
            pobj.flags = pobj.flags || 1;
          }
          pobj.flags = pobj.flags && 1 ^ -1;
          if (true) {
            if (pobj.flags && 131072 != 0) {
              pobj.flags = pobj.flags || 262144;
            }
          }
        }
        pobj.scaleX = -1;
      }
      if (p.options && 2 != 0) {
        if (pobj.scaleY != -1) {
          if (true) {
            pobj.flags = pobj.flags || 1;
          }
          pobj.flags = pobj.flags && 1 ^ -1;
          if (true) {
            if (pobj.flags && 131072 != 0) {
              pobj.flags = pobj.flags || 262144;
            }
          }
        }
        pobj.scaleY = -1;
      }
      if (p.options && 4 != 0) {
        if (pobj.scaleZ != -1) {
          if (true) {
            pobj.flags = pobj.flags || 1;
          }
          pobj.flags = pobj.flags && 1 ^ -1;
          if (true) {
            if (pobj.flags && 131072 != 0) {
              pobj.flags = pobj.flags || 262144;
            }
          }
        }
        pobj.scaleZ = -1;
      }
      while (pobj.children(null, null).length > 0) {
        if (pobj.children(null, null).length <= 0) {
          var m = null;
        }
        m = pobj.children(null, null).array[0];
        0++;
        if (m.name == null) {
          continue;
        }
        // set_culling@3494
        // addShader@3472
      }
      var piece = pobj.cullingCollider("part");
      if (piece != null) {
        if (p.subRotation != null) {
          // setRotation@3948
          piece.setRotation(p.subRotation.x, p.subRotation.y, p.subRotation.z);
        }
        if (p.subTranslation != null) {
          if (piece.x != piece.x + p.subTranslation.x) {
            if (true) {
              piece.flags = piece.flags || 1;
            }
            piece.flags = piece.flags && 1 ^ -1;
            if (true) {
              if (piece.flags && 131072 != 0) {
                piece.flags = piece.flags || 262144;
              }
            }
          }
          piece.x = piece.x + p.subTranslation.x;
          if (piece.y != piece.y + p.subTranslation.y) {
            if (true) {
              piece.flags = piece.flags || 1;
            }
            piece.flags = piece.flags && 1 ^ -1;
            if (true) {
              if (piece.flags && 131072 != 0) {
                piece.flags = piece.flags || 262144;
              }
            }
          }
          piece.y = piece.y + p.subTranslation.y;
          if (piece.z != piece.z + p.subTranslation.z) {
            if (true) {
              piece.flags = piece.flags || 1;
            }
            piece.flags = piece.flags && 1 ^ -1;
            if (true) {
              if (piece.flags && 131072 != 0) {
                piece.flags = piece.flags || 262144;
              }
            }
          }
          piece.z = piece.z + p.subTranslation.z;
        }
      }
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var markRec = <none>(alloc_array([missing expr], 1));
      // closure : <none>@25490
      if (markRec.length <= 0) {
        // __expand@84
        markRec.__expand(0);
      }
      markRec.array[0] = markRec.<none>;
      if (markRec.length <= 0) {
      }
      markRec.array[0](pobj, false);
      // getKind@10820
      // hasUxType@23378
      if (hasUxType(p.getKind())) {
        // getKind@10820
        if (0 > p.id) {
          // thrown@23
          throw thrown("Invalid piece ID")
        }
        // push@64
      }
      if (piece != null) {
      }
      // getBounds@3903
      var box = pobj.getBounds(null, null);
      // push@64
      collideBox.xMin = box.xMin;
      collideBox.xMax = box.xMax;
      collideBox.yMin = box.yMin;
      collideBox.yMax = box.yMax;
      collideBox.zMin = box.zMin;
      collideBox.zMax = box.zMax;
      // getKind@10820
      // isItemOfType@20588
      if (isItemOfType(p.getKind(), "ShipLight")) {
        // getKind@10820
        if (0 > p.id) {
          // thrown@23
          throw thrown("Invalid piece ID")
        }
        // push@64
      }
      // getKind@10820
      // isItemOfType@20588
      if (isItemOfType(p.getKind(), "ShipCockpit")) {
        cockpit = reg63;
        cockpitCameraAnchor = cockpit.cullingCollider("camera_anchor");
        if (cockpitCameraAnchor == null) {
          // getKind@10820
          if (p.getKind() == null) {
          }
          // __add__@21
          new dynobj@10325()["fileName"] = "src/prefab/Ship.hx";
          new dynobj@10325()["lineNumber"] = 267;
          new dynobj@10325()["className"] = "prefab.ShipObject";
          new dynobj@10325()["methodName"] = "createObjectFromData";
          trace("WARNING: No camera anchor in cockpit piece " + p.getKind());
          cockpitCameraAnchor = cockpit;
        }
      }
      var damageShader = null;
      while (cockpitCameraAnchor.children(null, null).length > 0) {
        if (cockpitCameraAnchor.children(null, null).length <= 0) {
          m = null;
        }
        m = cockpitCameraAnchor.children(null, null).array[0];
        0++;
        var stencil = new h3d.mat.Stencil@688();
        // setOp@3510
        stencil.setOp([unknown enum variant], [unknown enum variant], [unknown enum variant]);
        // getKind@10820
        // isItemOfType@20588
        if (isItemOfType(p.getKind(), "ShipTool")) {
        }
        // setFunc@3511
        setFunc(stencil, [unknown enum variant], 8, 0, 8);
        m.passes.stencil = stencil;
        if (prefab.$ShipObject.createObjectFromData_damageableMaterials["exists"](m.name)) {
          if (damageShader == null) {
            // makeShaderInstance@25442
            damageShader = damageShaderRes.makeShaderInstance();
            // push@64
            // setVariable@21659
            // getRelPos@3920
            var positionInShip = new h3d.VectorImpl@664(0, 0, 0);
            positionInShip.x = cockpitCameraAnchor.getRelPos(obj)._41;
            positionInShip.y = cockpitCameraAnchor.getRelPos(obj)._42;
            positionInShip.z = cockpitCameraAnchor.getRelPos(obj)._43;
            // setVariable@21659
          }
          // addShader@3472
        }
      }
    }
    // get@532
    // applyEngineColors@23382
    applyEngineColors(obj, $Data.custo.byId.get("ShipTrail_Default"));
    // applyDecals@23374
    applyDecals(data, obj);
    return {cockpit: cockpit, cockpitCameraAnchor: cockpitCameraAnchor, collideBox: collideBox, collideBoxes: collideBoxes, damageShaders: damageShaders, lightParts: lightParts, obj: obj, tools: tools};
  }

  static function getDecalsList(): hrt.prefab.Prefab {
    var path = "assets/Materials_Library/MaterialLibrary_EditShipDecals/EditShipDecals.prefab";
    // load@11797
    // toPrefab@11790
    var res = hxd.res.$Loader.currentInstance.load(path).toPrefab();
    try {
      return res.reloadedVersion();
    }
    // __add__@21
    // thrown@23
    throw thrown("can't access " + res.entry.name)
  }

  static function applyMaterialColor(obj: h3d.scene.Object, color: Int, secondary: other) {
    if (secondary == null) {
    }
    while (obj.children(null, null).length > 0) {
      if (obj.children(null, null).length <= 0) {
        var m = null;
      }
      m = obj.children(null, null).array[0];
      0++;
      // isCustomizableMaterial@23379
      if (isCustomizableMaterial(m.name, false)) {
        m.mshader.color__.x = color >> 16 && 255 / 255;
        m.mshader.color__.y = color >> 8 && 255 / 255;
        m.mshader.color__.z = color && 255 / 255;
        m.mshader.color__.w = color >> 24 / 255;
      }
    }
  }

  static function applyDecalRotation(obj: h3d.scene.Object, rotation: Float, normal: h3d.VectorImpl) {
    var m = new h3d.MatrixImpl@649();
    // math_sqrt@15808
    if (normal.x != 0) {
      new h3d.VectorImpl@664(0, 0, 0).y = 1;
    } else {
      new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).x = 1;
    }
    m._11 = new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).x;
    m._12 = new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).y;
    m._13 = new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).z;
    m._14 = 0;
    m._21 = new h3d.VectorImpl@664(normal.y * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).z - normal.z * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).y, normal.z * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).x - normal.x * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).z, normal.x * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).y - normal.y * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).x).x;
    m._22 = new h3d.VectorImpl@664(normal.y * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).z - normal.z * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).y, normal.z * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).x - normal.x * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).z, normal.x * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).y - normal.y * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).x).y;
    m._23 = new h3d.VectorImpl@664(normal.y * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).z - normal.z * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).y, normal.z * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).x - normal.x * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).z, normal.x * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).y - normal.y * 1 / math_sqrt(0) * new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).y * normal.z * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).z * normal.y * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).z * normal.x * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).x * normal.z * 1 / math_sqrt(0), new h3d.VectorImpl@664(0, 0, 0).x * normal.y * 1 / math_sqrt(0) - new h3d.VectorImpl@664(0, 0, 0).y * normal.x * 1 / math_sqrt(0)).x).z;
    m._24 = 0;
    m._31 = normal.x * 1 / math_sqrt(0);
    m._32 = normal.y * 1 / math_sqrt(0);
    m._33 = normal.z * 1 / math_sqrt(0);
    m._34 = 0;
    m._41 = 0;
    m._42 = 0;
    m._43 = 0;
    m._44 = 1;
    // prependRotation@4165
    m.prependRotation(0, 0, rotation);
    // getEulerAngles@4187
    var a = m.getEulerAngles();
    // setRotation@3948
    obj.setRotation(a.x, a.y, a.z);
  }

  static function getUxType(kind: <none>): other {
    // get@532
    var inf = $Data.item.byId.get(kind);
    return inf.props.uxType;
  }

  static function applyEngineColors(obj: h3d.scene.Object, trailInfo: other) {
    if (trailInfo == null) {
      return;
    }
    var data = trailInfo.props.trailData;
    if (data == null) {
      return;
    }
    // alloc_array@333
    // <none>@334
    var fxs = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var getFxsRec = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = fxs;
    // closure capture
    <construct0>().1 = getFxsRec;
    // closure : <none>@25503
    if (getFxsRec.length <= 0) {
      // __expand@84
      getFxsRec.__expand(0);
    }
    getFxsRec.array[0] = (o: other, _: h3d.scene.Object) -> {
      var flareFx = reg1.cullingCollider(prefab.$ShipObject.FLARE_FX_NAME);
      if (flareFx != null) {
        // push@64
      }
      var engines = reg1.cullingCollider(prefab.$ShipObject.ENGINES_OBJ_NAME);
      if (engines != null) {
        while (engines.children.length > 0) {
          reg12++;
          if (engines.children.length <= 0) {
            var e = null;
          }
          e = engines.children.array[0];
          var engineFx = e.cullingCollider(prefab.$ShipObject.ENGINE_FX_NAME);
          if (engineFx != null) {
            // push@64
          }
        }
      }
      // closure : <none>@25504
      // findAll@3898
      var trails = reg1.findAll((c: h3d.scene.Object) -> {
        // check@14
        if (hrt.prefab.l3d.$TrailObj.check(c)) {
        }
        return null;
      }, null);
      while (trails.length > 0) {
        if (trails.length <= 0) {
          var t = null;
        }
        t = trails.array[0];
        0++;
        // push@64
      }
      while (reg1.children.length > 0) {
        reg12++;
        if (reg1.children.length <= 0) {
          o = null;
        }
        o = reg1.children.array[0];
        if (o.1.length <= 0) {
        }
        o.1.array[0](o);
      }
    };
    if (getFxsRec.length <= 0) {
    }
    getFxsRec.array[0](obj);
    while (data.length > 0) {
      reg16++;
      if (data.length <= 0) {
        var d = null;
      }
      d = data.array[0];
      while (fxs.length > 0) {
        if (fxs.length <= 0) {
          var fx = null;
        }
        fx = fxs.array[0];
        0++;
        if (d.gradient != null) {
          // textureFromCDB@21120
          while (fx.children(null, null).length > 0) {
            if (fx.children(null, null).length <= 0) {
            }
            0++;
            while (fx.children(null, null).array[0].passes.shaders != fx.children(null, null).array[0].passes.parentShaders) {
              // check@14
              if (hxsl.$DynamicShader.check(fx.children(null, null).array[0].passes.shaders.s)) {
              }
              if (null == null) {
                continue;
              }
              if (_Data.$Custo_props_trailData_shaderName_Impl_.NAMES.length <= d.shaderName) {
              }
              if (null.instanceName == _Data.$Custo_props_trailData_shaderName_Impl_.NAMES.array[d.shaderName]) {
                // setVariable@21659
                // setVariable@21659
              }
            }
          }
          break;
        }
        if (d.color != null) {
          while (fx.children(null, null).length > 0) {
            if (fx.children(null, null).length <= 0) {
            }
            0++;
            while (fx.children(null, null).array[0].passes.shaders != fx.children(null, null).array[0].passes.parentShaders) {
              // check@14
              if (hxsl.$DynamicShader.check(fx.children(null, null).array[0].passes.shaders.s)) {
              }
              if (null == null) {
                continue;
              }
              if (_Data.$Custo_props_trailData_shaderName_Impl_.NAMES.length <= d.shaderName) {
              }
              if (null.instanceName == _Data.$Custo_props_trailData_shaderName_Impl_.NAMES.array[d.shaderName]) {
                // check@14
                if (shaders.utils.$ColorSet.check(fx.children(null, null).array[0].passes.shaders.s)) {
                }
                if (null != null) {
                  null.color__.x = d.color >> 16 && 255 / 255;
                  null.color__.y = d.color >> 8 && 255 / 255;
                  null.color__.z = d.color && 255 / 255;
                }
              }
            }
          }
        }
      }
    }
  }

  static function isCustomizableMaterial(name: <none>, secondary: other): Bool {
    if (secondary == null) {
    }
    if (name == null) {
      return false;
    }
    var names = if (false) {
      $Const.EDITOR_SECONDARY_MATERIAL;
    } else {
      $Const.EDITOR_PRIMARY_MATERIAL;
    };
    while (names.length > 0) {
      if (names.length <= 0) {
        var n = null;
      }
      n = names.array[0];
      0++;
      // toLowerCase@1
      // toLowerCase@1
      // indexOf@5
      if (name.toLowerCase().indexOf(n.toLowerCase(), null) != -1) {
        return true;
      }
    }
    return false;
  }

  function batch(_: h3d.col.Bounds) {
    this.localBounds = localBounds;
    if (this.batcher != null) {
      if (this.batcher != null) {
        if (this.batcher.parent != null) {
          // removeChild@3915
          this.batcher.parent.removeChild(this.batcher);
        }
      }
    }
    if ($Main.PREFS.shipBatching) {
      this.batcher = new h3d.scene.Batcher@1190(this, $Game._inst.s3d.renderer, $Game._inst.shipLibrary, null);
      while ([missing expr].length > 0) {
        if ([missing expr].length <= 0) {
          var m = null;
        }
        m = [missing expr].array[0];
        0++;
        if (true) {
          var hmd = m.primitive;
        }
        hmd = null;
        if (hmd != null) {
          // getAbsPos@3919
          // getInvPos@3902
          // multiply@4170
          new h3d.MatrixImpl@649().multiply(m.getAbsPos(), this.batcher.getInvPos());
          this.batcher.name([missing expr], new h3d.MatrixImpl@649(), null, null);
          m.flags = m.flags || 4;
        }
      }
    }
  }

  function collectBatchableMesh(meshes: h3d.scene.Object, _: hl.types.ArrayObj) {
    if (o.flags && 2 != 0) {
      if (o.currentAnimation == null) {
        // isOfType@387
        if (!isOfType(o, h3d.scene.$Skin)) {
          // isOfType@387
          if (!isOfType(o, h3d.scene.$MeshBatch)) {
            // isOfType@387
            if (!isOfType(o, prefab.$NpcObject)) {
              // isOfType@387
            }
          }
        }
      }
    }
    if (isOfType(o, hrt.prefab.fx.$FXAnimation)) {
      return;
    }
    if (this.tools != null) {
      while (this.tools.length > 0) {
        if (this.tools.length <= 0) {
          var t = null;
        }
        t = this.tools.array[0];
        0++;
        if (o == t.obj) {
          return;
        }
      }
    }
    // check@14
    var m = if (h3d.scene.$Mesh.check(o)) {
      o;
    } else {
      null;
    };
    if (m != null) {
      // isOfType@387
      if (isOfType(m.primitive, h3d.prim.$HMDModel)) {
        // push@64
      }
    }
    while (o.children.length > 0) {
      if (o.children.length <= 0) {
        var c = null;
      }
      c = o.children.array[0];
      0++;
      // collectBatchableMesh@23364
      this.collectBatchableMesh(c, meshes);
    }
  }

  function sync(_: h3d.scene.RenderContext) {
    // sync@3931
    this.sync(ctx);
    if (this.batcher != null) {
      var bounds = new h3d.col.Bounds@672();
      bounds.xMin = this.localBounds.xMin;
      bounds.xMax = this.localBounds.xMax;
      bounds.yMin = this.localBounds.yMin;
      bounds.yMax = this.localBounds.yMax;
      bounds.zMin = this.localBounds.zMin;
      bounds.zMax = this.localBounds.zMax;
      // getAbsPos@3919
      // transform@4245
      bounds.transform(this.getAbsPos());
      // set_cullingCollider@3855
    }
  }

  function getLocalCollider(): h3d.col.Collider {
    // alloc_array@333
    // <none>@334
    var colliders = <none>(alloc_array([missing expr], 0));
    while (this.collideBoxes.length > 0) {
      if (this.collideBoxes.length <= 0) {
        var b = null;
      }
      b = this.collideBoxes.array[0];
      0++;
      // push@64
    }
    return new h3d.col.GroupCollider@15213(colliders);
  }

  function setDamage(_: Float) {
    if (d == this.damageCache) {
      return;
    }
    this.damageCache = d;
    while (this.damageShaders.length > 0) {
      if (this.damageShaders.length <= 0) {
        var sh = null;
      }
      sh = this.damageShaders.array[0];
      0++;
      // setVariable@21659
    }
    if (this.batcher != null) {
      if (this.batcher != null) {
        if (this.batcher.parent != null) {
          // removeChild@3915
          this.batcher.parent.removeChild(this.batcher);
        }
      }
      // batch@23363
      this.batch(this.localBounds);
    }
  }

  function setData(shared: st.dat.Ship, _: hrt.prefab.ContextShared) {
    this.data = data;
    this.modelPath = null;
    // removeChildren@3916
    this.removeChildren();
    if (this.data != null) {
      if (this.data.kind == null) {
      }
      // __add__@21
      // createObjectFromData@23371
      this.tools = createObjectFromData(this.data, "ShipObject_" + this.data.kind, shared).tools;
      this.lightParts = createObjectFromData(this.data, "ShipObject_" + this.data.kind, shared).lightParts;
      this.collideBoxes = createObjectFromData(this.data, "ShipObject_" + this.data.kind, shared).collideBoxes;
      this.collideBox = createObjectFromData(this.data, "ShipObject_" + this.data.kind, shared).collideBox;
      this.damageShaders = createObjectFromData(this.data, "ShipObject_" + this.data.kind, shared).damageShaders;
      this.cockpit = createObjectFromData(this.data, "ShipObject_" + this.data.kind, shared).cockpit;
      this.cockpitCameraAnchor = createObjectFromData(this.data, "ShipObject_" + this.data.kind, shared).cockpitCameraAnchor;
      // addChild@3909
      reg6.addChild(createObjectFromData(this.data, "ShipObject_" + this.data.kind, shared).obj);
    } else {
      if (this.modelPath != null) {
        // load@11797
        // toPrefab@11790
        if (shared == null) {
          // fromObject3D@14418
        } else {
          shared.current3d = new h3d.scene.Object@653(null);
          shared.current3d = shared.current3d;
        }
        // addChild@3909
        reg6.addChild(new h3d.scene.Object@653(null));
        // alloc_array@333
        // <none>@334
        this.tools = <none>(alloc_array([missing expr], 0));
        // alloc_array@333
        // <none>@334
        this.lightParts = <none>(alloc_array([missing expr], 0));
        // alloc_array@333
        // <none>@334
        this.collideBoxes = <none>(alloc_array([missing expr], 0));
        this.collideBox = null;
      }
    }
    while (this.tools.length > 0) {
      if (this.tools.length <= 0) {
      }
      0++;
      if (this.tools.array[0].obj.getObjectByName(prefab.$ShipObject.FLARE_FX_NAME) != null) {
        // closure : <none>@25519
        if (this.tools.array[0].obj.getObjectByName(prefab.$ShipObject.FLARE_FX_NAME).find((c: Dynamic) -> {
          // isOfType@387
          if (isOfType(c, hrt.prefab.fx.$FXAnimation)) {
            return c;
          }
          return null;
        }) != null) {
          // push@64
        }
      }
      if (this.tools.array[0].obj.cullingCollider(prefab.$ShipObject.ENGINES_OBJ_NAME) != null) {
        while (this.tools.array[0].obj.cullingCollider(prefab.$ShipObject.ENGINES_OBJ_NAME).children.length > 0) {
          reg40++;
          if (this.tools.array[0].obj.cullingCollider(prefab.$ShipObject.ENGINES_OBJ_NAME).children.length <= 0) {
          }
          if (this.tools.array[0].obj.cullingCollider(prefab.$ShipObject.ENGINES_OBJ_NAME).children.array[0].cullingCollider(prefab.$ShipObject.ENGINE_FX_NAME) != null) {
            // closure : <none>@25520
            if (this.tools.array[0].obj.cullingCollider(prefab.$ShipObject.ENGINES_OBJ_NAME).children.array[0].cullingCollider(prefab.$ShipObject.ENGINE_FX_NAME).find((c: Dynamic) -> {
              // isOfType@387
              if (isOfType(c, hrt.prefab.fx.$FXAnimation)) {
                return c;
              }
              return null;
            }) != null) {
              // push@64
            }
          }
        }
      }
      while (this.tools.array[0].obj.children.length > 0) {
        reg40++;
        if (this.tools.array[0].obj.children.length <= 0) {
        }
        // toLowerCase@1
        if (this.tools.array[0].obj.children.array[0].name.toLowerCase() == prefab.$ShipObject.TRAILS_OBJ_NAME) {
          // check@14
          if (hrt.prefab.l3d.$TrailObj.check(this.tools.array[0].obj.children.array[0])) {
          }
          // push@64
        }
      }
    }
  }

  function setModel(shared: <none>, _: hrt.prefab.ContextShared) {
    this.modelPath = modelPath;
    this.data = null;
    // removeChildren@3916
    this.removeChildren();
    if (this.data != null) {
      if (this.data.kind == null) {
      }
      // __add__@21
      // createObjectFromData@23371
      this.tools = createObjectFromData(this.data, "ShipObject_" + this.data.kind, shared).tools;
      this.lightParts = createObjectFromData(this.data, "ShipObject_" + this.data.kind, shared).lightParts;
      this.collideBoxes = createObjectFromData(this.data, "ShipObject_" + this.data.kind, shared).collideBoxes;
      this.collideBox = createObjectFromData(this.data, "ShipObject_" + this.data.kind, shared).collideBox;
      this.damageShaders = createObjectFromData(this.data, "ShipObject_" + this.data.kind, shared).damageShaders;
      this.cockpit = createObjectFromData(this.data, "ShipObject_" + this.data.kind, shared).cockpit;
      this.cockpitCameraAnchor = createObjectFromData(this.data, "ShipObject_" + this.data.kind, shared).cockpitCameraAnchor;
      // addChild@3909
      reg6.addChild(createObjectFromData(this.data, "ShipObject_" + this.data.kind, shared).obj);
    } else {
      if (this.modelPath != null) {
        // load@11797
        // toPrefab@11790
        if (shared == null) {
          // fromObject3D@14418
        } else {
          shared.current3d = new h3d.scene.Object@653(null);
          shared.current3d = shared.current3d;
        }
        // addChild@3909
        reg6.addChild(new h3d.scene.Object@653(null));
        // alloc_array@333
        // <none>@334
        this.tools = <none>(alloc_array([missing expr], 0));
        // alloc_array@333
        // <none>@334
        this.lightParts = <none>(alloc_array([missing expr], 0));
        // alloc_array@333
        // <none>@334
        this.collideBoxes = <none>(alloc_array([missing expr], 0));
        this.collideBox = null;
      }
    }
    while (this.tools.length > 0) {
      if (this.tools.length <= 0) {
      }
      0++;
      if (this.tools.array[0].obj.getObjectByName(prefab.$ShipObject.FLARE_FX_NAME) != null) {
        // closure : <none>@25521
        if (this.tools.array[0].obj.getObjectByName(prefab.$ShipObject.FLARE_FX_NAME).find((c: Dynamic) -> {
          // isOfType@387
          if (isOfType(c, hrt.prefab.fx.$FXAnimation)) {
            return c;
          }
          return null;
        }) != null) {
          // push@64
        }
      }
      if (this.tools.array[0].obj.cullingCollider(prefab.$ShipObject.ENGINES_OBJ_NAME) != null) {
        while (this.tools.array[0].obj.cullingCollider(prefab.$ShipObject.ENGINES_OBJ_NAME).children.length > 0) {
          reg40++;
          if (this.tools.array[0].obj.cullingCollider(prefab.$ShipObject.ENGINES_OBJ_NAME).children.length <= 0) {
          }
          if (this.tools.array[0].obj.cullingCollider(prefab.$ShipObject.ENGINES_OBJ_NAME).children.array[0].cullingCollider(prefab.$ShipObject.ENGINE_FX_NAME) != null) {
            // closure : <none>@25522
            if (this.tools.array[0].obj.cullingCollider(prefab.$ShipObject.ENGINES_OBJ_NAME).children.array[0].cullingCollider(prefab.$ShipObject.ENGINE_FX_NAME).find((c: Dynamic) -> {
              // isOfType@387
              if (isOfType(c, hrt.prefab.fx.$FXAnimation)) {
                return c;
              }
              return null;
            }) != null) {
              // push@64
            }
          }
        }
      }
      while (this.tools.array[0].obj.children.length > 0) {
        reg40++;
        if (this.tools.array[0].obj.children.length <= 0) {
        }
        // toLowerCase@1
        if (this.tools.array[0].obj.children.array[0].name.toLowerCase() == prefab.$ShipObject.TRAILS_OBJ_NAME) {
          // check@14
          if (hrt.prefab.l3d.$TrailObj.check(this.tools.array[0].obj.children.array[0])) {
          }
          // push@64
        }
      }
    }
  }

  function createObject(_: hrt.prefab.ContextShared) {
    if (this.data != null) {
      if (this.data.kind == null) {
      }
      // __add__@21
      // createObjectFromData@23371
      var d = createObjectFromData(this.data, "ShipObject_" + this.data.kind, shared);
      this.tools = d.tools;
      this.lightParts = d.lightParts;
      this.collideBoxes = d.collideBoxes;
      this.collideBox = d.collideBox;
      this.damageShaders = d.damageShaders;
      this.cockpit = d.cockpit;
      this.cockpitCameraAnchor = d.cockpitCameraAnchor;
      // addChild@3909
      reg2.addChild(d.obj);
    } else {
      if (this.modelPath != null) {
        // load@11797
        // toPrefab@11790
        var p = hxd.res.$Loader.currentInstance.load(this.modelPath).toPrefab().reloadedVersion();
        var o = new h3d.scene.Object@653(null);
        if (shared == null) {
          // fromObject3D@14418
        } else {
          var old3d = shared.current3d;
          shared.current3d = o;
          shared.current3d = old3d;
        }
        // addChild@3909
        reg2.addChild(o);
        // alloc_array@333
        // <none>@334
        this.tools = <none>(alloc_array([missing expr], 0));
        // alloc_array@333
        // <none>@334
        this.lightParts = <none>(alloc_array([missing expr], 0));
        // alloc_array@333
        // <none>@334
        this.collideBoxes = <none>(alloc_array([missing expr], 0));
        this.collideBox = null;
      }
    }
    while (this.tools.length > 0) {
      if (this.tools.length <= 0) {
        var t = null;
      }
      t = this.tools.array[0];
      0++;
      if (t.obj.getObjectByName(prefab.$ShipObject.FLARE_FX_NAME) != null) {
        // closure : <none>@25523
        if (t.obj.getObjectByName(prefab.$ShipObject.FLARE_FX_NAME).find((c: Dynamic) -> {
          // isOfType@387
          if (isOfType(c, hrt.prefab.fx.$FXAnimation)) {
            return c;
          }
          return null;
        }) != null) {
          // push@64
        }
      }
      var engines = t.obj.cullingCollider(prefab.$ShipObject.ENGINES_OBJ_NAME);
      if (engines != null) {
        while (engines.children.length > 0) {
          reg39++;
          if (engines.children.length <= 0) {
            var e = null;
          }
          e = engines.children.array[0];
          if (e.cullingCollider(prefab.$ShipObject.ENGINE_FX_NAME) != null) {
            // closure : <none>@25524
            if (e.cullingCollider(prefab.$ShipObject.ENGINE_FX_NAME).find((c: Dynamic) -> {
              // isOfType@387
              if (isOfType(c, hrt.prefab.fx.$FXAnimation)) {
                return c;
              }
              return null;
            }) != null) {
              // push@64
            }
          }
        }
      }
      while (t.obj.children.length > 0) {
        reg39++;
        if (t.obj.children.length <= 0) {
          var c = null;
        }
        c = t.obj.children.array[0];
        // toLowerCase@1
        if (c.name.toLowerCase() == prefab.$ShipObject.TRAILS_OBJ_NAME) {
          // check@14
          if (hrt.prefab.l3d.$TrailObj.check(c)) {
            t = c;
          }
          t = null;
          // push@64
        }
      }
    }
  }
}

class prefab.Ship extends hrt.prefab.Object3D {
  var kind: <none>;
  var thrust: Float;
  var damage: Float;
  var obj: prefab.ShipObject;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$Ship.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 20)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "kind", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "thrust", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "damage", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 20)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 20)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 20)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[11] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[12] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 20)[13] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 20)[14] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 20)[15] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 20)[16] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 20)[17] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 20)[18] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 20)[19] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$Ship.serializablePropsFields = <none>(alloc_array([missing expr], 20));
    }
    return prefab.$Ship.serializablePropsFields;
  }

  static function __constructor__(parent: prefab.Ship, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  function retrieveBlueprint(_: <none>): st.dat.Ship {
    // get@532
    var inf = $Data.shipModel.byId.get(kind);
    if (inf != null) {
    }
    if (null == null) {
      return null;
    }
    // decode@17822
    // run@23384
    // shipUnserialize@10807
    return shipUnserialize(run(decode(inf.props.blueprint, null), null));
  }

  function retrieveModelPath(_: <none>): <none> {
    // get@532
    var inf = $Data.shipModel.byId.get(kind);
    if (inf != null) {
      return inf.props.model;
    }
    return null;
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    initCDBData();
    // retrieveBlueprint@38707
    var data = this.retrieveBlueprint(this.kind);
    // patch@10767
    data.patch();
    // retrieveModelPath@38708
    var path = this.retrieveModelPath(this.kind);
    this.obj = new prefab.ShipObject@15186(data, path, this.shared, parent);
    return new prefab.ShipObject@15186(data, path, this.shared, parent);
  }

  function updateInstance(_: <none>) {
    // updateInstance@4864
    this.updateInstance(propName);
    initCDBData();
    if (this.obj == null) {
      return;
    }
    if (propName == "kind") {
      // retrieveBlueprint@38707
      var data = this.retrieveBlueprint(this.kind);
      // retrieveModelPath@38708
      var path = this.retrieveModelPath(this.kind);
      if (data != null) {
        // setData@23368
        this.obj.setData(data, this.shared);
      } else {
        if (path != null) {
          // setModel@23369
          this.obj.setModel(path, this.shared);
        }
      }
    }
    if (this.thrust == 0) {
      while (this.obj.thrustersFX.length > 0) {
        if (this.obj.thrustersFX.length <= 0) {
          var fx = null;
        }
        fx = this.obj.thrustersFX.array[0];
        0++;
        if (fx != null) {
          if (fx.parent != null) {
            // removeChild@3915
            fx.parent.removeChild(fx);
          }
        }
      }
      // alloc_array@333
      // <none>@334
      this.obj.thrustersFX = <none>(alloc_array([missing expr], 0));
    } else {
      while (this.obj.thrustersFX.length > 0) {
        if (this.obj.thrustersFX.length <= 0) {
          fx = null;
        }
        fx = this.obj.thrustersFX.array[0];
        0++;
        // setParameter@6381
        fx.setParameter("thrust", this.thrust);
      }
    }
    // setDamage@23367
    this.obj.setDamage(this.damage);
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@4875
    reg2.edit2(ctx);
    // closure : <none>@38717
    var onChange = reg2.<none>;
    var modelSelect = null;
    var element = new hide.kit.Category@16470(ctx.root, null, "Ship");
    var __parent = element;
    // alloc_array@333
    // <none>@334
    while ($Data.shipModel.all.length > 0) {
      reg20++;
      if ($Data.shipModel.all.length <= 0) {
        var m = null;
      }
      m = $Data.shipModel.all.array[0];
      if (m.id == null) {
      }
      // __add__@21
      // push@64
    }
    modelSelect = new hide.kit.Select@16446(__parent, "modelSelect", $Data.shipModel.all);
    modelSelect.onValueChange = onChange;
    // set_label@24711
    if (modelSelect.entries == null) {
      // alloc_array@333
      alloc_array([missing expr], 40)[0] = {label: "Editor Template", value: "EditorTemplate"};
      alloc_array([missing expr], 40)[1] = {label: "Start Ship", value: "StartShip"};
      alloc_array([missing expr], 40)[2] = {label: "Start Ship _Post Tuto", value: "StartShip_PostTuto"};
      alloc_array([missing expr], 40)[3] = {label: "Start Ship Shield", value: "StartShipShield"};
      alloc_array([missing expr], 40)[4] = {label: "Start Ship Radiator", value: "StartShipRadiator"};
      alloc_array([missing expr], 40)[5] = {label: "Start Ship Damona", value: "StartShipDamona"};
      alloc_array([missing expr], 40)[6] = {label: "Target Practice", value: "TargetPractice"};
      alloc_array([missing expr], 40)[7] = {label: "Target Practice _Headless", value: "TargetPractice_Headless"};
      alloc_array([missing expr], 40)[8] = {label: "Test Ship", value: "TestShip"};
      alloc_array([missing expr], 40)[9] = {label: "Miner", value: "Miner"};
      alloc_array([missing expr], 40)[10] = {label: "Pirate 01", value: "Pirate01"};
      alloc_array([missing expr], 40)[11] = {label: "Pirate _Mosquito _Laser", value: "Pirate_Mosquito_Laser"};
      alloc_array([missing expr], 40)[12] = {label: "Pirate _Mosquito _Gun", value: "Pirate_Mosquito_Gun"};
      alloc_array([missing expr], 40)[13] = {label: "Pirate _Mosquito _Missile", value: "Pirate_Mosquito_Missile"};
      alloc_array([missing expr], 40)[14] = {label: "Test Wreck Full", value: "TestWreckFull"};
      alloc_array([missing expr], 40)[15] = {label: "Test Wreck 1", value: "TestWreck1"};
      alloc_array([missing expr], 40)[16] = {label: "Test Wreck 2", value: "TestWreck2"};
      alloc_array([missing expr], 40)[17] = {label: "Test Wreck 3", value: "TestWreck3"};
      alloc_array([missing expr], 40)[18] = {label: "PEBlue Ship", value: "PEBlueShip"};
      alloc_array([missing expr], 40)[19] = {label: "Big Miner", value: "BigMiner"};
      alloc_array([missing expr], 40)[20] = {label: "Start Ship _Broken", value: "StartShip_Broken"};
      alloc_array([missing expr], 40)[21] = {label: "Luo Ri _Medium", value: "LuoRi_Medium"};
      alloc_array([missing expr], 40)[22] = {label: "Luo Ri _Big", value: "LuoRi_Big"};
      alloc_array([missing expr], 40)[23] = {label: "Luo Ri _Small", value: "LuoRi_Small"};
      alloc_array([missing expr], 40)[24] = {label: "Aegir _Big", value: "Aegir_Big"};
      alloc_array([missing expr], 40)[25] = {label: "Aegir _Medium", value: "Aegir_Medium"};
      alloc_array([missing expr], 40)[26] = {label: "Aegir _Small", value: "Aegir_Small"};
      alloc_array([missing expr], 40)[27] = {label: "Damona _Small", value: "Damona_Small"};
      alloc_array([missing expr], 40)[28] = {label: "Damona _Medium", value: "Damona_Medium"};
      alloc_array([missing expr], 40)[29] = {label: "MK_Medium", value: "MK_Medium"};
      alloc_array([missing expr], 40)[30] = {label: "Small _A", value: "Small_A"};
      alloc_array([missing expr], 40)[31] = {label: "Small _B", value: "Small_B"};
      alloc_array([missing expr], 40)[32] = {label: "Small _C", value: "Small_C"};
      alloc_array([missing expr], 40)[33] = {label: "Medium _A", value: "Medium_A"};
      alloc_array([missing expr], 40)[34] = {label: "Medium _B", value: "Medium_B"};
      alloc_array([missing expr], 40)[35] = {label: "Engine _Fiesta", value: "Engine_Fiesta"};
      alloc_array([missing expr], 40)[36] = {label: "Mako _QA", value: "Mako_QA"};
      alloc_array([missing expr], 40)[37] = {label: "Scrappy _Snake", value: "Scrappy_Snake"};
      alloc_array([missing expr], 40)[38] = {label: "Scrappy _Samurai", value: "Scrappy_Samurai"};
      alloc_array([missing expr], 40)[39] = {label: "Scrappy _Trandscendance", value: "Scrappy_Trandscendance"};
      // <none>@334
      // setEntries@24759
      modelSelect.setEntries(<none>(alloc_array([missing expr], 40)));
    }
    modelSelect.fieldName = "kind";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = modelSelect;
    // closure : <none>@38718
    modelSelect.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.kind = temp.1.get_value();
    };
    // closure : <none>@38719
    modelSelect.getFieldValue = this.<none>;
    element = new hide.kit.Range@16892(__parent, "thrust", 0, 1);
    element = new hide.kit.Range@16892("Thrust");
    element.fieldName = "thrust";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38720
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.thrust = temp.1.get_value();
    };
    // closure : <none>@38721
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(__parent, "damage", 0, 1);
    element = new hide.kit.Range@16892("Damage");
    element.fieldName = "damage";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38722
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.damage = temp.1.get_value();
    };
    // closure : <none>@38723
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    var _ = true;
  }

  function make(_: hrt.prefab.ContextShared): hrt.prefab.Prefab {
    if (this.shared == sh) {
      sh = null;
    }
    if (sh == null) {
    }
    if (!this.shared.isInstance) {
      // makeClone@4768
      return this.makeClone(sh);
    }
    // shouldBeInstanciated@4808
    if (!this.shouldBeInstanciated()) {
      return this;
    }
    if (this.shared.root3d == null) {
      this.shared.current3d = new h3d.scene.Object@653(null);
      this.shared.root3d = new h3d.scene.Object@653(null);
    }
    // __makeInternal@4861
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@4878
    this.copyFromDynamic(obj);
    this.kind = obj["kind"];
    if (obj["thrust"] != null) {
    }
    this.thrust = 0;
    if (obj["damage"] != null) {
    }
    this.damage = 0;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.kind = obj.kind;
    this.thrust = obj.thrust;
    this.damage = obj.damage;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.kind != null) {
      obj["kind"] = this.kind;
    }
    if (this.thrust != 0) {
      obj["thrust"] = this.thrust;
    }
    if (this.damage != 0) {
      obj["damage"] = this.damage;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
  }
}

static function <none>(o: hl.types.ArrayObj, ignore: h3d.scene.Object, _: Bool) {
  // isOfType@387
  if (isOfType(ignore, hrt.prefab.fx.$FXAnimation)) {
    ignore = true;
  }
  if (ignore) {
    ignore.flags = ignore.flags || 512;
    ignore.flags = ignore.flags || 1024;
  }
  while (ignore.children.length > 0) {
    reg9++;
    if (ignore.children.length <= 0) {
      o = null;
    }
    o = ignore.children.array[0];
    if (o.length <= 0) {
    }
    o.array[0](o, ignore);
  }
}

static function <none>(o: hl.types.ArrayObj, _: h3d.scene.Object) {
  if (reg1.name != "editor") {
  }
  if (reg1.name == ent.ux.$WeaponModel.WEAPON_DEF_NAME) {
    if (reg1 != null) {
      if (reg1.parent != null) {
        // removeChild@3915
        reg1.parent.removeChild(reg1);
      }
    }
    return;
  }
  var count = reg1.children.length;
  while (count > 0) {
    var i = 0;
    i++;
    if (o.length <= 0) {
    }
    if (reg1.children.length <= reg11 - 1 - i) {
    }
    o.array[0](reg1.children.array[reg11 - 1 - i]);
  }
}

static function <none>(a: st.dat.Decal, b: st.dat.Decal): Int {
  if (b.layerIndex > a.layerIndex) {
    return -1;
  }
  return 1;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(name: <none>): h3d.mat.Texture {
  // load@11797
  // toTexture@11785
  return hxd.res.$Loader.currentInstance.load(name).toTexture();
}

static function <none>(c: h3d.scene.Object): hrt.prefab.l3d.TrailObj {
  // check@14
  if (hrt.prefab.l3d.$TrailObj.check(c)) {
  }
  return null;
}

static function <none>(o: other, _: h3d.scene.Object) {
  var flareFx = reg1.cullingCollider(prefab.$ShipObject.FLARE_FX_NAME);
  if (flareFx != null) {
    // push@64
  }
  var engines = reg1.cullingCollider(prefab.$ShipObject.ENGINES_OBJ_NAME);
  if (engines != null) {
    while (engines.children.length > 0) {
      reg12++;
      if (engines.children.length <= 0) {
        var e = null;
      }
      e = engines.children.array[0];
      var engineFx = e.cullingCollider(prefab.$ShipObject.ENGINE_FX_NAME);
      if (engineFx != null) {
        // push@64
      }
    }
  }
  // closure : <none>@25504
  // findAll@3898
  var trails = reg1.findAll((c: h3d.scene.Object) -> {
    // check@14
    if (hrt.prefab.l3d.$TrailObj.check(c)) {
    }
    return null;
  }, null);
  while (trails.length > 0) {
    if (trails.length <= 0) {
      var t = null;
    }
    t = trails.array[0];
    0++;
    // push@64
  }
  while (reg1.children.length > 0) {
    reg12++;
    if (reg1.children.length <= 0) {
      o = null;
    }
    o = reg1.children.array[0];
    if (o.1.length <= 0) {
    }
    o.1.array[0](o);
  }
}

static function <none>(c: Dynamic): Dynamic {
  // isOfType@387
  if (isOfType(c, hrt.prefab.fx.$FXAnimation)) {
    return c;
  }
  return null;
}

static function <none>(c: Dynamic): Dynamic {
  // isOfType@387
  if (isOfType(c, hrt.prefab.fx.$FXAnimation)) {
    return c;
  }
  return null;
}

static function <none>(c: Dynamic): Dynamic {
  // isOfType@387
  if (isOfType(c, hrt.prefab.fx.$FXAnimation)) {
    return c;
  }
  return null;
}

static function <none>(c: Dynamic): Dynamic {
  // isOfType@387
  if (isOfType(c, hrt.prefab.fx.$FXAnimation)) {
    return c;
  }
  return null;
}

static function <none>(c: Dynamic): Dynamic {
  // isOfType@387
  if (isOfType(c, hrt.prefab.fx.$FXAnimation)) {
    return c;
  }
  return null;
}

static function <none>(c: Dynamic): Dynamic {
  // isOfType@387
  if (isOfType(c, hrt.prefab.fx.$FXAnimation)) {
    return c;
  }
  return null;
}

static function <none>(c: Dynamic): Dynamic {
  // isOfType@387
  if (isOfType(c, hrt.prefab.fx.$FXAnimation)) {
    return c;
  }
  return null;
}

static function <none>(c: Dynamic): Dynamic {
  // isOfType@387
  if (isOfType(c, hrt.prefab.fx.$FXAnimation)) {
    return c;
  }
  return null;
}

static function <none>(tmpChanges: prefab.Ship, _: Bool) {
  // retrieveBlueprint@38707
  var data = tmpChanges.retrieveBlueprint(tmpChanges.kind);
  // retrieveModelPath@38708
  var path = tmpChanges.retrieveModelPath(tmpChanges.kind);
  if (data == null) {
    if (path == null) {
      if (tmpChanges.obj != null) {
        // removeChildren@3916
        tmpChanges.obj.removeChildren();
      }
      return;
    }
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.kind = temp.1.get_value();
}

static function <none>(_: prefab.Ship): <none> {
  return reg0.kind;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.thrust = temp.1.get_value();
}

static function <none>(_: prefab.Ship): Float {
  return reg0.thrust;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.damage = temp.1.get_value();
}

static function <none>(_: prefab.Ship): Float {
  return reg0.damage;
}

static function <none>(): haxe.ds.StringMap {
  // set@533
  new haxe.ds.StringMap@137().set("Metal_Brushed", true);
  // set@533
  new haxe.ds.StringMap@137().set("Panel_Principal", true);
  return new haxe.ds.StringMap@137();
}

