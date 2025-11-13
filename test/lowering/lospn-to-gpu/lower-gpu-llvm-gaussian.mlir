module  {
  func @spn_kernel(%arg0: memref<?x1xf64>, %arg1: memref<1x?xf64>) {
    %c0 = constant 0 : index
    %0 = memref.dim %arg0, %c0 : memref<?x1xf64>
    %1 = memref.alloc(%0) : memref<1x?xf64>
    %c0_0 = constant 0 : index
    %2 = memref.dim %arg0, %c0_0 : memref<?x1xf64>
    %memref = gpu.alloc  (%2) : memref<?x1xf64>
    %c1 = constant 1 : index
    %3 = memref.dim %1, %c1 : memref<1x?xf64>
    %memref_1 = gpu.alloc  (%3) : memref<1x?xf64>
    gpu.memcpy  %memref, %arg0 : memref<?x1xf64>, memref<?x1xf64>
    %c0_2 = constant 0 : index
    %4 = memref.dim %arg0, %c0_2 : memref<?x1xf64>
    %c12 = constant 12 : index
    %5 = ceildivi_signed %4, %c12 : index
    %c1_3 = constant 1 : index
    gpu.launch blocks(%arg2, %arg3, %arg4) in (%arg8 = %5, %arg9 = %c1_3, %arg10 = %c1_3) threads(%arg5, %arg6, %arg7) in (%arg11 = %c12, %arg12 = %c1_3, %arg13 = %c1_3) {
      %6 = muli %c12, %arg2 : index
      %7 = addi %6, %arg5 : index
      %8 = cmpi ult, %7, %4 : index
      scf.if %8 {
        %c0_4 = constant 0 : index
        %9 = memref.load %memref[%7, %c0_4] : memref<?x1xf64>
        %cst = constant 0.3989422804014327 : f64
        %cst_5 = constant -5.000000e-01 : f64
        %cst_6 = constant 5.000000e-01 : f64
        %10 = subf %9, %cst_6 : f64
        %11 = mulf %10, %10 : f64
        %12 = mulf %11, %cst_5 : f64
        %13 = math.exp %12 : f64
        %14 = mulf %cst, %13 : f64
        %15 = cmpf uno, %9, %9 : f64
        %cst_7 = constant 1.000000e+00 : f64
        %16 = select %15, %cst_7, %14 : f64
        %17 = math.log %16 : f64
        %c0_8 = constant 0 : index
        memref.store %17, %memref_1[%c0_8, %7] : memref<1x?xf64>
      }
      gpu.terminator
    }
    gpu.memcpy  %1, %memref_1 : memref<1x?xf64>, memref<1x?xf64>
    return
  }
}