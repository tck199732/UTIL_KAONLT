#! /bin/bash

# Input params - run number and max number of events
RUNNUMBER=$1
MAXEVENTS=-1

# Volatile Path: /volatile/hallc/c-kaonlt/ckin
# Analysis Path: /group/c-kaonlt/USERS/ckin
# HCANA Path: /group/c-kaonlt/hcana
# Replay Path: /group/c-kaonlt/USERS/ckin/hallc_replay_lt
# Util Path: /group/c-kaonlt/USERS/ckin/hallc_replay_lt/UTIL_KAONLT
# Package Path: /home/ckin/.local/lib/python3.4/site-packages/ltsep
# Output Path: /group/c-kaonlt/USERS/ckin/hallc_replay_lt/UTIL_KAONLT/OUTPUT/Analysis
# Root Path: /group/c-kaonlt/USERS/ckin/hallc_replay_lt/UTIL_KAONLT/ROOTfiles/Analysis
# Report Path: /group/c-kaonlt/USERS/ckin/hallc_replay_lt/UTIL_KAONLT/REPORT_OUTPUT/Analysis
# Cut Path: /group/c-kaonlt/USERS/ckin/hallc_replay_lt/UTIL_KAONLT/DB/CUTS
# Param Path: /group/c-kaonlt/USERS/ckin/hallc_replay_lt/UTIL_KAONLT/DB/PARAM
# Script Path: /group/c-kaonlt/USERS/ckin/hallc_replay_lt/UTIL_KAONLT/scripts
# Analysis Type: Kaon
# User: ckin
# Host: ifarm2401.jlab.org

VOLATILEPATH="/volatile/hallc/c-kaonlt/${USER}"
ANALYSISPATH="/group/c-kaonlt/USERS/${USER}"
# HCANAPATH="/group/c-kaonlt/hcana" # wrong
# HCANAPATH="/group/c-kaonlt/hcana_09_07_24_Root6_24_08_Alma9"
HCANAPATH="/group/c-kaonlt/hcana_14_05_26"

REPLAYPATH="${ANALYSISPATH}/hallc_replay_lt_latest"
UTILPATH="${REPLAYPATH}/UTIL_KAONLT"
OUTPATH="${UTILPATH}/OUTPUT/Analysis"
ROOTPATH="${UTILPATH}/ROOTfiles/Analysis"
REPORTPATH="${UTILPATH}/REPORT_OUTPUT/Analysis"
CUTPATH="${UTILPATH}/DB/CUTS"
PARAMPATH="${UTILPATH}/DB/PARAM"
SCRIPTPATH="${UTILPATH}/scripts"
ANATYPE="Kaon"
USER="${USER}"
HOST="${HOSTNAME}"

HCANA_EXE="${HCANAPATH}/build/bin/hcana"

# #################################################################################################################################################

cd "$HCANAPATH"
source "$HCANAPATH/setup.sh"

cd "$REPLAYPATH"
source "$REPLAYPATH/setup.sh"
# #################################################################################################################################################

eval "$HCANA_EXE -l -q -b \"SCRIPTS/HMS/PRODUCTION/replay_production_hms_coin_latest.C($RUNNUMBER,$MAXEVENTS)\"" 

eval "$HCANA_EXE -l -q -b \"SCRIPTS/SHMS/PRODUCTION/replay_production_shms_coin_latest.C($RUNNUMBER,$MAXEVENTS)\""
