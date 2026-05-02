clc;
clear;

C = [1 2 3 0 0];
A = [1 2 0 1 0;
    3 0 4 0 1];

b = [20; 30];

[m, n] = size(A);
Y = [A b];

bv_index = n-m+1:n;

for s = 1:50
    Xb = Y(:, end);
    Cb = C(bv_index);

    z = Cb*Xb;
    ZjCj = Cb*Y(:, 1:n) - C;

    table = [ZjCj z; Y];
    disp('iteration')
    disp(table);

    if (all(ZjCj >= 0))
        sol = zeros(1,n);
        sol(bv_index) = Xb;
        
        disp(sol);
        disp(z)
        disp(table)
        break;
    else
        [~, Ev] = min(ZjCj);
        if (all(Y(:, Ev) <= 0))
            disp('unbounded');
            break;
        else
            for j = 1:m
                if (Y(j, Ev) > 0)
                    ratio(j) = Xb(j) / Y(j, Ev);
                else
                    ratio(j) = inf;
                end;
            end;
        end;

        [~, Lv] = min(ratio);
        bv_index(Lv) = Ev;
    end;
    pivot = Y(Lv, Ev);
    Y(Lv, :) = Y(Lv, :) / pivot;

    for i = 1:m
        if(i ~= Lv)
            Y(i,:) = Y(i,:)-Y(i, Ev)*Y(Lv, :);
        end;
    end;
end;