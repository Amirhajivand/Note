class Note {
  const Note({required this.id, required this.title, required this.content, required this.categoryId, required this.createdAt, required this.updatedAt, this.isPinned = false, this.isArchived = false});
  final String id, title, content, categoryId;
  final DateTime createdAt, updatedAt;
  final bool isPinned, isArchived;
  Map<String, Object?> toMap() => {'id':id,'title':title,'content':content,'category_id':categoryId,'created_at':createdAt.toIso8601String(),'updated_at':updatedAt.toIso8601String(),'is_pinned':isPinned?1:0,'is_archived':isArchived?1:0};
  factory Note.fromMap(Map<String,Object?> m) => Note(id:m['id'] as String,title:m['title'] as String,content:m['content'] as String,categoryId:(m['category_id'] as String?)??'general',createdAt:DateTime.parse(m['created_at'] as String),updatedAt:DateTime.parse(m['updated_at'] as String),isPinned:(m['is_pinned'] as int? ?? 0)==1,isArchived:(m['is_archived'] as int? ?? 0)==1);
}
