import 'package:flutter/material.dart';
import 'package:flutter_contacts/contact.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whatsapp_clone_responsive/commons/utils/model/usermodel.dart';
import 'package:whatsapp_clone_responsive/features/select_contacts/repository/select_contacts_repository.dart';

final getContactsListProvider = FutureProvider((ref) {
  final selectContactsRepositoryprovider =
      ref.watch(selectContactsRepositoryProvider);
  return selectContactsRepositoryprovider.getContacts();
});
final SelectContactsControllerProvider = Provider((ref) {
  final SelectContactsrepositoryprovider =
      ref.watch(selectContactsRepositoryProvider);
  return SelectContactsController(
      selectContactsRepository: SelectContactsrepositoryprovider);
});

class SelectContactsController {
  SelectContactsRepository selectContactsRepository;

  SelectContactsController({required this.selectContactsRepository});

  void selectContacts(Contact selectContact, BuildContext context) {
    selectContactsRepository.selectContact(selectContact, context);
  }

  Stream<Usermodel> userDataById(String uid) {
    return selectContactsRepository.userData(uid);
  }
}
