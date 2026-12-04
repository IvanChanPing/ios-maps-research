; ModuleID = '/tmp/re004bc/Flyover__splat_vertex.bc'
source_filename = "Flyover::splat_vertex"
target datalayout = "e-p:64:64:64-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:64:64-f32:32:32-f64:64:64-v16:16:16-v24:32:32-v32:32:32-v48:64:64-v64:64:64-v96:128:128-v128:128:128-v192:256:256-v256:256:256-v512:512:512-v1024:1024:1024-n8:16:32"
target triple = "air64_v29-apple-ios27.2.0"

%"struct.Flyover::SharedSplatsArgumentBuffer" = type { ptr addrspace(1), ptr addrspace(1) }
%"struct.FlyoverCommon::SplatConstants" = type { %"struct.metal::matrix.377", [6 x <4 x float>], <3 x float>, <3 x float>, i32, float, float, float, float, <3 x float>, <3 x float> }
%"struct.metal::matrix.377" = type { [4 x <4 x float>] }
%"struct.Flyover::SplatsArgumentBuffer" = type { %"struct.metal::array", %"struct.metal::array.4", %"struct.metal::array.5" }
%"struct.metal::array" = type { [16384 x ptr addrspace(1)] }
%"struct.metal::array.4" = type { [16384 x ptr addrspace(1)] }
%"struct.metal::array.5" = type { [16384 x ptr addrspace(1)] }
%"struct.FlyoverCommon::SplatOrders" = type { i32 }
%"struct.CommonMesh::BufferPos4w" = type { <4 x i16> }
%"struct.FlyoverCommon::SharedMeshConstants" = type <{ %"struct.metal::matrix.377", float, float, float, [4 x i8] }>
%"struct.FlyoverCommon::SplatProperties" = type { i32, <2 x i16>, i16 }

@__metal_implicit_fc_pred_4.100 = internal addrspace(2) global i8 0, align 1
@_ZN7FlyoverL13useClipPlanesE = internal unnamed_addr addrspace(2) global i8 undef, align 1
@_ZN7Flyover13useClipPlanesE.MTL_FC_INIT_4_b = internal unnamed_addr addrspace(2) externally_initialized constant i8 undef, section "air.fc_initializer", align 1
@_ZN7FlyoverL15usePbrRenderingE = internal unnamed_addr addrspace(2) global i8 undef, align 1
@_ZN7Flyover15usePbrRenderingE.MTL_FC_INIT_3_b = internal unnamed_addr addrspace(2) externally_initialized constant i8 undef, section "air.fc_initializer", align 1
@_ZN7FlyoverL22colorAdjustmentEnabledE = internal unnamed_addr addrspace(2) global i8 undef, align 1
@_ZN7Flyover22colorAdjustmentEnabledE.MTL_FC_INIT_2_b = internal unnamed_addr addrspace(2) externally_initialized constant i8 undef, section "air.fc_initializer", align 1
@_ZN7FlyoverL30useManualBarycentricCoordinateE = internal unnamed_addr addrspace(2) global i8 0, align 1
@_ZN7Flyover29useMetalBarycentricCoordinateE.MTL_FC_INIT_1_b = internal unnamed_addr addrspace(2) externally_initialized constant i8 undef, section "air.fc_initializer", align 1
@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @_GLOBAL__sub_I_Flyover.metal, ptr null }]
@llvm.compiler.used = appending global [1 x ptr] [ptr addrspacecast (ptr addrspace(2) @__metal_implicit_fc_pred_4.100 to ptr)], section "llvm.metadata"

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare i8 @air.normalize_function_constant_predicate.i8(i8) local_unnamed_addr #0

; Function Attrs: mustprogress nofree nosync nounwind willreturn
define internal void @_GLOBAL__sub_I_Flyover.metal() #1 section "air.static_init" {
  %1 = load i8, ptr addrspace(2) @_ZN7Flyover29useMetalBarycentricCoordinateE.MTL_FC_INIT_1_b, align 1, !tbaa !47, !range !51
  %2 = xor i8 %1, 1
  store i8 %2, ptr addrspace(2) @_ZN7FlyoverL30useManualBarycentricCoordinateE, align 1, !tbaa !47
  %3 = load i8, ptr addrspace(2) @_ZN7Flyover22colorAdjustmentEnabledE.MTL_FC_INIT_2_b, align 1, !tbaa !47, !range !51
  store i8 %3, ptr addrspace(2) @_ZN7FlyoverL22colorAdjustmentEnabledE, align 1, !tbaa !47
  %4 = load i8, ptr addrspace(2) @_ZN7Flyover15usePbrRenderingE.MTL_FC_INIT_3_b, align 1, !tbaa !47, !range !51
  store i8 %4, ptr addrspace(2) @_ZN7FlyoverL15usePbrRenderingE, align 1, !tbaa !47
  %5 = load i8, ptr addrspace(2) @_ZN7Flyover13useClipPlanesE.MTL_FC_INIT_4_b, align 1, !tbaa !47, !range !51
  store i8 %5, ptr addrspace(2) @_ZN7FlyoverL13useClipPlanesE, align 1, !tbaa !47
  %6 = tail call i8 @air.normalize_function_constant_predicate.i8(i8 %2) #6
  store i8 %6, ptr addrspace(2) @__metal_implicit_fc_pred_4.100, align 1
  ret void
}

; Function Attrs: convergent nounwind
define <{ <4 x float>, <3 x float>, <4 x half>, half, half }> @"Flyover::splat_vertex"(ptr addrspace(2) nocapture noundef readonly align 8 dereferenceable(16) "air-buffer-no-alias" %0, ptr addrspace(2) nocapture noundef readonly align 8 dereferenceable(393216) "air-buffer-no-alias" %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #2 {
  %5 = alloca [3 x <3 x float>], align 16
  %6 = getelementptr inbounds %"struct.Flyover::SharedSplatsArgumentBuffer", ptr addrspace(2) %0, i64 0, i32 1
  %7 = load ptr addrspace(1), ptr addrspace(2) %6, align 8, !tbaa !52, !alias.scope !55, !noalias !58
  %8 = zext i32 %3 to i64
  %9 = getelementptr inbounds %"struct.FlyoverCommon::SplatConstants", ptr addrspace(1) %7, i64 %8, i32 4
  %10 = load i32, ptr addrspace(1) %9, align 16, !tbaa !60
  %11 = sext i32 %10 to i64
  %12 = getelementptr inbounds %"struct.Flyover::SplatsArgumentBuffer", ptr addrspace(2) %1, i64 0, i32 2, i32 0, i64 %11
  %13 = load ptr addrspace(1), ptr addrspace(2) %12, align 8, !tbaa !65, !alias.scope !58, !noalias !55
  %14 = udiv i32 %2, 3
  %15 = zext i32 %14 to i64
  %16 = getelementptr inbounds %"struct.FlyoverCommon::SplatOrders", ptr addrspace(1) %13, i64 %15, i32 0
  %17 = load i32, ptr addrspace(1) %16, align 4, !tbaa !66
  %18 = urem i32 %2, 3
  %19 = load i8, ptr addrspace(2) @_ZN7FlyoverL13useClipPlanesE, align 1, !tbaa !47, !range !51
  %20 = icmp eq i8 %19, 0
  %21 = getelementptr inbounds %"struct.Flyover::SplatsArgumentBuffer", ptr addrspace(2) %1, i64 0, i32 0, i32 0, i64 %11
  %22 = load ptr addrspace(1), ptr addrspace(2) %21, align 8, !tbaa !65
  %23 = mul i32 %17, 3
  br i1 %20, label %115, label %24

24:                                               ; preds = %4
  %25 = zext i32 %23 to i64
  %26 = getelementptr inbounds %"struct.CommonMesh::BufferPos4w", ptr addrspace(1) %22, i64 %25, i32 0
  %27 = load <4 x i16>, ptr addrspace(1) %26, align 8, !tbaa !68
  %28 = getelementptr inbounds %"struct.FlyoverCommon::SplatConstants", ptr addrspace(1) %7, i64 %8, i32 9
  %29 = load <3 x float>, ptr addrspace(1) %28, align 16, !tbaa !68
  %30 = getelementptr inbounds %"struct.FlyoverCommon::SplatConstants", ptr addrspace(1) %7, i64 %8, i32 10
  %31 = load <3 x float>, ptr addrspace(1) %30, align 16, !tbaa !68
  %32 = extractelement <4 x i16> %27, i64 0
  %33 = tail call fast float @air.convert.f.f32.u.i16(i16 %32) #6
  %34 = fmul fast float %33, 0x3EF0001000000000
  %35 = insertelement <3 x float> undef, float %34, i64 0
  %36 = extractelement <4 x i16> %27, i64 1
  %37 = tail call fast float @air.convert.f.f32.u.i16(i16 %36) #6
  %38 = fmul fast float %37, 0x3EF0001000000000
  %39 = insertelement <3 x float> %35, float %38, i64 1
  %40 = extractelement <4 x i16> %27, i64 2
  %41 = tail call fast float @air.convert.f.f32.u.i16(i16 %40) #6
  %42 = fmul fast float %41, 0x3EF0001000000000
  %43 = insertelement <3 x float> %39, float %42, i64 2
  %44 = fmul fast <3 x float> %43, %31
  %45 = fadd fast <3 x float> %44, %29
  %46 = add i32 %23, 1
  %47 = zext i32 %46 to i64
  %48 = getelementptr inbounds %"struct.CommonMesh::BufferPos4w", ptr addrspace(1) %22, i64 %47, i32 0
  %49 = load <4 x i16>, ptr addrspace(1) %48, align 8, !tbaa !68
  %50 = extractelement <4 x i16> %49, i64 0
  %51 = tail call fast float @air.convert.f.f32.u.i16(i16 %50) #6
  %52 = fmul fast float %51, 0x3EF0001000000000
  %53 = insertelement <3 x float> undef, float %52, i64 0
  %54 = extractelement <4 x i16> %49, i64 1
  %55 = tail call fast float @air.convert.f.f32.u.i16(i16 %54) #6
  %56 = fmul fast float %55, 0x3EF0001000000000
  %57 = insertelement <3 x float> %53, float %56, i64 1
  %58 = extractelement <4 x i16> %49, i64 2
  %59 = tail call fast float @air.convert.f.f32.u.i16(i16 %58) #6
  %60 = fmul fast float %59, 0x3EF0001000000000
  %61 = insertelement <3 x float> %57, float %60, i64 2
  %62 = fmul fast <3 x float> %61, %31
  %63 = fadd fast <3 x float> %62, %29
  %64 = add i32 %23, 2
  %65 = zext i32 %64 to i64
  %66 = getelementptr inbounds %"struct.CommonMesh::BufferPos4w", ptr addrspace(1) %22, i64 %65, i32 0
  %67 = load <4 x i16>, ptr addrspace(1) %66, align 8, !tbaa !68
  %68 = extractelement <4 x i16> %67, i64 0
  %69 = tail call fast float @air.convert.f.f32.u.i16(i16 %68) #6
  %70 = fmul fast float %69, 0x3EF0001000000000
  %71 = insertelement <3 x float> undef, float %70, i64 0
  %72 = extractelement <4 x i16> %67, i64 1
  %73 = tail call fast float @air.convert.f.f32.u.i16(i16 %72) #6
  %74 = fmul fast float %73, 0x3EF0001000000000
  %75 = insertelement <3 x float> %71, float %74, i64 1
  %76 = extractelement <4 x i16> %67, i64 2
  %77 = tail call fast float @air.convert.f.f32.u.i16(i16 %76) #6
  %78 = fmul fast float %77, 0x3EF0001000000000
  %79 = insertelement <3 x float> %75, float %78, i64 2
  %80 = fmul fast <3 x float> %79, %31
  %81 = fadd fast <3 x float> %80, %29
  %82 = fadd fast <3 x float> %63, %45
  %83 = fadd fast <3 x float> %82, %81
  %84 = fmul fast <3 x float> %83, <float 0x3FD5555560000000, float 0x3FD5555560000000, float 0x3FD5555560000000>
  %85 = shufflevector <3 x float> %84, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %86 = insertelement <4 x float> %85, float 1.000000e+00, i64 3
  %87 = getelementptr inbounds %"struct.FlyoverCommon::SplatConstants", ptr addrspace(1) %7, i64 %8, i32 1, i64 0
  %88 = load <4 x float>, ptr addrspace(1) %87, align 16, !tbaa !69
  %89 = tail call fast float @air.dot.v4f32(<4 x float> %88, <4 x float> %86) #6
  %90 = fcmp fast olt float %89, 0.000000e+00
  br i1 %90, label %112, label %91

91:                                               ; preds = %95, %24
  %92 = phi i32 [ %93, %95 ], [ 0, %24 ]
  %93 = add nuw nsw i32 %92, 1
  %94 = icmp eq i32 %93, 6
  br i1 %94, label %101, label %95, !llvm.loop !70

95:                                               ; preds = %91
  %96 = zext i32 %93 to i64
  %97 = getelementptr inbounds %"struct.FlyoverCommon::SplatConstants", ptr addrspace(1) %7, i64 %8, i32 1, i64 %96
  %98 = load <4 x float>, ptr addrspace(1) %97, align 16, !tbaa !69
  %99 = tail call fast float @air.dot.v4f32(<4 x float> %98, <4 x float> %86) #6
  %100 = fcmp fast olt float %99, 0.000000e+00
  br i1 %100, label %110, label %91, !llvm.loop !70

101:                                              ; preds = %91
  %102 = icmp ult i32 %92, 5
  %103 = bitcast ptr %5 to ptr
  call void @llvm.lifetime.start.p0(i64 48, ptr nonnull %103) #8
  %104 = getelementptr inbounds [3 x <3 x float>], ptr %5, i64 0, i64 0
  store <3 x float> %45, ptr %104, align 16, !tbaa !69
  %105 = getelementptr inbounds [3 x <3 x float>], ptr %5, i64 0, i64 1
  store <3 x float> %63, ptr %105, align 16, !tbaa !69
  %106 = getelementptr inbounds [3 x <3 x float>], ptr %5, i64 0, i64 2
  store <3 x float> %81, ptr %106, align 16, !tbaa !69
  %107 = zext i32 %18 to i64
  %108 = getelementptr inbounds [3 x <3 x float>], ptr %5, i64 0, i64 %107
  %109 = load <3 x float>, ptr %108, align 16, !tbaa !69
  call void @llvm.lifetime.end.p0(i64 48, ptr nonnull %103) #8
  br label %112

110:                                              ; preds = %95
  %111 = icmp ult i32 %92, 5
  br label %112

112:                                              ; preds = %110, %101, %24
  %113 = phi i1 [ %102, %101 ], [ true, %24 ], [ %111, %110 ]
  %114 = phi <3 x float> [ %109, %101 ], [ undef, %24 ], [ undef, %110 ]
  br i1 %113, label %370, label %138

115:                                              ; preds = %4
  %116 = add i32 %23, %18
  %117 = zext i32 %116 to i64
  %118 = getelementptr inbounds %"struct.CommonMesh::BufferPos4w", ptr addrspace(1) %22, i64 %117, i32 0
  %119 = load <4 x i16>, ptr addrspace(1) %118, align 8, !tbaa !68
  %120 = getelementptr inbounds %"struct.FlyoverCommon::SplatConstants", ptr addrspace(1) %7, i64 %8, i32 9
  %121 = load <3 x float>, ptr addrspace(1) %120, align 16, !tbaa !68
  %122 = getelementptr inbounds %"struct.FlyoverCommon::SplatConstants", ptr addrspace(1) %7, i64 %8, i32 10
  %123 = load <3 x float>, ptr addrspace(1) %122, align 16, !tbaa !68
  %124 = extractelement <4 x i16> %119, i64 0
  %125 = tail call fast float @air.convert.f.f32.u.i16(i16 %124) #6
  %126 = fmul fast float %125, 0x3EF0001000000000
  %127 = insertelement <3 x float> undef, float %126, i64 0
  %128 = extractelement <4 x i16> %119, i64 1
  %129 = tail call fast float @air.convert.f.f32.u.i16(i16 %128) #6
  %130 = fmul fast float %129, 0x3EF0001000000000
  %131 = insertelement <3 x float> %127, float %130, i64 1
  %132 = extractelement <4 x i16> %119, i64 2
  %133 = tail call fast float @air.convert.f.f32.u.i16(i16 %132) #6
  %134 = fmul fast float %133, 0x3EF0001000000000
  %135 = insertelement <3 x float> %131, float %134, i64 2
  %136 = fmul fast <3 x float> %135, %123
  %137 = fadd fast <3 x float> %136, %121
  br label %138

138:                                              ; preds = %115, %112
  %139 = phi <3 x float> [ %114, %112 ], [ %137, %115 ]
  %140 = getelementptr inbounds %"struct.FlyoverCommon::SplatConstants", ptr addrspace(1) %7, i64 %8, i32 0, i32 0, i64 0
  %141 = load <4 x float>, ptr addrspace(1) %140, align 16, !tbaa !69
  %142 = shufflevector <3 x float> %139, <3 x float> undef, <4 x i32> zeroinitializer
  %143 = fmul fast <4 x float> %141, %142
  %144 = getelementptr inbounds %"struct.FlyoverCommon::SplatConstants", ptr addrspace(1) %7, i64 %8, i32 0, i32 0, i64 1
  %145 = load <4 x float>, ptr addrspace(1) %144, align 16, !tbaa !69
  %146 = shufflevector <3 x float> %139, <3 x float> undef, <4 x i32> <i32 1, i32 1, i32 1, i32 1>
  %147 = fmul fast <4 x float> %145, %146
  %148 = fadd fast <4 x float> %147, %143
  %149 = getelementptr inbounds %"struct.FlyoverCommon::SplatConstants", ptr addrspace(1) %7, i64 %8, i32 0, i32 0, i64 2
  %150 = load <4 x float>, ptr addrspace(1) %149, align 16, !tbaa !69
  %151 = shufflevector <3 x float> %139, <3 x float> undef, <4 x i32> <i32 2, i32 2, i32 2, i32 2>
  %152 = fmul fast <4 x float> %150, %151
  %153 = fadd fast <4 x float> %148, %152
  %154 = getelementptr inbounds %"struct.FlyoverCommon::SplatConstants", ptr addrspace(1) %7, i64 %8, i32 0, i32 0, i64 3
  %155 = load <4 x float>, ptr addrspace(1) %154, align 16, !tbaa !69
  %156 = fadd fast <4 x float> %153, %155
  %157 = getelementptr inbounds %"struct.Flyover::SharedSplatsArgumentBuffer", ptr addrspace(2) %0, i64 0, i32 0
  %158 = load ptr addrspace(1), ptr addrspace(2) %157, align 8, !tbaa !72, !alias.scope !55, !noalias !58
  %159 = getelementptr inbounds %"struct.FlyoverCommon::SharedMeshConstants", ptr addrspace(1) %158, i64 0, i32 0, i32 0, i64 0
  %160 = load <4 x float>, ptr addrspace(1) %159, align 16, !tbaa !69
  %161 = shufflevector <4 x float> %156, <4 x float> poison, <4 x i32> zeroinitializer
  %162 = fmul fast <4 x float> %161, %160
  %163 = getelementptr inbounds %"struct.FlyoverCommon::SharedMeshConstants", ptr addrspace(1) %158, i64 0, i32 0, i32 0, i64 1
  %164 = load <4 x float>, ptr addrspace(1) %163, align 16, !tbaa !69
  %165 = shufflevector <4 x float> %156, <4 x float> undef, <4 x i32> <i32 1, i32 1, i32 1, i32 1>
  %166 = fmul fast <4 x float> %164, %165
  %167 = fadd fast <4 x float> %162, %166
  %168 = getelementptr inbounds %"struct.FlyoverCommon::SharedMeshConstants", ptr addrspace(1) %158, i64 0, i32 0, i32 0, i64 2
  %169 = load <4 x float>, ptr addrspace(1) %168, align 16, !tbaa !69
  %170 = shufflevector <4 x float> %156, <4 x float> undef, <4 x i32> <i32 2, i32 2, i32 2, i32 2>
  %171 = fmul fast <4 x float> %169, %170
  %172 = fadd fast <4 x float> %167, %171
  %173 = getelementptr inbounds %"struct.FlyoverCommon::SharedMeshConstants", ptr addrspace(1) %158, i64 0, i32 0, i32 0, i64 3
  %174 = load <4 x float>, ptr addrspace(1) %173, align 16, !tbaa !69
  %175 = shufflevector <4 x float> %156, <4 x float> undef, <4 x i32> <i32 3, i32 3, i32 3, i32 3>
  %176 = fmul fast <4 x float> %174, %175
  %177 = fadd fast <4 x float> %172, %176
  %178 = getelementptr inbounds %"struct.Flyover::SplatsArgumentBuffer", ptr addrspace(2) %1, i64 0, i32 1, i32 0, i64 %11
  %179 = load ptr addrspace(1), ptr addrspace(2) %178, align 8, !tbaa !65, !alias.scope !58, !noalias !55
  %180 = zext i32 %17 to i64
  %181 = getelementptr inbounds %"struct.FlyoverCommon::SplatProperties", ptr addrspace(1) %179, i64 %180, i32 0
  %182 = load i32, ptr addrspace(1) %181, align 4, !tbaa !73
  %183 = tail call fast <4 x float> @air.unpack.unorm4x8.v4f32(i32 %182) #6
  %184 = shufflevector <4 x float> %183, <4 x float> poison, <4 x i32> <i32 3, i32 2, i32 1, i32 0>
  %185 = tail call fast <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float> %184) #6
  %186 = load i8, ptr addrspace(2) @_ZN7FlyoverL22colorAdjustmentEnabledE, align 1, !tbaa !47, !range !51
  %187 = icmp eq i8 %186, 0
  br i1 %187, label %260, label %188

188:                                              ; preds = %138
  %189 = shufflevector <4 x half> %185, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %190 = tail call fast <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half> %189) #6
  %191 = getelementptr inbounds %"struct.FlyoverCommon::SharedMeshConstants", ptr addrspace(1) %158, i64 0, i32 1
  %192 = load float, ptr addrspace(1) %191, align 16, !tbaa !76
  %193 = getelementptr inbounds %"struct.FlyoverCommon::SharedMeshConstants", ptr addrspace(1) %158, i64 0, i32 2
  %194 = load float, ptr addrspace(1) %193, align 4, !tbaa !78
  %195 = getelementptr inbounds %"struct.FlyoverCommon::SharedMeshConstants", ptr addrspace(1) %158, i64 0, i32 3
  %196 = load float, ptr addrspace(1) %195, align 8, !tbaa !79
  %197 = shufflevector <3 x float> %190, <3 x float> poison, <4 x i32> <i32 0, i32 poison, i32 poison, i32 poison>
  %198 = shufflevector <3 x float> %190, <3 x float> poison, <2 x i32> <i32 2, i32 1>
  %199 = shufflevector <2 x float> %198, <2 x float> poison, <4 x i32> <i32 0, i32 1, i32 poison, i32 poison>
  %200 = shufflevector <4 x float> %199, <4 x float> <float -1.000000e+00, float 0x3FE5555560000000, float poison, float poison>, <4 x i32> <i32 0, i32 1, i32 4, i32 5>
  %201 = shufflevector <3 x float> %190, <3 x float> poison, <2 x i32> <i32 1, i32 2>
  %202 = shufflevector <2 x float> %201, <2 x float> poison, <4 x i32> <i32 0, i32 1, i32 poison, i32 poison>
  %203 = shufflevector <4 x float> %202, <4 x float> <float 0.000000e+00, float 0xBFD5555560000000, float poison, float poison>, <4 x i32> <i32 0, i32 1, i32 4, i32 5>
  %204 = extractelement <3 x float> %190, i64 2
  %205 = extractelement <3 x float> %190, i64 1
  %206 = fcmp fast oge float %205, %204
  %207 = tail call fast float @air.convert.f.f32.u.i1(i1 %206) #6
  %208 = insertelement <4 x float> poison, float %207, i64 0
  %209 = shufflevector <4 x float> %208, <4 x float> poison, <4 x i32> zeroinitializer
  %210 = tail call fast <4 x float> @air.mix.v4f32(<4 x float> %200, <4 x float> %203, <4 x float> %209) #6
  %211 = shufflevector <4 x float> %210, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 3>
  %212 = shufflevector <3 x float> %211, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %213 = extractelement <3 x float> %190, i64 0
  %214 = shufflevector <4 x float> %212, <4 x float> %197, <4 x i32> <i32 0, i32 1, i32 2, i32 4>
  %215 = shufflevector <3 x float> %190, <3 x float> undef, <4 x i32> <i32 0, i32 poison, i32 poison, i32 poison>
  %216 = shufflevector <4 x float> %210, <4 x float> poison, <3 x i32> <i32 1, i32 2, i32 0>
  %217 = shufflevector <3 x float> %216, <3 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %218 = shufflevector <4 x float> %215, <4 x float> %217, <4 x i32> <i32 0, i32 4, i32 5, i32 6>
  %219 = extractelement <4 x float> %210, i64 0
  %220 = fcmp fast oge float %213, %219
  %221 = tail call fast float @air.convert.f.f32.u.i1(i1 %220) #6
  %222 = insertelement <4 x float> poison, float %221, i64 0
  %223 = shufflevector <4 x float> %222, <4 x float> poison, <4 x i32> zeroinitializer
  %224 = tail call fast <4 x float> @air.mix.v4f32(<4 x float> %214, <4 x float> %218, <4 x float> %223) #6
  %225 = extractelement <4 x float> %224, i64 0
  %226 = extractelement <4 x float> %224, i64 3
  %227 = extractelement <4 x float> %224, i64 1
  %228 = tail call fast float @air.fast_fmin.f32(float %226, float %227) #6
  %229 = fsub fast float %225, %228
  %230 = extractelement <4 x float> %224, i64 2
  %231 = fsub fast float %226, %227
  %232 = fmul fast float %229, 6.000000e+00
  %233 = fadd fast float %232, 0x3DDB7CDFE0000000
  %234 = fdiv fast float %231, %233
  %235 = fadd fast float %234, %230
  %236 = tail call fast float @air.fast_fabs.f32(float %235) #6
  %237 = fadd fast float %225, 0x3DDB7CDFE0000000
  %238 = fmul fast float %236, %192
  %239 = insertelement <3 x float> poison, float %238, i64 0
  %240 = fmul fast float %229, %194
  %241 = fdiv fast float %240, %237
  %242 = fmul fast float %225, %196
  %243 = shufflevector <3 x float> %239, <3 x float> poison, <3 x i32> zeroinitializer
  %244 = fadd fast <3 x float> %243, <float 1.000000e+00, float 0x3FE5555560000000, float 0x3FD5555560000000>
  %245 = tail call fast fastcc <3 x float> @___metal_fract_v3float(<3 x float> %244, i32 0) #8
  %246 = fmul fast <3 x float> %245, <float 6.000000e+00, float 6.000000e+00, float 6.000000e+00>
  %247 = fadd fast <3 x float> %246, <float -3.000000e+00, float -3.000000e+00, float -3.000000e+00>
  %248 = tail call fast <3 x float> @air.fast_fabs.v3f32(<3 x float> %247) #6
  %249 = insertelement <3 x float> undef, float %242, i64 0
  %250 = shufflevector <3 x float> %249, <3 x float> poison, <3 x i32> zeroinitializer
  %251 = fadd fast <3 x float> %248, <float -1.000000e+00, float -1.000000e+00, float -1.000000e+00>
  %252 = tail call fast <3 x float> @air.fast_clamp.v3f32(<3 x float> %251, <3 x float> zeroinitializer, <3 x float> <float 1.000000e+00, float 1.000000e+00, float 1.000000e+00>) #6
  %253 = insertelement <3 x float> undef, float %241, i64 0
  %254 = shufflevector <3 x float> %253, <3 x float> poison, <3 x i32> zeroinitializer
  %255 = tail call fast <3 x float> @air.mix.v3f32(<3 x float> <float 1.000000e+00, float 1.000000e+00, float 1.000000e+00>, <3 x float> %252, <3 x float> %254) #6
  %256 = fmul fast <3 x float> %255, %250
  %257 = tail call fast <3 x half> @air.convert.f.v3f16.f.v3f32(<3 x float> %256) #6
  %258 = shufflevector <3 x half> %257, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %259 = shufflevector <4 x half> %258, <4 x half> %185, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %260

260:                                              ; preds = %188, %138
  %261 = phi <4 x half> [ %259, %188 ], [ %185, %138 ]
  %262 = load i8, ptr addrspace(2) @_ZN7FlyoverL15usePbrRenderingE, align 1, !tbaa !47, !range !51
  %263 = icmp eq i8 %262, 0
  br i1 %263, label %358, label %264

264:                                              ; preds = %260
  %265 = load <4 x float>, ptr addrspace(1) %140, align 16
  %266 = shufflevector <4 x float> %265, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %267 = load <4 x float>, ptr addrspace(1) %144, align 16
  %268 = shufflevector <4 x float> %267, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %269 = load <4 x float>, ptr addrspace(1) %149, align 16
  %270 = shufflevector <4 x float> %269, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %271 = getelementptr inbounds %"struct.FlyoverCommon::SplatProperties", ptr addrspace(1) %179, i64 %180, i32 1
  %272 = load <2 x i16>, ptr addrspace(1) %271, align 4
  %273 = extractelement <2 x i16> %272, i64 0
  %274 = tail call fast float @air.convert.f.f32.u.i16(i16 %273) #6
  %275 = fmul fast float %274, 0x3EF0001000000000
  %276 = insertelement <2 x float> undef, float %275, i64 0
  %277 = extractelement <2 x i16> %272, i64 1
  %278 = tail call fast float @air.convert.f.f32.u.i16(i16 %277) #6
  %279 = fmul fast float %278, 0x3EF0001000000000
  %280 = insertelement <2 x float> %276, float %279, i64 1
  %281 = fmul fast <2 x float> %280, <float 2.000000e+00, float 2.000000e+00>
  %282 = fadd fast <2 x float> %281, <float -1.000000e+00, float -1.000000e+00>
  %283 = extractelement <2 x float> %282, i64 0
  %284 = extractelement <2 x float> %282, i64 1
  %285 = tail call fast float @air.fast_fabs.f32(float %283) #6
  %286 = tail call fast float @air.fast_fabs.f32(float %284) #6
  %287 = fadd fast float %285, %286
  %288 = fsub fast float 1.000000e+00, %287
  %289 = insertelement <3 x float> poison, float %288, i64 2
  %290 = fneg fast float %288
  %291 = tail call fast float @air.fast_clamp.f32(float %290, float 0.000000e+00, float 1.000000e+00) #6
  %292 = fcmp fast oge float %283, 0.000000e+00
  %293 = fneg fast float %291
  %294 = select fast i1 %292, float %293, float %291
  %295 = fadd fast float %294, %283
  %296 = insertelement <3 x float> %289, float %295, i64 0
  %297 = fcmp fast oge float %284, 0.000000e+00
  %298 = select fast i1 %297, float %293, float %291
  %299 = fadd fast float %298, %284
  %300 = insertelement <3 x float> %296, float %299, i64 1
  %301 = tail call fast float @air.dot.v3f32(<3 x float> %300, <3 x float> %300) #6
  %302 = tail call fast float @air.fast_rsqrt.f32(float %301) #6
  %303 = insertelement <3 x float> poison, float %302, i64 0
  %304 = shufflevector <3 x float> %303, <3 x float> poison, <3 x i32> zeroinitializer
  %305 = fmul fast <3 x float> %300, %304
  %306 = shufflevector <3 x float> %305, <3 x float> poison, <3 x i32> zeroinitializer
  %307 = fmul fast <3 x float> %306, %266
  %308 = shufflevector <3 x float> %305, <3 x float> undef, <3 x i32> <i32 1, i32 1, i32 1>
  %309 = fmul fast <3 x float> %308, %268
  %310 = fadd fast <3 x float> %307, %309
  %311 = shufflevector <3 x float> %305, <3 x float> undef, <3 x i32> <i32 2, i32 2, i32 2>
  %312 = fmul fast <3 x float> %311, %270
  %313 = fadd fast <3 x float> %310, %312
  %314 = tail call fast float @air.dot.v3f32(<3 x float> %313, <3 x float> %313) #6
  %315 = tail call fast float @air.fast_rsqrt.f32(float %314) #6
  %316 = insertelement <3 x float> poison, float %315, i64 0
  %317 = shufflevector <3 x float> %316, <3 x float> poison, <3 x i32> zeroinitializer
  %318 = fmul fast <3 x float> %313, %317
  %319 = shufflevector <4 x float> %156, <4 x float> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %320 = fneg fast <3 x float> %319
  %321 = tail call fast float @air.dot.v3f32(<3 x float> %320, <3 x float> %320) #6
  %322 = tail call fast float @air.fast_rsqrt.f32(float %321) #6
  %323 = insertelement <3 x float> poison, float %322, i64 0
  %324 = shufflevector <3 x float> %323, <3 x float> poison, <3 x i32> zeroinitializer
  %325 = fmul fast <3 x float> %324, %320
  %326 = getelementptr inbounds %"struct.FlyoverCommon::SplatProperties", ptr addrspace(1) %179, i64 %180, i32 2
  %327 = load i16, ptr addrspace(1) %326, align 4, !tbaa !80
  %328 = and i16 %327, 255
  %329 = zext i16 %328 to i32
  %330 = tail call fast float @air.convert.f.f32.u.i32(i32 %329) #6
  %331 = fmul fast float %330, 0x3F70101020000000
  %332 = lshr i16 %327, 8
  %333 = zext i16 %332 to i32
  %334 = tail call fast float @air.convert.f.f32.u.i32(i32 %333) #6
  %335 = fmul fast float %334, 0x3F70101020000000
  %336 = getelementptr inbounds %"struct.FlyoverCommon::SplatConstants", ptr addrspace(1) %7, i64 %8, i32 7
  %337 = load float, ptr addrspace(1) %336, align 4, !tbaa !81
  %338 = fmul fast float %335, %337
  %339 = getelementptr inbounds %"struct.FlyoverCommon::SplatConstants", ptr addrspace(1) %7, i64 %8, i32 8
  %340 = load float, ptr addrspace(1) %339, align 16, !tbaa !82
  %341 = fadd fast float %338, %340
  %342 = insertelement <3 x float> poison, float %341, i64 0
  %343 = shufflevector <3 x float> %342, <3 x float> poison, <3 x i32> zeroinitializer
  %344 = getelementptr inbounds %"struct.FlyoverCommon::SplatConstants", ptr addrspace(1) %7, i64 %8, i32 2
  %345 = load <3 x float>, ptr addrspace(1) %344, align 16, !tbaa !68
  %346 = fmul fast <3 x float> %343, %345
  %347 = getelementptr inbounds %"struct.FlyoverCommon::SplatConstants", ptr addrspace(1) %7, i64 %8, i32 3
  %348 = load <3 x float>, ptr addrspace(1) %347, align 16, !tbaa !68
  %349 = tail call fast fastcc float @_ZN7Flyover18computePbrSpecularEDv3_fS0_S0_f(<3 x float> noundef %318, <3 x float> noundef %348, <3 x float> noundef %325, float noundef %331) #9
  %350 = insertelement <3 x float> poison, float %349, i64 0
  %351 = shufflevector <3 x float> %350, <3 x float> poison, <3 x i32> zeroinitializer
  %352 = fmul fast <3 x float> %346, %351
  %353 = tail call fast <3 x half> @air.convert.f.v3f16.f.v3f32(<3 x float> %352) #6
  %354 = shufflevector <4 x half> %261, <4 x half> poison, <3 x i32> <i32 0, i32 1, i32 2>
  %355 = fadd fast <3 x half> %353, %354
  %356 = shufflevector <3 x half> %355, <3 x half> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 poison>
  %357 = shufflevector <4 x half> %356, <4 x half> %261, <4 x i32> <i32 0, i32 1, i32 2, i32 7>
  br label %358

358:                                              ; preds = %264, %260
  %359 = phi <4 x half> [ %357, %264 ], [ %261, %260 ]
  %360 = getelementptr inbounds %"struct.FlyoverCommon::SplatConstants", ptr addrspace(1) %7, i64 %8, i32 6
  %361 = load float, ptr addrspace(1) %360, align 8, !tbaa !83
  %362 = fptrunc float %361 to half
  %363 = getelementptr inbounds %"struct.FlyoverCommon::SplatConstants", ptr addrspace(1) %7, i64 %8, i32 5
  %364 = load float, ptr addrspace(1) %363, align 4, !tbaa !84
  %365 = fptrunc float %364 to half
  %366 = load i8, ptr addrspace(2) @_ZN7FlyoverL30useManualBarycentricCoordinateE, align 1, !tbaa !47, !range !51
  %367 = icmp eq i8 %366, 0
  %368 = insertelement <3 x float> zeroinitializer, float 1.000000e+00, i32 %18
  %369 = select i1 %367, <3 x float> undef, <3 x float> %368
  br label %370

370:                                              ; preds = %358, %112
  %371 = phi <4 x float> [ %177, %358 ], [ <float -2.000000e+00, float 0.000000e+00, float 0.000000e+00, float 1.000000e+00>, %112 ]
  %372 = phi <3 x float> [ %369, %358 ], [ undef, %112 ]
  %373 = phi <4 x half> [ %359, %358 ], [ undef, %112 ]
  %374 = phi half [ %362, %358 ], [ undef, %112 ]
  %375 = phi half [ %365, %358 ], [ undef, %112 ]
  %376 = insertvalue <{ <4 x float>, <3 x float>, <4 x half>, half, half }> undef, <4 x float> %371, 0
  %377 = insertvalue <{ <4 x float>, <3 x float>, <4 x half>, half, half }> %376, <3 x float> %372, 1
  %378 = insertvalue <{ <4 x float>, <3 x float>, <4 x half>, half, half }> %377, <4 x half> %373, 2
  %379 = insertvalue <{ <4 x float>, <3 x float>, <4 x half>, half, half }> %378, half %374, 3
  %380 = insertvalue <{ <4 x float>, <3 x float>, <4 x half>, half, half }> %379, half %375, 4
  ret <{ <4 x float>, <3 x float>, <4 x half>, half, half }> %380
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x half> @air.convert.f.v3f16.f.v3f32(<3 x float>) local_unnamed_addr #0

; Function Attrs: inlinehint mustprogress nounwind
define internal fastcc float @_ZN7Flyover18computePbrSpecularEDv3_fS0_S0_f(<3 x float> noundef %0, <3 x float> noundef %1, <3 x float> noundef %2, float noundef %3) unnamed_addr #3 {
  %5 = tail call fast float @air.dot.v3f32(<3 x float> %0, <3 x float> %1) #6
  %6 = fcmp fast ugt float %5, 0.000000e+00
  br i1 %6, label %7, label %45

7:                                                ; preds = %4
  %8 = tail call fast float @air.dot.v3f32(<3 x float> %0, <3 x float> %2) #6
  %9 = tail call fast float @air.dot.v3f32(<3 x float> %2, <3 x float> %1) #6
  %10 = fmul fast float %9, 2.000000e+00
  %11 = fadd fast float %10, 2.000000e+00
  %12 = tail call fast float @air.fast_fmax.f32(float %11, float 0x3E45798EE0000000) #6
  %13 = tail call fast float @air.fast_rsqrt.f32(float %12) #6
  %14 = fadd fast float %8, %5
  %15 = fmul fast float %13, %14
  %16 = fmul fast float %13, 2.000000e+00
  %17 = tail call fast float @air.fast_fmax.f32(float %8, float 0.000000e+00) #6
  %18 = tail call fast float @air.fast_fmax.f32(float %15, float 0.000000e+00) #6
  %19 = fmul fast float %3, %3
  %20 = fmul fast float %19, 5.000000e-01
  %21 = fsub fast float 1.000000e+00, %20
  %22 = fadd fast float %19, -1.000000e+00
  %23 = fmul fast float %18, %18
  %24 = fmul fast float %23, %22
  %25 = fadd fast float %24, 1.000000e+00
  %26 = fmul fast float %5, %21
  %27 = fadd fast float %26, %20
  %28 = fmul fast float %17, %21
  %29 = fadd fast float %28, %20
  %30 = fadd fast float %16, -1.000000e+00
  %31 = fdiv fast float %30, %16
  %32 = fmul fast float %31, %31
  %33 = fmul fast float %31, 0x3FEEB851E0000000
  %34 = fmul fast float %32, %32
  %35 = fmul fast float %34, %33
  %36 = fadd fast float %35, 0x3FA47AE140000000
  %37 = fmul fast float %27, 0x402921FB60000000
  %38 = fmul fast float %37, %29
  %39 = fmul fast float %25, %25
  %40 = fmul fast float %39, %38
  %41 = fadd fast float %40, 0x3F1A36E2E0000000
  %42 = fmul fast float %5, %19
  %43 = fmul fast float %42, %36
  %44 = fdiv fast float %43, %41
  br label %45

45:                                               ; preds = %7, %4
  %46 = phi float [ %44, %7 ], [ 0.000000e+00, %4 ]
  ret float %46
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fmax.f32(float, float) local_unnamed_addr #0

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_rsqrt.f32(float) local_unnamed_addr #0

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.dot.v3f32(<3 x float>, <3 x float>) local_unnamed_addr #0

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.convert.f.f32.u.i32(i32) local_unnamed_addr #0

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_clamp.f32(float, float, float) local_unnamed_addr #0

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fabs.f32(float) local_unnamed_addr #0

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.convert.f.f32.u.i16(i16) local_unnamed_addr #0

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.mix.v3f32(<3 x float>, <3 x float>, <3 x float>) local_unnamed_addr #0

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.fast_clamp.v3f32(<3 x float>, <3 x float>, <3 x float>) local_unnamed_addr #0

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.fast_fabs.v3f32(<3 x float>) local_unnamed_addr #0

define internal fastcc <3 x float> @___metal_fract_v3float(<3 x float> %0, i32 %1) unnamed_addr #4 {
  %3 = tail call fastcc <3 x float> @_ZN11_fract_implIDv3_fvE4implIJLi0ELi1ELi2EEEES0_S0_i17_integer_sequenceIiJXspT_EEE(<3 x float> %0, i32 %1)
  ret <3 x float> %3
}

define internal fastcc <3 x float> @_ZN11_fract_implIDv3_fvE4implIJLi0ELi1ELi2EEEES0_S0_i17_integer_sequenceIiJXspT_EEE(<3 x float> %0, i32 %1) unnamed_addr #4 align 2 {
  %3 = extractelement <3 x float> %0, i64 0
  %4 = icmp eq i32 %1, 0
  br i1 %4, label %5, label %7

5:                                                ; preds = %2
  %6 = tail call fastcc float @_Z18_target_fast_fractf(float %3)
  br label %20

7:                                                ; preds = %2
  %8 = bitcast float %3 to i32
  %9 = and i32 %8, 2147483647
  %10 = icmp eq i32 %9, 2139095040
  br i1 %10, label %11, label %14

11:                                               ; preds = %7
  %12 = and i32 %8, -2147483648
  %13 = bitcast i32 %12 to float
  br label %20

14:                                               ; preds = %7
  %15 = icmp ugt i32 %9, 2139095040
  br i1 %15, label %20, label %16

16:                                               ; preds = %14
  %17 = tail call fastcc float @_Z13_target_floorf(float %3)
  %18 = fsub float %3, %17
  %19 = tail call fastcc float @_Z11_target_minff(float %18, float 0x3FEFFFFFE0000000)
  br label %20

20:                                               ; preds = %16, %14, %11, %5
  %21 = phi float [ %6, %5 ], [ %13, %11 ], [ %19, %16 ], [ %3, %14 ]
  %22 = extractelement <3 x float> %0, i64 1
  br i1 %4, label %23, label %25

23:                                               ; preds = %20
  %24 = tail call fastcc float @_Z18_target_fast_fractf(float %22)
  br label %38

25:                                               ; preds = %20
  %26 = bitcast float %22 to i32
  %27 = and i32 %26, 2147483647
  %28 = icmp eq i32 %27, 2139095040
  br i1 %28, label %29, label %32

29:                                               ; preds = %25
  %30 = and i32 %26, -2147483648
  %31 = bitcast i32 %30 to float
  br label %38

32:                                               ; preds = %25
  %33 = icmp ugt i32 %27, 2139095040
  br i1 %33, label %38, label %34

34:                                               ; preds = %32
  %35 = tail call fastcc float @_Z13_target_floorf(float %22)
  %36 = fsub float %22, %35
  %37 = tail call fastcc float @_Z11_target_minff(float %36, float 0x3FEFFFFFE0000000)
  br label %38

38:                                               ; preds = %34, %32, %29, %23
  %39 = phi float [ %24, %23 ], [ %31, %29 ], [ %37, %34 ], [ %22, %32 ]
  %40 = extractelement <3 x float> %0, i64 2
  br i1 %4, label %41, label %43

41:                                               ; preds = %38
  %42 = tail call fastcc float @_Z18_target_fast_fractf(float %40)
  br label %56

43:                                               ; preds = %38
  %44 = bitcast float %40 to i32
  %45 = and i32 %44, 2147483647
  %46 = icmp eq i32 %45, 2139095040
  br i1 %46, label %47, label %50

47:                                               ; preds = %43
  %48 = and i32 %44, -2147483648
  %49 = bitcast i32 %48 to float
  br label %56

50:                                               ; preds = %43
  %51 = icmp ugt i32 %45, 2139095040
  br i1 %51, label %56, label %52

52:                                               ; preds = %50
  %53 = tail call fastcc float @_Z13_target_floorf(float %40)
  %54 = fsub float %40, %53
  %55 = tail call fastcc float @_Z11_target_minff(float %54, float 0x3FEFFFFFE0000000)
  br label %56

56:                                               ; preds = %52, %50, %47, %41
  %57 = phi float [ %42, %41 ], [ %49, %47 ], [ %55, %52 ], [ %40, %50 ]
  %58 = insertelement <3 x float> undef, float %21, i64 0
  %59 = insertelement <3 x float> %58, float %39, i64 1
  %60 = insertelement <3 x float> %59, float %57, i64 2
  ret <3 x float> %60
}

; Function Attrs: nounwind memory(none)
define internal fastcc float @_Z11_target_minff(float %0, float %1) unnamed_addr #5 {
  %3 = tail call float @air.fmin.f32(float %0, float %1) #10
  ret float %3
}

; Function Attrs: nounwind willreturn memory(none)
declare float @air.fmin.f32(float, float) local_unnamed_addr #6

; Function Attrs: nounwind memory(none)
define internal fastcc float @_Z13_target_floorf(float %0) unnamed_addr #5 {
  %2 = tail call float @air.floor.f32(float %0) #10
  ret float %2
}

; Function Attrs: nounwind willreturn memory(none)
declare float @air.floor.f32(float) local_unnamed_addr #6

; Function Attrs: nounwind memory(none)
define internal fastcc float @_Z18_target_fast_fractf(float %0) unnamed_addr #5 {
  %2 = tail call float @air.fast_fract.f32(float %0) #10
  ret float %2
}

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fract.f32(float) local_unnamed_addr #0

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.fast_fmin.f32(float, float) local_unnamed_addr #0

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x float> @air.mix.v4f32(<4 x float>, <4 x float>, <4 x float>) local_unnamed_addr #0

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.convert.f.f32.u.i1(i1) local_unnamed_addr #0

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <3 x float> @air.convert.f.v3f32.f.v3f16(<3 x half>) local_unnamed_addr #0

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x half> @air.convert.f.v4f16.f.v4f32(<4 x float>) local_unnamed_addr #0

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare <4 x float> @air.unpack.unorm4x8.v4f32(i32) local_unnamed_addr #0

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare float @air.dot.v4f32(<4 x float>, <4 x float>) local_unnamed_addr #0

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #7

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #7

attributes #0 = { mustprogress nofree nosync nounwind willreturn memory(none) }
attributes #1 = { mustprogress nofree nosync nounwind willreturn "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #2 = { convergent nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="128" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #3 = { inlinehint mustprogress nounwind "approx-func-fp-math"="true" "frame-pointer"="all" "min-legal-vector-width"="96" "no-builtins" "no-infs-fp-math"="true" "no-nans-fp-math"="true" "no-signed-zeros-fp-math"="true" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "unsafe-fp-math"="true" }
attributes #4 = { "frame-pointer"="all" "min-legal-vector-width"="96" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #5 = { nounwind memory(none) "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #6 = { nounwind willreturn memory(none) }
attributes #7 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #8 = { nounwind }
attributes #9 = { nobuiltin "no-builtins" }
attributes #10 = { nounwind memory(none) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}
!air.version = !{!10}
!air.language_version = !{!11}
!air.compile_options = !{!12, !13, !14}
!air.vertex = !{!15}
!air.function_constants = !{!43, !44, !45, !46}

!0 = !{i32 2, !"SDK Version", [2 x i32] [i32 27, i32 2]}
!1 = !{i32 1, !"wchar_size", i32 4}
!2 = !{i32 7, !"frame-pointer", i32 2}
!3 = !{i32 7, !"air.max_device_buffers", i32 31}
!4 = !{i32 7, !"air.max_constant_buffers", i32 31}
!5 = !{i32 7, !"air.max_threadgroup_buffers", i32 31}
!6 = !{i32 7, !"air.max_textures", i32 128}
!7 = !{i32 7, !"air.max_read_write_textures", i32 8}
!8 = !{i32 7, !"air.max_samplers", i32 16}
!9 = !{!"Apple metal version 32023.922 (metalfe-32023.922.4)"}
!10 = !{i32 2, i32 9, i32 0}
!11 = !{!"Metal", i32 4, i32 1, i32 0}
!12 = !{!"air.compile.denorms_disable"}
!13 = !{!"air.compile.fast_math_enable"}
!14 = !{!"air.compile.framebuffer_fetch_enable"}
!15 = !{ptr @"Flyover::splat_vertex", !16, !23}
!16 = !{!17, !18, !20, !21, !22}
!17 = !{!"air.position", !"air.arg_type_name", !"float4", !"air.arg_name", !"position"}
!18 = !{!"air.function_constant", !19, !"air.vertex_output", !"generated(11barycentricDv3_f)", !"air.arg_type_name", !"float3", !"air.arg_name", !"barycentric"}
!19 = !{ptr addrspace(2) @__metal_implicit_fc_pred_4.100, !"bool", !"Flyover::useManualBarycentricCoordinate"}
!20 = !{!"air.vertex_output", !"generated(5colorDv4_Dh)", !"air.arg_type_name", !"half4", !"air.arg_name", !"color"}
!21 = !{!"air.vertex_output", !"generated(14alphaPreFactorDh)", !"air.arg_type_name", !"half", !"air.arg_name", !"alphaPreFactor"}
!22 = !{!"air.vertex_output", !"generated(18alphaConcentrationDh)", !"air.arg_type_name", !"half", !"air.arg_name", !"alphaConcentration"}
!23 = !{!24, !30, !41, !42}
!24 = !{i32 0, !"air.indirect_buffer", !"air.buffer_size", i32 16, !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !25, !"air.arg_type_size", i32 16, !"air.arg_type_align_size", i32 8, !"air.arg_type_name", !"Flyover::SharedSplatsArgumentBuffer", !"air.arg_name", !"sharedArgBuffer"}
!25 = !{i32 0, i32 8, i32 0, !"FlyoverCommon::SharedSplatsConstants", !"constants", !"air.indirect_argument", !26, i32 8, i32 8, i32 0, !"FlyoverCommon::SplatConstants", !"splatConstants", !"air.indirect_argument", !28}
!26 = !{i32 0, !"air.buffer", !"air.buffer_size", i32 80, !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 1, !"air.struct_type_info", !27, !"air.arg_type_size", i32 80, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"FlyoverCommon::SharedSplatsConstants", !"air.arg_name", !"constants"}
!27 = !{i32 0, i32 64, i32 0, !"float4x4", !"projection", i32 64, i32 4, i32 0, !"float", !"hue", i32 68, i32 4, i32 0, !"float", !"saturation", i32 72, i32 4, i32 0, !"float", !"brightness"}
!28 = !{i32 1, !"air.buffer", !"air.location_index", i32 1, i32 1, !"air.read", !"air.address_space", i32 1, !"air.struct_type_info", !29, !"air.arg_type_size", i32 256, !"air.arg_type_align_size", i32 16, !"air.arg_type_name", !"FlyoverCommon::SplatConstants", !"air.arg_name", !"splatConstants"}
!29 = !{i32 0, i32 64, i32 0, !"float4x4", !"modelView", i32 64, i32 16, i32 6, !"float4", !"clipPlanes", i32 160, i32 16, i32 0, !"float3", !"specularLight", i32 176, i32 16, i32 0, !"float3", !"lightDir", i32 192, i32 4, i32 0, !"int", !"splatID", i32 196, i32 4, i32 0, !"float", !"alphaConcentration", i32 200, i32 4, i32 0, !"float", !"alphaPreFactor", i32 204, i32 4, i32 0, !"float", !"specularWeightScale", i32 208, i32 4, i32 0, !"float", !"specularWeightOffset", i32 224, i32 16, i32 0, !"float3", !"posBoundsMin", i32 240, i32 16, i32 0, !"float3", !"posBoundsScale"}
!30 = !{i32 1, !"air.indirect_buffer", !"air.buffer_size", i32 393216, !"air.location_index", i32 1, i32 1, !"air.read", !"air.address_space", i32 2, !"air.struct_type_info", !31, !"air.arg_type_size", i32 393216, !"air.arg_type_align_size", i32 8, !"air.arg_type_name", !"Flyover::SplatsArgumentBuffer", !"air.arg_name", !"argBuffer"}
!31 = !{!"air.struct_type_info", !32, i32 0, i32 131072, i32 0, !"metal::array", !"vertexBuffers", !"air.indirect_argument", i32 0, !"air.struct_type_info", !35, i32 131072, i32 131072, i32 0, !"metal::array", !"propertiesBuffers", !"air.indirect_argument", i32 16384, !"air.struct_type_info", !38, i32 262144, i32 131072, i32 0, !"metal::array", !"splatOrderBuffers", !"air.indirect_argument", i32 32768}
!32 = !{i32 0, i32 8, i32 16384, !"CommonMesh::BufferPos4w", !"__elems", !"air.indirect_argument", !33}
!33 = !{i32 0, !"air.buffer", !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 1, !"air.struct_type_info", !34, !"air.arg_type_size", i32 8, !"air.arg_type_align_size", i32 8, !"air.arg_type_name", !"CommonMesh::BufferPos4w", !"air.arg_name", !"__elems"}
!34 = !{i32 0, i32 8, i32 0, !"ushort4", !"position"}
!35 = !{i32 0, i32 8, i32 16384, !"FlyoverCommon::SplatProperties", !"__elems", !"air.indirect_argument", !36}
!36 = !{i32 0, !"air.buffer", !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 1, !"air.struct_type_info", !37, !"air.arg_type_size", i32 12, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"FlyoverCommon::SplatProperties", !"air.arg_name", !"__elems"}
!37 = !{i32 0, i32 4, i32 0, !"int", !"albedoSrgbHex", i32 4, i32 4, i32 0, !"ushort2", !"normal", i32 8, i32 2, i32 0, !"ushort", !"roughnessSpecularWeight"}
!38 = !{i32 0, i32 8, i32 16384, !"FlyoverCommon::SplatOrders", !"__elems", !"air.indirect_argument", !39}
!39 = !{i32 0, !"air.buffer", !"air.location_index", i32 0, i32 1, !"air.read", !"air.address_space", i32 1, !"air.struct_type_info", !40, !"air.arg_type_size", i32 4, !"air.arg_type_align_size", i32 4, !"air.arg_type_name", !"FlyoverCommon::SplatOrders", !"air.arg_name", !"__elems"}
!40 = !{i32 0, i32 4, i32 0, !"int", !"splatIndex"}
!41 = !{i32 2, !"air.vertex_id", !"air.arg_type_name", !"uint", !"air.arg_name", !"vid"}
!42 = !{i32 3, !"air.instance_id", !"air.arg_type_name", !"uint", !"air.arg_name", !"iid"}
!43 = !{ptr addrspace(2) @_ZN7Flyover29useMetalBarycentricCoordinateE.MTL_FC_INIT_1_b, !"bool", !"Flyover::useMetalBarycentricCoordinate", i32 1, i1 true}
!44 = !{ptr addrspace(2) @_ZN7Flyover22colorAdjustmentEnabledE.MTL_FC_INIT_2_b, !"bool", !"Flyover::colorAdjustmentEnabled", i32 2, i1 true}
!45 = !{ptr addrspace(2) @_ZN7Flyover15usePbrRenderingE.MTL_FC_INIT_3_b, !"bool", !"Flyover::usePbrRendering", i32 3, i1 true}
!46 = !{ptr addrspace(2) @_ZN7Flyover13useClipPlanesE.MTL_FC_INIT_4_b, !"bool", !"Flyover::useClipPlanes", i32 4, i1 true}
!47 = !{!48, !48, i64 0}
!48 = !{!"bool", !49, i64 0}
!49 = !{!"omnipotent char", !50, i64 0}
!50 = !{!"Simple C++ TBAA"}
!51 = !{i8 0, i8 2}
!52 = !{!53, !54, i64 8}
!53 = !{!"_ZTSN7Flyover26SharedSplatsArgumentBufferE", !54, i64 0, !54, i64 8}
!54 = !{!"any pointer", !49, i64 0}
!55 = !{!56}
!56 = distinct !{!56, !57, !"air-alias-scope-arg(0)"}
!57 = distinct !{!57, !"air-alias-scopes(Flyover::splat_vertex)"}
!58 = !{!59}
!59 = distinct !{!59, !57, !"air-alias-scope-arg(1)"}
!60 = !{!61, !64, i64 192}
!61 = !{!"_ZTSN13FlyoverCommon14SplatConstantsE", !62, i64 0, !49, i64 64, !63, i64 160, !63, i64 176, !64, i64 192, !63, i64 196, !63, i64 200, !63, i64 204, !63, i64 208, !63, i64 224, !63, i64 240}
!62 = !{!"_ZTSN5metal6matrixIfLi4ELi4EvEE", !49, i64 0}
!63 = !{!"float", !49, i64 0}
!64 = !{!"int", !49, i64 0}
!65 = !{!54, !54, i64 0}
!66 = !{!67, !64, i64 0}
!67 = !{!"_ZTSN13FlyoverCommon11SplatOrdersE", !64, i64 0}
!68 = !{!49, !49, i64 0}
!69 = !{!63, !63, i64 0}
!70 = distinct !{!70, !71}
!71 = !{!"llvm.loop.mustprogress"}
!72 = !{!53, !54, i64 0}
!73 = !{!74, !64, i64 0}
!74 = !{!"_ZTSN13FlyoverCommon15SplatPropertiesE", !64, i64 0, !75, i64 4, !75, i64 8}
!75 = !{!"short", !49, i64 0}
!76 = !{!77, !63, i64 64}
!77 = !{!"_ZTSN13FlyoverCommon21SharedSplatsConstantsE", !62, i64 0, !63, i64 64, !63, i64 68, !63, i64 72}
!78 = !{!77, !63, i64 68}
!79 = !{!77, !63, i64 72}
!80 = !{!74, !75, i64 8}
!81 = !{!61, !63, i64 204}
!82 = !{!61, !63, i64 208}
!83 = !{!61, !63, i64 200}
!84 = !{!61, !63, i64 196}
