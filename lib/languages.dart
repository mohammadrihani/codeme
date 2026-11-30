class Language {
  final String name;
  final String material;
  final String sampleCode;

  const Language({
    required this.name,
    required this.material,
    required this.sampleCode,
  });
}

const List<Language> languages = [
  Language(
    name: 'Python',
    material: '.',
    sampleCode: 'print("Hello, World!")',
  ),
  Language(
    name: 'Java',
    material: '',
    sampleCode: 'System.out.println("Hello, World!");',
  ),
  Language(
    name: 'Dart',
    material: '',
    sampleCode: 'void main() { print("Hello, World!"); }',
  ),
  Language(
    name: 'C',
    material: '',
    sampleCode: 'printf("Hello, World!");',
  ),
];