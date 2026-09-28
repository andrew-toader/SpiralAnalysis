%% Script to preprocess spiral image
close all; clear; clc;

addpath func/

%% Files list

% Order: pt_id (folder), File name (no extension), 2: what you want variable name to be
fls = { 
        {'p162', 'preop_spiral', 'preop'
        'p162', 'intraop1_spiral', 'intraop1'
        'p162', 'intraop2_spiral', 'intraop2'
        'p162', 'intraop3_spiral', 'intraop3'
        'p162', 'intraop4_spiral', 'intraop4'
        'p162', 'intraop5_spiral', 'intraop5'
        'p162', 'intraop6_spiral', 'intraop6'
        'p162', 'intraop7_spiral', 'intraop7'
        'p162', 'postop_spiral', 'postop'}
       
        {'p163', 'preop_spiral', 'preop'
        'p163', 'intraop1_spiral', 'intraop1'
        'p163', 'intraop2_spiral', 'intraop2'
        'p163', 'intraop3_spiral', 'intraop3'
        'p163', 'intraop4_spiral', 'intraop4'
        'p163', 'intraop5_spiral', 'intraop5'
        'p163', 'intraop6_spiral', 'intraop6'}
       
        {'p164', 'preop_spiral', 'preop'
        'p164', 'intraop1_spiral', 'intraop1'
        'p164', 'intraop2_spiral', 'intraop2'
        'p164', 'intraop3_spiral', 'intraop3'
        'p164', 'postop_spiral', 'postop'}
       
        {'p165', 'preop_spiral', 'preop'
        'p165', 'intraop1_spiral', 'intraop1'
        'p165', 'intraop2_spiral', 'intraop2'
        'p165', 'intraop3_spiral', 'intraop3'
        'p165', 'intraop4_spiral', 'intraop4'
        'p165', 'intraop5_spiral', 'intraop5'
        'p165', 'intraop6_spiral', 'intraop6'
        'p165', 'intraop7_spiral', 'intraop7'
        'p165', 'intraop8_spiral', 'intraop8'}

       {'p178', 'preop_spiral', 'preop'
        'p178', 'intraop1_spiral', 'intraop1'
        'p178', 'intraop2_spiral', 'intraop2'
        'p178', 'intraop3_spiral', 'intraop3'
        'p178', 'intraop4_spiral', 'intraop4'
        'p178', 'intraop5_spiral', 'intraop5'
        'p178', 'intraop6_spiral', 'intraop6'
        'p178', 'postop_spiral', 'postop'}

        {'p195', 'preop_spiral', 'preop'
        'p195', 'intraop1_spiral', 'intraop1'
        'p195', 'intraop2_spiral', 'intraop2'
        'p195', 'intraop3_spiral', 'intraop3'
        'p195', 'intraop4_spiral', 'intraop4'
        'p195', 'intraop5_spiral', 'intraop5'
        'p195', 'intraop6_spiral', 'intraop6'
        'p195', 'intraop7_spiral', 'intraop7'}

        {'p181', 'preop_spiral', 'preop'
        'p181', 'intraop1_spiral', 'intraop1'
        'p181', 'intraop2_spiral', 'intraop2'
        'p181', 'intraop3_spiral', 'intraop3'
        'p181', 'intraop4_spiral', 'intraop4'
        'p181', 'intraop5_spiral', 'intraop5'
        'p181', 'intraop6_spiral', 'intraop6'
        'p181', 'intraop7_spiral', 'intraop7'
        'p181', 'intraop8_spiral', 'intraop8'
        'p181', 'intraop10_spiral', 'intraop10'}

        {'p182', 'preop_spiral', 'preop'
        'p182', 'intraop1_spiral', 'intraop1'
        'p182', 'intraop2_spiral', 'intraop2'
        'p182', 'intraop3_spiral', 'intraop3'
        'p182', 'intraop4_spiral', 'intraop4'
        'p182', 'intraop5_spiral', 'intraop5'
        'p182', 'intraop6_spiral', 'intraop6'
        'p182', 'intraop7_spiral', 'intraop7'
        'p182', 'postop_spiral', 'postop'}

        {'p183', 'preop_spiral', 'preop'
        'p183', 'intraop1_spiral', 'intraop1'
        'p183', 'intraop2_spiral', 'intraop2'
        'p183', 'intraop3_spiral', 'intraop3'
        'p183', 'intraop4_spiral', 'intraop4'
        'p183', 'intraop5_spiral', 'intraop5'
        'p183', 'intraop6_spiral', 'intraop6'
        'p183', 'postop_spiral', 'postop'}

        {'p174', 'preop_spiral', 'preop'
        'p174', 'intraop1_spiral', 'intraop1'
        'p174', 'intraop2_spiral', 'intraop2'
        'p174', 'intraop3_spiral', 'intraop3'
        'p174', 'intraop4_spiral', 'intraop4'
        'p174', 'intraop5_spiral', 'intraop5'
        'p174', 'intraop6_spiral', 'intraop6'}

        {'p185', 'preop_spiral', 'preop'
        'p185', 'intraop1_spiral', 'intraop1'
        'p185', 'intraop2_spiral', 'intraop2'
        'p185', 'intraop3_spiral', 'intraop3'
        'p185', 'intraop4_spiral', 'intraop4'
        'p185', 'postop_spiral', 'postop'}


        {'p180', 'preop_spiral', 'preop'
        'p180', 'intraop1_spiral', 'intraop1'
        'p180', 'intraop2_spiral', 'intraop2'
        'p180', 'intraop3_spiral', 'intraop3'
        'p180', 'intraop4_spiral', 'intraop4'
        'p180', 'intraop5_spiral', 'intraop5'
        'p180', 'postop_spiral', 'postop'}

        {'p191', 'preop_spiral', 'preop'
        'p191', 'intraop1_spiral', 'intraop1'
        'p191', 'intraop2_spiral', 'intraop2'
        'p191', 'intraop3_spiral', 'intraop3'
        'p191', 'intraop4_spiral', 'intraop4'
        'p191', 'intraop5_spiral', 'intraop5'
        'p191', 'postop_spiral', 'postop'}

        {'p192', 'preop_spiral', 'preop'
        'p192', 'intraop1_spiral', 'intraop1'
        'p192', 'intraop2_spiral', 'intraop2'
        'p192', 'intraop3_spiral', 'intraop3'
        'p192', 'intraop4_spiral', 'intraop4'
        'p192', 'postop_spiral', 'postop'}

        {'p193', 'preop_spiral', 'preop'
        'p193', 'intraop1_spiral', 'intraop1'
        'p193', 'intraop2_spiral', 'intraop2'
        'p193', 'intraop3_spiral', 'intraop3'
        'p193', 'intraop4_spiral', 'intraop4'
        'p193', 'intraop5_spiral', 'intraop5'
        'p193', 'intraop6_spiral', 'intraop6'
        'p193', 'intraop7_spiral', 'intraop7'
        'p193', 'intraop8_spiral', 'intraop8'
        'p193', 'intraop9_spiral', 'intraop9'
        'p193', 'intraop10_spiral', 'intraop10'
        'p193', 'postop_spiral', 'postop'}

        {'p194', 'preop_spiral', 'preop'
        'p194', 'intraop1_spiral', 'intraop1'
        'p194', 'intraop2_spiral', 'intraop2'
        'p194', 'intraop3_spiral', 'intraop3'
        'p194', 'postop_spiral', 'postop'}

        {'p196', 'preop_spiral', 'preop'
        'p196', 'intraop1_spiral', 'intraop1'
        'p196', 'intraop2_spiral', 'intraop2'
        'p196', 'intraop3_spiral', 'intraop3'
        'p196', 'intraop4_spiral', 'intraop4'
        'p196', 'postop_spiral', 'postop'}

        {'p197', 'preop_spiral', 'preop'
        'p197', 'intraop1_spiral', 'intraop1'
        'p197', 'intraop2_spiral', 'intraop2'
        'p197', 'intraop3_spiral', 'intraop3'
        'p197', 'intraop4_spiral', 'intraop4'
        'p197', 'intraop5_spiral', 'intraop5'
        'p197', 'intraop6_spiral', 'intraop6'
        'p197', 'intraop7_spiral', 'intraop7'
        'p197', 'intraop8_spiral', 'intraop8'
        'p197', 'postop_spiral', 'postop'}

        {'p198', 'preop_spiral', 'preop'
        'p198', 'intraop1_spiral', 'intraop1'
        'p198', 'intraop2_spiral', 'intraop2'
        'p198', 'intraop3_spiral', 'intraop3'
        'p198', 'intraop4_spiral', 'intraop4'
        'p198', 'postop_spiral', 'postop'}

        {'p199', 'preop_spiral', 'preop'
        'p199', 'intraop1_spiral', 'intraop1'
        'p199', 'intraop2_spiral', 'intraop2'
        'p199', 'intraop3_spiral', 'intraop3'
        'p199', 'intraop4_spiral', 'intraop4'
        'p199', 'postop_spiral', 'postop'}

        {'p200', 'preop_spiral', 'preop'
        'p200', 'intraop1_spiral', 'intraop1'
        'p200', 'intraop2_spiral', 'intraop2'
        'p200', 'intraop3_spiral', 'intraop3'
        'p200', 'intraop4_spiral', 'intraop4'
        'p200', 'postop_spiral', 'postop'}

        {'p201', 'preop_spiral', 'preop'
        'p201', 'intraop1_spiral', 'intraop1'
        'p201', 'intraop2_spiral', 'intraop2'
        'p201', 'intraop3_spiral', 'intraop3'
        'p201', 'postop_spiral', 'postop'}

        {'p202', 'preop_spiral', 'preop'
        'p202', 'intraop1_spiral', 'intraop1'
        'p202', 'intraop2_spiral', 'intraop2'
        'p202', 'intraop3_spiral', 'intraop3'
        'p202', 'intraop4_spiral', 'intraop4'
        'p202', 'postop_spiral', 'postop'}

        {'p203', 'preop_spiral', 'preop'
        'p203', 'intraop1_spiral', 'intraop1'
        'p203', 'intraop2_spiral', 'intraop2'
        'p203', 'intraop3_spiral', 'intraop3'
        'p203', 'intraop4_spiral', 'intraop4'
        'p203', 'intraop5_spiral', 'intraop5'
        'p203', 'intraop6_spiral', 'intraop6'
        'p203', 'intraop7_spiral', 'intraop7'
        'p203', 'postop_spiral', 'postop'}

        {'p204', 'preop_spiral', 'preop'
        'p204', 'intraop1_spiral', 'intraop1'
        'p204', 'intraop2_spiral', 'intraop2'
        'p204', 'intraop3_spiral', 'intraop3'
        'p204', 'intraop4_spiral', 'intraop4'
        'p204', 'postop_spiral', 'postop'}

        {'p205', 'preop_spiral', 'preop'
        'p205', 'intraop1_spiral', 'intraop1'
        'p205', 'intraop2_spiral', 'intraop2'
        'p205', 'intraop3_spiral', 'intraop3'
        'p205', 'intraop4_spiral', 'intraop4'
        'p205', 'intraop5_spiral', 'intraop5'}
        
        {'p206', 'preop_spiral', 'preop'
        'p206', 'intraop1_spiral', 'intraop1'
        'p206', 'intraop2_spiral', 'intraop2'
        'p206', 'intraop3_spiral', 'intraop3'
        'p206', 'intraop4_spiral', 'intraop4'
        'p206', 'postop_spiral', 'postop'}

        {'p207', 'preop_spiral', 'preop'
        'p207', 'intraop1_spiral', 'intraop1'
        'p207', 'intraop2_spiral', 'intraop2'
        'p207', 'intraop3_spiral', 'intraop3'
        'p207', 'intraop4_spiral', 'intraop4'
        'p207', 'postop_spiral', 'postop'}
        
        {'p208', 'preop_spiral', 'preop'
        'p208', 'intraop1_spiral', 'intraop1'
        'p208', 'intraop2_spiral', 'intraop2'
        'p208', 'intraop3_spiral', 'intraop3'
        'p208', 'postop_spiral', 'postop'}
        
        {'p209', 'preop_spiral', 'preop'
        'p209', 'intraop1_spiral', 'intraop1'
        'p209', 'intraop2_spiral', 'intraop2'
        'p209', 'intraop3_spiral', 'intraop3'
        'p209', 'intraop4_spiral', 'intraop4'
        'p209', 'intraop5_spiral', 'intraop5'
        'p209', 'postop_spiral', 'postop'}

        {'p210', 'preop_spiral', 'preop'
        'p210', 'intraop1_spiral', 'intraop1'
        'p210', 'intraop2_spiral', 'intraop2'
        'p210', 'intraop3_spiral', 'intraop3'
        'p210', 'intraop4_spiral', 'intraop4'
        'p210', 'postop_spiral', 'postop'}
        
        {'p211', 'preop_spiral', 'preop'
        'p211', 'intraop1_spiral', 'intraop1'
        'p211', 'intraop2_spiral', 'intraop2'
        'p211', 'intraop3_spiral', 'intraop3'
        'p211', 'intraop4_spiral', 'intraop4'
        'p211', 'intraop5_spiral', 'intraop5'
        'p211', 'intraop6_spiral', 'intraop6'
        'p211', 'intraop7_spiral', 'intraop7'
        'p211', 'postop_spiral', 'postop'}
        
        {'p212', 'preop_spiral', 'preop'
        'p212', 'intraop1_spiral', 'intraop1'
        'p212', 'intraop2_spiral', 'intraop2'
        'p212', 'intraop3_spiral', 'intraop3'
        'p212', 'intraop4_spiral', 'intraop4'
        'p212', 'intraop5_spiral', 'intraop5'
        'p212', 'intraop6_spiral', 'intraop6'
        'p212', 'intraop7_spiral', 'intraop7'
        'p212', 'postop_spiral', 'postop'}

        {'p213', 'preop_spiral', 'preop'
        'p213', 'intraop1_spiral', 'intraop1'
        'p213', 'intraop2_spiral', 'intraop2'
        'p213', 'intraop3_spiral', 'intraop3'
        'p213', 'intraop4_spiral', 'intraop4'
        'p213', 'intraop5_spiral', 'intraop5'
        'p213', 'intraop6_spiral', 'intraop6'
        'p213', 'postop_spiral', 'postop'}
        
        {'p214', 'preop_spiral', 'preop'
        'p214', 'intraop1_spiral', 'intraop1'
        'p214', 'intraop2_spiral', 'intraop2'
        'p214', 'intraop3_spiral', 'intraop3'
        'p214', 'intraop4_spiral', 'intraop4'
        'p214', 'postop_spiral', 'postop'}
        
        {'p215', 'preop_spiral', 'preop'
        'p215', 'intraop1_spiral', 'intraop1'
        'p215', 'intraop2_spiral', 'intraop2'
        'p215', 'intraop3_spiral', 'intraop3'
        'p215', 'intraop4_spiral', 'intraop4'
        'p215', 'intraop5_spiral', 'intraop5'
        'p215', 'postop_spiral', 'postop'}
        
        {'p216', 'preop_spiral', 'preop'
        'p216', 'intraop1_spiral', 'intraop1'
        'p216', 'intraop2_spiral', 'intraop2'
        'p216', 'intraop3_spiral', 'intraop3'
        'p216', 'intraop4_spiral', 'intraop4'
        'p216', 'postop_spiral', 'postop'}
        
        {'p217', 'preop_spiral', 'preop'
        'p217', 'intraop1_spiral', 'intraop1'
        'p217', 'intraop2_spiral', 'intraop2'
        'p217', 'intraop3_spiral', 'intraop3'
        'p217', 'intraop4_spiral', 'intraop4'
        'p217', 'intraop5_spiral', 'intraop5'
        'p217', 'intraop6_spiral', 'intraop6'
        'p217', 'intraop7_spiral', 'intraop7'
        'p217', 'intraop8_spiral', 'intraop8'
        'p217', 'intraop9_spiral', 'intraop9'
        'p217', 'intraop10_spiral', 'intraop10'
        'p217', 'postop_spiral', 'postop'}
        
        {'p218', 'preop_spiral', 'preop'
        'p218', 'intraop1_spiral', 'intraop1'
        'p218', 'intraop2_spiral', 'intraop2'
        'p218', 'intraop3_spiral', 'intraop3'
        'p218', 'postop_spiral', 'postop'}

        {'p219', 'preop_spiral', 'preop'
        'p219', 'intraop1_spiral', 'intraop1'
        'p219', 'intraop2_spiral', 'intraop2'
        'p219', 'intraop3_spiral', 'intraop3'
        'p219', 'intraop4_spiral', 'intraop4'
        'p219', 'intraop5_spiral', 'intraop5'
        'p219', 'postop_spiral', 'postop'}

        {'p221', 'preop_spiral', 'preop'
        'p221', 'intraop1_spiral', 'intraop1'
        'p221', 'intraop2_spiral', 'intraop2'
        'p221', 'intraop3_spiral', 'intraop3'
        'p221', 'postop_spiral', 'postop'}
        
        % Load the postop month spirals
        {'p163_mo', 'postop_1mo_spiral', 'postop_month'}
        {'p165_mo', 'postop_9mo_spiral', 'postop_month'}
        {'p174_mo', 'postop_7mo_spiral', 'postop_month'}
        {'p183_mo', 'postop_7mo_spiral', 'postop_month'}
        {'p185_mo', 'postop_10mo_spiral', 'postop_month'}
        {'p193_mo', 'postop_10mo_spiral', 'postop_month'}
        {'p194_mo', 'postop_6mo_spiral', 'postop_month'}
        {'p196_mo', 'postop_10mo_spiral', 'postop_month'}
        {'p197_mo', 'postop_6mo_spiral', 'postop_month'}
        {'p198_mo', 'postop_3mo_spiral', 'postop_month'}
        {'p200_mo', 'postop_7mo_spiral', 'postop_month'}
        {'p201_mo', 'postop_11mo_spiral', 'postop_month'}
        {'p205_mo', 'postop_7mo_spiral', 'postop_month'}
        {'p213_mo', 'postop_6mo_spiral', 'postop_month'}
        {'p216_mo', 'postop_7mo_spiral', 'postop_month'}
        {'p219_mo', 'postop_7mo_spiral', 'postop_month'}
      };

%% Start analysis

for jj = 1:length(fls)
    disp(['Starting ', fls{jj}{1, 1}, ' (', num2str(jj), '/', num2str(length(fls)), ') ...'])
    fpath = ['../data/', fls{jj}{1, 1}, '/spiral/'];
    
    % Preprocess only if folder has not yet been preprocessed (.mat with
    % patient number does not exist    
    if ~exist([fpath, '../', fls{jj}{1, 1}, '_spiral.mat'], 'file')
        clear ii;

        % Note the import order to have if any problems arise
        import_order = fls{jj}(:, 3);

        % Save a temporary file - so that user can come back to
        % preprocessing later (if doesnt already exist)
        if ~exist([fpath, '../', fls{jj}{1, 1}, '_spiral_tmp.mat'], 'file')
            save([fpath, '../', fls{jj}{1, 1}, '_spiral_tmp.mat'], 'import_order')
        else
            load([fpath, '../', fls{jj}{1, 1}, '_spiral_tmp.mat'])
        end
        
        % Loop over the folder to process for each spiral in this patient
        display_num_segments;
        
        if ~exist('aa', 'var')
            disp('New analysis')
            for ii = 1:size(fls{jj}, 1)
                % Display progress
                disp(['  Image ', num2str(ii), '/', num2str(size(fls{jj}, 1))])
    
                % Import the file
                spiral_ims{ii} = im2double(rgb2gray(imread([fpath, fls{jj}{ii, 2}, '.png'])));
                
                % Choose the method
                figure(1); show(spiral_ims{ii})
                set(gcf, 'Windowstyle', 'docked')
                segment_method = input('Segment method ([1]=select (click) points, [2]=classify each point): ', 's');
                while ~strcmp(segment_method, '1') && ~strcmp(segment_method, '2')
                    segment_method = input('Segment method ([1]=select (click) points, [2]=classify each point): ', 's');
                end

                % Segment the spiral and save 
                if strcmp(segment_method, '1')
                    [spirals{ii}, crossing_points{ii}, template{ii}, center_template{ii}, center_spiral{ii}] = segment_spiral_select(spiral_ims{ii});
                else
                    [spirals{ii}, crossing_points{ii}, template{ii}, center_template{ii}, center_spiral{ii}] = segment_spiral(spiral_ims{ii});
                end

                % save to the tmp
                aa = ii + 1;
                save([fpath, '../', fls{jj}{1, 1}, '_spiral_tmp.mat'], '-append', 'aa', 'spiral_ims', 'spirals', 'import_order', 'crossing_points', 'template', 'center_template', 'center_spiral')
                disp(['Saved preprocess ', num2str(aa - 1)])
            end
        else
            disp('Continuing analysis ....')
            while aa <= size(fls{jj}, 1)

                % Display progress
                disp(['  Image ', num2str(aa), '/', num2str(size(fls{jj}, 1))])

                % Import the file
                spiral_ims{aa} = im2double(rgb2gray(imread([fpath, fls{jj}{aa, 2}, '.png'])));

                % Choose the method
                figure(1); show(spiral_ims{aa})
                set(gcf, 'Windowstyle', 'docked')
                segment_method = input('Segment method ([1]=select (click) points, [2]=classify each point): ', 's');
                while ~strcmp(segment_method, '1') && ~strcmp(segment_method, '2')
                    segment_method = input('Segment method ([1]=select (click) points, [2]=classify each point): ', 's');
                end

                % Segment the spiral and save
                if strcmp(segment_method, '1')
                    [spirals{aa}, crossing_points{aa}, template{aa}, center_template{aa}, center_spiral{aa}] = segment_spiral_select(spiral_ims{aa});
                else
                    [spirals{aa}, crossing_points{aa}, template{aa}, center_template{aa}, center_spiral{aa}] = segment_spiral(spiral_ims{aa});
                end

                % Increase the counter
                aa = aa + 1;

                % save to the tmp
                save([fpath, '../', fls{jj}{1, 1}, '_spiral_tmp.mat'], '-append', 'aa', 'spiral_ims', 'spirals', 'import_order', 'crossing_points', 'template', 'center_template', 'center_spiral')
                disp(['Saved preprocess ', num2str(aa - 1)])
            end
        end

        % Save the spirals in their own folder
        save([fpath, '../', fls{jj}{1, 1}, '_spiral.mat'], 'spiral_ims', 'spirals', 'import_order', 'crossing_points', 'template', 'center_template', 'center_spiral')
        clear spiral_ims spirals import_order template aa
    end
end

%% End of script actions
close all;
rmpath func/