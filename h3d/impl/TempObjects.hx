// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.impl.TempObjects {
  var renderTargets: hl.Bytes;
  var depthStencils: hl.Bytes;
  var copyableInfosBytes: hl.Bytes;
  var vertexViews: other;
  var descriptors2: other;
  var barriers: other;
  var resourcesToTransition: other;
  var maxBarriers: Int;
  var barrierCount: Int;
  var needUAVBarrier: Bool;
  var heap: other;
  var barrier: other;
  var clearColor: other;
  var clearValue: other;
  var viewport: other;
  var rect: other;
  var bufferSRV: other;
  var texViewDesc: other;
  var samplerDesc: other;
  var vertexGlobalDesc: other;
  var fragmentGlobalDesc: other;
  var cbvDesc: other;
  var rtvDesc: other;
  var uavDesc: other;
  var wtexDesc: other;
  var subResourceData: other;
  var bufferAllocation: other;
  var srcTextureLocation: other;
  var dstTextureLocation: other;
  var dstStencilViewDesc: other;
  var pass: h3d.mat.Pass;

  static function __constructor__(_: other) {
    this.needUAVBarrier = false;
    // alloc_bytes@25
    this.renderTargets = alloc_bytes(64);
    // alloc_bytes@25
    this.depthStencils = alloc_bytes(8);
    // alloc_bytes@25
    this.copyableInfosBytes = alloc_bytes(24);
    // alloc_carray@25691
    this.vertexViews = alloc_carray(dx.$VertexBufferView.__type__, 16);
    this.maxBarriers = 100;
    // alloc_carray@25691
    this.barriers = alloc_carray(dx.$ResourceBarrier.__type__, this.maxBarriers);
    // get_constant@27862
    var allSubresource = get_constant(3);
    while (this.maxBarriers > 0) {
      var i = 0;
      i++;
      this.barriers[i].subResource = allSubresource;
    }
    // alloc_array@333
    this.resourcesToTransition = alloc_array(dx.$ResourceBarrier.__type__, this.maxBarriers);
    this.barrierCount = 0;
    this.pass = new h3d.mat.Pass@687("default", null, null);
    this.pass.stencil = new h3d.mat.Stencil@688();
    this.bufferSRV.dimension = 1;
    this.bufferSRV.flags = 1;
    this.bufferSRV.shader4ComponentMapping = 5768;
    this.samplerDesc.comparisonFunc = 1;
    this.samplerDesc.maxLod = 1000000000000000000000000000000;
    // alloc_array@333
    this.descriptors2 = alloc_array(dx.$ResourceBarrier.__type__, 2);
    this.uavDesc.viewDimension = 1;
    this.barrier.subResource = -1;
  }
}

