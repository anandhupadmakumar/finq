// To parse this JSON data, do
//
//     final contactModal = contactModalFromJson(jsonString);

import 'dart:convert';

ContactModal contactModalFromJson(String str) => ContactModal.fromJson(json.decode(str));

String contactModalToJson(ContactModal data) => json.encode(data.toJson());

class ContactModal {
    Contact contact;

    ContactModal({
        required this.contact,
    });

    factory ContactModal.fromJson(Map<String, dynamic> json) => ContactModal(
        contact: Contact.fromJson(json["contact"]),
    );

    Map<String, dynamic> toJson() => {
        "contact": contact.toJson(),
    };
}

class Contact {
    String email;
    String mobile;
    String address;

    Contact({
        required this.email,
        required this.mobile,
        required this.address,
    });

    factory Contact.fromJson(Map<String, dynamic> json) => Contact(
        email: json["Email"],
        mobile: json["Mobile"],
        address: json["Address"],
    );

    Map<String, dynamic> toJson() => {
        "Email": email,
        "Mobile": mobile,
        "Address": address,
    };
}
