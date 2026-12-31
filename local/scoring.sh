#!/usr/bin/env bash
set -e
set -u
set -o pipefail

log() {
    local fname=${BASH_SOURCE[1]##*/}
    echo -e "$(date '+%Y-%m-%dT%H:%M:%S') (${fname}:${BASH_LINENO[0]}:${FUNCNAME[1]}) $*"
}

no_sc=false
ref=./ref.trn
hyp=./hyp.trn
out=./result.txt

. utils/parse_options.sh
. path.sh

# Keep the original speaker markers for permutation-invariant scoring.
if "${no_sc}"; then
    log "Ignore \$ sign when scoring"
    sed -e 's/\$ //g' "${ref}" > "${ref}.no_sc"
    sed -e 's/\$ //g' "${hyp}" > "${hyp}.no_sc"

    ref=${ref}.no_sc
    hyp=${hyp}.no_sc
fi

sclite \
    -r "${ref}" trn \
    -h "${hyp}" trn \
    -i rm -o all stdout > "${out}"

if "${no_sc}"; then
    rm "${ref}" "${hyp}"
fi
