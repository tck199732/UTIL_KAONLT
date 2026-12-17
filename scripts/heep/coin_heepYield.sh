#! /bin/bash

echo "Starting analysis of Proton events"
echo "I take as arguments the run number and number of events!"
# Input params - run number and max number of events
RUNNUMBER=$1
if [[ -z "$1" ]]; then
    echo "I need a run number"
    echo "Please provide a run number as input"
fi
MAXEVENTS=$2
if [[ -z "$2" ]]; then
    echo "Only Run Number entered...I'll assume -1 (all) events!" 
    MAXEVENTS=-1 
fi

#################################################################################################################################################
# Set up dynamic pathing 
#################################################################################################################################################

VOLATILEPATH="/volatile/hallc/c-kaonlt/${USER}"
ANALYSISPATH="/group/c-kaonlt/USERS/${USER}"
# HCANAPATH="/group/c-kaonlt/hcana_09_07_24_Root6_24_08_Alma9"
HCANAPATH="/group/c-kaonlt/hcana_14_05_26"

REPLAYPATH="${ANALYSISPATH}/hallc_replay_lt_latest"
UTILPATH="${REPLAYPATH}/UTIL_KAONLT"
ANATYPE="Kaon"
USER="${USER}"
HOST="${HOSTNAME}"

HCANA="$HCANAPATH/build/bin/hcana"


#################################################################################################################################################

cd "$HCANAPATH"
source "$HCANAPATH/setup.sh"

cd "$REPLAYPATH"
source "$REPLAYPATH/setup.sh"

###################################################################################################################################################
mkdir -p $REPLAYPATH/PARAM/HMS/BCM/CALIB
echo "*" > $REPLAYPATH/PARAM/HMS/BCM/CALIB/.gitignore

SCALER_NEVENTS=150000
# SCALER_NEVENTS=10000
eval "$HCANA -l -q \"SCRIPTS/COIN/SCALERS/replay_coin_scalers_updated.C($RUNNUMBER,$SCALER_NEVENTS)\""
cd "$REPLAYPATH/CALIBRATION/bcm_current_map"
root -b -l<<EOF 
.L ScalerCalib.C
.x run.C("${UTILPATH}/ROOTfiles/Scalers/coin_replay_scalers_${RUNNUMBER}_${SCALER_NEVENTS}.root")
.q  
EOF

mv bcmcurrent_${RUNNUMBER}_.param $REPLAYPATH/PARAM/HMS/BCM/CALIB/bcmcurrent_$RUNNUMBER.param
cd $REPLAYPATH

################################################################################################################################                                                                                   
REPORT_DIR="$UTILPATH/REPORT_OUTPUT/Analysis/HeeP"
mkdir -p "$REPORT_DIR"
REPORT_FILE="$REPORT_DIR/${ANATYPE}_output_coin_production_Summary_${RUNNUMBER}_${MAXEVENTS}.report"

eval "$HCANA -l -q \"SCRIPTS/COIN/PRODUCTION/FullReplay_${ANATYPE}LT_HeeP_Coin_updated.C($RUNNUMBER,$MAXEVENTS)\"" | tee $REPORT_FILE

##################################################################################################################################

