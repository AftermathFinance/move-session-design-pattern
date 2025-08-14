// Copyright (c) Aftermath Technologies, Inc.
// SPDX-License-Identifier: Apache-2.0

/// Module: session_design_pattern
module session_design_pattern::session_design_pattern;

use fun sui::object::new as TxContext.new_uid;

fun init(ctx: &mut TxContext) {
    let shared_object = SharedObject {
        id: ctx.new_uid(),
    };

    sui::transfer::share_object(shared_object);
}

public struct SharedObject has key, store /*, singleton */ {
    id: UID
}

public struct SessionCap /* has hot_potato */ {
    shared_object: SharedObject,
}

public fun begin_session_tx(shared_object: SharedObject): SessionCap {
    SessionCap {
        shared_object,
    }
}

#[allow(lint(share_owned))]
public fun end_session_tx(session_cap: SessionCap) {
    let SessionCap { shared_object } = session_cap;

    sui::transfer::share_object(shared_object);
}
