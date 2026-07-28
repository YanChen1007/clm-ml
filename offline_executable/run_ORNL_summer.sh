#!/bin/bash

exe=./prgm.exe
template=nl.ORNL

for year in {2018..2023}; do

    for month in 06 07 08; do

        if [ "$month" = "06" ]; then
            ndays=30
        else
            ndays=31
        fi

        start=${year}${month}01

        cp $template nl.run

        sed -i \
        -e "s/^start_ymd.*/start_ymd     = ${start}/" \
        -e "s/^clm_start_ymd.*/clm_start_ymd = ${start}/" \
        -e "s/^stop_n.*/stop_n        = ${ndays}/" \
        nl.run

        echo "=================================="
        echo "Running ${year}-${month}"
        echo "=================================="

        $exe < nl.run > log_${year}_${month}.txt 2>&1

    done

done
