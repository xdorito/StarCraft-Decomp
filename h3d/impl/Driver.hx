// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.impl.Driver {
  var shaderCache: h3d.impl.ShaderCache;
  var logEnable: Bool;
  static var SHADER_CACHE: h3d.impl.ShaderCache;

  static function __constructor__(_: h3d.impl.Driver) {
    this.shaderCache = h3d.impl.$Driver.SHADER_CACHE;
  }

  static function setShaderCache(cache: h3d.impl.ShaderCache) {
    h3d.impl.$Driver.SHADER_CACHE = cache;
  }

  function hasFeature(_: other): Bool {
    return false;
  }

  function setRenderFlag(value: other, _: Int) {}

  function isSupportedFormat(_: other): Bool {
    return false;
  }

  function isDisposed(): Bool {
    return true;
  }

  function dispose() {}

  function begin(_: Int) {}

  function log(_: <none>) {}

  function generateMipMaps(_: h3d.mat.Texture) {
    // thrown@23
    throw thrown("Mipmaps auto generation is not supported on this platform")
  }

  function getNativeShaderCode(_: hxsl.RuntimeShader): <none> {
    return null;
  }

  function logImpl(_: <none>) {}

  function clear(depth: h3d.Vector4Impl, stencil: other, _: other) {}

  function getMemoryUsage(): other {
    return null;
  }

  function captureRenderBuffer(_: hxd.Pixels) {}

  function capturePixels(layer: h3d.mat.Texture, mipLevel: Int, region: Int, _: h2d.col.IBounds): hxd.Pixels {
    // thrown@23
    throw thrown("Can't capture pixels on this platform")
  }

  function getDriverName(_: Bool): <none> {
    return "Not available";
  }

  function init(forceSoftware: Function, _: other) {
    forceSoftware = if (forceSoftware == null) {
      false;
    } else {
      forceSoftware;
    };
  }

  function resize(height: Int, _: Int) {}

  function selectShader(_: hxsl.RuntimeShader): Bool {
    return false;
  }

  function selectMaterial(_: h3d.mat.Pass) {}

  function selectTextureHandles(_: hl.types.ArrayObj) {}

  function selectBufferHandles(_: hl.types.ArrayObj) {}

  function uploadShaderBuffers(which: h3d.shader.Buffers, _: Int) {}

  function flushShaderBuffers() {}

  function selectBuffer(_: h3d.Buffer) {}

  function selectMultiBuffers(buffers: hxd.MultiFormat, _: hl.types.ArrayObj) {}

  function draw(startIndex: h3d.Buffer, ntriangles: Int, _: Int) {}

  function drawInstanced(commands: h3d.Buffer, _: h3d.impl.InstanceBuffer) {}

  function setRenderZone(y: Int, width: Int, height: Int, _: Int) {}

  function setRenderTarget(layer: h3d.mat.Texture, mipLevel: other, depthBinding: other, _: other) {
    layer = if (layer == null) {
      0;
    } else {
      layer;
    };
    mipLevel = if (mipLevel == null) {
      0;
    } else {
      mipLevel;
    };
    if (depthBinding == null) {
    }
  }

  function setRenderTargets(depthBinding: hl.types.ArrayObj, _: other) {
    if (depthBinding == null) {
    }
  }

  function setDepth(_: h3d.mat.Texture) {}

  function setDepthClamp(_: Bool) {}

  function setDepthBias(slopeScaledBias: Float, _: Float) {}

  function allocDepthBuffer(_: h3d.mat.Texture): h3d.impl.TextureData {
    return null;
  }

  function disposeDepthBuffer(_: h3d.mat.Texture) {}

  function getDefaultDepthBuffer(): h3d.mat.Texture {
    return null;
  }

  function present() {}

  function end() {}

  function setDebug(_: Bool) {}

  function allocTexture(_: h3d.mat.Texture): h3d.impl.TextureData {
    return null;
  }

  function allocBuffer(_: h3d.Buffer): h3d.impl.BufferData {
    return null;
  }

  function allocInstanceBuffer(bytes: h3d.impl.InstanceBuffer, _: haxe.io.Bytes) {}

  function uploadInstanceBufferBytes(startVertex: h3d.impl.InstanceBuffer, vertexCount: Int, buf: Int, bufPos: haxe.io.Bytes, _: Int) {}

  function disposeTexture(_: h3d.mat.Texture) {}

  function disposeBuffer(_: h3d.Buffer) {}

  function disposeInstanceBuffer(_: h3d.impl.InstanceBuffer) {}

  function uploadIndexData(startIndice: h3d.Buffer, indiceCount: Int, buf: Int, bufPos: hl.types.ArrayBytes_hl_UI16, _: Int) {}

  function uploadBufferData(startVertex: h3d.Buffer, vertexCount: Int, buf: Int, bufPos: hl.types.ArrayBytes_hl_F32, _: Int) {}

  function uploadBufferBytes(startVertex: h3d.Buffer, vertexCount: Int, buf: Int, bufPos: haxe.io.Bytes, _: Int) {}

  function uploadTextureBitmap(bmp: h3d.mat.Texture, mipLevel: hxd.BitmapData, side: Int, _: Int) {}

  function uploadTexturePixels(pixels: h3d.mat.Texture, mipLevel: hxd.Pixels, side: Int, _: Int) {}

  function readBufferBytes(startVertex: h3d.Buffer, vertexCount: Int, buf: Int, bufPos: haxe.io.Bytes, _: Int) {}

  function readBufferBytesAsync(startVertex: h3d.Buffer, vertexCount: Int, buf: Int, bufPos: haxe.io.Bytes, callback: Int, _: Function) {}

  function copyTexture(to: h3d.mat.Texture, _: h3d.mat.Texture): Bool {
    return false;
  }

  function beginEvent(_: <none>) {}

  function endEvent() {}

  function allocQuery(_: other): h3d.impl.QueryData {
    return null;
  }

  function deleteQuery(_: h3d.impl.QueryData) {}

  function beginQuery(_: h3d.impl.QueryData) {}

  function endQuery(_: h3d.impl.QueryData) {}

  function queryResultAvailable(_: h3d.impl.QueryData): Bool {
    return true;
  }

  function queryResult(_: h3d.impl.QueryData): Float {
    return 0;
  }

  function computeDispatch(y: other, z: other, barrier: other, _: other) {
    x = if (x == null) {
      1;
    } else {
      x;
    };
    y = if (y == null) {
      1;
    } else {
      y;
    };
    z = if (z == null) {
      1;
    } else {
      z;
    };
    barrier = if (barrier == null) {
      true;
    } else {
      barrier;
    };
    // thrown@23
    throw thrown("Compute shaders are not implemented on this platform")
  }

  function memoryBarrier() {
    // thrown@23
    throw thrown("Compute shaders are not implemented on this platform")
  }

  function getTextureHandle(_: h3d.mat.Texture): h3d.mat.TextureHandle {
    // thrown@23
    throw thrown("Bindless is not implemented on this platform")
  }

  function getBufferHandle(_: h3d.Buffer): h3d.BufferHandle {
    // thrown@23
    throw thrown("Bindless is not implemented on this platform")
  }

  function isDLSSSupported(_: other): Bool {
    framegen = if (framegen == null) {
      false;
    } else {
      framegen;
    };
    // thrown@23
    throw thrown("DLSS not supported on this platform")
  }

  function getDLSSOptimalSettings(targetWidth: other, targetHeight: Int, _: Int): h3d.impl.DLSSSettings {
    return null;
  }

  function applyDLSS(constants: haxe.ds.EnumValueMap, quality: other, mode: other, _: other) {}
}

class h3d.impl.$Driver extends hl.Class {
  var SHADER_CACHE: h3d.impl.ShaderCache;

  dynamic function __constructor__() {
    this.shaderCache = h3d.impl.$Driver.SHADER_CACHE;
  }

  dynamic function setShaderCache() {
    h3d.impl.$Driver.SHADER_CACHE = cache;
  }
}

class h3d.impl.$DLSSParams extends hl.Class {

  dynamic function __constructor__() {}
}

class h3d.impl.$DLSSSettings extends hl.Class {

  dynamic function __constructor__() {}
}

