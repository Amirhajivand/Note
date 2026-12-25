import 'package:flutter_test/flutter_test.dart';
import 'package:rose_note/models/note.dart';

void main(){
  test('Note serializes and restores all fields',(){
    final now=DateTime(2026,12,25,12);
    final note=Note(id:'n1',title:'یادداشت تست',content:'[]',categoryId:'ai',createdAt:now,updatedAt:now,isPinned:true,isArchived:false);
    final restored=Note.fromMap(note.toMap());
    expect(restored.id,'n1'); expect(restored.title,'یادداشت تست'); expect(restored.categoryId,'ai'); expect(restored.isPinned,true); expect(restored.isArchived,false); expect(restored.createdAt,now);
  });
}
