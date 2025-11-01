class Profile {
  final String name;
  final String profession;
  final String bio;
  final String email;
  final String phone;
  final String location;
  final List<String> skills;
  final List<String> hobbies;

  Profile({
    required this.name,
    required this.profession,
    required this.bio,
    required this.email,
    required this.phone,
    required this.location,
    required this.skills,
    required this.hobbies,
  });

  static Profile sample() {
    return Profile(
      name: 'Mahnoor Rani',
      profession: 'Flutter Developer',
      bio:
      'I am a passionate Flutter developer who loves creating beautiful and responsive mobile apps. I enjoy learning new technologies and improving my skills every day.',
      email: 'mahnoor@example.com',
      phone: '+92-300-1234567',
      location: 'Lahore, Pakistan',
      skills: ['Dart', 'Flutter', 'Git', 'UI Design'],
      hobbies: ['Reading', 'Traveling', 'Photography'],
    );
  }
}
