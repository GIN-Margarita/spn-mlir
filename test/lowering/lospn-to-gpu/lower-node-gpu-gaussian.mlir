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
        %9 = "lo_spn.batch_read"(%memref, %7) {staticIndex = 0 : ui32, transposed = false} : (memref<?x1xf64>, index) -> f64
        %10 = "lo_spn.gaussian"(%9) {mean = 5.000000e-01 : f64, stddev = 1.000000e+00 : f64, supportMarginal = true} : (f64) -> f64
        %11 = "lo_spn.log"(%10) : (f64) -> f64
        "lo_spn.batch_write"(%memref_1, %7, %11) {transposed = true} : (memref<1x?xf64>, index, f64) -> ()
      }
      gpu.terminator
    }
    gpu.memcpy  %1, %memref_1 : memref<1x?xf64>, memref<1x?xf64>
    "lo_spn.return"() : () -> ()
  }
}