%% Function configuration
MAI_Cfg = true;
%
Ce_PMA_UseFMSts=true;
%
%% CA scenario define
Ce_CA_DrvrSide=int8(1);

%% Leap A10 Vehicle Parameters
Ce_CA_VehWhlBase=single(2.59);
Ce_CA_VehSteerWhlRat=single(14.2);
Ce_CA_VehSteerGradt=single(0.0031);
Ce_CA_VehLength=single(4.24);
Ce_CA_VehWidth=single(1.79);
Ce_CA_VehRearToFrntBumper=single(3.42);
Ce_CA_VehMinTurnRadius=single(5);
%
%% Common Object Max boundary dimension
Ce_CA_CommVehWidth=single(1.6);
Ce_CA_CommVehLength=single(4.4);
%
Ce_CA_CommTruckWidth=single(2.0);
Ce_CA_CommTruckLength=single(5.0);
% The MaxiEye Object perception cannot distinguish the
% [Bike/E-bike/MotorCycle]
% So use the Min-MotorCyc-parameters instead of the other two;
Ce_CA_CommMotorCycWidth=single(1.0);
Ce_CA_CommMotorCycLength=single(2.0);
%
Ce_CA_CommEBikeWidth=single(1.0);
Ce_CA_CommEBikeLength=single(1.8);
%
Ce_CA_CommBikeWidth=single(1.0);
Ce_CA_CommBikeLength=single(1.6);
%
Ce_CA_CommPedWidth=single(0.8);
Ce_CA_CommPedLength=single(0.8);
%% 
Ce_CA_CommObjMaxLgtDis=single(120);
Ce_CA_MaxRoadWidthForOncoming=single(3.75);
Ce_CA_RoadCurvThdForOncoming=single(0.001);
%%
SampleTi=single(0.025);
CallFrequency=single(1/0.025);
%% CA function parameters
%
Ke_CA_CurvCalcWght=single([0 1]);
Ke_CA_CurvCalcWghtSpd=single([8.3 14]);
%
Ke_CA_CurvLimVal=single([0.14 0.14 0.05 0.023 0.02 0.015 0.007]);
Ke_CA_CurvLimSpd=single([0 3 6 9 12 15 21]);
%% scenario check parameters
%
BufferHeadingCalc        = single(4);
InitYawRateVecLen = uint8(BufferHeadingCalc * CallFrequency);
InitYawRateVec       = zeros(InitYawRateVecLen, 1, 'single');
%
%
Ce_CA_TiPrdtVehSpd=single(1);
Ce_CA_DrvrBrkDecelMin=single(1);
Ce_CA_MaxSpdInhbBrk=single(3.33);
Ce_CA_SpdPrdtInhbBrk=single(1.1);
Ce_CA_DisInhForVehBrk=single(0.5);
Ce_CA_RelSpdInhForVehBrk=single(2.7);
%
Ce_CA_EnblScpHeadingCorr =false;
Ce_CA_ScpObjSpdThdForHeadCorr =single(4.5);
Ce_CA_SpdThdForSlowByc = single(2.7);
Ce_CA_SpdThdForPTWChange = single(3.88);
%
%DrvrActn
Ce_CA_TiMaxVehFlwIn = single(3.8);
Ce_CA_VRelDiffVehFlwIn =single(2);
Ce_CA_AcclMinVehFlwIn =single(-0.5);
Ce_CA_AcclMaxVehFlwIn =single(0.7);
Ce_CA_TiMaxVehClsIn = single(2.5);
Ce_CA_VRelDiffVehClsIn =single(-1);
Ce_CA_VMinehClsIn =single(12);
Ce_CA_ALgtReqMinThrPedlRels =single(-2);
Ce_CA_ALgtReqMinBrkPedlPsd =single(-3);
Ce_CA_AReqLgtMinForTtgt =single(-2);
Ce_CA_EgoALgtForTrgt =single(1.5);
%%
Ce_CA_PahSegNr =4;
Ce_CA_PahSegNrArray = single(1:Ce_CA_PahSegNr);
Ce_CA_PahTiNrSample =int16(150);
Ce_CA_PrdtSampleTi =single(0.02);
Ce_CA_PrdtMaxTi =single(0.02);
%% PMA tunning parameters
% Me_PMA_WarnTTCThd = single(1.5);
% Me_PMA_TrqLimtTTCThd = single(1.2);
% Me_PMA_TrqDenyTTCThd = single(0.7);
% %
% Ke_PMA_MAIForceEnbl =false;
% Ke_PMA_MAIEnblForceVal = true;
