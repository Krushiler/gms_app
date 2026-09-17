// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `GMS`
  String get appTitle {
    return Intl.message('GMS', name: 'appTitle', desc: '', args: []);
  }

  /// `Map`
  String get navMap {
    return Intl.message('Map', name: 'navMap', desc: '', args: []);
  }

  /// `Friends`
  String get navFriends {
    return Intl.message('Friends', name: 'navFriends', desc: '', args: []);
  }

  /// `Profile`
  String get navProfile {
    return Intl.message('Profile', name: 'navProfile', desc: '', args: []);
  }

  /// `Coming soon`
  String get comingSoon {
    return Intl.message('Coming soon', name: 'comingSoon', desc: '', args: []);
  }

  /// `Back`
  String get back {
    return Intl.message('Back', name: 'back', desc: '', args: []);
  }

  /// `Save`
  String get save {
    return Intl.message('Save', name: 'save', desc: '', args: []);
  }

  /// `Cancel`
  String get cancel {
    return Intl.message('Cancel', name: 'cancel', desc: '', args: []);
  }

  /// `Close`
  String get close {
    return Intl.message('Close', name: 'close', desc: '', args: []);
  }

  /// `Retry`
  String get retry {
    return Intl.message('Retry', name: 'retry', desc: '', args: []);
  }

  /// `Loading…`
  String get loading {
    return Intl.message('Loading…', name: 'loading', desc: '', args: []);
  }

  /// `Message`
  String get message {
    return Intl.message('Message', name: 'message', desc: '', args: []);
  }

  /// `Accept`
  String get accept {
    return Intl.message('Accept', name: 'accept', desc: '', args: []);
  }

  /// `Decline`
  String get decline {
    return Intl.message('Decline', name: 'decline', desc: '', args: []);
  }

  /// `Log Out`
  String get logOut {
    return Intl.message('Log Out', name: 'logOut', desc: '', args: []);
  }

  /// `Camera`
  String get camera {
    return Intl.message('Camera', name: 'camera', desc: '', args: []);
  }

  /// `Gallery`
  String get gallery {
    return Intl.message('Gallery', name: 'gallery', desc: '', args: []);
  }

  /// `Open Settings`
  String get openSettings {
    return Intl.message(
      'Open Settings',
      name: 'openSettings',
      desc: '',
      args: [],
    );
  }

  /// `Open settings`
  String get openSettingsLower {
    return Intl.message(
      'Open settings',
      name: 'openSettingsLower',
      desc: '',
      args: [],
    );
  }

  /// `Not now`
  String get notNow {
    return Intl.message('Not now', name: 'notNow', desc: '', args: []);
  }

  /// `User {id}`
  String userFallback(int id) {
    return Intl.message('User $id', name: 'userFallback', desc: '', args: [id]);
  }

  /// `Just now`
  String get justNow {
    return Intl.message('Just now', name: 'justNow', desc: '', args: []);
  }

  /// `{minutes} min ago`
  String minutesAgo(int minutes) {
    return Intl.message(
      '$minutes min ago',
      name: 'minutesAgo',
      desc: '',
      args: [minutes],
    );
  }

  /// `{hours}h ago`
  String hoursAgo(int hours) {
    return Intl.message(
      '${hours}h ago',
      name: 'hoursAgo',
      desc: '',
      args: [hours],
    );
  }

  /// `{days}d ago`
  String daysAgo(int days) {
    return Intl.message(
      '${days}d ago',
      name: 'daysAgo',
      desc: '',
      args: [days],
    );
  }

  /// `{meters} m`
  String distanceMeters(int meters) {
    return Intl.message(
      '$meters m',
      name: 'distanceMeters',
      desc: '',
      args: [meters],
    );
  }

  /// `{kilometers} km`
  String distanceKilometers(String kilometers) {
    return Intl.message(
      '$kilometers km',
      name: 'distanceKilometers',
      desc: '',
      args: [kilometers],
    );
  }

  /// `Welcome back`
  String get authWelcomeBack {
    return Intl.message(
      'Welcome back',
      name: 'authWelcomeBack',
      desc: '',
      args: [],
    );
  }

  /// `Create account`
  String get authCreateAccount {
    return Intl.message(
      'Create account',
      name: 'authCreateAccount',
      desc: '',
      args: [],
    );
  }

  /// `Reset password`
  String get authResetPassword {
    return Intl.message(
      'Reset password',
      name: 'authResetPassword',
      desc: '',
      args: [],
    );
  }

  /// `Stay close to the people you love`
  String get authSubtitleLogin {
    return Intl.message(
      'Stay close to the people you love',
      name: 'authSubtitleLogin',
      desc: '',
      args: [],
    );
  }

  /// `Share your location with friends`
  String get authSubtitleSignup {
    return Intl.message(
      'Share your location with friends',
      name: 'authSubtitleSignup',
      desc: '',
      args: [],
    );
  }

  /// `We'll send you a reset link`
  String get authSubtitleForgot {
    return Intl.message(
      'We\'ll send you a reset link',
      name: 'authSubtitleForgot',
      desc: '',
      args: [],
    );
  }

  /// `Full name`
  String get authFullName {
    return Intl.message('Full name', name: 'authFullName', desc: '', args: []);
  }

  /// `Email or phone number`
  String get authEmailOrPhone {
    return Intl.message(
      'Email or phone number',
      name: 'authEmailOrPhone',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get authPassword {
    return Intl.message('Password', name: 'authPassword', desc: '', args: []);
  }

  /// `Forgot password?`
  String get authForgotPassword {
    return Intl.message(
      'Forgot password?',
      name: 'authForgotPassword',
      desc: '',
      args: [],
    );
  }

  /// `Sign In`
  String get authSignIn {
    return Intl.message('Sign In', name: 'authSignIn', desc: '', args: []);
  }

  /// `Create Account`
  String get authCreateAccountButton {
    return Intl.message(
      'Create Account',
      name: 'authCreateAccountButton',
      desc: '',
      args: [],
    );
  }

  /// `Send Reset Link`
  String get authSendResetLink {
    return Intl.message(
      'Send Reset Link',
      name: 'authSendResetLink',
      desc: '',
      args: [],
    );
  }

  /// `Check your inbox`
  String get authCheckInbox {
    return Intl.message(
      'Check your inbox',
      name: 'authCheckInbox',
      desc: '',
      args: [],
    );
  }

  /// `We sent a password reset link to {login}`
  String authResetLinkSent(String login) {
    return Intl.message(
      'We sent a password reset link to $login',
      name: 'authResetLinkSent',
      desc: '',
      args: [login],
    );
  }

  /// `Disable battery optimization`
  String get batteryOptimizationTitle {
    return Intl.message(
      'Disable battery optimization',
      name: 'batteryOptimizationTitle',
      desc: '',
      args: [],
    );
  }

  /// `Battery optimization can pause background location updates. Turn it off for this app so friends keep seeing you.`
  String get batteryOptimizationBody {
    return Intl.message(
      'Battery optimization can pause background location updates. Turn it off for this app so friends keep seeing you.',
      name: 'batteryOptimizationBody',
      desc: '',
      args: [],
    );
  }

  /// `Location needed`
  String get locationNeededTitle {
    return Intl.message(
      'Location needed',
      name: 'locationNeededTitle',
      desc: '',
      args: [],
    );
  }

  /// `Allow location access so friends can find you and you can see them on the map.`
  String get locationNeededBody {
    return Intl.message(
      'Allow location access so friends can find you and you can see them on the map.',
      name: 'locationNeededBody',
      desc: '',
      args: [],
    );
  }

  /// `My Profile`
  String get myProfile {
    return Intl.message('My Profile', name: 'myProfile', desc: '', args: []);
  }

  /// `Sharing Live Location`
  String get sharingLiveLocation {
    return Intl.message(
      'Sharing Live Location',
      name: 'sharingLiveLocation',
      desc: '',
      args: [],
    );
  }

  /// `Location Sharing Off`
  String get locationSharingOff {
    return Intl.message(
      'Location Sharing Off',
      name: 'locationSharingOff',
      desc: '',
      args: [],
    );
  }

  /// `Friends can see your location`
  String get friendsCanSeeYourLocation {
    return Intl.message(
      'Friends can see your location',
      name: 'friendsCanSeeYourLocation',
      desc: '',
      args: [],
    );
  }

  /// `Your location is hidden`
  String get yourLocationIsHidden {
    return Intl.message(
      'Your location is hidden',
      name: 'yourLocationIsHidden',
      desc: '',
      args: [],
    );
  }

  /// `Change username`
  String get changeUsername {
    return Intl.message(
      'Change username',
      name: 'changeUsername',
      desc: '',
      args: [],
    );
  }

  /// `This is the name friends see on the map.`
  String get changeUsernameHint {
    return Intl.message(
      'This is the name friends see on the map.',
      name: 'changeUsernameHint',
      desc: '',
      args: [],
    );
  }

  /// `Username`
  String get username {
    return Intl.message('Username', name: 'username', desc: '', args: []);
  }

  /// `Avatar updated`
  String get avatarUpdated {
    return Intl.message(
      'Avatar updated',
      name: 'avatarUpdated',
      desc: '',
      args: [],
    );
  }

  /// `Username updated`
  String get usernameUpdated {
    return Intl.message(
      'Username updated',
      name: 'usernameUpdated',
      desc: '',
      args: [],
    );
  }

  /// `Settings`
  String get settings {
    return Intl.message('Settings', name: 'settings', desc: '', args: []);
  }

  /// `Account`
  String get account {
    return Intl.message('Account', name: 'account', desc: '', args: []);
  }

  /// `Edit Profile`
  String get editProfile {
    return Intl.message(
      'Edit Profile',
      name: 'editProfile',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get email {
    return Intl.message('Email', name: 'email', desc: '', args: []);
  }

  /// `you@example.com`
  String get emailPlaceholder {
    return Intl.message(
      'you@example.com',
      name: 'emailPlaceholder',
      desc: '',
      args: [],
    );
  }

  /// `Phone Number`
  String get phoneNumber {
    return Intl.message(
      'Phone Number',
      name: 'phoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `+1 (555) 000`
  String get phonePlaceholder {
    return Intl.message(
      '+1 (555) 000',
      name: 'phonePlaceholder',
      desc: '',
      args: [],
    );
  }

  /// `Notifications`
  String get notifications {
    return Intl.message(
      'Notifications',
      name: 'notifications',
      desc: '',
      args: [],
    );
  }

  /// `Friend requests`
  String get friendRequests {
    return Intl.message(
      'Friend requests',
      name: 'friendRequests',
      desc: '',
      args: [],
    );
  }

  /// `Location shares`
  String get locationShares {
    return Intl.message(
      'Location shares',
      name: 'locationShares',
      desc: '',
      args: [],
    );
  }

  /// `Messages`
  String get messages {
    return Intl.message('Messages', name: 'messages', desc: '', args: []);
  }

  /// `Privacy`
  String get privacy {
    return Intl.message('Privacy', name: 'privacy', desc: '', args: []);
  }

  /// `Privacy Settings`
  String get privacySettings {
    return Intl.message(
      'Privacy Settings',
      name: 'privacySettings',
      desc: '',
      args: [],
    );
  }

  /// `Default map style`
  String get defaultMapStyle {
    return Intl.message(
      'Default map style',
      name: 'defaultMapStyle',
      desc: '',
      args: [],
    );
  }

  /// `Standard`
  String get mapStyleStandard {
    return Intl.message(
      'Standard',
      name: 'mapStyleStandard',
      desc: '',
      args: [],
    );
  }

  /// `Satellite`
  String get mapStyleSatellite {
    return Intl.message(
      'Satellite',
      name: 'mapStyleSatellite',
      desc: '',
      args: [],
    );
  }

  /// `Dark mode`
  String get darkMode {
    return Intl.message('Dark mode', name: 'darkMode', desc: '', args: []);
  }

  /// `Support`
  String get support {
    return Intl.message('Support', name: 'support', desc: '', args: []);
  }

  /// `Help & Support`
  String get helpAndSupport {
    return Intl.message(
      'Help & Support',
      name: 'helpAndSupport',
      desc: '',
      args: [],
    );
  }

  /// `Send Feedback`
  String get sendFeedback {
    return Intl.message(
      'Send Feedback',
      name: 'sendFeedback',
      desc: '',
      args: [],
    );
  }

  /// `GMS v{version}`
  String appVersion(String version) {
    return Intl.message(
      'GMS v$version',
      name: 'appVersion',
      desc: '',
      args: [version],
    );
  }

  /// `Update required`
  String get appOutdatedTitle {
    return Intl.message(
      'Update required',
      name: 'appOutdatedTitle',
      desc: '',
      args: [],
    );
  }

  /// `A new version of GMS is available. Please download the latest version to continue using the app.`
  String get appOutdatedBody {
    return Intl.message(
      'A new version of GMS is available. Please download the latest version to continue using the app.',
      name: 'appOutdatedBody',
      desc: '',
      args: [],
    );
  }

  /// `Download update`
  String get downloadUpdate {
    return Intl.message(
      'Download update',
      name: 'downloadUpdate',
      desc: '',
      args: [],
    );
  }

  /// `Download app`
  String get downloadApp {
    return Intl.message(
      'Download app',
      name: 'downloadApp',
      desc: '',
      args: [],
    );
  }

  /// `Ghost Mode`
  String get ghostMode {
    return Intl.message('Ghost Mode', name: 'ghostMode', desc: '', args: []);
  }

  /// `You're invisible to everyone`
  String get ghostModeOn {
    return Intl.message(
      'You\'re invisible to everyone',
      name: 'ghostModeOn',
      desc: '',
      args: [],
    );
  }

  /// `Share Location With`
  String get shareLocationWith {
    return Intl.message(
      'Share Location With',
      name: 'shareLocationWith',
      desc: '',
      args: [],
    );
  }

  /// `Everyone`
  String get everyone {
    return Intl.message('Everyone', name: 'everyone', desc: '', args: []);
  }

  /// `All friends and public`
  String get everyoneDesc {
    return Intl.message(
      'All friends and public',
      name: 'everyoneDesc',
      desc: '',
      args: [],
    );
  }

  /// `Friends only`
  String get friendsOnly {
    return Intl.message(
      'Friends only',
      name: 'friendsOnly',
      desc: '',
      args: [],
    );
  }

  /// `Only your friends`
  String get friendsOnlyDesc {
    return Intl.message(
      'Only your friends',
      name: 'friendsOnlyDesc',
      desc: '',
      args: [],
    );
  }

  /// `Selected friends`
  String get selectedFriends {
    return Intl.message(
      'Selected friends',
      name: 'selectedFriends',
      desc: '',
      args: [],
    );
  }

  /// `Choose who can see you`
  String get selectedFriendsDesc {
    return Intl.message(
      'Choose who can see you',
      name: 'selectedFriendsDesc',
      desc: '',
      args: [],
    );
  }

  /// `Precise location`
  String get preciseLocation {
    return Intl.message(
      'Precise location',
      name: 'preciseLocation',
      desc: '',
      args: [],
    );
  }

  /// `Temporary sharing`
  String get temporarySharing {
    return Intl.message(
      'Temporary sharing',
      name: 'temporarySharing',
      desc: '',
      args: [],
    );
  }

  /// `Stop sharing after`
  String get stopSharingAfter {
    return Intl.message(
      'Stop sharing after',
      name: 'stopSharingAfter',
      desc: '',
      args: [],
    );
  }

  /// `30m`
  String get duration30m {
    return Intl.message('30m', name: 'duration30m', desc: '', args: []);
  }

  /// `1h`
  String get duration1h {
    return Intl.message('1h', name: 'duration1h', desc: '', args: []);
  }

  /// `2h`
  String get duration2h {
    return Intl.message('2h', name: 'duration2h', desc: '', args: []);
  }

  /// `8h`
  String get duration8h {
    return Intl.message('8h', name: 'duration8h', desc: '', args: []);
  }

  /// `Blocked Users`
  String get blockedUsers {
    return Intl.message(
      'Blocked Users',
      name: 'blockedUsers',
      desc: '',
      args: [],
    );
  }

  /// `Friends`
  String get friends {
    return Intl.message('Friends', name: 'friends', desc: '', args: []);
  }

  /// `No friends yet`
  String get noFriendsYet {
    return Intl.message(
      'No friends yet',
      name: 'noFriendsYet',
      desc: '',
      args: [],
    );
  }

  /// `No friends found for "{query}"`
  String noFriendsFound(String query) {
    return Intl.message(
      'No friends found for "$query"',
      name: 'noFriendsFound',
      desc: '',
      args: [query],
    );
  }

  /// `Incoming`
  String get incoming {
    return Intl.message('Incoming', name: 'incoming', desc: '', args: []);
  }

  /// `No incoming requests`
  String get noIncomingRequests {
    return Intl.message(
      'No incoming requests',
      name: 'noIncomingRequests',
      desc: '',
      args: [],
    );
  }

  /// `Outgoing`
  String get outgoing {
    return Intl.message('Outgoing', name: 'outgoing', desc: '', args: []);
  }

  /// `No outgoing requests`
  String get noOutgoingRequests {
    return Intl.message(
      'No outgoing requests',
      name: 'noOutgoingRequests',
      desc: '',
      args: [],
    );
  }

  /// `Search friends...`
  String get searchFriends {
    return Intl.message(
      'Search friends...',
      name: 'searchFriends',
      desc: '',
      args: [],
    );
  }

  /// `Add friend`
  String get addFriend {
    return Intl.message('Add friend', name: 'addFriend', desc: '', args: []);
  }

  /// `Enter their login to send a friend request.`
  String get addFriendHint {
    return Intl.message(
      'Enter their login to send a friend request.',
      name: 'addFriendHint',
      desc: '',
      args: [],
    );
  }

  /// `Friend login`
  String get friendLogin {
    return Intl.message(
      'Friend login',
      name: 'friendLogin',
      desc: '',
      args: [],
    );
  }

  /// `Send request`
  String get sendRequest {
    return Intl.message(
      'Send request',
      name: 'sendRequest',
      desc: '',
      args: [],
    );
  }

  /// `Can see your location`
  String get canSeeYourLocation {
    return Intl.message(
      'Can see your location',
      name: 'canSeeYourLocation',
      desc: '',
      args: [],
    );
  }

  /// `Location hidden from them`
  String get locationHiddenFromThem {
    return Intl.message(
      'Location hidden from them',
      name: 'locationHiddenFromThem',
      desc: '',
      args: [],
    );
  }

  /// `Friend request sent`
  String get friendRequestSent {
    return Intl.message(
      'Friend request sent',
      name: 'friendRequestSent',
      desc: '',
      args: [],
    );
  }

  /// `Friend request accepted`
  String get friendRequestAccepted {
    return Intl.message(
      'Friend request accepted',
      name: 'friendRequestAccepted',
      desc: '',
      args: [],
    );
  }

  /// `Friend request declined`
  String get friendRequestDeclined {
    return Intl.message(
      'Friend request declined',
      name: 'friendRequestDeclined',
      desc: '',
      args: [],
    );
  }

  /// `Friend request cancelled`
  String get friendRequestCancelled {
    return Intl.message(
      'Friend request cancelled',
      name: 'friendRequestCancelled',
      desc: '',
      args: [],
    );
  }

  /// `Location shared`
  String get locationShared {
    return Intl.message(
      'Location shared',
      name: 'locationShared',
      desc: '',
      args: [],
    );
  }

  /// `Location sharing stopped`
  String get locationSharingStopped {
    return Intl.message(
      'Location sharing stopped',
      name: 'locationSharingStopped',
      desc: '',
      args: [],
    );
  }

  /// `OpenStreetMap contributors`
  String get openStreetMapContributors {
    return Intl.message(
      'OpenStreetMap contributors',
      name: 'openStreetMapContributors',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, =0{No friends on the map} =1{1 friend on the map} other{{count} friends on the map}}`
  String friendsOnMap(int count) {
    return Intl.plural(
      count,
      zero: 'No friends on the map',
      one: '1 friend on the map',
      other: '$count friends on the map',
      name: 'friendsOnMap',
      desc: '',
      args: [count],
    );
  }

  /// `Sharing live location`
  String get sharingLiveLocationStatus {
    return Intl.message(
      'Sharing live location',
      name: 'sharingLiveLocationStatus',
      desc: '',
      args: [],
    );
  }

  /// `away`
  String get away {
    return Intl.message('away', name: 'away', desc: '', args: []);
  }

  /// `Latitude`
  String get latitude {
    return Intl.message('Latitude', name: 'latitude', desc: '', args: []);
  }

  /// `Longitude`
  String get longitude {
    return Intl.message('Longitude', name: 'longitude', desc: '', args: []);
  }

  /// `Navigate`
  String get navigate {
    return Intl.message('Navigate', name: 'navigate', desc: '', args: []);
  }

  /// `Location history`
  String get locationHistory {
    return Intl.message(
      'Location history',
      name: 'locationHistory',
      desc: '',
      args: [],
    );
  }

  /// `No location history yet`
  String get noLocationHistory {
    return Intl.message(
      'No location history yet',
      name: 'noLocationHistory',
      desc: '',
      args: [],
    );
  }

  /// `Last hour`
  String get locationHistoryLastHour {
    return Intl.message(
      'Last hour',
      name: 'locationHistoryLastHour',
      desc: '',
      args: [],
    );
  }

  /// `From`
  String get locationHistoryFrom {
    return Intl.message(
      'From',
      name: 'locationHistoryFrom',
      desc: '',
      args: [],
    );
  }

  /// `To`
  String get locationHistoryTo {
    return Intl.message('To', name: 'locationHistoryTo', desc: '', args: []);
  }

  /// `Now`
  String get locationHistoryToNow {
    return Intl.message(
      'Now',
      name: 'locationHistoryToNow',
      desc: '',
      args: [],
    );
  }

  /// `Apply`
  String get locationHistoryApply {
    return Intl.message(
      'Apply',
      name: 'locationHistoryApply',
      desc: '',
      args: [],
    );
  }

  /// `Clear (now)`
  String get locationHistoryClearTo {
    return Intl.message(
      'Clear (now)',
      name: 'locationHistoryClearTo',
      desc: '',
      args: [],
    );
  }

  /// `From must be before To`
  String get locationHistoryInvalidRange {
    return Intl.message(
      'From must be before To',
      name: 'locationHistoryInvalidRange',
      desc: '',
      args: [],
    );
  }

  /// `Time range`
  String get locationHistoryRangeTitle {
    return Intl.message(
      'Time range',
      name: 'locationHistoryRangeTitle',
      desc: '',
      args: [],
    );
  }

  /// `{from} – now`
  String locationHistoryUntilNow(String from) {
    return Intl.message(
      '$from – now',
      name: 'locationHistoryUntilNow',
      desc: '',
      args: [from],
    );
  }

  /// `{from} – {to}`
  String locationHistoryRangeLabel(String from, String to) {
    return Intl.message(
      '$from – $to',
      name: 'locationHistoryRangeLabel',
      desc: '',
      args: [from, to],
    );
  }

  /// `Say hello to {name}`
  String sayHelloTo(String name) {
    return Intl.message(
      'Say hello to $name',
      name: 'sayHelloTo',
      desc: '',
      args: [name],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ru'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
