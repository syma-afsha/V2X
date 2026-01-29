function [ST_SR_distances_m_assgn,PT_ST_distances_m_assgn,...
    PT_PR_distances_m_assgn,ST_PR_distances_m_assgn,PT_SR_distances_m_assgn,...
    ST_SR_distances_m_lngth,PT_ST_distances_m_lngth,PT_PR_distances_m_lngth,...
    ST_PR_distances_m_lngth,PT_SR_distances_m_lngth,...
    LOS_distances_m_assgn,NLOS_distances_m_assgn]=DistanceIndexDetermine(...
    ST_SR_distances_m,PT_ST_distances_m,PT_PR_distances_m,ST_PR_distances_m,...
    PT_SR_distances_m,PT_PR_NLOS_or_LOS,PT_ST_NLOS_or_LOS,PT_SR_NLOS_or_LOS,...
    ST_PR_NLOS_or_LOS,ST_SR_NLOS_or_LOS)

%% dividing by index size [we used 100m]
ST_SR_distances_m_indx = ceil(ST_SR_distances_m./100);
PT_ST_distances_m_indx = ceil(PT_ST_distances_m./100);
PT_PR_distances_m_indx = ceil(PT_PR_distances_m./100);
ST_PR_distances_m_indx = ceil(ST_PR_distances_m./100);
PT_SR_distances_m_indx = ceil(PT_SR_distances_m./100);

[row1,col1] = size(ST_SR_distances_m_indx);
[row2,col2] = size(PT_ST_distances_m_indx);
[row3,col3] = size(PT_PR_distances_m_indx);
[row4,col4] = size(ST_PR_distances_m_indx);
[row5,col5] = size(PT_SR_distances_m_indx);

ST_SR_distances_m_lngth = row1*col1;
PT_ST_distances_m_lngth = row2*col2;
PT_PR_distances_m_lngth = row3*col3;
ST_PR_distances_m_lngth = row4*col4;
PT_SR_distances_m_lngth = row5*col5;

ST_SR_distances_m_assgn = zeros(1,17);
PT_ST_distances_m_assgn = zeros(1,17);
PT_PR_distances_m_assgn = zeros(1,17);
ST_PR_distances_m_assgn = zeros(1,17);
PT_SR_distances_m_assgn = zeros(1,17);

LOS_distances_m_assgn = zeros(1,17);
NLOS_distances_m_assgn = zeros(1,17);

for row_cnt = 1:row1
    for col_cnt = 1:col1
        switch ST_SR_distances_m_indx(row_cnt,col_cnt)
            case 1
                ST_SR_distances_m_assgn(1) = ST_SR_distances_m_assgn(1) + 1;

                if ST_SR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(1) = LOS_distances_m_assgn(1) + 1;
                else
                    NLOS_distances_m_assgn(1) = NLOS_distances_m_assgn(1) + 1;
                end

            case 2
                ST_SR_distances_m_assgn(2) = ST_SR_distances_m_assgn(2) + 1;

                if ST_SR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(2) = LOS_distances_m_assgn(2) + 1;
                else
                    NLOS_distances_m_assgn(2) = NLOS_distances_m_assgn(2) + 1;
                end

            case 3
                ST_SR_distances_m_assgn(3) = ST_SR_distances_m_assgn(3) + 1;

                if ST_SR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(3) = LOS_distances_m_assgn(3) + 1;
                else
                    NLOS_distances_m_assgn(3) = NLOS_distances_m_assgn(3) + 1;
                end

            case 4
                ST_SR_distances_m_assgn(4) = ST_SR_distances_m_assgn(4) + 1;

                if ST_SR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(4) = LOS_distances_m_assgn(4) + 1;
                else
                    NLOS_distances_m_assgn(4) = NLOS_distances_m_assgn(4) + 1;
                end

            case 5
                ST_SR_distances_m_assgn(5) = ST_SR_distances_m_assgn(5) + 1;

                if ST_SR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(5) = LOS_distances_m_assgn(5) + 1;
                else
                    NLOS_distances_m_assgn(5) = NLOS_distances_m_assgn(5) + 1;
                end

            case 6
                ST_SR_distances_m_assgn(6) = ST_SR_distances_m_assgn(6) + 1;

                if ST_SR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(6) = LOS_distances_m_assgn(6) + 1;
                else
                    NLOS_distances_m_assgn(6) = NLOS_distances_m_assgn(6) + 1;
                end

            case 7
                ST_SR_distances_m_assgn(7) = ST_SR_distances_m_assgn(7) + 1;

                if ST_SR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(7) = LOS_distances_m_assgn(7) + 1;
                else
                    NLOS_distances_m_assgn(7) = NLOS_distances_m_assgn(7) + 1;
                end

            case 8
                ST_SR_distances_m_assgn(8) = ST_SR_distances_m_assgn(8) + 1;

                if ST_SR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(8) = LOS_distances_m_assgn(8) + 1;
                else
                    NLOS_distances_m_assgn(8) = NLOS_distances_m_assgn(8) + 1;
                end

            case 9
                ST_SR_distances_m_assgn(9) = ST_SR_distances_m_assgn(9) + 1;

                if ST_SR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(9) = LOS_distances_m_assgn(9) + 1;
                else
                    NLOS_distances_m_assgn(9) = NLOS_distances_m_assgn(9) + 1;
                end

            case 10
                ST_SR_distances_m_assgn(10) = ST_SR_distances_m_assgn(10) + 1;

                if ST_SR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(10) = LOS_distances_m_assgn(10) + 1;
                else
                    NLOS_distances_m_assgn(10) = NLOS_distances_m_assgn(10) + 1;
                end

            case 11
                ST_SR_distances_m_assgn(11) = ST_SR_distances_m_assgn(11) + 1;

                if ST_SR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(11) = LOS_distances_m_assgn(11) + 1;
                else
                    NLOS_distances_m_assgn(11) = NLOS_distances_m_assgn(11) + 1;
                end

            case 12
                ST_SR_distances_m_assgn(12) = ST_SR_distances_m_assgn(12) + 1;

                if ST_SR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(12) = LOS_distances_m_assgn(12) + 1;
                else
                    NLOS_distances_m_assgn(12) = NLOS_distances_m_assgn(12) + 1;
                end

            case 13
                ST_SR_distances_m_assgn(13) = ST_SR_distances_m_assgn(13) + 1;

                if ST_SR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(13) = LOS_distances_m_assgn(13) + 1;
                else
                    NLOS_distances_m_assgn(13) = NLOS_distances_m_assgn(13) + 1;
                end

            case 14
                ST_SR_distances_m_assgn(14) = ST_SR_distances_m_assgn(14) + 1;

                if ST_SR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(14) = LOS_distances_m_assgn(14) + 1;
                else
                    NLOS_distances_m_assgn(14) = NLOS_distances_m_assgn(14) + 1;
                end

            case 15
                ST_SR_distances_m_assgn(15) = ST_SR_distances_m_assgn(15) + 1;

                if ST_SR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(15) = LOS_distances_m_assgn(15) + 1;
                else
                    NLOS_distances_m_assgn(15) = NLOS_distances_m_assgn(15) + 1;
                end

            case 16
                ST_SR_distances_m_assgn(16) = ST_SR_distances_m_assgn(16) + 1;

                if ST_SR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(16) = LOS_distances_m_assgn(16) + 1;
                else
                    NLOS_distances_m_assgn(16) = NLOS_distances_m_assgn(16) + 1;
                end

            case 17
                ST_SR_distances_m_assgn(17) = ST_SR_distances_m_assgn(17) + 1;

                if ST_SR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(17) = LOS_distances_m_assgn(17) + 1;
                else
                    NLOS_distances_m_assgn(17) = NLOS_distances_m_assgn(17) + 1;
                end

        end
    end
end

for row_cnt = 1:row2
    for col_cnt = 1:col2
        switch PT_ST_distances_m_indx(row_cnt,col_cnt)
            case 1
                PT_ST_distances_m_assgn(1) = PT_ST_distances_m_assgn(1) + 1;

                if PT_ST_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(1) = LOS_distances_m_assgn(1) + 1;
                else
                    NLOS_distances_m_assgn(1) = NLOS_distances_m_assgn(1) + 1;
                end

            case 2
                PT_ST_distances_m_assgn(2) = PT_ST_distances_m_assgn(2) + 1;

                if PT_ST_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(2) = LOS_distances_m_assgn(2) + 1;
                else
                    NLOS_distances_m_assgn(2) = NLOS_distances_m_assgn(2) + 1;
                end

            case 3
                PT_ST_distances_m_assgn(3) = PT_ST_distances_m_assgn(3) + 1;

                if PT_ST_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(3) = LOS_distances_m_assgn(3) + 1;
                else
                    NLOS_distances_m_assgn(3) = NLOS_distances_m_assgn(3) + 1;
                end

            case 4
                PT_ST_distances_m_assgn(4) = PT_ST_distances_m_assgn(4) + 1;

                if PT_ST_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(4) = LOS_distances_m_assgn(4) + 1;
                else
                    NLOS_distances_m_assgn(4) = NLOS_distances_m_assgn(4) + 1;
                end

            case 5
                PT_ST_distances_m_assgn(5) = PT_ST_distances_m_assgn(5) + 1;

                if PT_ST_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(5) = LOS_distances_m_assgn(5) + 1;
                else
                    NLOS_distances_m_assgn(5) = NLOS_distances_m_assgn(5) + 1;
                end

            case 6
                PT_ST_distances_m_assgn(6) = PT_ST_distances_m_assgn(6) + 1;

                if PT_ST_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(6) = LOS_distances_m_assgn(6) + 1;
                else
                    NLOS_distances_m_assgn(6) = NLOS_distances_m_assgn(6) + 1;
                end

            case 7
                PT_ST_distances_m_assgn(7) = PT_ST_distances_m_assgn(7) + 1;

                if PT_ST_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(7) = LOS_distances_m_assgn(7) + 1;
                else
                    NLOS_distances_m_assgn(7) = NLOS_distances_m_assgn(7) + 1;
                end

            case 8
                PT_ST_distances_m_assgn(8) = PT_ST_distances_m_assgn(8) + 1;

                if PT_ST_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(8) = LOS_distances_m_assgn(8) + 1;
                else
                    NLOS_distances_m_assgn(8) = NLOS_distances_m_assgn(8) + 1;
                end

            case 9
                PT_ST_distances_m_assgn(9) = PT_ST_distances_m_assgn(9) + 1;

                if PT_ST_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(9) = LOS_distances_m_assgn(9) + 1;
                else
                    NLOS_distances_m_assgn(9) = NLOS_distances_m_assgn(9) + 1;
                end

            case 10
                PT_ST_distances_m_assgn(10) = PT_ST_distances_m_assgn(10) + 1;

                if PT_ST_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(10) = LOS_distances_m_assgn(10) + 1;
                else
                    NLOS_distances_m_assgn(10) = NLOS_distances_m_assgn(10) + 1;
                end

            case 11
                PT_ST_distances_m_assgn(11) = PT_ST_distances_m_assgn(11) + 1;

                if PT_ST_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(11) = LOS_distances_m_assgn(11) + 1;
                else
                    NLOS_distances_m_assgn(11) = NLOS_distances_m_assgn(11) + 1;
                end

            case 12
                PT_ST_distances_m_assgn(12) = PT_ST_distances_m_assgn(12) + 1;

                if PT_ST_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(12) = LOS_distances_m_assgn(12) + 1;
                else
                    NLOS_distances_m_assgn(12) = NLOS_distances_m_assgn(12) + 1;
                end

            case 13
                PT_ST_distances_m_assgn(13) = PT_ST_distances_m_assgn(13) + 1;

                if PT_ST_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(13) = LOS_distances_m_assgn(13) + 1;
                else
                    NLOS_distances_m_assgn(13) = NLOS_distances_m_assgn(13) + 1;
                end

            case 14
                PT_ST_distances_m_assgn(14) = PT_ST_distances_m_assgn(14) + 1;

                if PT_ST_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(14) = LOS_distances_m_assgn(14) + 1;
                else
                    NLOS_distances_m_assgn(14) = NLOS_distances_m_assgn(14) + 1;
                end

            case 15
                PT_ST_distances_m_assgn(15) = PT_ST_distances_m_assgn(15) + 1;

                if PT_ST_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(15) = LOS_distances_m_assgn(15) + 1;
                else
                    NLOS_distances_m_assgn(15) = NLOS_distances_m_assgn(15) + 1;
                end

            case 16
                PT_ST_distances_m_assgn(16) = PT_ST_distances_m_assgn(16) + 1;

                if PT_ST_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(16) = LOS_distances_m_assgn(16) + 1;
                else
                    NLOS_distances_m_assgn(16) = NLOS_distances_m_assgn(16) + 1;
                end

            case 17
                PT_ST_distances_m_assgn(17) = PT_ST_distances_m_assgn(17) + 1;

                if PT_ST_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(17) = LOS_distances_m_assgn(17) + 1;
                else
                    NLOS_distances_m_assgn(17) = NLOS_distances_m_assgn(17) + 1;
                end

        end
    end
end

for row_cnt = 1:row3
    for col_cnt = 1:col3
        switch PT_PR_distances_m_indx(row_cnt,col_cnt)
            case 1
                PT_PR_distances_m_assgn(1) = PT_PR_distances_m_assgn(1) + 1;

                if PT_PR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(1) = LOS_distances_m_assgn(1) + 1;
                else
                    NLOS_distances_m_assgn(1) = NLOS_distances_m_assgn(1) + 1;
                end

            case 2
                PT_PR_distances_m_assgn(2) = PT_PR_distances_m_assgn(2) + 1;

                if PT_PR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(2) = LOS_distances_m_assgn(2) + 1;
                else
                    NLOS_distances_m_assgn(2) = NLOS_distances_m_assgn(2) + 1;
                end

            case 3
                PT_PR_distances_m_assgn(3) = PT_PR_distances_m_assgn(3) + 1;

                if PT_PR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(3) = LOS_distances_m_assgn(3) + 1;
                else
                    NLOS_distances_m_assgn(3) = NLOS_distances_m_assgn(3) + 1;
                end

            case 4
                PT_PR_distances_m_assgn(4) = PT_PR_distances_m_assgn(4) + 1;

                if PT_PR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(4) = LOS_distances_m_assgn(4) + 1;
                else
                    NLOS_distances_m_assgn(4) = NLOS_distances_m_assgn(4) + 1;
                end

            case 5
                PT_PR_distances_m_assgn(5) = PT_PR_distances_m_assgn(5) + 1;

                if PT_PR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(5) = LOS_distances_m_assgn(5) + 1;
                else
                    NLOS_distances_m_assgn(5) = NLOS_distances_m_assgn(5) + 1;
                end

            case 6
                PT_PR_distances_m_assgn(6) = PT_PR_distances_m_assgn(6) + 1;

                if PT_PR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(6) = LOS_distances_m_assgn(6) + 1;
                else
                    NLOS_distances_m_assgn(6) = NLOS_distances_m_assgn(6) + 1;
                end

            case 7
                PT_PR_distances_m_assgn(7) = PT_PR_distances_m_assgn(7) + 1;

                if PT_PR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(7) = LOS_distances_m_assgn(7) + 1;
                else
                    NLOS_distances_m_assgn(7) = NLOS_distances_m_assgn(7) + 1;
                end

            case 8
                PT_PR_distances_m_assgn(8) = PT_PR_distances_m_assgn(8) + 1;

                if PT_PR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(8) = LOS_distances_m_assgn(8) + 1;
                else
                    NLOS_distances_m_assgn(8) = NLOS_distances_m_assgn(8) + 1;
                end

            case 9
                PT_PR_distances_m_assgn(9) = PT_PR_distances_m_assgn(9) + 1;

                if PT_PR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(9) = LOS_distances_m_assgn(9) + 1;
                else
                    NLOS_distances_m_assgn(9) = NLOS_distances_m_assgn(9) + 1;
                end

            case 10
                PT_PR_distances_m_assgn(10) = PT_PR_distances_m_assgn(10) + 1;

                if PT_PR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(10) = LOS_distances_m_assgn(10) + 1;
                else
                    NLOS_distances_m_assgn(10) = NLOS_distances_m_assgn(10) + 1;
                end

            case 11
                PT_PR_distances_m_assgn(11) = PT_PR_distances_m_assgn(11) + 1;

                if PT_PR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(11) = LOS_distances_m_assgn(11) + 1;
                else
                    NLOS_distances_m_assgn(11) = NLOS_distances_m_assgn(11) + 1;
                end

            case 12
                PT_PR_distances_m_assgn(12) = PT_PR_distances_m_assgn(12) + 1;

                if PT_PR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(12) = LOS_distances_m_assgn(12) + 1;
                else
                    NLOS_distances_m_assgn(12) = NLOS_distances_m_assgn(12) + 1;
                end

            case 13
                PT_PR_distances_m_assgn(13) = PT_PR_distances_m_assgn(13) + 1;

                if PT_PR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(13) = LOS_distances_m_assgn(13) + 1;
                else
                    NLOS_distances_m_assgn(13) = NLOS_distances_m_assgn(13) + 1;
                end

            case 14
                PT_PR_distances_m_assgn(14) = PT_PR_distances_m_assgn(14) + 1;

                if PT_PR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(14) = LOS_distances_m_assgn(14) + 1;
                else
                    NLOS_distances_m_assgn(14) = NLOS_distances_m_assgn(14) + 1;
                end

            case 15
                PT_PR_distances_m_assgn(15) = PT_PR_distances_m_assgn(15) + 1;

                if PT_PR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(15) = LOS_distances_m_assgn(15) + 1;
                else
                    NLOS_distances_m_assgn(15) = NLOS_distances_m_assgn(15) + 1;
                end

            case 16
                PT_PR_distances_m_assgn(16) = PT_PR_distances_m_assgn(16) + 1;

                if PT_PR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(16) = LOS_distances_m_assgn(16) + 1;
                else
                    NLOS_distances_m_assgn(16) = NLOS_distances_m_assgn(16) + 1;
                end

            case 17
                PT_PR_distances_m_assgn(17) = PT_PR_distances_m_assgn(17) + 1;

                if PT_PR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(17) = LOS_distances_m_assgn(17) + 1;
                else
                    NLOS_distances_m_assgn(17) = NLOS_distances_m_assgn(17) + 1;
                end

        end
    end
end

for row_cnt = 1:row4
    for col_cnt = 1:col4
        switch ST_PR_distances_m_indx(row_cnt,col_cnt)
            case 1
                ST_PR_distances_m_assgn(1) = ST_PR_distances_m_assgn(1) + 1;

                if ST_PR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(1) = LOS_distances_m_assgn(1) + 1;
                else
                    NLOS_distances_m_assgn(1) = NLOS_distances_m_assgn(1) + 1;
                end

            case 2
                ST_PR_distances_m_assgn(2) = ST_PR_distances_m_assgn(2) + 1;

                if ST_PR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(2) = LOS_distances_m_assgn(2) + 1;
                else
                    NLOS_distances_m_assgn(2) = NLOS_distances_m_assgn(2) + 1;
                end

            case 3
                ST_PR_distances_m_assgn(3) = ST_PR_distances_m_assgn(3) + 1;

                if ST_PR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(3) = LOS_distances_m_assgn(3) + 1;
                else
                    NLOS_distances_m_assgn(3) = NLOS_distances_m_assgn(3) + 1;
                end

            case 4
                ST_PR_distances_m_assgn(4) = ST_PR_distances_m_assgn(4) + 1;

                if ST_PR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(4) = LOS_distances_m_assgn(4) + 1;
                else
                    NLOS_distances_m_assgn(4) = NLOS_distances_m_assgn(4) + 1;
                end

            case 5
                ST_PR_distances_m_assgn(5) = ST_PR_distances_m_assgn(5) + 1;

                if ST_PR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(5) = LOS_distances_m_assgn(5) + 1;
                else
                    NLOS_distances_m_assgn(5) = NLOS_distances_m_assgn(5) + 1;
                end

            case 6
                ST_PR_distances_m_assgn(6) = ST_PR_distances_m_assgn(6) + 1;

                if ST_PR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(6) = LOS_distances_m_assgn(6) + 1;
                else
                    NLOS_distances_m_assgn(6) = NLOS_distances_m_assgn(6) + 1;
                end

            case 7
                ST_PR_distances_m_assgn(7) = ST_PR_distances_m_assgn(7) + 1;

                if ST_PR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(7) = LOS_distances_m_assgn(7) + 1;
                else
                    NLOS_distances_m_assgn(7) = NLOS_distances_m_assgn(7) + 1;
                end

            case 8
                ST_PR_distances_m_assgn(8) = ST_PR_distances_m_assgn(8) + 1;

                if ST_PR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(8) = LOS_distances_m_assgn(8) + 1;
                else
                    NLOS_distances_m_assgn(8) = NLOS_distances_m_assgn(8) + 1;
                end

            case 9
                ST_PR_distances_m_assgn(9) = ST_PR_distances_m_assgn(9) + 1;

                if ST_PR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(9) = LOS_distances_m_assgn(9) + 1;
                else
                    NLOS_distances_m_assgn(9) = NLOS_distances_m_assgn(9) + 1;
                end

            case 10
                ST_PR_distances_m_assgn(10) = ST_PR_distances_m_assgn(10) + 1;

                if ST_PR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(10) = LOS_distances_m_assgn(10) + 1;
                else
                    NLOS_distances_m_assgn(10) = NLOS_distances_m_assgn(10) + 1;
                end

            case 11
                ST_PR_distances_m_assgn(11) = ST_PR_distances_m_assgn(11) + 1;

                if ST_PR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(11) = LOS_distances_m_assgn(11) + 1;
                else
                    NLOS_distances_m_assgn(11) = NLOS_distances_m_assgn(11) + 1;
                end

            case 12
                ST_PR_distances_m_assgn(12) = ST_PR_distances_m_assgn(12) + 1;

                if ST_PR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(12) = LOS_distances_m_assgn(12) + 1;
                else
                    NLOS_distances_m_assgn(12) = NLOS_distances_m_assgn(12) + 1;
                end

            case 13
                ST_PR_distances_m_assgn(13) = ST_PR_distances_m_assgn(13) + 1;

                if ST_PR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(13) = LOS_distances_m_assgn(13) + 1;
                else
                    NLOS_distances_m_assgn(13) = NLOS_distances_m_assgn(13) + 1;
                end

            case 14
                ST_PR_distances_m_assgn(14) = ST_PR_distances_m_assgn(14) + 1;

                if ST_PR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(14) = LOS_distances_m_assgn(14) + 1;
                else
                    NLOS_distances_m_assgn(14) = NLOS_distances_m_assgn(14) + 1;
                end

            case 15
                ST_PR_distances_m_assgn(15) = ST_PR_distances_m_assgn(15) + 1;

                if ST_PR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(15) = LOS_distances_m_assgn(15) + 1;
                else
                    NLOS_distances_m_assgn(15) = NLOS_distances_m_assgn(15) + 1;
                end

            case 16
                ST_PR_distances_m_assgn(16) = ST_PR_distances_m_assgn(16) + 1;

                if ST_PR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(16) = LOS_distances_m_assgn(16) + 1;
                else
                    NLOS_distances_m_assgn(16) = NLOS_distances_m_assgn(16) + 1;
                end

            case 17
                ST_PR_distances_m_assgn(17) = ST_PR_distances_m_assgn(17) + 1;

                if ST_PR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(17) = LOS_distances_m_assgn(17) + 1;
                else
                    NLOS_distances_m_assgn(17) = NLOS_distances_m_assgn(17) + 1;
                end

        end
    end
end

for row_cnt = 1:row5
    for col_cnt = 1:col5
        switch PT_ST_distances_m_indx(row_cnt,col_cnt)
            case 1
                PT_SR_distances_m_assgn(1) = PT_SR_distances_m_assgn(1) + 1;

                if PT_SR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(1) = LOS_distances_m_assgn(1) + 1;
                else
                    NLOS_distances_m_assgn(1) = NLOS_distances_m_assgn(1) + 1;
                end

            case 2
                PT_SR_distances_m_assgn(2) = PT_SR_distances_m_assgn(2) + 1;

                if PT_SR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(2) = LOS_distances_m_assgn(2) + 1;
                else
                    NLOS_distances_m_assgn(2) = NLOS_distances_m_assgn(2) + 1;
                end

            case 3
                PT_SR_distances_m_assgn(3) = PT_SR_distances_m_assgn(3) + 1;

                if PT_SR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(3) = LOS_distances_m_assgn(3) + 1;
                else
                    NLOS_distances_m_assgn(3) = NLOS_distances_m_assgn(3) + 1;
                end

            case 4
                PT_SR_distances_m_assgn(4) = PT_SR_distances_m_assgn(4) + 1;

                if PT_SR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(4) = LOS_distances_m_assgn(4) + 1;
                else
                    NLOS_distances_m_assgn(4) = NLOS_distances_m_assgn(4) + 1;
                end

            case 5
                PT_SR_distances_m_assgn(5) = PT_SR_distances_m_assgn(5) + 1;

                if PT_SR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(5) = LOS_distances_m_assgn(5) + 1;
                else
                    NLOS_distances_m_assgn(5) = NLOS_distances_m_assgn(5) + 1;
                end

            case 6
                PT_SR_distances_m_assgn(6) = PT_SR_distances_m_assgn(6) + 1;

                if PT_SR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(6) = LOS_distances_m_assgn(6) + 1;
                else
                    NLOS_distances_m_assgn(6) = NLOS_distances_m_assgn(6) + 1;
                end

            case 7
                PT_SR_distances_m_assgn(7) = PT_SR_distances_m_assgn(7) + 1;

                if PT_SR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(7) = LOS_distances_m_assgn(7) + 1;
                else
                    NLOS_distances_m_assgn(7) = NLOS_distances_m_assgn(7) + 1;
                end

            case 8
                PT_SR_distances_m_assgn(8) = PT_SR_distances_m_assgn(8) + 1;

                if PT_SR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(8) = LOS_distances_m_assgn(8) + 1;
                else
                    NLOS_distances_m_assgn(8) = NLOS_distances_m_assgn(8) + 1;
                end

            case 9
                PT_SR_distances_m_assgn(9) = PT_SR_distances_m_assgn(9) + 1;

                if PT_SR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(9) = LOS_distances_m_assgn(9) + 1;
                else
                    NLOS_distances_m_assgn(9) = NLOS_distances_m_assgn(9) + 1;
                end

            case 10
                PT_SR_distances_m_assgn(10) = PT_SR_distances_m_assgn(10) + 1;

                if PT_SR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(10) = LOS_distances_m_assgn(10) + 1;
                else
                    NLOS_distances_m_assgn(10) = NLOS_distances_m_assgn(10) + 1;
                end

            case 11
                PT_SR_distances_m_assgn(11) = PT_SR_distances_m_assgn(11) + 1;

                if PT_SR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(11) = LOS_distances_m_assgn(11) + 1;
                else
                    NLOS_distances_m_assgn(11) = NLOS_distances_m_assgn(11) + 1;
                end

            case 12
                PT_SR_distances_m_assgn(12) = PT_SR_distances_m_assgn(12) + 1;

                if PT_SR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(12) = LOS_distances_m_assgn(12) + 1;
                else
                    NLOS_distances_m_assgn(12) = NLOS_distances_m_assgn(12) + 1;
                end

            case 13
                PT_SR_distances_m_assgn(13) = PT_SR_distances_m_assgn(13) + 1;

                if PT_SR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(13) = LOS_distances_m_assgn(13) + 1;
                else
                    NLOS_distances_m_assgn(13) = NLOS_distances_m_assgn(13) + 1;
                end

            case 14
                PT_SR_distances_m_assgn(14) = PT_SR_distances_m_assgn(14) + 1;

                if PT_SR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(14) = LOS_distances_m_assgn(14) + 1;
                else
                    NLOS_distances_m_assgn(14) = NLOS_distances_m_assgn(14) + 1;
                end

            case 15
                PT_SR_distances_m_assgn(15) = PT_SR_distances_m_assgn(15) + 1;

                if PT_SR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(15) = LOS_distances_m_assgn(15) + 1;
                else
                    NLOS_distances_m_assgn(15) = NLOS_distances_m_assgn(15) + 1;
                end

            case 16
                PT_SR_distances_m_assgn(16) = PT_SR_distances_m_assgn(16) + 1;

                if PT_SR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(16) = LOS_distances_m_assgn(16) + 1;
                else
                    NLOS_distances_m_assgn(16) = NLOS_distances_m_assgn(16) + 1;
                end

            case 17
                PT_SR_distances_m_assgn(17) = PT_SR_distances_m_assgn(17) + 1;

                if PT_SR_NLOS_or_LOS(row_cnt,col_cnt) == 1
                    LOS_distances_m_assgn(17) = LOS_distances_m_assgn(17) + 1;
                else
                    NLOS_distances_m_assgn(17) = NLOS_distances_m_assgn(17) + 1;
                end

        end
    end
end


