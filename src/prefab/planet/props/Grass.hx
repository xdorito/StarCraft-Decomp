// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.planet.props.$Grass extends hl.Class {
  var tmpMatCluster: h3d.MatrixImpl;
  var tmpMatInstance: h3d.MatrixImpl;

  dynamic function __constructor__(renderer: h3d.scene.Object, flags: h3d.scene.Renderer, s: other, _: prefab.planet.props.PropsSpawnerObject) {
    this.requestPlacement = false;
    this.grasshueVarShader = new prefab.planet.PlanetGrassHueVarShader@7301();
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

  dynamic function make(): prefab.planet.props.Grass {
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
    var batcher = new prefab.planet.props.Grass@7300(planetObject, $Game._inst.s3d.renderer, flags, s);
    var groups = s.groups;
    var sp = s.prefab;
    var groupsWeights = s.groupsWeights;
    var rand = new hxd.Rand@940(0);
    var jitterIntensity = 0.5 / flags;
    var meshToInstance = new haxe.ds.ObjectMap@347();
    while (flags > 0) {
      var i = 0;
      i++;
      while (reg24 > 0) {
        var j = 0;
        j++;
        var x = i / reg27;
        var y = j / reg27;
        var jitterRandomX = rand.seed << 16 + rand.seed2 && 1073741823 % 10007 / 10007 * 2 - 1;
        var jitterRandomY = rand.seed << 16 + rand.seed2 && 1073741823 % 10007 / 10007 * 2 - 1;
        x = x + jitterRandomX * jitterIntensity;
        y = y + jitterRandomY * jitterIntensity;
        var clusterCount = sp.clusterMin + rand.seed << 16 + rand.seed2 && 1073741823 % sp.clusterMax - sp.clusterMin - 1;
        if (0 > clusterCount) {
          clusterCount = 0;
        }
        if (groupsWeights.length <= 0) {
        }
        while (groupsWeights.length - 1 > 0) {
          0++;
          if (groupsWeights.length <= 0) {
          }
        }
        if (groups.length <= 0) {
        }
        if (groups.array[0].length <= rand.seed << 16 + rand.seed2 && 1073741823 % groups.array[0].length) {
        }
        if (groups.array[0].array[rand.seed << 16 + rand.seed2 && 1073741823 % groups.array[0].length] == null) {
          while (groups.array[0].array[rand.seed << 16 + rand.seed2 && 1073741823 % groups.array[0].length].mesh.name().length > 0) {
            if (groups.array[0].array[rand.seed << 16 + rand.seed2 && 1073741823 % groups.array[0].length].mesh.name().length <= 0) {
            }
            0++;
          }
          batcher = new prefab.planet.props.Grass@7300(groups.array[0].array[rand.seed << 16 + rand.seed2 && 1073741823 % groups.array[0].length].mesh, null);
          // set@2567
          meshToInstance.set(groups.array[0].array[rand.seed << 16 + rand.seed2 && 1073741823 % groups.array[0].length].mesh, reg51);
          while (groups.array[0].array[rand.seed << 16 + rand.seed2 && 1073741823 % groups.array[0].length].mesh.name().length > 0) {
            if (groups.array[0].array[rand.seed << 16 + rand.seed2 && 1073741823 % groups.array[0].length].mesh.name().length <= 0) {
            }
            0++;
            // removeShader@3476
          }
        }
        // emitInstance@39964
        emitInstance(batcher, [missing expr], prefab.planet.props.$Grass.tmpMatCluster, null, null);
        var c = 0;
        while (clusterCount > c) {
          c++;
          // load@4183
          prefab.planet.props.$Grass.tmpMatInstance.load(prefab.planet.props.$Grass.tmpMatCluster);
          rand.seed = 36969 * rand.seed && 65535 + rand.seed >> 16;
          rand.seed2 = 18000 * rand.seed2 && 65535 + rand.seed2 >> 16;
          var angle = rand.seed << 16 + rand.seed2 && 1073741823 % 10007 / 10007 * 2 * 3.141592653589793;
          rand.seed = 36969 * rand.seed && 65535 + rand.seed >> 16;
          rand.seed2 = 18000 * rand.seed2 && 65535 + rand.seed2 >> 16;
          var radius = rand.seed << 16 + rand.seed2 && 1073741823 % 10007 / 10007;
          // math_sqrt@15808
          radius = math_sqrt(radius);
          radius = radius * sp.clusterSize / flags;
          // math_cos@16700
          prefab.planet.props.$Grass.tmpMatInstance._14 = prefab.planet.props.$Grass.tmpMatInstance._14 + math_cos(angle) * radius;
          // math_sin@16701
          prefab.planet.props.$Grass.tmpMatInstance._24 = prefab.planet.props.$Grass.tmpMatInstance._24 + math_sin(angle) * radius;
          rand.seed = 36969 * rand.seed && 65535 + rand.seed >> 16;
          rand.seed2 = 18000 * rand.seed2 && 65535 + rand.seed2 >> 16;
          if (groupsWeights.length <= 0) {
          }
          while (groupsWeights.length - 1 > 0) {
            0++;
            if (groupsWeights.length <= 0) {
            }
          }
          if (groups.length <= 0) {
          }
          rand.seed = 36969 * rand.seed && 65535 + rand.seed >> 16;
          rand.seed2 = 18000 * rand.seed2 && 65535 + rand.seed2 >> 16;
          if (groups.array[0].length <= rand.seed << 16 + rand.seed2 && 1073741823 % groups.array[0].length) {
          }
          // get@2568
          if (meshToInstance.get(groups.array[0].array[rand.seed << 16 + rand.seed2 && 1073741823 % groups.array[0].length].mesh) == null) {
            // updateShader@7359
            s.planetObject.updateShader(batcher.grasshueVarShader);
            while (groups.array[0].array[rand.seed << 16 + rand.seed2 && 1073741823 % groups.array[0].length].mesh.name().length > 0) {
              if (groups.array[0].array[rand.seed << 16 + rand.seed2 && 1073741823 % groups.array[0].length].mesh.name().length <= 0) {
              }
              0++;
              // addSelfShader@3473
            }
            // addInstance@5833
            // set@2567
            meshToInstance.set(groups.array[0].array[rand.seed << 16 + rand.seed2 && 1073741823 % groups.array[0].length].mesh, reg51);
            while (groups.array[0].array[rand.seed << 16 + rand.seed2 && 1073741823 % groups.array[0].length].mesh.name().length > 0) {
              if (groups.array[0].array[rand.seed << 16 + rand.seed2 && 1073741823 % groups.array[0].length].mesh.name().length <= 0) {
              }
              0++;
              // removeShader@3476
            }
          }
          // emitInstance@39964
          emitInstance(batcher, batcher.addInstance(groups.array[0].array[rand.seed << 16 + rand.seed2 && 1073741823 % groups.array[0].length].mesh, null), prefab.planet.props.$Grass.tmpMatInstance, null, null);
        }
      }
    }
    return batcher;
  }
}

class prefab.planet.props.Grass extends h3d.scene.Batcher {
  var spawner: prefab.planet.props.PropsSpawnerObject;
  var grasshueVarShader: prefab.planet.PlanetGrassHueVarShader;
  var requestPlacement: Bool;
  static var tmpMatCluster: h3d.MatrixImpl;
  static var tmpMatInstance: h3d.MatrixImpl;

  static function __constructor__(parent: prefab.planet.props.Grass, renderer: h3d.scene.Object, flags: h3d.scene.Renderer, s: other, _: prefab.planet.props.PropsSpawnerObject) {
    this.requestPlacement = false;
    this.grasshueVarShader = new prefab.planet.PlanetGrassHueVarShader@7301();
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

  static function make(s: prefab.planet.props.PropsSpawnerObject): prefab.planet.props.Grass {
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
    var batcher = new prefab.planet.props.Grass@7300(planetObject, $Game._inst.s3d.renderer, flags, s);
    var groups = s.groups;
    var sp = s.prefab;
    var groupsWeights = s.groupsWeights;
    var rand = new hxd.Rand@940(0);
    var jitterIntensity = 0.5 / flags;
    var meshToInstance = new haxe.ds.ObjectMap@347();
    while (flags > 0) {
      var i = 0;
      i++;
      while (reg24 > 0) {
        var j = 0;
        j++;
        var x = i / reg27;
        var y = j / reg27;
        var jitterRandomX = rand.seed << 16 + rand.seed2 && 1073741823 % 10007 / 10007 * 2 - 1;
        var jitterRandomY = rand.seed << 16 + rand.seed2 && 1073741823 % 10007 / 10007 * 2 - 1;
        x = x + jitterRandomX * jitterIntensity;
        y = y + jitterRandomY * jitterIntensity;
        var clusterCount = sp.clusterMin + rand.seed << 16 + rand.seed2 && 1073741823 % sp.clusterMax - sp.clusterMin - 1;
        if (0 > clusterCount) {
          clusterCount = 0;
        }
        if (groupsWeights.length <= 0) {
        }
        while (groupsWeights.length - 1 > 0) {
          0++;
          if (groupsWeights.length <= 0) {
          }
        }
        if (groups.length <= 0) {
        }
        if (groups.array[0].length <= rand.seed << 16 + rand.seed2 && 1073741823 % groups.array[0].length) {
        }
        if (groups.array[0].array[rand.seed << 16 + rand.seed2 && 1073741823 % groups.array[0].length] == null) {
          while (groups.array[0].array[rand.seed << 16 + rand.seed2 && 1073741823 % groups.array[0].length].mesh.name().length > 0) {
            if (groups.array[0].array[rand.seed << 16 + rand.seed2 && 1073741823 % groups.array[0].length].mesh.name().length <= 0) {
            }
            0++;
          }
          batcher = new prefab.planet.props.Grass@7300(groups.array[0].array[rand.seed << 16 + rand.seed2 && 1073741823 % groups.array[0].length].mesh, null);
          // set@2567
          meshToInstance.set(groups.array[0].array[rand.seed << 16 + rand.seed2 && 1073741823 % groups.array[0].length].mesh, reg51);
          while (groups.array[0].array[rand.seed << 16 + rand.seed2 && 1073741823 % groups.array[0].length].mesh.name().length > 0) {
            if (groups.array[0].array[rand.seed << 16 + rand.seed2 && 1073741823 % groups.array[0].length].mesh.name().length <= 0) {
            }
            0++;
            // removeShader@3476
          }
        }
        // emitInstance@39964
        emitInstance(batcher, [missing expr], prefab.planet.props.$Grass.tmpMatCluster, null, null);
        var c = 0;
        while (clusterCount > c) {
          c++;
          // load@4183
          prefab.planet.props.$Grass.tmpMatInstance.load(prefab.planet.props.$Grass.tmpMatCluster);
          rand.seed = 36969 * rand.seed && 65535 + rand.seed >> 16;
          rand.seed2 = 18000 * rand.seed2 && 65535 + rand.seed2 >> 16;
          var angle = rand.seed << 16 + rand.seed2 && 1073741823 % 10007 / 10007 * 2 * 3.141592653589793;
          rand.seed = 36969 * rand.seed && 65535 + rand.seed >> 16;
          rand.seed2 = 18000 * rand.seed2 && 65535 + rand.seed2 >> 16;
          var radius = rand.seed << 16 + rand.seed2 && 1073741823 % 10007 / 10007;
          // math_sqrt@15808
          radius = math_sqrt(radius);
          radius = radius * sp.clusterSize / flags;
          // math_cos@16700
          prefab.planet.props.$Grass.tmpMatInstance._14 = prefab.planet.props.$Grass.tmpMatInstance._14 + math_cos(angle) * radius;
          // math_sin@16701
          prefab.planet.props.$Grass.tmpMatInstance._24 = prefab.planet.props.$Grass.tmpMatInstance._24 + math_sin(angle) * radius;
          rand.seed = 36969 * rand.seed && 65535 + rand.seed >> 16;
          rand.seed2 = 18000 * rand.seed2 && 65535 + rand.seed2 >> 16;
          if (groupsWeights.length <= 0) {
          }
          while (groupsWeights.length - 1 > 0) {
            0++;
            if (groupsWeights.length <= 0) {
            }
          }
          if (groups.length <= 0) {
          }
          rand.seed = 36969 * rand.seed && 65535 + rand.seed >> 16;
          rand.seed2 = 18000 * rand.seed2 && 65535 + rand.seed2 >> 16;
          if (groups.array[0].length <= rand.seed << 16 + rand.seed2 && 1073741823 % groups.array[0].length) {
          }
          // get@2568
          if (meshToInstance.get(groups.array[0].array[rand.seed << 16 + rand.seed2 && 1073741823 % groups.array[0].length].mesh) == null) {
            // updateShader@7359
            s.planetObject.updateShader(batcher.grasshueVarShader);
            while (groups.array[0].array[rand.seed << 16 + rand.seed2 && 1073741823 % groups.array[0].length].mesh.name().length > 0) {
              if (groups.array[0].array[rand.seed << 16 + rand.seed2 && 1073741823 % groups.array[0].length].mesh.name().length <= 0) {
              }
              0++;
              // addSelfShader@3473
            }
            // addInstance@5833
            // set@2567
            meshToInstance.set(groups.array[0].array[rand.seed << 16 + rand.seed2 && 1073741823 % groups.array[0].length].mesh, reg51);
            while (groups.array[0].array[rand.seed << 16 + rand.seed2 && 1073741823 % groups.array[0].length].mesh.name().length > 0) {
              if (groups.array[0].array[rand.seed << 16 + rand.seed2 && 1073741823 % groups.array[0].length].mesh.name().length <= 0) {
              }
              0++;
              // removeShader@3476
            }
          }
          // emitInstance@39964
          emitInstance(batcher, batcher.addInstance(groups.array[0].array[rand.seed << 16 + rand.seed2 && 1073741823 % groups.array[0].length].mesh, null), prefab.planet.props.$Grass.tmpMatInstance, null, null);
        }
      }
    }
    return batcher;
  }

  function emit(_: h3d.scene.RenderContext) {
    if ($Main.PREFS.propsVisible) {
      // get_maxDistance@7439
    }
    // getLevel@7445
    // getClosestFaces@7408
    var faces = this.spawner.planetObject.getClosestFaces(this.spawner.getLevel(), ctx);
    if (faces == null) {
      return;
    }
    this.requestPlacement = true;
    var placementShader = this.spawner.placementShader;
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
    placementShader.mask__ = this.spawner.planetObject.propsMask;
    placementShader.maskViewProj__ = this.spawner.planetObject.propsMaskMatrix;
    // emit@5839
    this.emit(ctx);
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

