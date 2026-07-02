// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.planet.props.$PlanetProps extends hl.Class {
  var tmpMatInstance: h3d.MatrixImpl;
  var TRS_INDIRECTION_FMT: hxd.BufferFormat;

  dynamic function make(): prefab.planet.props.PlanetProps {
    var planetObject = s.planetObject;
    if (s.prefab.liquid) {
      // hasWater@7398
      if (!planetObject.hasWater()) {
        // thrown@23
        throw thrown("Liquid props has been requested on a planet with no water")
      }
    }
    var flags = 0;
    flags = flags || 1;
    var batcher = new prefab.planet.props.PlanetProps@7304(planetObject, $Game._inst.s3d.renderer, flags, s);
    var groups = s.groups;
    var rand = new hxd.Rand@940(0);
    var jitterIntensity = 0.5 / flags;
    rand = new hxd.Rand@940(0);
    var meshToInstance = new haxe.ds.ObjectMap@347();
    while (flags > 0) {
      var i = 0;
      i++;
      while (reg23 > 0) {
        var j = 0;
        j++;
        var x = i / reg26;
        var y = j / reg26;
        var jitterRandomX = rand.seed << 16 + rand.seed2 && 1073741823 % 10007 / 10007 * 2 - 1;
        var jitterRandomY = rand.seed << 16 + rand.seed2 && 1073741823 % 10007 / 10007 * 2 - 1;
        x = x + jitterRandomX * jitterIntensity;
        y = y + jitterRandomY * jitterIntensity;
        var rndIdx = rand.seed << 16 + rand.seed2 && 1073741823 % groups.length;
        if (groups.length <= rndIdx) {
          var group = null;
        }
        group = groups.array[rndIdx];
        while (group.length > 0) {
          if (group.length <= 0) {
            var mesh = null;
          }
          mesh = group.array[0];
          0++;
          var instance = group.array[0];
          if (instance == null) {
            batcher = new prefab.planet.props.PlanetProps@7304(mesh.mesh, null);
            instance = [missing expr];
            // set@2567
            meshToInstance.set(mesh.mesh, instance);
          }
          // emitInstance@39968
          emitInstance(batcher, instance, prefab.planet.props.$PlanetProps.tmpMatInstance, mesh.meshIndex, null);
        }
      }
    }
    return batcher;
  }

  dynamic function __constructor__(renderer: h3d.scene.Object, flags: h3d.scene.Renderer, s: other, _: prefab.planet.props.PropsSpawnerObject) {
    this.requestPlacement = false;
    this.instanceCount = 0;
    // __constructor__@5987
    __constructor__(this, parent, renderer, $Game._inst.planetPropsLibrary, flags);
    this.spawner = s;
    if (this.spawner.placementShader == null) {
    } else {
      if (this.spawner.placementShader. == null) {
        this.spawner.placementShader. = this.spawner.placementShader;
      }
    }
    this.syncShader = this.spawner.placementShader;
    // get_maxDistance@7439
    this.shadowMaxDistance = this.spawner.get_maxDistance();
  }
}

class prefab.planet.props.PlanetProps extends h3d.scene.Batcher {
  var spawner: prefab.planet.props.PropsSpawnerObject;
  var instanceCount: Int;
  var requestPlacement: Bool;
  static var tmpMatInstance: h3d.MatrixImpl;
  static var TRS_INDIRECTION_FMT: hxd.BufferFormat;

  static function make(s: prefab.planet.props.PropsSpawnerObject): prefab.planet.props.PlanetProps {
    var planetObject = s.planetObject;
    if (s.prefab.liquid) {
      // hasWater@7398
      if (!planetObject.hasWater()) {
        // thrown@23
        throw thrown("Liquid props has been requested on a planet with no water")
      }
    }
    var flags = 0;
    flags = flags || 1;
    var batcher = new prefab.planet.props.PlanetProps@7304(planetObject, $Game._inst.s3d.renderer, flags, s);
    var groups = s.groups;
    var rand = new hxd.Rand@940(0);
    var jitterIntensity = 0.5 / flags;
    rand = new hxd.Rand@940(0);
    var meshToInstance = new haxe.ds.ObjectMap@347();
    while (flags > 0) {
      var i = 0;
      i++;
      while (reg23 > 0) {
        var j = 0;
        j++;
        var x = i / reg26;
        var y = j / reg26;
        var jitterRandomX = rand.seed << 16 + rand.seed2 && 1073741823 % 10007 / 10007 * 2 - 1;
        var jitterRandomY = rand.seed << 16 + rand.seed2 && 1073741823 % 10007 / 10007 * 2 - 1;
        x = x + jitterRandomX * jitterIntensity;
        y = y + jitterRandomY * jitterIntensity;
        var rndIdx = rand.seed << 16 + rand.seed2 && 1073741823 % groups.length;
        if (groups.length <= rndIdx) {
          var group = null;
        }
        group = groups.array[rndIdx];
        while (group.length > 0) {
          if (group.length <= 0) {
            var mesh = null;
          }
          mesh = group.array[0];
          0++;
          var instance = group.array[0];
          if (instance == null) {
            batcher = new prefab.planet.props.PlanetProps@7304(mesh.mesh, null);
            instance = [missing expr];
            // set@2567
            meshToInstance.set(mesh.mesh, instance);
          }
          // emitInstance@39968
          emitInstance(batcher, instance, prefab.planet.props.$PlanetProps.tmpMatInstance, mesh.meshIndex, null);
        }
      }
    }
    return batcher;
  }

  static function __constructor__(parent: prefab.planet.props.PlanetProps, renderer: h3d.scene.Object, flags: h3d.scene.Renderer, s: other, _: prefab.planet.props.PropsSpawnerObject) {
    this.requestPlacement = false;
    this.instanceCount = 0;
    // __constructor__@5987
    __constructor__(this, parent, renderer, $Game._inst.planetPropsLibrary, flags);
    this.spawner = s;
    if (this.spawner.placementShader == null) {
    } else {
      if (this.spawner.placementShader. == null) {
        this.spawner.placementShader. = this.spawner.placementShader;
      }
    }
    this.syncShader = this.spawner.placementShader;
    // get_maxDistance@7439
    this.shadowMaxDistance = this.spawner.get_maxDistance();
  }

  function emitInstance(worldPosition: h3d.scene.ObjectInstance, syncID: h3d.MatrixImpl, groupID: other, _: other) {
    syncID = if (syncID == null) {
      0;
    } else {
      syncID;
    };
    groupID = if (groupID == null) {
      0;
    } else {
      groupID;
    };
    while (instance.meshes.length > 0) {
      if (instance.meshes.length <= 0) {
        var mesh = null;
      }
      mesh = instance.meshes.array[0];
      0++;
      if (this.batches.length <= mesh.batchID) {
        var batch = null;
      }
      batch = this.batches.array[mesh.batchID];
      // multiply3x4@4168
      this.tmpMat.multiply3x4(mesh.relPos, worldPosition);
      this.tmpMat._14 = worldPosition._14;
      this.tmpMat._24 = worldPosition._24;
      this.tmpMat._34 = worldPosition._34;
      this.tmpMat._44 = worldPosition._44;
      // emitMesh@5867
      emitMesh(batch, mesh, this.tmpMat, syncID, groupID);
    }
  }

  function emit(_: h3d.scene.RenderContext) {
    // get_maxDistance@7439
    // getLevel@7445
    // getClosestFaces@7408
    var faces = this.spawner.planetObject.getClosestFaces(this.spawner.getLevel(), ctx);
    if (faces == null) {
      return;
    }
    this.requestPlacement = true;
    var sp = this.spawner.prefab;
    var loopDuration = 5;
    var stepRange = if (sp.debugLoop) {
      ctx.time / loopDuration % 1;
    } else {
      1;
    };
    stepRange = stepRange * sp.simulationRange / sp.steps;
    var placementShader = this.spawner.placementShader;
    placementShader.stepRange__ = stepRange;
    if (placementShader.closestFacesMatrix__.length <= 0) {
    }
    if (faces.length <= 0) {
    }
    // load@4183
    placementShader.closestFacesMatrix__.array[0].load(faces.array[0].matrix);
    if (placementShader.closestFacesMatrix__.length <= 1) {
    }
    if (faces.length <= 1) {
    }
    // load@4183
    placementShader.closestFacesMatrix__.array[1].load(faces.array[1].matrix);
    if (placementShader.closestFacesMatrix__.length <= 2) {
    }
    if (faces.length <= 2) {
    }
    // load@4183
    placementShader.closestFacesMatrix__.array[2].load(faces.array[2].matrix);
    if (placementShader.closestFacesMatrix__.length <= 3) {
    }
    if (faces.length <= 3) {
    }
    // load@4183
    placementShader.closestFacesMatrix__.array[3].load(faces.array[3].matrix);
    if (faces.length <= 0) {
    }
    placementShader.faceScale__ = faces.array[0].primitiveScale;
    placementShader.instanceCount__ = this.instanceCount;
    placementShader.mask__ = this.spawner.planetObject.propsMask;
    placementShader.maskViewProj__ = this.spawner.planetObject.propsMaskMatrix;
    // emit@5839
    this.emit(ctx);
  }

  function dispatchPropsPlacement(_: h3d.scene.RenderContext) {
    if (this.requestPlacement) {
      // syncGPU@5837
      this.syncGPU(ctx);
      // emitGPU@5838
      this.emitGPU(ctx);
      this.requestPlacement = false;
    }
  }
}

