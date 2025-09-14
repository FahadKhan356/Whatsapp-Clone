import 'package:flutter/material.dart';
import 'package:flutter_contacts/contact.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whatsapp_clone_responsive/commons/utils/Loader.dart';
import 'package:whatsapp_clone_responsive/features/select_contacts/controller/select_contacts_controller.dart';

final boolProvider = StateProvider((ref) => false);
final searchQueryProvider = StateProvider<String>((ref) => '');

class SelectContactsScreen extends ConsumerWidget {
  const SelectContactsScreen({super.key});

  static const String routename = '/Select_contacs';
  void selectContacts(
      WidgetRef ref, Contact selectContact, BuildContext context) {
    ref
        .watch(SelectContactsControllerProvider)
        .selectContacts(selectContact, context);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios),
            onPressed: () => Navigator.pop(context),
          ),
          iconTheme: const IconThemeData(
            color: Colors.white,
          ),
          title: Consumer(builder: (context, ref, child) {
            final bool value = ref.watch(boolProvider);
            if (value) {
              return TextFormField(
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                    hintText: 'Search contacts',
                    hintStyle: TextStyle(color: Colors.white)),
                onChanged: (value) {
                  ref.read(searchQueryProvider.notifier).state = value;
                },
              );
            } else {
              return const Text(
                'Select Contacts',
                style: TextStyle(color: Colors.white),
              );
            }
          }),
          actions: [
            IconButton(
                onPressed: () {
                  bool value = ref.read(boolProvider.notifier).state;
                  ref.read(boolProvider.notifier).state = !value;

                  print("state value + $value");
                },
                icon: const Icon(
                  Icons.search,
                  color: Colors.white,
                )),
            IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.more_vert,
                  color: Colors.white,
                )),
          ],
        ),
        body: ref.watch(getContactsListProvider).when(
              data: (contactlist) {
                final searchquery = ref.watch(searchQueryProvider);
                List<Contact> filtercontacts = [];

                filtercontacts = contactlist.where((element) {
                  return element.displayName
                      .toLowerCase()
                      .contains(searchquery.toLowerCase());
                }).toList();

                if (filtercontacts.isNotEmpty) {
                  return ListView.builder(
                      itemCount: filtercontacts.length,
                      itemBuilder: (context, index) => InkWell(
                            onTap: () => selectContacts(
                                ref, filtercontacts[index], context),
                            child: ListTile(
                              title: Text(
                                filtercontacts[index].displayName,
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                          ));
                }
                return ListView.builder(
                    itemCount: contactlist.length,
                    itemBuilder: (context, index) => InkWell(
                          onTap: () {
                            selectContacts(ref, contactlist[index], context);
                          },
                          child: ListTile(
                              title: Text(
                                contactlist[index].displayName,
                                style: const TextStyle(color: Colors.white),
                              ),
                              leading: contactlist[index].photo != null
                                  ? CircleAvatar(
                                      backgroundImage: MemoryImage(
                                          contactlist[index].photo!))
                                  : null),
                        ));
              },
              error: (error, trace) {
                return Text(error.toString());
              },
              loading: () => const Loader(),
            ));
  }
}
