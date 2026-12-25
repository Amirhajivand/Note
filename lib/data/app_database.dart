import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import '../models/note.dart';
import '../models/category.dart';
import '../models/task_item.dart';

class AppDatabase {
  AppDatabase._(); static final AppDatabase instance=AppDatabase._(); Database? _db;
  Future<Database> get database async {
    if(_db!=null) return _db!;
    final dir=await getApplicationDocumentsDirectory();
    _db=await openDatabase(p.join(dir.path,'rose_note.db'),version:1,onCreate:(db,_) async {
      await db.execute('CREATE TABLE categories(id TEXT PRIMARY KEY,name TEXT NOT NULL,color INTEGER NOT NULL,icon TEXT NOT NULL)');
      await db.execute('CREATE TABLE notes(id TEXT PRIMARY KEY,title TEXT NOT NULL,content TEXT NOT NULL,category_id TEXT NOT NULL,created_at TEXT NOT NULL,updated_at TEXT NOT NULL,is_pinned INTEGER NOT NULL DEFAULT 0,is_archived INTEGER NOT NULL DEFAULT 0)');
      await db.execute('CREATE TABLE tasks(id TEXT PRIMARY KEY,title TEXT NOT NULL,due_at TEXT NOT NULL,done INTEGER NOT NULL DEFAULT 0,note_id TEXT)');
      await db.execute('CREATE TABLE documents(id TEXT PRIMARY KEY,name TEXT NOT NULL,path TEXT NOT NULL,added_at TEXT NOT NULL)');
      final defaults=[['ai','هوش مصنوعی',0xff7568e8,'psychology'],['prompt','پرامپت‌نویسی',0xff258f88,'terminal'],['sales','مدیریت فروش',0xffe59b36,'trending_up'],['warehouse','مدیریت انبار',0xff4386c8,'inventory_2'],['business','مدیریت کسب‌وکار',0xffb66ca9,'business_center'],['ideas','ایده‌ها و پروژه‌ها',0xffd66b72,'lightbulb'],['personal','شخصی',0xff71956a,'person'],['learning','آموزش و یادگیری',0xff6389a9,'school'],['general','عمومی',0xff7d8794,'folder']];
      final batch=db.batch(); for(final c in defaults){batch.insert('categories',{'id':c[0],'name':c[1],'color':c[2],'icon':c[3]});} await batch.commit(noResult:true);
    }); return _db!;
  }
  Future<List<NoteCategory>> categories() async => (await (await database).query('categories',orderBy:'name')).map(NoteCategory.fromMap).toList();
  Future<void> saveCategory(NoteCategory c) async => (await database).insert('categories',c.toMap(),conflictAlgorithm:ConflictAlgorithm.replace);
  Future<void> deleteCategory(String id) async {final db=await database; await db.update('notes',{'category_id':'general'},where:'category_id=?',whereArgs:[id]); await db.delete('categories',where:'id=?',whereArgs:[id]);}
  Future<List<Note>> notes({String? categoryId,bool archived=false}) async {final db=await database; final where=<String>['is_archived=?']; final args=<Object?>[archived?1:0]; if(categoryId!=null){where.add('category_id=?');args.add(categoryId);} final rows=await db.query('notes',where:where.join(' AND '),whereArgs:args,orderBy:'is_pinned DESC,updated_at DESC'); return rows.map(Note.fromMap).toList();}
  Future<void> saveNote(Note n) async => (await database).insert('notes',n.toMap(),conflictAlgorithm:ConflictAlgorithm.replace);
  Future<void> deleteNote(String id) async => (await database).delete('notes',where:'id=?',whereArgs:[id]);
  Future<void> archiveNote(String id,bool value) async => (await database).update('notes',{'is_archived':value?1:0,'updated_at':DateTime.now().toIso8601String()},where:'id=?',whereArgs:[id]);
  Future<List<TaskItem>> tasks(DateTime day) async {final start=DateTime(day.year,day.month,day.day);final end=start.add(const Duration(days:1)); final rows=await (await database).query('tasks',where:'due_at>=? AND due_at<?',whereArgs:[start.toIso8601String(),end.toIso8601String()],orderBy:'due_at');return rows.map(TaskItem.fromMap).toList();}
  Future<List<TaskItem>> allTasks() async => (await (await database).query('tasks',orderBy:'due_at')).map(TaskItem.fromMap).toList();
  Future<void> saveTask(TaskItem t) async => (await database).insert('tasks',t.toMap(),conflictAlgorithm:ConflictAlgorithm.replace);
  Future<void> toggleTask(String id,bool done) async => (await database).update('tasks',{'done':done?1:0},where:'id=?',whereArgs:[id]);
  Future<void> deleteTask(String id) async => (await database).delete('tasks',where:'id=?',whereArgs:[id]);
  Future<void> addDocument(String id,String name,String path) async => (await database).insert('documents',{'id':id,'name':name,'path':path,'added_at':DateTime.now().toIso8601String()},conflictAlgorithm:ConflictAlgorithm.replace);
  Future<List<Map<String,Object?>>> documents() async => (await (await database).query('documents',orderBy:'added_at DESC'));
  Future<void> deleteDocument(String id) async => (await database).delete('documents',where:'id=?',whereArgs:[id]);
}
