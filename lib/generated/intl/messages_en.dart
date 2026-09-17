// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  static String m0(version) => "GMS v${version}";

  static String m1(login) => "We sent a password reset link to ${login}";

  static String m2(days) => "${days}d ago";

  static String m3(kilometers) => "${kilometers} km";

  static String m4(meters) => "${meters} m";

  static String m5(count) =>
      "${Intl.plural(count, zero: 'No friends on the map', one: '1 friend on the map', other: '${count} friends on the map')}";

  static String m6(hours) => "${hours}h ago";

  static String m7(from, to) => "${from} – ${to}";

  static String m8(from) => "${from} – now";

  static String m9(minutes) => "${minutes} min ago";

  static String m10(query) => "No friends found for \"${query}\"";

  static String m11(name) => "Say hello to ${name}";

  static String m12(id) => "User ${id}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "accept": MessageLookupByLibrary.simpleMessage("Accept"),
    "account": MessageLookupByLibrary.simpleMessage("Account"),
    "addFriend": MessageLookupByLibrary.simpleMessage("Add friend"),
    "addFriendHint": MessageLookupByLibrary.simpleMessage(
      "Enter their login to send a friend request.",
    ),
    "appOutdatedBody": MessageLookupByLibrary.simpleMessage(
      "A new version of GMS is available. Please download the latest version to continue using the app.",
    ),
    "appOutdatedTitle": MessageLookupByLibrary.simpleMessage("Update required"),
    "appTitle": MessageLookupByLibrary.simpleMessage("GMS"),
    "appVersion": m0,
    "authCheckInbox": MessageLookupByLibrary.simpleMessage("Check your inbox"),
    "authCreateAccount": MessageLookupByLibrary.simpleMessage("Create account"),
    "authCreateAccountButton": MessageLookupByLibrary.simpleMessage(
      "Create Account",
    ),
    "authEmailOrPhone": MessageLookupByLibrary.simpleMessage(
      "Email or phone number",
    ),
    "authForgotPassword": MessageLookupByLibrary.simpleMessage(
      "Forgot password?",
    ),
    "authFullName": MessageLookupByLibrary.simpleMessage("Full name"),
    "authPassword": MessageLookupByLibrary.simpleMessage("Password"),
    "authResetLinkSent": m1,
    "authResetPassword": MessageLookupByLibrary.simpleMessage("Reset password"),
    "authSendResetLink": MessageLookupByLibrary.simpleMessage(
      "Send Reset Link",
    ),
    "authSignIn": MessageLookupByLibrary.simpleMessage("Sign In"),
    "authSubtitleForgot": MessageLookupByLibrary.simpleMessage(
      "We\'ll send you a reset link",
    ),
    "authSubtitleLogin": MessageLookupByLibrary.simpleMessage(
      "Stay close to the people you love",
    ),
    "authSubtitleSignup": MessageLookupByLibrary.simpleMessage(
      "Share your location with friends",
    ),
    "authWelcomeBack": MessageLookupByLibrary.simpleMessage("Welcome back"),
    "avatarUpdated": MessageLookupByLibrary.simpleMessage("Avatar updated"),
    "away": MessageLookupByLibrary.simpleMessage("away"),
    "back": MessageLookupByLibrary.simpleMessage("Back"),
    "batteryOptimizationBody": MessageLookupByLibrary.simpleMessage(
      "Battery optimization can pause background location updates. Turn it off for this app so friends keep seeing you.",
    ),
    "batteryOptimizationTitle": MessageLookupByLibrary.simpleMessage(
      "Disable battery optimization",
    ),
    "blockedUsers": MessageLookupByLibrary.simpleMessage("Blocked Users"),
    "camera": MessageLookupByLibrary.simpleMessage("Camera"),
    "canSeeYourLocation": MessageLookupByLibrary.simpleMessage(
      "Can see your location",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Cancel"),
    "changeUsername": MessageLookupByLibrary.simpleMessage("Change username"),
    "changeUsernameHint": MessageLookupByLibrary.simpleMessage(
      "This is the name friends see on the map.",
    ),
    "close": MessageLookupByLibrary.simpleMessage("Close"),
    "comingSoon": MessageLookupByLibrary.simpleMessage("Coming soon"),
    "darkMode": MessageLookupByLibrary.simpleMessage("Dark mode"),
    "daysAgo": m2,
    "decline": MessageLookupByLibrary.simpleMessage("Decline"),
    "defaultMapStyle": MessageLookupByLibrary.simpleMessage(
      "Default map style",
    ),
    "distanceKilometers": m3,
    "distanceMeters": m4,
    "downloadApp": MessageLookupByLibrary.simpleMessage("Download app"),
    "downloadUpdate": MessageLookupByLibrary.simpleMessage("Download update"),
    "duration1h": MessageLookupByLibrary.simpleMessage("1h"),
    "duration2h": MessageLookupByLibrary.simpleMessage("2h"),
    "duration30m": MessageLookupByLibrary.simpleMessage("30m"),
    "duration8h": MessageLookupByLibrary.simpleMessage("8h"),
    "editProfile": MessageLookupByLibrary.simpleMessage("Edit Profile"),
    "email": MessageLookupByLibrary.simpleMessage("Email"),
    "emailPlaceholder": MessageLookupByLibrary.simpleMessage("you@example.com"),
    "everyone": MessageLookupByLibrary.simpleMessage("Everyone"),
    "everyoneDesc": MessageLookupByLibrary.simpleMessage(
      "All friends and public",
    ),
    "friendLogin": MessageLookupByLibrary.simpleMessage("Friend login"),
    "friendRequestAccepted": MessageLookupByLibrary.simpleMessage(
      "Friend request accepted",
    ),
    "friendRequestCancelled": MessageLookupByLibrary.simpleMessage(
      "Friend request cancelled",
    ),
    "friendRequestDeclined": MessageLookupByLibrary.simpleMessage(
      "Friend request declined",
    ),
    "friendRequestSent": MessageLookupByLibrary.simpleMessage(
      "Friend request sent",
    ),
    "friendRequests": MessageLookupByLibrary.simpleMessage("Friend requests"),
    "friends": MessageLookupByLibrary.simpleMessage("Friends"),
    "friendsCanSeeYourLocation": MessageLookupByLibrary.simpleMessage(
      "Friends can see your location",
    ),
    "friendsOnMap": m5,
    "friendsOnly": MessageLookupByLibrary.simpleMessage("Friends only"),
    "friendsOnlyDesc": MessageLookupByLibrary.simpleMessage(
      "Only your friends",
    ),
    "gallery": MessageLookupByLibrary.simpleMessage("Gallery"),
    "ghostMode": MessageLookupByLibrary.simpleMessage("Ghost Mode"),
    "ghostModeOn": MessageLookupByLibrary.simpleMessage(
      "You\'re invisible to everyone",
    ),
    "helpAndSupport": MessageLookupByLibrary.simpleMessage("Help & Support"),
    "hoursAgo": m6,
    "incoming": MessageLookupByLibrary.simpleMessage("Incoming"),
    "justNow": MessageLookupByLibrary.simpleMessage("Just now"),
    "latitude": MessageLookupByLibrary.simpleMessage("Latitude"),
    "loading": MessageLookupByLibrary.simpleMessage("Loading…"),
    "locationHiddenFromThem": MessageLookupByLibrary.simpleMessage(
      "Location hidden from them",
    ),
    "locationHistory": MessageLookupByLibrary.simpleMessage("Location history"),
    "locationHistoryApply": MessageLookupByLibrary.simpleMessage("Apply"),
    "locationHistoryClearTo": MessageLookupByLibrary.simpleMessage(
      "Clear (now)",
    ),
    "locationHistoryFrom": MessageLookupByLibrary.simpleMessage("From"),
    "locationHistoryInvalidRange": MessageLookupByLibrary.simpleMessage(
      "From must be before To",
    ),
    "locationHistoryLastHour": MessageLookupByLibrary.simpleMessage(
      "Last hour",
    ),
    "locationHistoryRangeLabel": m7,
    "locationHistoryRangeTitle": MessageLookupByLibrary.simpleMessage(
      "Time range",
    ),
    "locationHistoryTo": MessageLookupByLibrary.simpleMessage("To"),
    "locationHistoryToNow": MessageLookupByLibrary.simpleMessage("Now"),
    "locationHistoryUntilNow": m8,
    "locationNeededBody": MessageLookupByLibrary.simpleMessage(
      "Allow location access so friends can find you and you can see them on the map.",
    ),
    "locationNeededTitle": MessageLookupByLibrary.simpleMessage(
      "Location needed",
    ),
    "locationShared": MessageLookupByLibrary.simpleMessage("Location shared"),
    "locationShares": MessageLookupByLibrary.simpleMessage("Location shares"),
    "locationSharingOff": MessageLookupByLibrary.simpleMessage(
      "Location Sharing Off",
    ),
    "locationSharingStopped": MessageLookupByLibrary.simpleMessage(
      "Location sharing stopped",
    ),
    "logOut": MessageLookupByLibrary.simpleMessage("Log Out"),
    "longitude": MessageLookupByLibrary.simpleMessage("Longitude"),
    "mapStyleSatellite": MessageLookupByLibrary.simpleMessage("Satellite"),
    "mapStyleStandard": MessageLookupByLibrary.simpleMessage("Standard"),
    "message": MessageLookupByLibrary.simpleMessage("Message"),
    "messages": MessageLookupByLibrary.simpleMessage("Messages"),
    "minutesAgo": m9,
    "myProfile": MessageLookupByLibrary.simpleMessage("My Profile"),
    "navFriends": MessageLookupByLibrary.simpleMessage("Friends"),
    "navMap": MessageLookupByLibrary.simpleMessage("Map"),
    "navProfile": MessageLookupByLibrary.simpleMessage("Profile"),
    "navigate": MessageLookupByLibrary.simpleMessage("Navigate"),
    "noFriendsFound": m10,
    "noFriendsYet": MessageLookupByLibrary.simpleMessage("No friends yet"),
    "noIncomingRequests": MessageLookupByLibrary.simpleMessage(
      "No incoming requests",
    ),
    "noLocationHistory": MessageLookupByLibrary.simpleMessage(
      "No location history yet",
    ),
    "noOutgoingRequests": MessageLookupByLibrary.simpleMessage(
      "No outgoing requests",
    ),
    "notNow": MessageLookupByLibrary.simpleMessage("Not now"),
    "notifications": MessageLookupByLibrary.simpleMessage("Notifications"),
    "openSettings": MessageLookupByLibrary.simpleMessage("Open Settings"),
    "openSettingsLower": MessageLookupByLibrary.simpleMessage("Open settings"),
    "openStreetMapContributors": MessageLookupByLibrary.simpleMessage(
      "OpenStreetMap contributors",
    ),
    "outgoing": MessageLookupByLibrary.simpleMessage("Outgoing"),
    "phoneNumber": MessageLookupByLibrary.simpleMessage("Phone Number"),
    "phonePlaceholder": MessageLookupByLibrary.simpleMessage("+1 (555) 000"),
    "preciseLocation": MessageLookupByLibrary.simpleMessage("Precise location"),
    "privacy": MessageLookupByLibrary.simpleMessage("Privacy"),
    "privacySettings": MessageLookupByLibrary.simpleMessage("Privacy Settings"),
    "retry": MessageLookupByLibrary.simpleMessage("Retry"),
    "save": MessageLookupByLibrary.simpleMessage("Save"),
    "sayHelloTo": m11,
    "searchFriends": MessageLookupByLibrary.simpleMessage("Search friends..."),
    "selectedFriends": MessageLookupByLibrary.simpleMessage("Selected friends"),
    "selectedFriendsDesc": MessageLookupByLibrary.simpleMessage(
      "Choose who can see you",
    ),
    "sendFeedback": MessageLookupByLibrary.simpleMessage("Send Feedback"),
    "sendRequest": MessageLookupByLibrary.simpleMessage("Send request"),
    "settings": MessageLookupByLibrary.simpleMessage("Settings"),
    "shareLocationWith": MessageLookupByLibrary.simpleMessage(
      "Share Location With",
    ),
    "sharingLiveLocation": MessageLookupByLibrary.simpleMessage(
      "Sharing Live Location",
    ),
    "sharingLiveLocationStatus": MessageLookupByLibrary.simpleMessage(
      "Sharing live location",
    ),
    "stopSharingAfter": MessageLookupByLibrary.simpleMessage(
      "Stop sharing after",
    ),
    "support": MessageLookupByLibrary.simpleMessage("Support"),
    "temporarySharing": MessageLookupByLibrary.simpleMessage(
      "Temporary sharing",
    ),
    "userFallback": m12,
    "username": MessageLookupByLibrary.simpleMessage("Username"),
    "usernameUpdated": MessageLookupByLibrary.simpleMessage("Username updated"),
    "yourLocationIsHidden": MessageLookupByLibrary.simpleMessage(
      "Your location is hidden",
    ),
  };
}
