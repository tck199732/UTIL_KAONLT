#!/bin/bash


VOLATILEPATH="/lustre24/expphy/volatile/hallc/c-kaonlt/${USER}/KaonLT_analysis/Replay"

ln -sfnT "${VOLATILEPATH}/ROOTfiles/" "${PWD}/ROOTfiles"
# ln -sfnT "${VOLATILEPATH}/OUTPUT/" "${PWD}/OUTPUT"
# ln -sfnT "${VOLATILEPATH}/REPORT_OUTPUT/" "${PWD}/REPORT_OUTPUT"
# ln -sfnT "${VOLATILEPATH}/HISTOGRAMS/" "${PWD}/HISTOGRAMS"
