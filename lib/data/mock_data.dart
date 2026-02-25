/// ─────────────────────────────────────────
/// PHASE 4 — MOCK DATA
/// Hardcoded post and user data
/// ─────────────────────────────────────────

class MockUser {
  final String id;
  final String name;
  final String handle;
  final String avatarUrl;
  final String bio;
  final int followers;
  final int following;
  final int posts;

  const MockUser({
    required this.id,
    required this.name,
    required this.handle,
    required this.avatarUrl,
    required this.bio,
    required this.followers,
    required this.following,
    required this.posts,
  });
}

class MockPost {
  final String id;
  final MockUser author;
  final String? text;
  final String? imageUrl;
  final String timeAgo;
  final int likes;
  final int comments;
  final bool isLiked;
  final PostType type;

  const MockPost({
    required this.id,
    required this.author,
    this.text,
    this.imageUrl,
    required this.timeAgo,
    required this.likes,
    required this.comments,
    this.isLiked = false,
    required this.type,
  });
}

enum PostType { thought, moment }

// ── Users ──────────────────────────────────

const _elsa = MockUser(
  id: 'u1',
  name: 'Elsa Vinter',
  handle: '@elsa.vinter',
  avatarUrl: 'https://picsum.photos/seed/elsa/200/200',
  bio: 'Slow mornings, dark coffee, and the weight of beautiful things.',
  followers: 2841,
  following: 312,
  posts: 94,
);

const _luca = MockUser(
  id: 'u2',
  name: 'Luca Fjord',
  handle: '@luca.fjord',
  avatarUrl: 'https://picsum.photos/seed/luca/200/200',
  bio: 'Architect. Wanderer. Still learning how to be still.',
  followers: 1204,
  following: 487,
  posts: 61,
);

const _marta = MockUser(
  id: 'u3',
  name: 'Marta Holm',
  handle: '@marta.holm',
  avatarUrl: 'https://picsum.photos/seed/marta/200/200',
  bio: "Writing letters to people I'll never meet. Photography on the side.",
  followers: 5520,
  following: 203,
  posts: 142,
);

const _bjorn = MockUser(
  id: 'u4',
  name: 'Björn Asker',
  handle: '@bjorn.asker',
  avatarUrl: 'https://picsum.photos/seed/bjorn/200/200',
  bio: 'Chef. Forager. Believer in ugly vegetables.',
  followers: 918,
  following: 154,
  posts: 38,
);

const _sigrid = MockUser(
  id: 'u5',
  name: 'Sigrid Noor',
  handle: '@sigrid.noor',
  avatarUrl: 'https://picsum.photos/seed/sigrid/200/200',
  bio: 'Textile designer somewhere between Oslo and nowhere.',
  followers: 3310,
  following: 271,
  posts: 77,
);

// ── Current User (Profile Screen) ──────────

const currentUser = MockUser(
  id: 'me',
  name: 'Ingrid Solberg',
  handle: '@ingrid.solberg',
  avatarUrl: 'https://picsum.photos/seed/ingrid/400/400',
  bio: 'Collecting moments. Spending them slowly.\nHelsinki · Bergen · Somewhere in between.',
  followers: 4092,
  following: 388,
  posts: 113,
);

// ── Thoughts Feed ──────────────────────────

final List<MockPost> thoughtsPosts = [
  MockPost(
    id: 't1',
    author: _elsa,
    text:
        "There's a particular kind of silence that only happens right before snow. I've been chasing it my whole life and I still can't describe it properly.",
    timeAgo: '2h',
    likes: 341,
    comments: 28,
    isLiked: true,
    type: PostType.thought,
  ),
  MockPost(
    id: 't2',
    author: _luca,
    text:
        "Spent the afternoon measuring rooms that don't exist yet. Architecture is the strange art of building futures for people you'll never meet.",
    timeAgo: '4h',
    likes: 187,
    comments: 14,
    type: PostType.thought,
  ),
  MockPost(
    id: 't3',
    author: _marta,
    text:
        'Reminder that "productive" and "meaningful" are two entirely different things, and you get to decide which one matters today.',
    timeAgo: '6h',
    likes: 924,
    comments: 73,
    isLiked: true,
    type: PostType.thought,
  ),
  MockPost(
    id: 't4',
    author: _bjorn,
    text:
        "Chanterelles this morning from the pine ridge. They smell like the forest in a way the forest itself sometimes doesn't manage to.",
    timeAgo: '8h',
    likes: 256,
    comments: 31,
    type: PostType.thought,
  ),
  MockPost(
    id: 't5',
    author: _sigrid,
    text:
        "The most interesting colour I've ever worked with is the grey of an old linen that's been washed so many times it has stopped being any colour at all.",
    timeAgo: '12h',
    likes: 412,
    comments: 47,
    type: PostType.thought,
  ),
  MockPost(
    id: 't6',
    author: _elsa,
    text:
        "Been re-reading old journals. Strange to meet yourself as a stranger and think: yes, I understand you, but I wouldn't do it the same way.",
    timeAgo: '1d',
    likes: 589,
    comments: 62,
    type: PostType.thought,
  ),
  MockPost(
    id: 't7',
    author: _luca,
    text:
        "Every building I've ever loved has a room where the light does something that wasn't in the drawings.",
    timeAgo: '1d',
    likes: 701,
    comments: 55,
    isLiked: true,
    type: PostType.thought,
  ),
];

// ── Moments Feed ──────────────────────────

final List<MockPost> momentsPosts = [
  MockPost(
    id: 'm1',
    author: _marta,
    imageUrl: 'https://picsum.photos/seed/nordic1/800/600',
    text: 'Early light over the inlet.',
    timeAgo: '1h',
    likes: 832,
    comments: 41,
    isLiked: true,
    type: PostType.moment,
  ),
  MockPost(
    id: 'm2',
    author: _sigrid,
    imageUrl: 'https://picsum.photos/seed/textile2/800/600',
    text: 'New run. Undyed linen, dried birch.',
    timeAgo: '3h',
    likes: 617,
    comments: 29,
    type: PostType.moment,
  ),
  MockPost(
    id: 'm3',
    author: _bjorn,
    imageUrl: 'https://picsum.photos/seed/food3/800/600',
    text: "Tonight's mise en place.",
    timeAgo: '5h',
    likes: 489,
    comments: 37,
    type: PostType.moment,
  ),
  MockPost(
    id: 'm4',
    author: _elsa,
    imageUrl: 'https://picsum.photos/seed/winter4/800/600',
    text: 'The window this morning.',
    timeAgo: '9h',
    likes: 1043,
    comments: 88,
    isLiked: true,
    type: PostType.moment,
  ),
  MockPost(
    id: 'm5',
    author: _luca,
    imageUrl: 'https://picsum.photos/seed/arch5/800/800',
    text: 'Stairwell study, Bergen.',
    timeAgo: '1d',
    likes: 764,
    comments: 52,
    type: PostType.moment,
  ),
  MockPost(
    id: 'm6',
    author: _marta,
    imageUrl: 'https://picsum.photos/seed/forest6/800/600',
    text: 'Fog came in fast.',
    timeAgo: '2d',
    likes: 921,
    comments: 64,
    type: PostType.moment,
  ),
];

// ── Explore Grid Images ────────────────────

final List<String> exploreImageUrls = List.generate(
  30,
  (i) => 'https://picsum.photos/seed/explore${i + 1}/400/400',
);

// ── Profile Posts ──────────────────────────

final List<MockPost> profilePosts = [
  MockPost(
    id: 'p1',
    author: currentUser,
    imageUrl: 'https://picsum.photos/seed/prof1/800/600',
    text: 'Dusk from the ferry crossing.',
    timeAgo: '2d',
    likes: 1204,
    comments: 91,
    isLiked: true,
    type: PostType.moment,
  ),
  MockPost(
    id: 'p2',
    author: currentUser,
    text:
        'There is a softness to late October that the other months never quite manage to replicate. I think it has something to do with acceptance.',
    timeAgo: '3d',
    likes: 876,
    comments: 67,
    type: PostType.thought,
  ),
  MockPost(
    id: 'p3',
    author: currentUser,
    imageUrl: 'https://picsum.photos/seed/prof3/800/800',
    text: 'Market morning, Helsinki.',
    timeAgo: '5d',
    likes: 643,
    comments: 38,
    type: PostType.moment,
  ),
  MockPost(
    id: 'p4',
    author: currentUser,
    text:
        "I keep a running list of things I want to pay more attention to. It's mostly weather and the way people say goodbye.",
    timeAgo: '1w',
    likes: 1531,
    comments: 114,
    isLiked: true,
    type: PostType.thought,
  ),
  MockPost(
    id: 'p5',
    author: currentUser,
    imageUrl: 'https://picsum.photos/seed/prof5/800/600',
    text: 'Coffee before everything else.',
    timeAgo: '1w',
    likes: 988,
    comments: 43,
    type: PostType.moment,
  ),
];
