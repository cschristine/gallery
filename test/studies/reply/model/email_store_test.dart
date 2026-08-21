// Copyright 2019 The Flutter team. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter_test/flutter_test.dart';
import 'package:gallery/studies/reply/model/email_model.dart';
import 'package:gallery/studies/reply/model/email_store.dart';

void main() {
  late EmailStore store;
  late int notificationCount;

  setUp(() {
    notificationCount = 0;
    store = EmailStore()..addListener(() => notificationCount++);
  });

  group('mailboxes', () {
    test('inbox excludes spam and trashed emails', () {
      final inboxIds = store.inboxEmails.map((email) => email.id);

      expect(inboxIds, isNotEmpty);
      expect(inboxIds, isNot(contains(9))); // Spam.
      expect(inboxIds.toSet().intersection(store.trashEmailIds), isEmpty);
    });

    test('spam only contains spam emails that are not trashed', () {
      expect(store.spamEmails.map((email) => email.id), [9]);
      expect(
        store.spamEmails.every(
          (email) => email is InboxEmail && email.inboxType == InboxType.spam,
        ),
        true,
      );
    });

    test('outbox and drafts exclude trashed emails', () {
      final outboxId = store.outboxEmails.first.id;
      final draftId = store.draftEmails.first.id;

      store.deleteEmail(outboxId);
      store.deleteEmail(draftId);

      expect(store.outboxEmails.map((email) => email.id),
          isNot(contains(outboxId)));
      expect(
          store.draftEmails.map((email) => email.id), isNot(contains(draftId)));
    });

    test('trash contains the deleted emails', () {
      final initialTrash = store.trashEmails.map((email) => email.id).toSet();
      expect(initialTrash, store.trashEmailIds);

      final id = store.inboxEmails.first.id;
      store.deleteEmail(id);

      expect(store.trashEmails.map((email) => email.id), contains(id));
      expect(notificationCount, 1);
    });
  });

  group('starring', () {
    test('star and unstar update the starred emails', () {
      final id = store.inboxEmails.first.id;

      expect(store.isEmailStarred(id), false);
      expect(store.starredEmails, isEmpty);

      store.starEmail(id);
      expect(store.isEmailStarred(id), true);
      expect(store.starredEmails.map((email) => email.id), [id]);

      store.unstarEmail(id);
      expect(store.isEmailStarred(id), false);
      expect(store.starredEmails, isEmpty);
      expect(notificationCount, 2);
    });

    test('isEmailStarred is false for unknown emails', () {
      store.starEmail(-1);

      expect(store.isEmailStarred(-1), false);
    });

    test('isCurrentEmailStarred tracks the selected email', () {
      final id = store.inboxEmails.first.id;
      store.selectedEmailId = id;

      expect(store.isCurrentEmailStarred, false);

      store.starEmail(id);
      expect(store.isCurrentEmailStarred, true);
    });
  });

  group('navigation state', () {
    test('no email is selected initially', () {
      expect(store.selectedEmailId, -1);
      expect(store.onMailView, false);
      expect(store.onSearchPage, false);
      expect(store.selectedMailboxPage, MailboxPageType.inbox);
    });

    test('selecting an email enters the mail view', () {
      final email = store.inboxEmails.first;
      store.selectedEmailId = email.id;

      expect(store.onMailView, true);
      expect(store.currentEmail.id, email.id);
      expect(store.currentEmail.subject, email.subject);
      expect(notificationCount, 1);
    });

    test('currentEmail throws when the selected email does not exist', () {
      store.selectedEmailId = -2;

      expect(() => store.currentEmail, throwsStateError);
    });

    test('mailbox page and search page notify listeners', () {
      store.selectedMailboxPage = MailboxPageType.starred;
      store.onSearchPage = true;

      expect(store.selectedMailboxPage, MailboxPageType.starred);
      expect(store.onSearchPage, true);
      expect(notificationCount, 2);
    });
  });
}
