// Copyright (c) Mysten Labs, Inc.
// Modifications Copyright (c) 2024 IOTA Stiftung
// SPDX-License-Identifier: Apache-2.0

/// Music Journal Contract
/// A shared object for managing musicjournal.
/// Rules:
/// - anyone can create and share a musicjournal
/// - owner can add items
/// - owner can remove items
/// - owner can query count
module musicjournal::contract {
  /// A shared musicjournal object.
  public struct Musicjournal has key {
    id: UID,
    owner: address,
    track_count: u64
  }

  /// Create and share a Musicjournal object.
  public fun create(ctx: &mut TxContext) {
    transfer::share_object(Musicjournal {
      id: object::new(ctx),
      owner: ctx.sender(),
      track_count: 0
    })
  }

  /// Add an item (only owner can add)
  public fun add_track(manager: &mut Musicjournal, ctx: &TxContext) {
    assert!(manager.owner == ctx.sender(), 0);
    manager.track_count = manager.track_count + 1;
  }

  /// Remove an item (only owner can remove)
  public fun remove_track(manager: &mut Musicjournal, ctx: &TxContext) {
    assert!(manager.owner == ctx.sender(), 0);
    assert!(manager.track_count > 0, 1);
    manager.track_count = manager.track_count - 1;
  }

  /// Get count
  public fun get_track_count(manager: &Musicjournal): u64 {
    manager.track_count
  }
}
