module  {
  "lo_spn.kernel"() ( {
  ^bb0(%arg0: tensor<?x1xf64>):  // no predecessors
    %0 = "lo_spn.task"(%arg0) ( {
    ^bb0(%arg1: index, %arg2: tensor<?x1xf64>):  // no predecessors
      %1 = "lo_spn.batch_extract"(%arg2, %arg1) {staticIndex = 0 : ui32, transposed = false} : (tensor<?x1xf64>, index) -> f64
      %2 = "lo_spn.body"(%1) ( {
      ^bb0(%arg3: f64):  // no predecessors
        %4 = "lo_spn.gaussian"(%arg3) {mean = 5.000000e-01 : f64, stddev = 1.000000e+00 : f64, supportMarginal = true} : (f64) -> f64
        %5 = "lo_spn.log"(%4) : (f64) -> f64
        "lo_spn.yield"(%5) : (f64) -> ()
      }) : (f64) -> f64
      %3 = "lo_spn.batch_collect"(%arg1, %2) {transposed = true} : (index, f64) -> tensor<1x?xf64>
      "lo_spn.return"(%3) : (tensor<1x?xf64>) -> ()
    }) {batchSize = 12 : ui32} : (tensor<?x1xf64>) -> tensor<1x?xf64>
    "lo_spn.return"(%0) : (tensor<1x?xf64>) -> ()
  }) {sym_name = "spn_kernel", type = (tensor<?x1xf64>) -> tensor<1x?xf64>} : () -> ()
}