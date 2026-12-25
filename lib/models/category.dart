class NoteCategory {
  const NoteCategory({required this.id,required this.name,required this.color,required this.icon});
  final String id,name,icon; final int color;
  Map<String,Object?> toMap()=>{'id':id,'name':name,'color':color,'icon':icon};
  factory NoteCategory.fromMap(Map<String,Object?> m)=>NoteCategory(id:m['id'] as String,name:m['name'] as String,color:m['color'] as int,icon:m['icon'] as String);
}
