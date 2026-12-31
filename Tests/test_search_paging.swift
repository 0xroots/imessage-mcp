import Foundation
import SQLite3

// Synthetic database only. A search page examines at most scanLimit messages, so an
// empty page with a cursor is not the end of the results. Tool texts rely on this.
@main struct Tests {
 static func main() {
  let fm=FileManager.default
  let root=fm.temporaryDirectory.appendingPathComponent("search-test-\(UUID().uuidString)")
  try! fm.createDirectory(at:root,withIntermediateDirectories:true)
  defer{try? fm.removeItem(at:root)}
  // The reader opens with NOFOLLOW, and the temporary directory sits behind a symlink.
  let real=realpath(root.path,nil)!;let folder=URL(fileURLWithPath:String(cString:real));free(real)
  let path=folder.appendingPathComponent("fixture.sqlite").path
  var db:OpaquePointer?
  precondition(sqlite3_open(path,&db)==SQLITE_OK)
  let sql="""
  CREATE TABLE message(date INTEGER,is_from_me INTEGER,text TEXT,attributedBody BLOB);
  CREATE TABLE chat(guid TEXT,chat_identifier TEXT,display_name TEXT);
  CREATE TABLE chat_message_join(chat_id INTEGER,message_id INTEGER);
  CREATE TABLE attachment(transfer_name TEXT,mime_type TEXT,total_bytes INTEGER,filename TEXT);
  CREATE TABLE message_attachment_join(message_id INTEGER,attachment_id INTEGER);
  INSERT INTO chat VALUES('synthetic-chat','synthetic',NULL);
  INSERT INTO message VALUES(700000001,0,'needle in the oldest',NULL),(700000002,0,'two',NULL),(700000003,0,'three',NULL);
  INSERT INTO chat_message_join VALUES(1,1),(1,2),(1,3);
  """
  precondition(sqlite3_exec(db,sql,nil,nil,nil)==SQLITE_OK)
  precondition(sqlite3_close(db)==SQLITE_OK)
  // The reader requires the three files to exist and to refuse writes.
  for suffix in ["-wal","-shm"] {precondition(fm.createFile(atPath:path+suffix,contents:Data()))}
  for suffix in ["","-wal","-shm"] {try! fm.setAttributes([.posixPermissions:0o400],ofItemAtPath:path+suffix)}

  let first=try! LocalMessageReader.globalSearch(folder:folder,filename:"fixture.sqlite",term:"NEEDLE",scanLimit:2)
  precondition(first.hits.isEmpty && first.examinedCount==2 && first.nextCursor != nil)
  let second=try! LocalMessageReader.globalSearch(folder:folder,filename:"fixture.sqlite",term:"NEEDLE",before:first.nextCursor,scanLimit:2)
  precondition(second.hits.count==1 && second.examinedCount==1 && second.nextCursor == nil)
  print("PASS search pages examine a bounded window and continue by cursor")
 }
}
