final String contactTable = "contactTable";
final String idColumn = "idColumn";
final String nameColumn = "nameColumn";
final String emailColumn = "emailColumn";
final String phoneColumn = "phoneColumn";

class Contact {
  int id;
  String name;
  String email;
  String phone;

  Contact({this.id = 0, this.name = '', this.email = '', this.phone = ''});

  // Construtor que converte os dados de mapa (JSON) para objeto do contato
  Contact.fromMap(Map<dynamic, dynamic> map)
    : id = map[idColumn] ?? 0,
      name = map[nameColumn] ?? '',
      email = map[emailColumn] ?? '',
      phone = map[phoneColumn] ?? '';

  // Método que transforma o objeto do contato em Mapa (JSON) paraarmazenar no banco de dados
  Map<String, Object> toMap() {
    Map<String, Object> map = {
      nameColumn: name,
      emailColumn: email,
      phoneColumn: phone,
    };

    // O id pode ser nulo caso o registro esteja sendo criado já que é o banco de dados que
    // atribui o ID ao registro no ato de salvar. Por isso devemos testar antes de atribuir
    if (id != null) {
      map[idColumn] = id;
    }
    return map;
  }
}
