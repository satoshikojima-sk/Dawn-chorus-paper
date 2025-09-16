%% Analysis Codes for "Rebound Singing for Vocal Exercise May Explain the Dawn Chorus"

%% Fig. 5A, 5B
% includes all 6 birds
close all; clear; clc;

% User Input
global_directory = 'D:\Ednei\02d - Dawn chorus songs\Simple time shift exp';
birdnames = {
'blk33ylw96' 
'blu13org33' 
'mgt23blk47' 
'mgt86slv6' 
'slv7blk55' 
'slv75blk78' 
};

conditions = {
'Early day'
'Normal day'
'Late day'
};

hourthreshold = 12;

% what_bird = 1;
% what_syllable = 'b';


% RUN

% ccdat_batch = cell(10, size(conditions, 1), size(birdnames,1));








BATCH_syll = [];

% for i_batch = what_bird % for i_batch = 1:size(birdnames, 1)
for i_batch = [1,2,3,4,5,6]%1:size(birdnames, 1)
    if (i_batch == 1)
        syll_list = ['b', 'c', 'd', 'f'];
    end
    if (i_batch == 2)
        syll_list = ['b', 'c'];
    end
    if (i_batch == 3)
        syll_list = ['a', 'b', 'c', 'd', 'e'];
    end
    if (i_batch == 4)
        syll_list = ['a', 'b', 'c'];
    end
    if (i_batch == 5)
        syll_list = ['a', 'b'];
    end
    if (i_batch == 6)
        syll_list = ['a', 'b'];
    end
    
    for l_batch = 1:length(syll_list)
        what_syllable = syll_list(l_batch);

    
    for j_batch = 1:size(conditions, 1)
        for k_batch = 1:size(   dir(   strcat(global_directory, '\', birdnames{i_batch}, ' - done\songs\', conditions{j_batch})   )   ,1) - 2;

file_name = strcat(global_directory, '\', birdnames{i_batch}, ' - done\songs\', conditions{j_batch}, '\', birdnames{i_batch}, '_', conditions{j_batch}, 32, num2str(k_batch), '\sl4dat.csv');

opts = detectImportOptions(file_name,"FileType","text");
% opts = setvaropts(opts,'DateTime','Type','char');
data_import = readtable(file_name, opts);

temp = table2array(data_import(:,2));
idx = [];
for i = 1:size(temp,1)
    if (   temp{i,1} == what_syllable    )
        idx = [idx; i];
    end
end

temp = char(table2array(data_import(idx, 1)));
hourvec = hours(duration(string(temp(:,12:19))));
if (i_batch == 4 | i_batch == 6)
    hourvec = mod(hourvec - 9, 24);
end

X = table2array(   data_import(idx, 6:32)   );
% X = table2array(   data_import(idx, 6:14)   );
% X = table2array(   data_import(idx, 15:23)   );
% X = table2array(   data_import(idx, 24:32)   );







if (j_batch == 1)
    X(find(hourvec > 4),:) = [];
    hourvec(find(hourvec > 4),:) = [];
    preidx = find(hourvec > 3);
end
if (j_batch == 2)
    X(find(hourvec > 7),:) = [];
    hourvec(find(hourvec > 7),:) = [];
    preidx = find(hourvec > 6);
end
if (j_batch == 3)
    X(find(hourvec > 10),:) = [];
    hourvec(find(hourvec > 10),:) = [];
    preidx = find(hourvec > 9);
end






% 
% preidx = find(hourvec > hourthreshold); %reference point
% 
% if (j_batch == 1)
%     preidx = find(hourvec > 3 & hourvec < 4);
% end
% if (j_batch == 2)
%     preidx = find(hourvec > 6 & hourvec < 7);
% end
% if (j_batch == 3)
%     preidx = find(hourvec > 9 & hourvec < 10);
% end



zX = [];
for i = 1:size(X,2)
    zX = [zX, normalize(X(:,i))];
end



% % correlation data
% cc = corr(zX');         % get correlation matrix
% cc(cc==1) = nan;        % remove self-to-self correlation
% ccdat = {[hourvec mean(cc(:,preidx),2,'omitnan')]}; % mean could be replaced with median

% ccdat = [];
% reference = mean(zX(preidx,:),   1);
% for i = 1:size(X,1)
% %     cc = corrcoef(zX(i,:), reference);
% %     ccdat = [ccdat;   hourvec(i,1), cc(1,2)];
% % 
%     cc = pdist2(zX(i,:), reference);
%     ccdat = [ccdat;   hourvec(i,1), cc];
% end
% % ccdat(find(isnan(ccdat) == 1), : ) = [];
% ccdat = {ccdat};

dstdat = [];
% D = pdist(zX,'cosine'); % get distance matrix
D = pdist(zX,'cosine'); % get distance matrix
S = squareform(D);
S(S==0) = nan;          % remove self-to-self distance
if (length(S) > 0)
    dstdat = {[hourvec mean(S(:,preidx),2,'omitnan')]}; % mean could be replaced with median
    ccdat = dstdat;



% ccdat = [];
% for i = 1:size(X,1)
%     temp = [];
%     for j = 1:size(preidx,1)
%         cc = corrcoef(zX(i,:), zX(preidx(j),:));
%         temp = [temp; cc(1,2)];
%     end
%     ccdat = [ccdat;   hourvec(i,1), mean(temp)];    
% end
% % ccdat(find(isnan(ccdat) == 1), : ) = [];
% ccdat = {ccdat};

% % cosine distance data
% D = pdist(zX,'cosine'); % get distance matrix
% S = squareform(D);
% S(S==0) = nan;          % remove self-to-self distance
% dstdat = {[hourvec mean(S(:,preidx),2,'omitnan')]}; % mean could be replaced with median

    % Update
        ccdat_batch{k_batch, j_batch, i_batch} = ccdat{1, 1};
end
    
        end %k_batch
    end %j_batch


    

figure('pos',[100,100,700,500]);
hold on;
median_param = 1000;
mov_param = 10;

ccdat_batch1 = [];
ccdat_batch2 = [];
ccdat_batch3 = [];
for i = 1:size(ccdat_batch, 1)
    ccdat_batch1 = [ccdat_batch1; ccdat_batch{i,1,i_batch}];
    ccdat_batch2 = [ccdat_batch2; ccdat_batch{i,2,i_batch}];
    ccdat_batch3 = [ccdat_batch3; ccdat_batch{i,3,i_batch}];
end

temp = ccdat_batch1;
    temp(find(isnan(temp(:,2)) == 1),:) = [];
temp = sortrows(temp,1);
  temp(find(temp(:,1) < 2), :) = [];
  temp(find(temp(:,1) > 4), :) = [];
hourvec = temp(:,1);
dsd = temp(:,2);
%   dsd = dsd / mean(   dsd(find(hourvec > 3))   );
h = scatter(hourvec, dsd);
h.SizeData = 1;
h.MarkerEdgeColor = 'b';
h.MarkerEdgeAlpha = 0.2;
% movdat = movmedian(dsd, median_param, "Endpoints", "shrink");
% movdat = movmean(dsd, median_param, "Endpoints", "shrink");
hourvec_new = [0:1/60:2]' + 2;
movdat = [];
for i = 1:size(hourvec_new,1)
    idx1 = find(hourvec > hourvec_new(i) - mov_param/60 & hourvec <= hourvec_new(i));
    idx2 = find(hourvec < hourvec_new(i) + mov_param/60 & hourvec > hourvec_new(i));
    idx = [];
    if (length(idx1) > 0 & length(idx2) > 0)
        idx = [idx1; idx2];
    else
        idx = [];
    end
    movdat = [movdat;   mean(dsd(idx),'omitnan')   ];
end
idx = find(isnan(movdat) == 1);
hourvec_new(idx) = [];
movdat(idx) = [];
h = plot(hourvec_new, movdat, 'b-');
set(h, 'LineWidth', 2);

temp = ccdat_batch2;
    temp(find(isnan(temp(:,2)) == 1),:) = [];
temp = sortrows(temp,1);
  temp(find(temp(:,1) < 5), :) = [];
  temp(find(temp(:,1) > 7), :) = [];
hourvec = temp(:,1);
dsd = temp(:,2);
%   dsd = dsd / mean(   dsd(find(hourvec > 6))   );
h = scatter(hourvec, dsd);
h.SizeData = 1;
h.MarkerEdgeColor = 'g';
h.MarkerEdgeAlpha = 0.2;
% movdat = movmedian(dsd, median_param, "Endpoints", "shrink");
% movdat = movmean(dsd, median_param, "Endpoints", "shrink");
hourvec_new = [0:1/60:2]' + 5;
movdat = [];
for i = 1:size(hourvec_new,1)
    idx1 = find(hourvec > hourvec_new(i) - mov_param/60 & hourvec <= hourvec_new(i));
    idx2 = find(hourvec < hourvec_new(i) + mov_param/60 & hourvec > hourvec_new(i));
    if (length(idx1) > 0 & length(idx2) > 0)
        idx = [idx1; idx2];
    else
        idx = [];
    end
    movdat = [movdat;   mean(dsd(idx),'omitnan')   ];
end
idx = find(isnan(movdat) == 1);
hourvec_new(idx) = [];
movdat(idx) = [];
h = plot(hourvec_new, movdat, 'g-');
set(h, 'LineWidth', 2);

temp = ccdat_batch3;
    temp(find(isnan(temp(:,2)) == 1),:) = [];
temp = sortrows(temp,1);
  temp(find(temp(:,1) < 8), :) = [];
  temp(find(temp(:,1) > 10), :) = [];
hourvec = temp(:,1);
dsd = temp(:,2);
%   dsd = dsd / mean(   dsd(find(hourvec > 9))   );
h = scatter(hourvec, dsd);
h.SizeData = 1;
h.MarkerEdgeColor = 'r';
h.MarkerEdgeAlpha = 0.2;
% movdat = movmedian(dsd, median_param, "Endpoints", "shrink");
% movdat = movmean(dsd, median_param, "Endpoints", "shrink");
hourvec_new = [0:1/60:2]' + 8;
movdat = [];
for i = 1:size(hourvec_new,1)
    idx1 = find(hourvec > hourvec_new(i) - mov_param/60 & hourvec <= hourvec_new(i));
    idx2 = find(hourvec < hourvec_new(i) + mov_param/60 & hourvec > hourvec_new(i));
    if (length(idx1) > 0 & length(idx2) > 0)
        idx = [idx1; idx2];
    else
        idx = [];
    end
    movdat = [movdat;   mean(dsd(idx),'omitnan')   ];
end
idx = find(isnan(movdat) == 1);
hourvec_new(idx) = [];
movdat(idx) = [];
h = plot(hourvec_new, movdat, 'r-');
set(h, 'LineWidth', 2);

































































batch_syll = [];
    

figure('pos',[800,100,400,800]);
hold on;
median_param = 1000;
mov_param = 10;

ccdat_batch1 = [];
ccdat_batch2 = [];
ccdat_batch3 = [];
for i = 1:size(ccdat_batch, 1)
    ccdat_batch1 = [ccdat_batch1; ccdat_batch{i,1,i_batch}];
    ccdat_batch2 = [ccdat_batch2; ccdat_batch{i,2,i_batch}];
    ccdat_batch3 = [ccdat_batch3; ccdat_batch{i,3,i_batch}];
end

temp = ccdat_batch1;
    temp(find(isnan(temp(:,2)) == 1),:) = [];
temp = sortrows(temp,1);
  temp(find(temp(:,1) < 2), :) = [];
  temp(find(temp(:,1) > 4), :) = [];
hourvec = temp(:,1) - 2;
dsd = temp(:,2);
h = scatter(hourvec, dsd);
h.SizeData = 1;
h.MarkerEdgeColor = 'b';
h.MarkerEdgeAlpha = 0.2;
%  = movmmovdatedian(dsd, median_param, "Endpoints", "shrink");
% movdat = movmean(dsd, median_param, "Endpoints", "shrink");
hourvec_new = [0:1/60:2]';
movdat = [];
for i = 1:size(hourvec_new,1)
    idx1 = find(hourvec > hourvec_new(i) - mov_param/60 & hourvec <= hourvec_new(i));
    idx2 = find(hourvec < hourvec_new(i) + mov_param/60 & hourvec > hourvec_new(i));
    if (length(idx1) > 0 & length(idx2) > 0)
        idx = [idx1; idx2];
    else
        idx = [];
    end
    movdat = [movdat;   mean(dsd(idx),'omitnan')   ];
end
idx = find(isnan(movdat) == 1);
hourvec_new(idx) = [];
movdat(idx) = [];
h = plot(hourvec_new, movdat, 'b-');
set(h, 'LineWidth', 2);

% idx = max(find(hourvec < 1));
% batch_syll = [batch_syll, mean(dsd(find(hourvec < 1))) / mean(dsd(find(hourvec > 1)))];
% batch_syll = [batch_syll, std(dsd(find(hourvec < 1))) / std(dsd(find(hourvec > 1)))];
% batch_syll = [batch_syll, std(dsd(find(hourvec < 1)))];
idx = max(find(hourvec_new < hourvec_new(1) + 30/60));
batch_syll = [batch_syll, (movdat(idx) - movdat(1)) / (hourvec_new(idx) - hourvec_new(1))];

temp = ccdat_batch2;
    temp(find(isnan(temp(:,2)) == 1),:) = [];
temp = sortrows(temp,1);
  temp(find(temp(:,1) < 5), :) = [];
  temp(find(temp(:,1) > 7), :) = [];
hourvec = temp(:,1) - 5;
dsd = temp(:,2);
h = scatter(hourvec, dsd);
h.SizeData = 1;
h.MarkerEdgeColor = 'g';
h.MarkerEdgeAlpha = 0.2;
% movdat = movmedian(dsd, median_param, "Endpoints", "shrink");
% movdat = movmean(dsd, median_param, "Endpoints", "shrink");
hourvec_new = [0:1/60:2]';
movdat = [];
for i = 1:size(hourvec_new,1)
    idx1 = find(hourvec > hourvec_new(i) - mov_param/60 & hourvec <= hourvec_new(i));
    idx2 = find(hourvec < hourvec_new(i) + mov_param/60 & hourvec > hourvec_new(i));
    if (length(idx1) > 0 & length(idx2) > 0)
        idx = [idx1; idx2];
    else
        idx = [];
    end
    movdat = [movdat;   mean(dsd(idx),'omitnan')   ];
end
idx = find(isnan(movdat) == 1);
hourvec_new(idx) = [];
movdat(idx) = [];
h = plot(hourvec_new, movdat, 'g-');
set(h, 'LineWidth', 2);

% idx = max(find(hourvec < 1));
% batch_syll = [batch_syll, mean(dsd(find(hourvec < 1))) / mean(dsd(find(hourvec > 1)))];
% batch_syll = [batch_syll, std(dsd(find(hourvec < 1))) / std(dsd(find(hourvec > 1)))];
% batch_syll = [batch_syll, std(dsd(find(hourvec < 1)))];
idx = max(find(hourvec_new < hourvec_new(1) + 30/60));
batch_syll = [batch_syll, (movdat(idx) - movdat(1)) / (hourvec_new(idx) - hourvec_new(1))];

temp = ccdat_batch3;
    temp(find(isnan(temp(:,2)) == 1),:) = [];
temp = sortrows(temp,1);
  temp(find(temp(:,1) < 8), :) = [];
  temp(find(temp(:,1) > 10), :) = [];
hourvec = temp(:,1) - 8;
dsd = temp(:,2);
h = scatter(hourvec, dsd);
h.SizeData = 1;
h.MarkerEdgeColor = 'r';
h.MarkerEdgeAlpha = 0.2;
% movdat = movmedian(dsd, median_param, "Endpoints", "shrink");
% movdat = movmean(dsd, median_param, "Endpoints", "shrink");
hourvec_new = [0:1/60:2]';
movdat = [];
for i = 1:size(hourvec_new,1)
    idx1 = find(hourvec > hourvec_new(i) - mov_param/60 & hourvec <= hourvec_new(i));
    idx2 = find(hourvec < hourvec_new(i) + mov_param/60 & hourvec > hourvec_new(i));
    if (length(idx1) > 0 & length(idx2) > 0)
        idx = [idx1; idx2];
    else
        idx = [];
    end
    movdat = [movdat;   mean(dsd(idx),'omitnan')   ];
end
idx = find(isnan(movdat) == 1);
hourvec_new(idx) = [];
movdat(idx) = [];
h = plot(hourvec_new, movdat, 'r-');
set(h, 'LineWidth', 2);

% idx = max(find(hourvec < 1));
% batch_syll = [batch_syll, mean(dsd(find(hourvec < 1))) / mean(dsd(find(hourvec > 1)))];
% batch_syll = [batch_syll, std(dsd(find(hourvec < 1))) / std(dsd(find(hourvec > 1)))];
% batch_syll = [batch_syll, std(dsd(find(hourvec < 1)))];
idx = max(find(hourvec_new < hourvec_new(1) + 30/60));
batch_syll = [batch_syll, (movdat(idx) - movdat(1)) / (hourvec_new(idx) - hourvec_new(1))];



BATCH_syll = [BATCH_syll; batch_syll];



    end %l_batch




end %i_batch

figure('pos',[1200,100,700,500]);
hold on;

object1 = BATCH_syll(:,1);
object2 = BATCH_syll(:,3);
h = scatter(object1, object2);
h.SizeData = 50;
h.MarkerEdgeColor = 'k';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'k';
hold on;
line([-100, 100], [-100, 100]);
xlim([   min([object1; object2]) - 0.1 * std([object1; object2]), max([object1; object2]) + 0.1 * std([object1; object2])   ]);
ylim([   min([object1; object2]) - 0.1 * std([object1; object2]), max([object1; object2]) + 0.1 * std([object1; object2])   ]);

% object1 = ones(size(BATCH_syll, 1),1);
% object2 = BATCH_syll(:,3) ./ BATCH_syll(:,1);

object1 = BATCH_syll(:,1);
object2 = BATCH_syll(:,3);
[h,p] = ttest(object1,object2);
disp(p);


% object1 = abs(BATCH_syll(:,1));
% object2 = abs(BATCH_syll(:,3));
% [h,p] = ttest(object1,object2);
% disp(p);




figure('pos',[1200,100,700,500]);
hold on;

object1 = BATCH_syll(:,1);
object2 = BATCH_syll(:,3);
h = scatter(object1(1:4), object2(1:4), 'o');
h.SizeData = 50;
h.MarkerEdgeColor = 'k';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'k';
h = scatter(object1(5:6), object2(5:6), '^');
h.SizeData = 50;
h.MarkerEdgeColor = 'k';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'k';
h = scatter(object1(7:11), object2(7:11), 'v');
h.SizeData = 50;
h.MarkerEdgeColor = 'k';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'k';
h = scatter(object1(12:14), object2(12:14), 'square');
h.SizeData = 50;
h.MarkerEdgeColor = 'k';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'k';
h = scatter(object1(15:16), object2(15:16), 'diamond');
h.SizeData = 50;
h.MarkerEdgeColor = 'k';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'k';
h = scatter(object1(17:18), object2(17:18), 'pentagram');
h.SizeData = 50;
h.MarkerEdgeColor = 'k';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'k';
line([-100, 100], [-100, 100]);
xlim([   min([object1; object2]) - 0.1 * std([object1; object2]), max([object1; object2]) + 0.1 * std([object1; object2])   ]);
ylim([   min([object1; object2]) - 0.1 * std([object1; object2]), max([object1; object2]) + 0.1 * std([object1; object2])   ]);

% object1 = ones(size(BATCH_syll, 1),1);
% object2 = BATCH_syll(:,3) ./ BATCH_syll(:,1);

object1 = BATCH_syll(:,1);
object2 = BATCH_syll(:,3);
[h,p] = ttest(object1,object2);
disp(p);


% 
% 
% figure('pos',[1200,100,700,500]);
% hold on;
% idx = find(object1 > 0 | object2 > 0);
% object1(idx) = [];
% object2(idx) = [];
% object1 = abs(object1);
% object2 = abs(object2);
% h = scatter(object1, object2);
% h.SizeData = 50;
% h.MarkerEdgeColor = 'k';
% h.MarkerEdgeAlpha = 1;
% h.MarkerFaceColor = 'k';
% hold on;
% line([-100, 100], [-100, 100]);
% xlim([   min([object1; object2]) - 0.1 * std([object1; object2]), max([object1; object2]) + 0.1 * std([object1; object2])   ]);
% ylim([   min([object1; object2]) - 0.1 * std([object1; object2]), max([object1; object2]) + 0.1 * std([object1; object2])   ]);
% [h,p] = ttest(object1,object2);
% disp(p);



%% Fig. 5C
% includes all 6 birds
close all; clear; clc;

% User Input
global_directory = 'D:\Ednei\02d - Dawn chorus songs\Simple time shift exp';
birdnames = {
'blk33ylw96' 
'blu13org33' 
'mgt23blk47' 
'mgt86slv6' 
'slv7blk55' 
'slv75blk78' 
};

conditions = {
'Early day'
'Normal day'
'Late day'
};

hourthreshold = 12;

% what_bird = 1;
% what_syllable = 'b';


% RUN

% ccdat_batch = cell(10, size(conditions, 1), size(birdnames,1));








BATCH_syll = [];
NUM_songs = [];
NUM_total = [];

% for i_batch = what_bird % for i_batch = 1:size(birdnames, 1)
for i_batch = [1,2,3,4,5,6]%1:size(birdnames, 1)
    if (i_batch == 1)
        syll_list = ['b', 'c', 'd', 'f'];
    end
    if (i_batch == 2)
        syll_list = ['b', 'c'];
    end
    if (i_batch == 3)
        syll_list = ['a', 'b', 'c', 'd', 'e'];
    end
    if (i_batch == 4)
        syll_list = ['a', 'b', 'c'];
    end
    if (i_batch == 5)
        syll_list = ['a', 'b'];
    end
    if (i_batch == 6)
        syll_list = ['a', 'b'];
    end
    
    for l_batch = 1:length(syll_list)
        what_syllable = syll_list(l_batch);

    
    for j_batch = 1:size(conditions, 1)
        for k_batch = 1:size(   dir(   strcat(global_directory, '\', birdnames{i_batch}, ' - done\songs\', conditions{j_batch})   )   ,1) - 2;

file_name = strcat(global_directory, '\', birdnames{i_batch}, ' - done\songs\', conditions{j_batch}, '\', birdnames{i_batch}, '_', conditions{j_batch}, 32, num2str(k_batch), '\sl4dat.csv');

opts = detectImportOptions(file_name,"FileType","text");
% opts = setvaropts(opts,'DateTime','Type','char');
data_import = readtable(file_name, opts);

temp = table2array(data_import(:,2));
idx = [];
for i = 1:size(temp,1)
    if (   temp{i,1} == what_syllable    )
        idx = [idx; i];
    end
end

temp = char(table2array(data_import(idx, 1)));
hourvec = hours(duration(string(temp(:,12:19))));
if (i_batch == 4 | i_batch == 6)
    hourvec = mod(hourvec - 9, 24);
end

X = table2array(   data_import(idx, 6:32)   );
% X = table2array(   data_import(idx, 6:14)   );
% X = table2array(   data_import(idx, 15:23)   );
% X = table2array(   data_import(idx, 24:32)   );






if (j_batch == 1)
    X(find(hourvec > 4),:) = [];
    hourvec(find(hourvec > 4),:) = [];
    preidx = find(hourvec > 3);
end
if (j_batch == 2)
    X(find(hourvec > 7),:) = [];
    hourvec(find(hourvec > 7),:) = [];
    preidx = find(hourvec > 6);
end
if (j_batch == 3)
    X(find(hourvec > 10),:) = [];
    hourvec(find(hourvec > 10),:) = [];
    preidx = find(hourvec > 9);
end






% 
% preidx = find(hourvec > hourthreshold); %reference point
% 
% if (j_batch == 1)
%     preidx = find(hourvec > 3 & hourvec < 4);
% end
% if (j_batch == 2)
%     preidx = find(hourvec > 6 & hourvec < 7);
% end
% if (j_batch == 3)
%     preidx = find(hourvec > 9 & hourvec < 10);
% end



zX = [];
for i = 1:size(X,2)
    zX = [zX, normalize(X(:,i))];
end



% % correlation data
% cc = corr(zX');         % get correlation matrix
% cc(cc==1) = nan;        % remove self-to-self correlation
% ccdat = {[hourvec mean(cc(:,preidx),2,'omitnan')]}; % mean could be replaced with median

% ccdat = [];
% reference = mean(zX(preidx,:),   1);
% for i = 1:size(X,1)
% %     cc = corrcoef(zX(i,:), reference);
% %     ccdat = [ccdat;   hourvec(i,1), cc(1,2)];
% % 
%     cc = pdist2(zX(i,:), reference);
%     ccdat = [ccdat;   hourvec(i,1), cc];
% end
% % ccdat(find(isnan(ccdat) == 1), : ) = [];
% ccdat = {ccdat};

dstdat = [];
% D = pdist(zX,'cosine'); % get distance matrix
D = pdist(zX,'cosine'); % get distance matrix
S = squareform(D);
S(S==0) = nan;          % remove self-to-self distance
if (length(S) > 0)
    dstdat = {[hourvec mean(S(:,preidx),2,'omitnan')]}; % mean could be replaced with median
    ccdat = dstdat;



% ccdat = [];
% for i = 1:size(X,1)
%     temp = [];
%     for j = 1:size(preidx,1)
%         cc = corrcoef(zX(i,:), zX(preidx(j),:));
%         temp = [temp; cc(1,2)];
%     end
%     ccdat = [ccdat;   hourvec(i,1), mean(temp)];    
% end
% % ccdat(find(isnan(ccdat) == 1), : ) = [];
% ccdat = {ccdat};

% % cosine distance data
% D = pdist(zX,'cosine'); % get distance matrix
% S = squareform(D);
% S(S==0) = nan;          % remove self-to-self distance
% dstdat = {[hourvec mean(S(:,preidx),2,'omitnan')]}; % mean could be replaced with median

    % Update
        ccdat_batch{k_batch, j_batch, i_batch} = ccdat{1, 1};
end
    
        end %k_batch
    end %j_batch


    

figure('pos',[100,100,700,500]);
hold on;
median_param = 1000;
mov_param = 10;

ccdat_batch1 = [];
ccdat_batch2 = [];
ccdat_batch3 = [];
for i = 1:size(ccdat_batch, 1)
    ccdat_batch1 = [ccdat_batch1; ccdat_batch{i,1,i_batch}];
    ccdat_batch2 = [ccdat_batch2; ccdat_batch{i,2,i_batch}];
    ccdat_batch3 = [ccdat_batch3; ccdat_batch{i,3,i_batch}];
end

temp = ccdat_batch1;
    temp(find(isnan(temp(:,2)) == 1),:) = [];
temp = sortrows(temp,1);
  temp(find(temp(:,1) < 2), :) = [];
  temp(find(temp(:,1) > 4), :) = [];
hourvec = temp(:,1);
dsd = temp(:,2);
%   dsd = dsd / mean(   dsd(find(hourvec > 3))   );
h = scatter(hourvec, dsd);
h.SizeData = 1;
h.MarkerEdgeColor = 'b';
h.MarkerEdgeAlpha = 0.2;
% movdat = movmedian(dsd, median_param, "Endpoints", "shrink");
% movdat = movmean(dsd, median_param, "Endpoints", "shrink");
hourvec_new = [0:1/60:2]' + 2;
movdat = [];
for i = 1:size(hourvec_new,1)
    idx1 = find(hourvec > hourvec_new(i) - mov_param/60 & hourvec <= hourvec_new(i));
    idx2 = find(hourvec < hourvec_new(i) + mov_param/60 & hourvec > hourvec_new(i));
    idx = [];
    if (length(idx1) > 0 & length(idx2) > 0)
        idx = [idx1; idx2];
    else
        idx = [];
    end
    movdat = [movdat;   mean(dsd(idx),'omitnan')   ];
end
idx = find(isnan(movdat) == 1);
hourvec_new(idx) = [];
movdat(idx) = [];
h = plot(hourvec_new, movdat, 'b-');
set(h, 'LineWidth', 2);

temp = ccdat_batch2;
    temp(find(isnan(temp(:,2)) == 1),:) = [];
temp = sortrows(temp,1);
  temp(find(temp(:,1) < 5), :) = [];
  temp(find(temp(:,1) > 7), :) = [];
hourvec = temp(:,1);
dsd = temp(:,2);
%   dsd = dsd / mean(   dsd(find(hourvec > 6))   );
h = scatter(hourvec, dsd);
h.SizeData = 1;
h.MarkerEdgeColor = 'g';
h.MarkerEdgeAlpha = 0.2;
% movdat = movmedian(dsd, median_param, "Endpoints", "shrink");
% movdat = movmean(dsd, median_param, "Endpoints", "shrink");
hourvec_new = [0:1/60:2]' + 5;
movdat = [];
for i = 1:size(hourvec_new,1)
    idx1 = find(hourvec > hourvec_new(i) - mov_param/60 & hourvec <= hourvec_new(i));
    idx2 = find(hourvec < hourvec_new(i) + mov_param/60 & hourvec > hourvec_new(i));
    if (length(idx1) > 0 & length(idx2) > 0)
        idx = [idx1; idx2];
    else
        idx = [];
    end
    movdat = [movdat;   mean(dsd(idx),'omitnan')   ];
end
idx = find(isnan(movdat) == 1);
hourvec_new(idx) = [];
movdat(idx) = [];
h = plot(hourvec_new, movdat, 'g-');
set(h, 'LineWidth', 2);

temp = ccdat_batch3;
    temp(find(isnan(temp(:,2)) == 1),:) = [];
temp = sortrows(temp,1);
  temp(find(temp(:,1) < 8), :) = [];
  temp(find(temp(:,1) > 10), :) = [];
hourvec = temp(:,1);
dsd = temp(:,2);
%   dsd = dsd / mean(   dsd(find(hourvec > 9))   );
h = scatter(hourvec, dsd);
h.SizeData = 1;
h.MarkerEdgeColor = 'r';
h.MarkerEdgeAlpha = 0.2;
% movdat = movmedian(dsd, median_param, "Endpoints", "shrink");
% movdat = movmean(dsd, median_param, "Endpoints", "shrink");
hourvec_new = [0:1/60:2]' + 8;
movdat = [];
for i = 1:size(hourvec_new,1)
    idx1 = find(hourvec > hourvec_new(i) - mov_param/60 & hourvec <= hourvec_new(i));
    idx2 = find(hourvec < hourvec_new(i) + mov_param/60 & hourvec > hourvec_new(i));
    if (length(idx1) > 0 & length(idx2) > 0)
        idx = [idx1; idx2];
    else
        idx = [];
    end
    movdat = [movdat;   mean(dsd(idx),'omitnan')   ];
end
idx = find(isnan(movdat) == 1);
hourvec_new(idx) = [];
movdat(idx) = [];
h = plot(hourvec_new, movdat, 'r-');
set(h, 'LineWidth', 2);

































































batch_syll = [];
num_songs = [];
num_total = [];
    

figure('pos',[800,100,400,800]);
hold on;
median_param = 1000;
mov_param = 10;

ccdat_batch1 = [];
ccdat_batch2 = [];
ccdat_batch3 = [];
for i = 1:size(ccdat_batch, 1)
    ccdat_batch1 = [ccdat_batch1; ccdat_batch{i,1,i_batch}];
    ccdat_batch2 = [ccdat_batch2; ccdat_batch{i,2,i_batch}];
    ccdat_batch3 = [ccdat_batch3; ccdat_batch{i,3,i_batch}];
end

temp = ccdat_batch1;
    temp(find(isnan(temp(:,2)) == 1),:) = [];
temp = sortrows(temp,1);
  temp(find(temp(:,1) < 2), :) = [];
  temp(find(temp(:,1) > 4), :) = [];
hourvec = temp(:,1) - 2;
dsd = temp(:,2);
h = scatter(hourvec, dsd);
h.SizeData = 1;
h.MarkerEdgeColor = 'b';
h.MarkerEdgeAlpha = 0.2;
%  = movmmovdatedian(dsd, median_param, "Endpoints", "shrink");
% movdat = movmean(dsd, median_param, "Endpoints", "shrink");
hourvec_new = [0:1/60:2]';
movdat = [];
for i = 1:size(hourvec_new,1)
    idx1 = find(hourvec > hourvec_new(i) - mov_param/60 & hourvec <= hourvec_new(i));
    idx2 = find(hourvec < hourvec_new(i) + mov_param/60 & hourvec > hourvec_new(i));
    if (length(idx1) > 0 & length(idx2) > 0)
        idx = [idx1; idx2];
    else
        idx = [];
    end
    movdat = [movdat;   mean(dsd(idx),'omitnan')   ];
end
idx = find(isnan(movdat) == 1);
hourvec_new(idx) = [];
movdat(idx) = [];
h = plot(hourvec_new, movdat, 'b-');
set(h, 'LineWidth', 2);

% idx = max(find(hourvec < 1));
% batch_syll = [batch_syll, mean(dsd(find(hourvec < 1))) / mean(dsd(find(hourvec > 1)))];
% batch_syll = [batch_syll, std(dsd(find(hourvec < 1))) / std(dsd(find(hourvec > 1)))];
% batch_syll = [batch_syll, std(dsd(find(hourvec < 1)))];
idx = max(find(hourvec_new < hourvec_new(1) + 30/60));
batch_syll = [batch_syll, (movdat(idx) - movdat(1)) / (hourvec_new(idx) - hourvec_new(1))];
num_songs = [num_songs, max(find(hourvec < hourvec(1) + 30/60))];
num_total = [num_total, size(hourvec, 1)];

temp = ccdat_batch2;
    temp(find(isnan(temp(:,2)) == 1),:) = [];
temp = sortrows(temp,1);
  temp(find(temp(:,1) < 5), :) = [];
  temp(find(temp(:,1) > 7), :) = [];
hourvec = temp(:,1) - 5;
dsd = temp(:,2);
h = scatter(hourvec, dsd);
h.SizeData = 1;
h.MarkerEdgeColor = 'g';
h.MarkerEdgeAlpha = 0.2;
% movdat = movmedian(dsd, median_param, "Endpoints", "shrink");
% movdat = movmean(dsd, median_param, "Endpoints", "shrink");
hourvec_new = [0:1/60:2]';
movdat = [];
for i = 1:size(hourvec_new,1)
    idx1 = find(hourvec > hourvec_new(i) - mov_param/60 & hourvec <= hourvec_new(i));
    idx2 = find(hourvec < hourvec_new(i) + mov_param/60 & hourvec > hourvec_new(i));
    if (length(idx1) > 0 & length(idx2) > 0)
        idx = [idx1; idx2];
    else
        idx = [];
    end
    movdat = [movdat;   mean(dsd(idx),'omitnan')   ];
end
idx = find(isnan(movdat) == 1);
hourvec_new(idx) = [];
movdat(idx) = [];
h = plot(hourvec_new, movdat, 'g-');
set(h, 'LineWidth', 2);

% idx = max(find(hourvec < 1));
% batch_syll = [batch_syll, mean(dsd(find(hourvec < 1))) / mean(dsd(find(hourvec > 1)))];
% batch_syll = [batch_syll, std(dsd(find(hourvec < 1))) / std(dsd(find(hourvec > 1)))];
% batch_syll = [batch_syll, std(dsd(find(hourvec < 1)))];
idx = max(find(hourvec_new < hourvec_new(1) + 30/60));
batch_syll = [batch_syll, (movdat(idx) - movdat(1)) / (hourvec_new(idx) - hourvec_new(1))];
num_songs = [num_songs, max(find(hourvec < hourvec(1) + 30/60))];
num_total = [num_total, size(hourvec, 1)];

temp = ccdat_batch3;
    temp(find(isnan(temp(:,2)) == 1),:) = [];
temp = sortrows(temp,1);
  temp(find(temp(:,1) < 8), :) = [];
  temp(find(temp(:,1) > 10), :) = [];
hourvec = temp(:,1) - 8;
dsd = temp(:,2);
h = scatter(hourvec, dsd);
h.SizeData = 1;
h.MarkerEdgeColor = 'r';
h.MarkerEdgeAlpha = 0.2;
% movdat = movmedian(dsd, median_param, "Endpoints", "shrink");
% movdat = movmean(dsd, median_param, "Endpoints", "shrink");
hourvec_new = [0:1/60:2]';
movdat = [];
for i = 1:size(hourvec_new,1)
    idx1 = find(hourvec > hourvec_new(i) - mov_param/60 & hourvec <= hourvec_new(i));
    idx2 = find(hourvec < hourvec_new(i) + mov_param/60 & hourvec > hourvec_new(i));
    if (length(idx1) > 0 & length(idx2) > 0)
        idx = [idx1; idx2];
    else
        idx = [];
    end
    movdat = [movdat;   mean(dsd(idx),'omitnan')   ];
end
idx = find(isnan(movdat) == 1);
hourvec_new(idx) = [];
movdat(idx) = [];
h = plot(hourvec_new, movdat, 'r-');
set(h, 'LineWidth', 2);

% idx = max(find(hourvec < 1));
% batch_syll = [batch_syll, mean(dsd(find(hourvec < 1))) / mean(dsd(find(hourvec > 1)))];
% batch_syll = [batch_syll, std(dsd(find(hourvec < 1))) / std(dsd(find(hourvec > 1)))];
% batch_syll = [batch_syll, std(dsd(find(hourvec < 1)))];
idx = max(find(hourvec_new < hourvec_new(1) + 30/60));
batch_syll = [batch_syll, (movdat(idx) - movdat(1)) / (hourvec_new(idx) - hourvec_new(1))];
num_songs = [num_songs, max(find(hourvec < hourvec(1) + 30/60))];
num_total = [num_total, size(hourvec, 1)];

BATCH_syll = [BATCH_syll; batch_syll];
NUM_songs = [NUM_songs; num_songs];
NUM_total = [NUM_total; num_total];


    end %l_batch




end %i_batch

figure('pos',[1200,100,700,500]);
hold on;

object1 = BATCH_syll(:,1);
object2 = BATCH_syll(:,3);
h = scatter(object1, object2);
h.SizeData = 50;
h.MarkerEdgeColor = 'k';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'k';
hold on;
line([-100, 100], [-100, 100]);
xlim([   min([object1; object2]) - 0.1 * std([object1; object2]), max([object1; object2]) + 0.1 * std([object1; object2])   ]);
ylim([   min([object1; object2]) - 0.1 * std([object1; object2]), max([object1; object2]) + 0.1 * std([object1; object2])   ]);

% object1 = ones(size(BATCH_syll, 1),1);
% object2 = BATCH_syll(:,3) ./ BATCH_syll(:,1);

object1 = BATCH_syll(:,1);
object2 = BATCH_syll(:,3);
[h,p] = ttest(object1,object2);
disp(p);


% object1 = abs(BATCH_syll(:,1));
% object2 = abs(BATCH_syll(:,3));
% [h,p] = ttest(object1,object2);
% disp(p);



% 
% 
% figure('pos',[1200,100,700,500]);
% hold on;
% idx = find(object1 > 0 | object2 > 0);
% object1(idx) = [];
% object2(idx) = [];
% object1 = abs(object1);
% object2 = abs(object2);
% h = scatter(object1, object2);
% h.SizeData = 50;
% h.MarkerEdgeColor = 'k';
% h.MarkerEdgeAlpha = 1;
% h.MarkerFaceColor = 'k';
% hold on;
% line([-100, 100], [-100, 100]);
% xlim([   min([object1; object2]) - 0.1 * std([object1; object2]), max([object1; object2]) + 0.1 * std([object1; object2])   ]);
% ylim([   min([object1; object2]) - 0.1 * std([object1; object2]), max([object1; object2]) + 0.1 * std([object1; object2])   ]);
% [h,p] = ttest(object1,object2);
% disp(p);
% 
% 



NUM_songs_total = NUM_songs ./ NUM_total;


figure('pos',[1200,100,700,500]);
hold on;

object1 = NUM_songs_total(:,1);
object2 = BATCH_syll(:,1);
h = scatter(object1, object2);
h.SizeData = 50;
h.MarkerEdgeColor = 'b';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'b';
hold on;
object1 = NUM_songs_total(:,3);
object2 = BATCH_syll(:,3);
h = scatter(object1, object2);
h.SizeData = 50;
h.MarkerEdgeColor = 'r';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'r';
hold on;
% object1 = NUM_songs_total(:,2);
% object2 = BATCH_syll(:,2);
% h = scatter(object1, object2);
% h.SizeData = 50;
% h.MarkerEdgeColor = 'g';
% h.MarkerEdgeAlpha = 1;
% h.MarkerFaceColor = 'g';


% object1 = [NUM_songs_total(:,1); NUM_songs_total(:,2); NUM_songs_total(:,3)];
% object2 = [BATCH_syll(:,1); BATCH_syll(:,2); BATCH_syll(:,3)];
object1 = [NUM_songs_total(:,1); NUM_songs_total(:,3)];
object2 = [BATCH_syll(:,1); BATCH_syll(:,3)];
[rho,p] = corr(object1,object2);
disp(p);



figure('pos',[1200,100,700,500]);
hold on;

object1 = BATCH_syll(:,1);
object2 = BATCH_syll(:,3);
h = scatter(object1, object2);
h.SizeData = 50;
h.MarkerEdgeColor = 'k';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'k';
hold on;
line([-100, 100], [-100, 100]);
xlim([   min([object1; object2]) - 0.1 * std([object1; object2]), max([object1; object2]) + 0.1 * std([object1; object2])   ]);
ylim([   min([object1; object2]) - 0.1 * std([object1; object2]), max([object1; object2]) + 0.1 * std([object1; object2])   ]);

% object1 = ones(size(BATCH_syll, 1),1);
% object2 = BATCH_syll(:,3) ./ BATCH_syll(:,1);

object1 = BATCH_syll(:,1);
object2 = BATCH_syll(:,3);
[h,p] = ttest(object1,object2);
disp(p);


% object1 = abs(BATCH_syll(:,1));
% object2 = abs(BATCH_syll(:,3));
% [h,p] = ttest(object1,object2);
% disp(p);








figure('pos',[1200,100,700,500]);
hold on;

object1 = BATCH_syll(:,1);
object2 = BATCH_syll(:,3);
h = scatter(object1(1:4), object2(1:4), 'o');
h.SizeData = 50;
h.MarkerEdgeColor = 'k';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'k';
h = scatter(object1(5:6), object2(5:6), '^');
h.SizeData = 50;
h.MarkerEdgeColor = 'k';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'k';
h = scatter(object1(7:11), object2(7:11), 'v');
h.SizeData = 50;
h.MarkerEdgeColor = 'k';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'k';
h = scatter(object1(12:14), object2(12:14), 'square');
h.SizeData = 50;
h.MarkerEdgeColor = 'k';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'k';
h = scatter(object1(15:16), object2(15:16), 'diamond');
h.SizeData = 50;
h.MarkerEdgeColor = 'k';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'k';
h = scatter(object1(17:18), object2(17:18), 'pentagram');
h.SizeData = 50;
h.MarkerEdgeColor = 'k';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'k';
line([-100, 100], [-100, 100]);
xlim([   min([object1; object2]) - 0.1 * std([object1; object2]), max([object1; object2]) + 0.1 * std([object1; object2])   ]);
ylim([   min([object1; object2]) - 0.1 * std([object1; object2]), max([object1; object2]) + 0.1 * std([object1; object2])   ]);

% object1 = ones(size(BATCH_syll, 1),1);
% object2 = BATCH_syll(:,3) ./ BATCH_syll(:,1);

object1 = BATCH_syll(:,1);
object2 = BATCH_syll(:,3);
[h,p] = ttest(object1,object2);
disp(p);

% % %


figure('pos',[1200,100,700,500]);
hold on;

object1 = NUM_songs_total(:,1);
object2 = BATCH_syll(:,1);
h = scatter(object1(1:4), object2(1:4), 'o');
h.SizeData = 50;
h.MarkerEdgeColor = 'b';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'b';
h = scatter(object1(5:6), object2(5:6), '^');
h.SizeData = 50;
h.MarkerEdgeColor = 'b';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'b';
h = scatter(object1(7:11), object2(7:11), 'v');
h.SizeData = 50;
h.MarkerEdgeColor = 'b';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'b';
h = scatter(object1(12:14), object2(12:14), 'square');
h.SizeData = 50;
h.MarkerEdgeColor = 'b';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'b';
h = scatter(object1(15:16), object2(15:16), 'diamond');
h.SizeData = 50;
h.MarkerEdgeColor = 'b';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'b';
h = scatter(object1(17:18), object2(17:18), 'pentagram');
h.SizeData = 50;
h.MarkerEdgeColor = 'b';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'b';
hold on;

object1 = NUM_songs_total(:,3);
object2 = BATCH_syll(:,3);
h = scatter(object1(1:4), object2(1:4), 'o');
h.SizeData = 50;
h.MarkerEdgeColor = 'r';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'r';
h = scatter(object1(5:6), object2(5:6), '^');
h.SizeData = 50;
h.MarkerEdgeColor = 'r';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'r';
h = scatter(object1(7:11), object2(7:11), 'v');
h.SizeData = 50;
h.MarkerEdgeColor = 'r';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'r';
h = scatter(object1(12:14), object2(12:14), 'square');
h.SizeData = 50;
h.MarkerEdgeColor = 'r';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'r';
h = scatter(object1(15:16), object2(15:16), 'diamond');
h.SizeData = 50;
h.MarkerEdgeColor = 'r';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'r';
h = scatter(object1(17:18), object2(17:18), 'pentagram');
h.SizeData = 50;
h.MarkerEdgeColor = 'r';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'r';
hold on;

object1 = NUM_songs_total(:,2);
object2 = BATCH_syll(:,2);
h = scatter(object1(1:4), object2(1:4), 'o');
h.SizeData = 50;
h.MarkerEdgeColor = 'g';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'g';
h = scatter(object1(5:6), object2(5:6), '^');
h.SizeData = 50;
h.MarkerEdgeColor = 'g';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'g';
h = scatter(object1(7:11), object2(7:11), 'v');
h.SizeData = 50;
h.MarkerEdgeColor = 'g';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'g';
h = scatter(object1(12:14), object2(12:14), 'square');
h.SizeData = 50;
h.MarkerEdgeColor = 'g';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'g';
h = scatter(object1(15:16), object2(15:16), 'diamond');
h.SizeData = 50;
h.MarkerEdgeColor = 'g';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'g';
h = scatter(object1(17:18), object2(17:18), 'pentagram');
h.SizeData = 50;
h.MarkerEdgeColor = 'g';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'g';


object1 = [NUM_songs_total(:,1); NUM_songs_total(:,2); NUM_songs_total(:,3)];
object2 = [BATCH_syll(:,1); BATCH_syll(:,2); BATCH_syll(:,3)];
[rho,p] = corr(object1,object2);
disp(p);


object1 = [NUM_songs_total(:,1); NUM_songs_total(:,3)];
object2 = [BATCH_syll(:,1); BATCH_syll(:,3)];
[rho,p] = corr(object1,object2);
disp(p);


%% Fig. 5D, 5E
% includes all 6 birds
close all; clear; clc;

% User Input
global_directory = 'D:\Ednei\02d - Dawn chorus songs\Simple time shift exp';
birdnames = {
'blk33ylw96' 
'blu13org33' 
'mgt23blk47' 
'mgt86slv6' 
'slv7blk55' 
'slv75blk78' 
};

conditions = {
'Early day'
'Normal day'
'Late day'
};

hourthreshold = 12;

% what_bird = 1;
% what_syllable = 'b';


% RUN

% ccdat_batch = cell(10, size(conditions, 1), size(birdnames,1));








BATCH_syll = [];
NUM_songs = [];

% for i_batch = what_bird % for i_batch = 1:size(birdnames, 1)
for i_batch = [1,2,3,4,5,6]%1:size(birdnames, 1)
    if (i_batch == 1)
        syll_list = ['b', 'c', 'd', 'f'];
    end
    if (i_batch == 2)
        syll_list = ['b', 'c'];
    end
    if (i_batch == 3)
        syll_list = ['a', 'b', 'c', 'd', 'e'];
    end
    if (i_batch == 4)
        syll_list = ['a', 'b', 'c'];
    end
    if (i_batch == 5)
        syll_list = ['a', 'b'];
    end
    if (i_batch == 6)
        syll_list = ['a', 'b'];
    end
    
    for l_batch = 1:length(syll_list)
        what_syllable = syll_list(l_batch);

    
    for j_batch = 1:size(conditions, 1)
        for k_batch = 1:size(   dir(   strcat(global_directory, '\', birdnames{i_batch}, ' - done\songs\', conditions{j_batch})   )   ,1) - 2;

file_name = strcat(global_directory, '\', birdnames{i_batch}, ' - done\songs\', conditions{j_batch}, '\', birdnames{i_batch}, '_', conditions{j_batch}, 32, num2str(k_batch), '\sl4dat.csv');

opts = detectImportOptions(file_name,"FileType","text");
% opts = setvaropts(opts,'DateTime','Type','char');
data_import = readtable(file_name, opts);

temp = table2array(data_import(:,2));
idx = [];
for i = 1:size(temp,1)
    if (   temp{i,1} == what_syllable    )
        idx = [idx; i];
    end
end

temp = char(table2array(data_import(idx, 1)));
hourvec = hours(duration(string(temp(:,12:19))));
if (i_batch == 4 | i_batch == 6)
    hourvec = mod(hourvec - 9, 24);
end

X = table2array(   data_import(idx, 6:32)   );
% X = table2array(   data_import(idx, 6:14)   );
% X = table2array(   data_import(idx, 15:23)   );
% X = table2array(   data_import(idx, 24:32)   );







if (j_batch == 1)
    X(find(hourvec > 4),:) = [];
    hourvec(find(hourvec > 4),:) = [];
    preidx = find(hourvec > 3);
end
if (j_batch == 2)
    X(find(hourvec > 7),:) = [];
    hourvec(find(hourvec > 7),:) = [];
    preidx = find(hourvec > 6);
end
if (j_batch == 3)
    X(find(hourvec > 10),:) = [];
    hourvec(find(hourvec > 10),:) = [];
    preidx = find(hourvec > 9);
end






% 
% preidx = find(hourvec > hourthreshold); %reference point
% 
% if (j_batch == 1)
%     preidx = find(hourvec > 3 & hourvec < 4);
% end
% if (j_batch == 2)
%     preidx = find(hourvec > 6 & hourvec < 7);
% end
% if (j_batch == 3)
%     preidx = find(hourvec > 9 & hourvec < 10);
% end



zX = [];
for i = 1:size(X,2)
    zX = [zX, normalize(X(:,i))];
end



% % correlation data
% cc = corr(zX');         % get correlation matrix
% cc(cc==1) = nan;        % remove self-to-self correlation
% ccdat = {[hourvec mean(cc(:,preidx),2,'omitnan')]}; % mean could be replaced with median

% ccdat = [];
% reference = mean(zX(preidx,:),   1);
% for i = 1:size(X,1)
% %     cc = corrcoef(zX(i,:), reference);
% %     ccdat = [ccdat;   hourvec(i,1), cc(1,2)];
% % 
%     cc = pdist2(zX(i,:), reference);
%     ccdat = [ccdat;   hourvec(i,1), cc];
% end
% % ccdat(find(isnan(ccdat) == 1), : ) = [];
% ccdat = {ccdat};

dstdat = [];
% D = pdist(zX,'cosine'); % get distance matrix
D = pdist(zX,'cosine'); % get distance matrix
S = squareform(D);
S(S==0) = nan;          % remove self-to-self distance
if (length(S) > 0)
    dstdat = {[hourvec mean(S(:,preidx),2,'omitnan')]}; % mean could be replaced with median
    ccdat = dstdat;



% ccdat = [];
% for i = 1:size(X,1)
%     temp = [];
%     for j = 1:size(preidx,1)
%         cc = corrcoef(zX(i,:), zX(preidx(j),:));
%         temp = [temp; cc(1,2)];
%     end
%     ccdat = [ccdat;   hourvec(i,1), mean(temp)];    
% end
% % ccdat(find(isnan(ccdat) == 1), : ) = [];
% ccdat = {ccdat};

% % cosine distance data
% D = pdist(zX,'cosine'); % get distance matrix
% S = squareform(D);
% S(S==0) = nan;          % remove self-to-self distance
% dstdat = {[hourvec mean(S(:,preidx),2,'omitnan')]}; % mean could be replaced with median

    % Update
        ccdat_batch{k_batch, j_batch, i_batch} = ccdat{1, 1};
end
    
        end %k_batch
    end %j_batch


    

figure('pos',[100,100,700,500]);
hold on;
median_param = 1000;
mov_param = 10;

ccdat_batch1 = [];
ccdat_batch2 = [];
ccdat_batch3 = [];
for i = 1:size(ccdat_batch, 1)
    ccdat_batch1 = [ccdat_batch1; ccdat_batch{i,1,i_batch}];
    ccdat_batch2 = [ccdat_batch2; ccdat_batch{i,2,i_batch}];
    ccdat_batch3 = [ccdat_batch3; ccdat_batch{i,3,i_batch}];
end

temp = ccdat_batch1;
    temp(find(isnan(temp(:,2)) == 1),:) = [];
temp = sortrows(temp,1);
  temp(find(temp(:,1) < 2), :) = [];
  temp(find(temp(:,1) > 4), :) = [];
hourvec = temp(:,1);
dsd = temp(:,2);
%   dsd = dsd / mean(   dsd(find(hourvec > 3))   );
h = scatter(hourvec, dsd);
h.SizeData = 1;
h.MarkerEdgeColor = 'b';
h.MarkerEdgeAlpha = 0.2;
% movdat = movmedian(dsd, median_param, "Endpoints", "shrink");
% movdat = movmean(dsd, median_param, "Endpoints", "shrink");
hourvec_new = [0:1/60:2]' + 2;
movdat = [];
for i = 1:size(hourvec_new,1)
    idx1 = find(hourvec > hourvec_new(i) - mov_param/60 & hourvec <= hourvec_new(i));
    idx2 = find(hourvec < hourvec_new(i) + mov_param/60 & hourvec > hourvec_new(i));
    idx = [];
    if (length(idx1) > 0 & length(idx2) > 0)
        idx = [idx1; idx2];
    else
        idx = [];
    end
    movdat = [movdat;   mean(dsd(idx),'omitnan')   ];
end
idx = find(isnan(movdat) == 1);
hourvec_new(idx) = [];
movdat(idx) = [];
h = plot(hourvec_new, movdat, 'b-');
set(h, 'LineWidth', 2);

temp = ccdat_batch2;
    temp(find(isnan(temp(:,2)) == 1),:) = [];
temp = sortrows(temp,1);
  temp(find(temp(:,1) < 5), :) = [];
  temp(find(temp(:,1) > 7), :) = [];
hourvec = temp(:,1);
dsd = temp(:,2);
%   dsd = dsd / mean(   dsd(find(hourvec > 6))   );
h = scatter(hourvec, dsd);
h.SizeData = 1;
h.MarkerEdgeColor = 'g';
h.MarkerEdgeAlpha = 0.2;
% movdat = movmedian(dsd, median_param, "Endpoints", "shrink");
% movdat = movmean(dsd, median_param, "Endpoints", "shrink");
hourvec_new = [0:1/60:2]' + 5;
movdat = [];
for i = 1:size(hourvec_new,1)
    idx1 = find(hourvec > hourvec_new(i) - mov_param/60 & hourvec <= hourvec_new(i));
    idx2 = find(hourvec < hourvec_new(i) + mov_param/60 & hourvec > hourvec_new(i));
    if (length(idx1) > 0 & length(idx2) > 0)
        idx = [idx1; idx2];
    else
        idx = [];
    end
    movdat = [movdat;   mean(dsd(idx),'omitnan')   ];
end
idx = find(isnan(movdat) == 1);
hourvec_new(idx) = [];
movdat(idx) = [];
h = plot(hourvec_new, movdat, 'g-');
set(h, 'LineWidth', 2);

temp = ccdat_batch3;
    temp(find(isnan(temp(:,2)) == 1),:) = [];
temp = sortrows(temp,1);
  temp(find(temp(:,1) < 8), :) = [];
  temp(find(temp(:,1) > 10), :) = [];
hourvec = temp(:,1);
dsd = temp(:,2);
%   dsd = dsd / mean(   dsd(find(hourvec > 9))   );
h = scatter(hourvec, dsd);
h.SizeData = 1;
h.MarkerEdgeColor = 'r';
h.MarkerEdgeAlpha = 0.2;
% movdat = movmedian(dsd, median_param, "Endpoints", "shrink");
% movdat = movmean(dsd, median_param, "Endpoints", "shrink");
hourvec_new = [0:1/60:2]' + 8;
movdat = [];
for i = 1:size(hourvec_new,1)
    idx1 = find(hourvec > hourvec_new(i) - mov_param/60 & hourvec <= hourvec_new(i));
    idx2 = find(hourvec < hourvec_new(i) + mov_param/60 & hourvec > hourvec_new(i));
    if (length(idx1) > 0 & length(idx2) > 0)
        idx = [idx1; idx2];
    else
        idx = [];
    end
    movdat = [movdat;   mean(dsd(idx),'omitnan')   ];
end
idx = find(isnan(movdat) == 1);
hourvec_new(idx) = [];
movdat(idx) = [];
h = plot(hourvec_new, movdat, 'r-');
set(h, 'LineWidth', 2);

































































batch_syll = [];
num_songs = [];
    

figure('pos',[800,100,400,800]);
hold on;
median_param = 1000;
mov_param = 10;

ccdat_batch1 = [];
ccdat_batch2 = [];
ccdat_batch3 = [];
for i = 1:size(ccdat_batch, 1)
    ccdat_batch1 = [ccdat_batch1; ccdat_batch{i,1,i_batch}];
    ccdat_batch2 = [ccdat_batch2; ccdat_batch{i,2,i_batch}];
    ccdat_batch3 = [ccdat_batch3; ccdat_batch{i,3,i_batch}];
end

temp = ccdat_batch1;
    temp(find(isnan(temp(:,2)) == 1),:) = [];
temp = sortrows(temp,1);
  temp(find(temp(:,1) < 2), :) = [];
  temp(find(temp(:,1) > 4), :) = [];
hourvec = temp(:,1) - 2;
dsd = temp(:,2);
% h = scatter(hourvec, dsd);
% h.SizeData = 1;
% h.MarkerEdgeColor = 'b';
% h.MarkerEdgeAlpha = 0.2;
h = scatter([1:size(dsd)]', dsd);
h.SizeData = 1;
h.MarkerEdgeColor = 'b';
h.MarkerEdgeAlpha = 0.2;
%  = movmmovdatedian(dsd, median_param, "Endpoints", "shrink");
% movdat = movmean(dsd, median_param, "Endpoints", "shrink");
hourvec_new = [0:1/60:2]';
movdat = [];
for i = 1:size(hourvec_new,1)
    idx1 = find(hourvec > hourvec_new(i) - mov_param/60 & hourvec <= hourvec_new(i));
    idx2 = find(hourvec < hourvec_new(i) + mov_param/60 & hourvec > hourvec_new(i));
    if (length(idx1) > 0 & length(idx2) > 0)
        idx = [idx1; idx2];
    else
        idx = [];
    end
    movdat = [movdat;   mean(dsd(idx),'omitnan')   ];
end
idx = find(isnan(movdat) == 1);
hourvec_new(idx) = [];
movdat(idx) = [];
movdat_old = movmean(dsd, median_param, "Endpoints", "shrink");
h = plot([1:size(movdat_old)]', movdat_old, 'b-');
set(h, 'LineWidth', 2);

% idx = max(find(hourvec < 1));
% batch_syll = [batch_syll, mean(dsd(find(hourvec < 1))) / mean(dsd(find(hourvec > 1)))];
% batch_syll = [batch_syll, std(dsd(find(hourvec < 1))) / std(dsd(find(hourvec > 1)))];
% batch_syll = [batch_syll, std(dsd(find(hourvec < 1)))];
idx = max(find(hourvec_new < hourvec_new(1) + 30/60));
batch_syll = [batch_syll, (movdat_old(1000) - movdat_old(1)) / (1000 - 1)];
num_songs = [num_songs, max(find(hourvec < hourvec(1) + 30/60))];

temp = ccdat_batch2;
    temp(find(isnan(temp(:,2)) == 1),:) = [];
temp = sortrows(temp,1);
  temp(find(temp(:,1) < 5), :) = [];
  temp(find(temp(:,1) > 7), :) = [];
hourvec = temp(:,1) - 5;
dsd = temp(:,2);
% h = scatter(hourvec, dsd);
% h.SizeData = 1;
% h.MarkerEdgeColor = 'g';
% h.MarkerEdgeAlpha = 0.2;
h = scatter([1:size(dsd)]', dsd);
h.SizeData = 1;
h.MarkerEdgeColor = 'g';
h.MarkerEdgeAlpha = 0.2;
% movdat = movmedian(dsd, median_param, "Endpoints", "shrink");
% movdat = movmean(dsd, median_param, "Endpoints", "shrink");
hourvec_new = [0:1/60:2]';
movdat = [];
for i = 1:size(hourvec_new,1)
    idx1 = find(hourvec > hourvec_new(i) - mov_param/60 & hourvec <= hourvec_new(i));
    idx2 = find(hourvec < hourvec_new(i) + mov_param/60 & hourvec > hourvec_new(i));
    if (length(idx1) > 0 & length(idx2) > 0)
        idx = [idx1; idx2];
    else
        idx = [];
    end
    movdat = [movdat;   mean(dsd(idx),'omitnan')   ];
end
idx = find(isnan(movdat) == 1);
hourvec_new(idx) = [];
movdat(idx) = [];
movdat_old = movmean(dsd, median_param, "Endpoints", "shrink");
h = plot([1:size(movdat_old)]', movdat_old, 'g-');
set(h, 'LineWidth', 2);

% idx = max(find(hourvec < 1));
% batch_syll = [batch_syll, mean(dsd(find(hourvec < 1))) / mean(dsd(find(hourvec > 1)))];
% batch_syll = [batch_syll, std(dsd(find(hourvec < 1))) / std(dsd(find(hourvec > 1)))];
% batch_syll = [batch_syll, std(dsd(find(hourvec < 1)))];
idx = max(find(hourvec_new < hourvec_new(1) + 30/60));
batch_syll = [batch_syll, (movdat_old(1000) - movdat_old(1)) / (1000 - 1)];
num_songs = [num_songs, max(find(hourvec < hourvec(1) + 30/60))];

temp = ccdat_batch3;
    temp(find(isnan(temp(:,2)) == 1),:) = [];
temp = sortrows(temp,1);
  temp(find(temp(:,1) < 8), :) = [];
  temp(find(temp(:,1) > 10), :) = [];
hourvec = temp(:,1) - 8;
dsd = temp(:,2);
% h = scatter(hourvec, dsd);
% h.SizeData = 1;
% h.MarkerEdgeColor = 'r';
% h.MarkerEdgeAlpha = 0.2;
h = scatter([1:size(dsd)]', dsd);
h.SizeData = 1;
h.MarkerEdgeColor = 'r';
h.MarkerEdgeAlpha = 0.2;
% movdat = movmedian(dsd, median_param, "Endpoints", "shrink");
% movdat = movmean(dsd, median_param, "Endpoints", "shrink");
hourvec_new = [0:1/60:2]';
movdat = [];
for i = 1:size(hourvec_new,1)
    idx1 = find(hourvec > hourvec_new(i) - mov_param/60 & hourvec <= hourvec_new(i));
    idx2 = find(hourvec < hourvec_new(i) + mov_param/60 & hourvec > hourvec_new(i));
    if (length(idx1) > 0 & length(idx2) > 0)
        idx = [idx1; idx2];
    else
        idx = [];
    end
    movdat = [movdat;   mean(dsd(idx),'omitnan')   ];
end
idx = find(isnan(movdat) == 1);
hourvec_new(idx) = [];
movdat(idx) = [];
movdat_old = movmean(dsd, median_param, "Endpoints", "shrink");
h = plot([1:size(movdat_old)]', movdat_old, 'r-');
set(h, 'LineWidth', 2);

% idx = max(find(hourvec < 1));
% batch_syll = [batch_syll, mean(dsd(find(hourvec < 1))) / mean(dsd(find(hourvec > 1)))];
% batch_syll = [batch_syll, std(dsd(find(hourvec < 1))) / std(dsd(find(hourvec > 1)))];
% batch_syll = [batch_syll, std(dsd(find(hourvec < 1)))];
idx = max(find(hourvec_new < hourvec_new(1) + 30/60));
batch_syll = [batch_syll, (movdat_old(1000) - movdat_old(1)) / (1000 - 1)];
num_songs = [num_songs, max(find(hourvec < hourvec(1) + 30/60))];


BATCH_syll = [BATCH_syll; batch_syll];
NUM_songs = [NUM_songs; num_songs];



    end %l_batch




end %i_batch

figure('pos',[1200,100,700,500]);
hold on;

object1 = BATCH_syll(:,1);
object2 = BATCH_syll(:,3);
h = scatter(object1, object2);
h.SizeData = 50;
h.MarkerEdgeColor = 'k';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'k';
hold on;
line([-100, 100], [-100, 100]);
xlim([   min([object1; object2]) - 0.1 * std([object1; object2]), max([object1; object2]) + 0.1 * std([object1; object2])   ]);
ylim([   min([object1; object2]) - 0.1 * std([object1; object2]), max([object1; object2]) + 0.1 * std([object1; object2])   ]);

% object1 = ones(size(BATCH_syll, 1),1);
% object2 = BATCH_syll(:,3) ./ BATCH_syll(:,1);

object1 = BATCH_syll(:,1);
object2 = BATCH_syll(:,3);
[h,p] = ttest(object1,object2);
disp(p);


% object1 = abs(BATCH_syll(:,1));
% object2 = abs(BATCH_syll(:,3));
% [h,p] = ttest(object1,object2);
% disp(p);








figure('pos',[1200,100,700,500]);
hold on;

object1 = BATCH_syll(:,1);
object2 = BATCH_syll(:,3);
h = scatter(object1(1:4), object2(1:4), 'o');
h.SizeData = 50;
h.MarkerEdgeColor = 'k';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'k';
h = scatter(object1(5:6), object2(5:6), '^');
h.SizeData = 50;
h.MarkerEdgeColor = 'k';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'k';
h = scatter(object1(7:11), object2(7:11), 'v');
h.SizeData = 50;
h.MarkerEdgeColor = 'k';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'k';
h = scatter(object1(12:14), object2(12:14), 'square');
h.SizeData = 50;
h.MarkerEdgeColor = 'k';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'k';
h = scatter(object1(15:16), object2(15:16), 'diamond');
h.SizeData = 50;
h.MarkerEdgeColor = 'k';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'k';
h = scatter(object1(17:18), object2(17:18), 'pentagram');
h.SizeData = 50;
h.MarkerEdgeColor = 'k';
h.MarkerEdgeAlpha = 1;
h.MarkerFaceColor = 'k';
line([-100, 100], [-100, 100]);
xlim([   min([object1; object2]) - 0.1 * std([object1; object2]), max([object1; object2]) + 0.1 * std([object1; object2])   ]);
ylim([   min([object1; object2]) - 0.1 * std([object1; object2]), max([object1; object2]) + 0.1 * std([object1; object2])   ]);

% object1 = ones(size(BATCH_syll, 1),1);
% object2 = BATCH_syll(:,3) ./ BATCH_syll(:,1);

object1 = BATCH_syll(:,1);
object2 = BATCH_syll(:,3);
[h,p] = ttest(object1,object2);
disp(p);



% 
% 
% figure('pos',[1200,100,700,500]);
% hold on;
% idx = find(object1 > 0 | object2 > 0);
% object1(idx) = [];
% object2(idx) = [];
% object1 = abs(object1);
% object2 = abs(object2);
% h = scatter(object1, object2);
% h.SizeData = 50;
% h.MarkerEdgeColor = 'k';
% h.MarkerEdgeAlpha = 1;
% h.MarkerFaceColor = 'k';
% hold on;
% line([-100, 100], [-100, 100]);
% xlim([   min([object1; object2]) - 0.1 * std([object1; object2]), max([object1; object2]) + 0.1 * std([object1; object2])   ]);
% ylim([   min([object1; object2]) - 0.1 * std([object1; object2]), max([object1; object2]) + 0.1 * std([object1; object2])   ]);
% [h,p] = ttest(object1,object2);
% disp(p);
% 
% 
% 
% 




% figure('pos',[1200,100,700,500]);
% hold on;
% 
% object1 = NUM_songs(:,1);
% object2 = BATCH_syll(:,1);
% h = scatter(object1, object2);
% h.SizeData = 50;
% h.MarkerEdgeColor = 'b';
% h.MarkerEdgeAlpha = 1;
% h.MarkerFaceColor = 'b';
% hold on;
% object1 = NUM_songs(:,3);
% object2 = BATCH_syll(:,3);
% h = scatter(object1, object2);
% h.SizeData = 50;
% h.MarkerEdgeColor = 'r';
% h.MarkerEdgeAlpha = 1;
% h.MarkerFaceColor = 'r';
% 
% object1 = [NUM_songs(:,1); NUM_songs(:,3)];
% object2 = [BATCH_syll(:,1); BATCH_syll(:,3)];
% [h,p] = ttest(object1,object2);
% disp(p);
% 


%% The End
