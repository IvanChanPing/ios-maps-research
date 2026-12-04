
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* geo::codec::hp_readLabel(GeoCodecsFeature*, VMP4Chapter*, unsigned long*, char const*, unsigned
   long, std::shared_ptr<geo::codec::VectorTile> const&) */

undefined8
geo::codec::hp_readLabel
          (GeoCodecsFeature *param_1,VMP4Chapter *param_2,ulong *param_3,char *param_4,ulong param_5
          ,shared_ptr *param_6)

{
  int iVar1;
  ulong uVar2;
  undefined8 uVar3;
  char *pcVar4;
  long lVar5;
  ulong uVar6;
  uint uVar7;
  uint uStack_64;
  uint local_60;
  uint local_5c;
  char *local_58;
  
  uVar6 = *param_3;
  local_5c = 0;
  uVar2 = chapterReadVarUint32(param_2,&local_5c);
  if ((uVar2 & 1) == 0) {
    uVar3 = *_DAT_1e0186228;
LAB_1905ac498:
    func_0x0001980fd1b0(uVar3,"%s:%d VMP4 Parse: Decode error here\n");
    return 0;
  }
  param_1[0x49] = SUB41(local_5c,0);
  *(int *)(param_1 + 0x38) = (int)*param_3;
  uVar7 = local_5c;
  if (local_5c != 0) {
    do {
      local_60 = 0;
      iVar1 = chapterReadVarUint32(param_2,&local_60);
      if (((iVar1 == 0) || (iVar1 = chapterReadVarUint32(param_2,&uStack_64), iVar1 == 0)) ||
         (pcVar4 = (char *)(ulong)local_60, param_4 <= pcVar4)) {
LAB_1905ac48c:
        uVar3 = *_DAT_1e0186228;
        goto LAB_1905ac498;
      }
      lVar5 = *(long *)param_5;
      if (*(ulong *)(lVar5 + 0x428) <= *param_3) goto LAB_1905ac48c;
      *(char **)(*(long *)(lVar5 + 0x420) + *param_3 * 0x18) = pcVar4 + *(long *)(lVar5 + 0x360);
      local_58 = pcVar4;
      lVar5 = func_0x0001980fcdb0(&local_58,*(undefined8 *)(lVar5 + 0x380),
                                  *(undefined8 *)(lVar5 + 0x388),0x18,findLabelLanguageLocal);
      if (lVar5 == 0) {
        uVar3 = 0;
      }
      else {
        uVar3 = *(undefined8 *)(lVar5 + 0x10);
      }
      lVar5 = *(long *)(*(long *)param_5 + 0x420);
      uVar2 = *param_3;
      *(undefined8 *)(lVar5 + uVar2 * 0x18 + 8) = uVar3;
      *param_3 = uVar2 + 1;
      uVar7 = uVar7 - 1;
    } while (uVar7 != 0);
    if (param_1[0x49] != (GeoCodecsFeature)0x0) {
      uVar3 = *(undefined8 *)(lVar5 + uVar6 * 0x18);
      goto LAB_1905ac398;
    }
  }
  uVar3 = 0;
LAB_1905ac398:
  *(undefined8 *)(param_1 + 0x10) = uVar3;
  return 1;
}

