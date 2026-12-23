%% clean the workspace
clc
restoredefaultpath;
clearvars;
close all;
Simulink.data.dictionary.closeAll;
Simulink.clearIntEnumType;
clear;

%% 
addpath(genpath('.\BusDefine'))
addpath(genpath('.\ClassDefine'))
addpath(genpath('.\DataType')) %add certain path
addpath(genpath('.\Lib'))
addpath(genpath('.\Model'))%add certain path
addpath(genpath('.\Cali'))%add certain path
%rmpath(genpath('.\slprj')) %delete a certain path
%% load the Define
run PMA_defineDataTypes.m;
run PMA_defineIntEnumTypes.m;
%% load the parameters
createEgoVehDataBus;
createPrimObjInfoBus;
createPrimObjInfoBus;
PMA_Const;
PMA_CalParams;

%% 
targetFolder = '.\Model';
cd(targetFolder);

%% open the mdoel
open PMA.slx;
%%
% run refresh_customizations.m;
%% load the model OK
ff=msgbox('Load the model successfully');