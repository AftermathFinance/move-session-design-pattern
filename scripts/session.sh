#!/bin/bash

source ./addresses.md

sui client ptb \
 "${@:1}" \
 --assign shared_object @$SHARED_OBJECT \
 --assign package @$PACKAGE_ID \
 --move-call package::session_design_pattern::begin_session_tx \
 shared_object \
 --assign session_cap \
 --move-call package::session_design_pattern::end_session_tx \
 session_cap
