import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rythu_connect/models/user.dart';
import 'package:rythu_connect/models/listing.dart';

/// Simple in-memory store for the current user's profile during MVP.
final currentUserProvider = StateProvider<UserProfile?>((ref) => null);

/// List of listings created by the current session's user (MVP in-memory).
final myListingsProvider = StateProvider<List<Listing>>((ref) => <Listing>[]);

