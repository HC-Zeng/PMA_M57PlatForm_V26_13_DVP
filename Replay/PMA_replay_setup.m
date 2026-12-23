function PMA_replay_setup
% Initialize PMA types, calibration, and the synthetic replay inputs.
replayDir = fileparts(mfilename('fullpath'));
projectDir = fileparts(replayDir);
for folder = ["BusDefine", "ClassDefine", "DataType", "Lib", "Model", "Cali"]
    addpath(genpath(fullfile(projectDir, folder)));
end

if evalin('base', "exist('CarConfig_VariantType','class')") ~= 8
    evalin('base', "PMA_defineIntEnumTypes");
end
if evalin('base', "exist('IDT_CommVehSigs','var')") ~= 1
    evalin('base', "PMA_defineDataTypes");
end
if evalin('base', "exist('EgoVehDataInfo','var')") ~= 1
    evalin('base', "createEgoVehDataBus");
end
if evalin('base', "exist('PrimObjInfoBus','var')") ~= 1
    evalin('base', "createPrimObjInfoBus");
end
if evalin('base', "exist('SampleTi','var')") ~= 1
    evalin('base', "PMA_Const");
end
if evalin('base', "exist('Ke_PMA_MAIForceEnbl','var')") ~= 1
    evalin('base', "PMA_CalParams");
end

types = {
    'replayHmi', 'HmiConfig_FromDDS_T';
    'replaySafety', 'CAH_ActiveSafety';
    'replayRoad', 'RoadPath';
    'replayObjects', 'FusedFrontObject';
    'replayHost', 'EgoVehicleState';
    'replayLegacy', 'VehBusIn';
    'replayCA', 'IDT_CA2CAN';
    'replayIncline', 'RoadIncln';
    'replayVehicle', 'CarConfig_VehParam_Tx';
    'replayFeature', 'CarConfig_FunConfig_T';
    'replayPark', 'CarConfig_FunCCP_T';
    'replayComm', 'IDT_CommVehSigs'};
for i = 1:size(types, 1)
    assignin('base', types{i, 1}, Simulink.Bus.createMATLABStruct(types{i, 2}));
end

hmi = evalin('base', 'replayHmi');
hmi.HmiConfig_mai_sw = uint8(1);
assignin('base', 'replayHmi', hmi);

feature = evalin('base', 'replayFeature');
feature.ACPE = true;
assignin('base', 'replayFeature', feature);

vehicle = evalin('base', 'replayVehicle');
vehicle.VehLen = single(4.5);
vehicle.Width = single(1.8);
vehicle.WhlBas = single(2.7);
vehicle.AxleDstReToVehFrnt = single(3.6);
vehicle.SteerWhlAgRat = single(15);
vehicle.VehTyp = uint8(1);
assignin('base', 'replayVehicle', vehicle);

comm = evalin('base', 'replayComm');
comm.Chassis.VehicleVelocity = single(3);
comm.Chassis.LFWheelSpd = single(3);
comm.Chassis.RFWheelSpd = single(3);
comm.Chassis.LRWheelSpd = single(3);
comm.Chassis.RRWheelSpd = single(3);
comm.Powertrain.CurrentGear = uint8(3);
comm.Powertrain.VCUVehicleSts = uint8(1);
comm.Powertrain.VCUACCAvailable = uint8(0);
comm.Powertrain.AccelPedPosPct = single(0);
comm.Cockpit.BCMON2CRelaySts = uint8(1);
comm.Body.TurnIndicator = uint8(2);
assignin('base', 'replayCommIdle', comm);
comm.Powertrain.AccelPedPosPct = single(40);
assignin('base', 'replayCommInitialPedal', comm);
comm.Powertrain.AccelPedPosPct = single(100);
assignin('base', 'replayComm', comm);

safety = evalin('base', 'replaySafety');
safety.drt.DRT_ID = uint8(1);
safety.drt.DRT_ObjectClass = uint8(1);
safety.drt.DRT_TTC = single(0.5);
safety.aeb_flag.AEB_State = uint8(1);
assignin('base', 'replaySafety', safety);

objects = evalin('base', 'replayObjects');
objects.Properties(1).visionId = uint8(1);
objects.Properties(1).id = uint8(1);
objects.Properties(1).type = ObjectClass7.Car;
objects.Properties(1).motionPattern = MotionPattern2.Stationary;
objects.Properties(1).referencePoint = ReferencePoint.refPointCenter;
objects.Properties(1).trackStatus = TrackStatus6.Upd;
objects.Properties(1).cmsConfidence = CmbbObjConfidence.BrkgRelbl;
objects.Properties(1).existenceConfidence = single(100);
objects.Properties(1).width = single(1.8);
objects.Properties(1).length = single(4.5);
objects.States(1).longPosition = single(8);
assignin('base', 'replayObjects', objects);
end
