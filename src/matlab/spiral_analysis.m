%% Script to preprocess spiral image
close all; clear; clc;
addpath func/

%% Files list

%%% Edit here

% Order: folder + mat file, 2: baseline to use (intraop1 normally)
fls = { 
        'p162', 2
        'p163', 2
        'p164', 2
        'p165', 2
        'p178', 2
        %'p179', 1
        'p195', 2
        'p181', 2
        'p182', 2
        'p183', 2
        'p174', 2
        'p185', 2
        'p180', 2
        'p191', 2
        'p192', 2
        'p193', 2
        'p194', 2
        'p196', 2
        'p197', 1
        'p198', 1
        'p199', 2
        'p200', 2
        'p201', 2
        'p202', 2
        'p203', 2
        'p204', 2
        'p205', 2
        'p206', 2
        'p207', 2
        'p208', 2
        'p209', 2
        'p210', 2
        'p211', 2
        'p212', 2
        'p213', 2
        'p214', 2
        'p215', 2
        'p216', 2
        'p217', 2
        'p218', 2
        'p219', 2
        'p221', 2
      };

%% Start analysis

for ii = 1:size(fls, 1)
    close all;
    clearvars -except ii fls

    % Make the file path
    fullpath = ['../data/', fls{ii, 1}, '/'];
    
    disp(['Starting ', fls{ii, 1}, '(', num2str(ii), '/', num2str(size(fls, 1)), ') ...'])
    load([fullpath, fls{ii, 1}, '_spiral.mat'])
    
    % Initialize variables
    num_points = [];

    % Loop through each trial in this case
    for jj = 1:length(import_order)

        disp(['  Spiral ', num2str(jj), '/', num2str(length(import_order))])
        
        % Get the skel of the points and extract the points
        spiral_skel{jj} = bwskel(imbinarize(spirals{jj}));
        template_skel{jj} = bwskel(imbinarize(template{jj}));
        template_skel{jj} = bwmorph(template_skel{jj}, 'clean');

        [ptsy_template, ptsx_template] = find(template_skel{jj} > 0);
        pts_template{jj} = [ptsx_template(:) ptsy_template(:)];
        [ptsy_spiral, ptsx_spiral] = find(spiral_skel{jj} > 0);
        pts_spiral{jj} = [ptsx_spiral(:) ptsy_spiral(:)];

        % Order the points
        pts_template_ordered{jj} = order_pts_center(pts_template{jj}, center_template{jj});
        pts_spiral_ordered{jj} = order_pts_center(pts_spiral{jj}, center_spiral{jj});

        % Take the welch PSD of the spirals in the row and column direction
        spirals_filt{jj} = imgaussfilt(spirals{jj});
        template_filt{jj} = imgaussfilt(template{jj});

        spirals_welch_c{jj} = sum(pwelch(spirals_filt{jj}), 2);
        spirals_welch_r{jj} = sum(pwelch(spirals_filt{jj}'), 2);
        spirals_welch{jj} = spirals_welch_c{jj} + spirals_welch_r{jj};

        template_welch_c{jj} = sum(pwelch(template_filt{jj}), 2);
        template_welch_r{jj} = sum(pwelch(template_filt{jj}'), 2);
        template_welch{jj} = template_welch_c{jj} + template_welch_r{jj};

        % Convert spiral image to array of points
        spiral_skel_tmp = bwskel(spirals{jj} > 0.1);
        [ptsx, ptsy] = find(spiral_skel_tmp > 0);
        spiral_pts_unord{jj}(:, 1) = ptsx;
        spiral_pts_unord{jj}(:, 2) = ptsy;

        % Convert template image to array of points
        template_skel_tmp = bwskel(template{jj} > 0.1);
        [ptsx, ptsy] = find(template_skel_tmp > 0);
        template_pts_unord{jj}(:, 1) = ptsx;
        template_pts_unord{jj}(:, 2) = ptsy;
    
        % Sort the points to compute AUC
        spiral_pts_r{jj} = sort(spiral_pts_unord{jj}(:, 1));
        spiral_pts_c{jj} = sort(spiral_pts_unord{jj}(:, 2));
        template_pts_r{jj} = sort(template_pts_unord{jj}(:, 1));
        template_pts_c{jj} = sort(template_pts_unord{jj}(:, 2));

        % get the AUC of the template and spiral
        auc_tmp_sp_r(jj) = trapz(detrend(spiral_pts_r{jj}));
        auc_tmp_sp_c(jj) = trapz(detrend(spiral_pts_c{jj}));
        auc_tmp_temp_r(jj) = trapz(detrend(template_pts_r{jj}));
        auc_tmp_temp_c(jj) = trapz(detrend(template_pts_c{jj}));

        auc_spiral(jj) = (auc_tmp_sp_r(jj) + auc_tmp_sp_c(jj)) / length(spiral_pts_r{jj});
        auc_template(jj) = (auc_tmp_temp_r(jj) + auc_tmp_temp_c(jj)) / length(template_pts_r{jj});

        % Unravel spiral and extract features
        [spiral_dist{jj}, template_dist{jj}, num_points_tmp] = uravel_spiral(spiral_skel{jj}, pts_template_ordered{jj});
        spiral_tremor{jj} = zscore(0.75*template_dist{jj} - spiral_dist{jj});
        spiral_tremor_welch{jj} = pwelch(spiral_tremor{jj});
        spiral_tremor_welch{jj} = spiral_tremor_welch{jj} / max(spiral_tremor_welch{jj});

        template_welch{jj} = pwelch(0.75*template_dist{jj});
        template_welch{jj} = template_welch{jj} / max(template_welch{jj});
        spiral_welch{jj} = pwelch(spiral_dist{jj});
        spiral_welch{jj} = spiral_welch{jj} / max(spiral_welch{jj});
        sp_tmp_diff_welch{jj} = abs(spiral_welch{jj} - template_welch{jj});

        % Take filtered psd
        pts_spiral_ordered_filt{jj} = highpass(pts_spiral_ordered{jj}, 20/length(pts_spiral_ordered{jj}));
        % spiral_coord_f{jj} = highpass(pts_spiral_ordered{jj}, 20/length(pts_spiral_ordered{jj}));
        spiral_coord_welch{jj} = sum(pwelch(highpass(pts_spiral_ordered{jj}, 20/length(pts_spiral_ordered{jj}))), 2);
        
        % spiral_coord_welch{jj} = sum(pwelch(pts_spiral_ordered{jj}), 2);
        % spiral_coord_welch{jj}(1:20) = 0;

        spiral_dist_welch{jj} = pwelch(spiral_dist{jj});
        spiral_dist_welch{jj}(1:5) = 0;

        num_points(jj) = median(num_points_tmp);
        len_fraction(jj) = 1 + abs(1 - length(pts_spiral_ordered{jj}) / (length(pts_template_ordered{jj}) * 0.75));

        % Notate the number of crossings(with anything) in the original spiral image
        num_crossings(jj) = length(find(crossing_points{jj} == 1));

        % Get the AUC of the spiral psd
        spiral_welch_auc(jj) = trapz(spirals_welch{jj});
        template_welch_auc(jj) = trapz(template_welch{jj});
        welch_ratio_auc(jj) = spiral_welch_auc(jj) ./ template_welch_auc(jj);

        welch_zscore_auc(jj) = trapz(spiral_tremor_welch{jj});
        welch_diff_auc(jj) = trapz(sp_tmp_diff_welch{jj});
        
        % Use these
        welch_coord_auc(jj) = trapz(spiral_coord_welch{jj});
        welch_dist_auc(jj) = trapz(spiral_dist_welch{jj});
        welch_coord_auc_comb(jj) = trapz(spiral_coord_welch{jj}) * len_fraction(jj);
        welch_dist_auc_comb(jj) = trapz(spiral_dist_welch{jj}) * len_fraction(jj);

        %%%

        % Combined improvment algorithm
        % combined_score(jj) = len_fraction(jj) * welch_zscore_auc(jj);

    end

    % Improvement metrics from spirals
    % improvement_crossings = num_crossings / num_crossings(fls{ii, 2}) - 1;
    % improvement_welch_ratio = welch_ratio_auc / welch_ratio_auc(fls{ii, 2}) - 1;
    % 
    % improvement_len = len_fraction / len_fraction(fls{ii, 2}) - 1;
    % improvement_welch_zscore = welch_zscore_auc / welch_zscore_auc(fls{ii, 2}) - 1;
    % improvement_welch_diff = welch_diff_auc / welch_diff_auc(fls{ii, 2}) - 1;
    % 
    % improvement_welch_coord = welch_coord_auc / welch_coord_auc(fls{ii, 2}) - 1;
    % improvement_welch_dist = welch_dist_auc / welch_dist_auc(fls{ii, 2}) - 1;
    % 
    % improvement_welch_coord_combi = welch_coord_auc_comb / welch_coord_auc_comb(fls{ii, 2}) - 1;
    % improvement_welch_dist_combi = welch_dist_auc_comb / welch_dist_auc_comb(fls{ii, 2}) - 1;

    improvement_crossings = (num_crossings - num_crossings(fls{ii, 2})) / num_crossings(fls{ii, 2});
    improvement_welch_ratio = (welch_ratio_auc - welch_ratio_auc(fls{ii, 2})) / welch_ratio_auc(fls{ii, 2});

    improvement_len = (len_fraction - len_fraction(fls{ii, 2})) / len_fraction(fls{ii, 2});
    improvement_welch_zscore = (welch_zscore_auc - welch_zscore_auc(fls{ii, 2})) / welch_zscore_auc(fls{ii, 2});
    improvement_welch_diff = (welch_diff_auc - welch_diff_auc(fls{ii, 2})) / welch_diff_auc(fls{ii, 2});

    improvement_welch_coord = (welch_coord_auc - welch_coord_auc(fls{ii, 2})) / welch_coord_auc(fls{ii, 2});
    improvement_welch_dist = (welch_dist_auc - welch_dist_auc(fls{ii, 2})) / welch_dist_auc(fls{ii, 2});

    improvement_welch_coord_combi = (welch_coord_auc_comb - welch_coord_auc_comb(fls{ii, 2})) / welch_coord_auc_comb(fls{ii, 2});
    improvement_welch_dist_combi = (welch_dist_auc_comb - welch_dist_auc_comb(fls{ii, 2})) / welch_dist_auc_comb(fls{ii, 2});

    metrics_spiral = [welch_coord_auc_comb(:)];
    
    improvement_spiral = [improvement_welch_coord_combi(:) improvement_welch_dist_combi(:)];
    improvement_spiral = min(improvement_spiral, [], 2);



    % Save the variables
    save([fullpath, fls{ii, 1}, '_spiral.mat'], '-append', 'spirals_filt', 'template_filt', 'num_crossings', 'spiral_pts_unord', 'improvement_crossings', ...
                                                          'spiral_skel', 'template_skel', 'pts_template', 'pts_spiral', 'pts_template_ordered', 'pts_spiral_ordered', ...
                                                          'spiral_dist', 'template_dist', 'spiral_tremor', 'spiral_tremor_welch', 'spiral_coord_welch', 'spiral_dist_welch', ...
                                                          'len_fraction', 'welch_coord_auc', 'welch_dist_auc', 'welch_coord_auc_comb', 'welch_dist_auc_comb', 'pts_spiral_ordered_filt', ...
                                                          'improvement_len', 'improvement_welch_coord', 'improvement_welch_dist', 'improvement_welch_coord_combi', 'improvement_welch_dist_combi', ...
                                                          'improvement_spiral', 'metrics_spiral')


     %% Plot the data

     % Figure out number of rows in graphs
    rows = ceil(length(import_order)/4);
    
    % Figure 1: Show the raw spiral image
    figure(1); clf;
    for jj = 1:length(import_order)
        subplot(rows, 4, jj)
        show(spiral_ims{jj})
        axis off;
        title([import_order{jj}], 'FontSize', 16)
    end
    set(gcf, 'position', [0 1000 2000 1000])

    % Save the image
    print('-dpng', ['figs/spiral/', 'spiral_im_',fls{ii, 1}])

    % Figure 2: Show the masked spiral image
    figure(2); clf;
    for jj = 1:length(import_order)
        subplot(rows, 4, jj)
        show(spirals{jj})
        axis off;
        title([import_order{jj}], 'FontSize', 16)
    end
    set(gcf, 'position', [0 1000 2000 1000])

    % Save the image
    print('-dpng', ['figs/spiral/', 'spiral_mask_',fls{ii, 1}])

    % Figure 3: Show the graphed spiral image
    figure(3); clf;
    for jj = 1:length(import_order)
        subplot(rows, 4, jj)
        plot(spiral_pts_unord{jj}(:, 1), spiral_pts_unord{jj}(:, 2), 'o', 'MarkerFaceColor', 'b')
        axis tight; grid on; fatlines(0.5)
        title([import_order{jj}], 'FontSize', 16)
    end
    set(gcf, 'position', [0 1000 2000 1000])

    % Save the image
    print('-dpng', ['figs/spiral/', 'spiral_plot_',fls{ii, 1}])
    
    % Figure 4: Show the Spatial PSDs 
    figure(4); clf;
    for jj = 1:length(spirals_welch)
        subplot(rows, 4, jj)
        plot(smooth(spiral_coord_welch{jj}))
        axis tight; grid on; fatlines(1.5)
        set(gca, 'FontSize', 16)
        xlabel('Pixels^-^1 (a.u.)', 'FontSize', 16)
        ylabel('PSD/Pixel^-^1', 'FontSize', 16)
        ylim([0 max(spiral_coord_welch{fls{ii, 2}})])
        % legend('Spiral', 'Template', 'FontSize', 16)
        title([import_order{jj}, ' - PSD of Unwraped Coordinates'], 'FontSize', 16)
    end
    set(gcf, 'position', [0 1000 2000 1000])
    print('-dpng', ['figs/spiral/', 'spiral_psd_',fls{ii, 1}])

    % Figure 5: Show the Spatial PSDs  difference
    % figure(5); clf;
    % for jj = 1:length(spirals_welch)
    %     subplot(rows, 4, jj)
    %     plot(spiral_dist_welch{jj})
    %     axis tight; grid on; fatlines(1.5)
    %     set(gca, 'FontSize', 16)
    %     xlabel('Pixels^-^1 (a.u.)', 'FontSize', 16)
    %     ylabel('PSD/Pixel^-^1', 'FontSize', 16)
    %     ylim([0 max(spiral_dist_welch{fls{ii, 2}})])
    %     % legend('Spiral', 'Template', 'FontSize', 16)
    %     title([import_order{jj}, ' - PSD of Distance from Center'], 'FontSize', 16)
    % end
    % set(gcf, 'position', [0 1000 2000 1000])
    % print('-dpng', ['figs/spiral/', 'spiral_psd_diff_',fls{ii, 1}])

    % Figure 6: Show the Spiral coordinates
    figure(6); clf;
    for jj = 1:length(spirals_welch)
        subplot(rows, 4, jj)
        plot(pts_spiral_ordered{jj})
        axis tight; grid on; fatlines(1.5)
        set(gca, 'FontSize', 16)
        xlabel('Index in spiral (a.u.)', 'FontSize', 16)
        ylabel('Coordinates (a.u.)', 'FontSize', 16)
        % ylim([0 max(spiral_coord_welch{fls{ii, 2}})])
        % legend('Spiral', 'Template', 'FontSize', 16)
        title([import_order{jj}, ' - Ordered Points, Spiral'], 'FontSize', 16)
    end
    set(gcf, 'position', [0 1000 2000 1000])
    print('-dpng', ['figs/spiral/', 'spiral_ordered_',fls{ii, 1}])

    % Figure 7: Show the Spiral distance
    % figure(7); clf;
    % for jj = 1:length(spirals_welch)
    %     subplot(rows, 4, jj)
    %     plot(spiral_dist{jj})
    %     axis tight; grid on; fatlines(1.5)
    %     set(gca, 'FontSize', 16)
    %     xlabel('Index in spiral (a.u.)', 'FontSize', 16)
    %     ylabel('Distance from center point (a.u.)', 'FontSize', 16)
    %     % ylim([0 max(spiral_coord_welch{fls{ii, 2}})])
    %     % legend('Spiral', 'Template', 'FontSize', 16)
    %     title([import_order{jj}, ' - Distance from center, Spiral'], 'FontSize', 16)
    % end
    % set(gcf, 'position', [0 1000 2000 1000])
    % print('-dpng', ['figs/spiral/', 'spiral_distance_',fls{ii, 1}])

    figure(8); clf;
    % plot(improvement_crossings*100, '-s', 'MarkerSize', 10, 'Color', 'r', 'LineWidth', 1.5, 'MarkerEdgeColor', 'red', 'MarkerFaceColor', [1 .6 .6])
    % hold on;
    % plot(improvement_len*100, '-s', 'MarkerSize', 10, 'Color', 'b', 'LineWidth', 1.5, 'MarkerEdgeColor', 'b', 'MarkerFaceColor', [.6 .6 1])
    % hold on;
    % plot(improvement_welch_coord*100, '-s', 'MarkerSize', 10, 'Color', [0.8500 0.3250 0.0980], 'LineWidth', 1.5, 'MarkerEdgeColor', [0.8500 0.3250 0.0980], 'MarkerFaceColor', [0.8500 0.3250 0.0980])
    % plot(improvement_welch_dist*100, '-s', 'MarkerSize', 10, 'Color', [0.9290 0.6940 0.1250], 'LineWidth', 1.5, 'MarkerEdgeColor', [0.9290 0.6940 0.1250], 'MarkerFaceColor', [0.9290 0.6940 0.1250])
    plot(improvement_spiral*100, '-s', 'MarkerSize', 10, 'Color', [0.4940 0.1840 0.5560], 'LineWidth', 1.5, 'MarkerEdgeColor', [0.4940 0.1840 0.5560], 'MarkerFaceColor', [0.4940 0.1840 0.5560])
    grid on;
    legend('# of Crossings', 'Location', 'northeast')
    set(gca, 'FontSize', 16)
    ylabel('Percent Change (%)', FontSize=18)
    title('Spiral-Extracted HIFU Improvement ', 'FontSize', 21)
    % legend('Number of Crossings', 'Length of Spiral', 'PSD of Doordinates', 'PSD of Distance from Center', 'Coimbined factors', 'Location', 'northeast')
    % legend('Length of Spiral', 'PSD of Coordinates', 'PSD of Distance from Center', 'Coimbined factors', 'Location', 'northeast')
    ax = gca;
    set(gca, 'XTick', unique(round(ax.XTick)))
    xticklabels(import_order)
    ylim([-120 120])
    set(gca, 'YTick', -120:20:120)
    print('-dpng', ['figs/spiral/', 'sprial_improve_',fls{ii, 1}])

    % figure(6); clf;
    % plot(auc_spiral, '-s', 'MarkerSize', 10, 'Color', 'b', 'LineWidth', 1.5, 'MarkerEdgeColor', 'b', 'MarkerFaceColor', 'b')
    % hold on;
    % plot(auc_template, '-s', 'MarkerSize', 10, 'Color', 'r', 'LineWidth', 1.5, 'MarkerEdgeColor', 'r', 'MarkerFaceColor', 'r')
    % axis tight; grid on;
    % legend('Spiral', 'Template', 'FontSize', 16)
    % print('-dpng', ['figs/spiral/', 'spiral_welch_auc_',fls{ii, 1}])
    % 
    % figure(7); clf;
    % plot(auc_spiral ./ auc_template, '-s', 'MarkerSize', 10, 'Color', 'b', 'LineWidth', 1.5, 'MarkerEdgeColor', 'b', 'MarkerFaceColor', 'b')
    % axis tight; grid on;
    % print('-dpng', ['figs/spiral/', 'welch_auc_ratio_',fls{ii, 1}])
end

%%
rmpath func/
