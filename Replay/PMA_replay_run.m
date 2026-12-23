function out = PMA_replay_run
% Run the synthetic PMA scenario and show the recorded outputs.
replayDir = fileparts(mfilename('fullpath'));
PMA_replay_setup;
load_system(fullfile(replayDir, 'replay.slx'));

in = Simulink.SimulationInput('replay');
in = in.setModelParameter('StopTime', '8');
out = sim(in);

names = {'PMA_CAN', 'PMA_DDS', 'PMA_DDS_Text', 'PMA_TargetID'};
labels = {'ADDC\_MAIWarnTrqCtrlFlg', 'ActiveSafetyInfo\_mai\_warning', ...
    'ActiveSafetyInfo\_textinfo\_index', 'PMATgtVisnID'};
fprintf('\nPMA replay output transitions:\n');
for i = 1:numel(names)
    signal = out.(names{i});
    values = squeeze(signal.signals.values);
    values = values(:);
    time = signal.time(:);
    if numel(values) ~= numel(time)
        error('PMAReplay:UnexpectedSignalShape', ...
            '%s must contain one scalar value per time sample.', names{i});
    end
    change = [1; find(diff(double(values)) ~= 0) + 1];
    fprintf('%s:\n', names{i});
    fprintf('  t = %.3f s, value = %g\n', [time(change), double(values(change))].');

    fig = figure('Name', names{i}, 'NumberTitle', 'off');
    ax = axes(fig);
    stairs(ax, time, double(values), 'LineWidth', 1.5);
    title(ax, labels{i});
    xlabel(ax, 'Time (s)');
    ylabel(ax, 'Value');
    grid(ax, 'on');
end
end
