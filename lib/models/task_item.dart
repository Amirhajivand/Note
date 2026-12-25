class TaskItem {
  const TaskItem({required this.id,required this.title,required this.dueAt,required this.done, this.noteId});
  final String id,title; final DateTime dueAt; final bool done; final String? noteId;
  Map<String,Object?> toMap()=>{'id':id,'title':title,'due_at':dueAt.toIso8601String(),'done':done?1:0,'note_id':noteId};
  factory TaskItem.fromMap(Map<String,Object?> m)=>TaskItem(id:m['id'] as String,title:m['title'] as String,dueAt:DateTime.parse(m['due_at'] as String),done:(m['done'] as int)==1,noteId:m['note_id'] as String?);
}
