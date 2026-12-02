set input_text (string split \n <input.txt)
set numbers
set occurences
for num in $input_text
    if contains $num $numbers
        set i 1
        for n in $numbers
            if test $n = $num
                break
            end
            set i (math $i + 1)
        end
        set occurences[$i] (math $occurences[$i] + 1)
        continue
    else
        set -a numbers $num
        set -a occurences 1
    end
end

set -g h 0
set -g m 0
set -g l 0
set -g i 0

for o in $occurences
    set -g i (math $i + 1)

    if test $h = 0
        set -g h $i
        continue
    end
    if test $o -lt $occurences[$h]
        set -g l $m
        set -g m $h
        set -g h $i
        continue
    end

    if test $m = 0
        set -g m $i
        continue
    end
    if test $o -lt $occurences[$m]
        set -g l $m
        set -g m $i
        continue
    end

    if test $l = 0
        set -g l $i
        continue
    end
    if test $o -lt $occurences[$l]
        set -g l $i
        continue
    end

end

set result (math (math $numbers[$h] x $numbers[$m]) x $numbers[$l])
echo "Result: $result"
