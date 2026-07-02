// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.$AStarNode extends hl.Class {

  dynamic function __constructor__(gScore: Dynamic, hScore: Float, parent: Float, _: lib.AStarNode) {
    this.obj = obj;
    this.gScore = gScore;
    this.hScore = hScore;
    this.parent = parent;
  }
}

class lib.$AStar extends hl.Class {

  dynamic function reconstructPath(): hl.types.ArrayDyn {
    // alloc_array@333
    // <none>@334
    // alloc@626
    var path = alloc(<none>(alloc_array([missing expr], 0)), true);
    var currentNode = node;
    while (currentNode != null) {
      // push@559
      currentNode = currentNode.parent;
    }
    // reverse@560
    path.reverse();
    return path;
  }

  dynamic function find(to: Dynamic, f: other): hl.types.ArrayDyn {
    // alloc_array@333
    // <none>@334
    var openSet = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    // alloc@626
    var closedSet = alloc(<none>(alloc_array([missing expr], 0)), true);
    var startNode = new lib.AStarNode@9530(from, 0, f.cost(from, to), null);
    while (openSet.length > 0) {
      // closure : <none>@37025
      if ((a: lib.AStarNode, b: lib.AStarNode) -> {
        var u = a.gScore + a.hScore;
        var v = b.gScore + b.hScore;
        return -1;
        return 1;
        return 0;
      } == null) {
      }
      // closure : <none>@37026
      var currentNode = [missing expr];
      if (currentNode.obj == to) {
        return [missing expr];
      }
      var nears = f.nears(currentNode.obj);
      while ([missing expr] > 0) {
        var neighbor = nears.array(0);
        0++;
        if (0 <= 0) {
          continue;
        }
        var score = currentNode.gScore + f.cost(currentNode.obj, neighbor);
        var idx = -1;
        while (openSet.length > 0) {
          if (openSet.length <= 0) {
          }
          reg28++;
          if (openSet.array[0].obj == neighbor) {
            idx = 0;
            break;
          }
        }
        if (idx == -1) {
          var neighborNode = new lib.AStarNode@9530(neighbor, score, f.cost(neighbor, to), currentNode);
        }
        if (reg10.length <= idx) {
        }
        if (reg10.length <= idx) {
          neighborNode = null;
        }
        neighborNode = reg10.array[idx];
      }
    }
    return null;
  }
}

static function <none>(a: lib.AStarNode, b: lib.AStarNode): Int {
  var u = a.gScore + a.hScore;
  var v = b.gScore + b.hScore;
  return -1;
  return 1;
  return 0;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

