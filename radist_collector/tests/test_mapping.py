import unittest
from radist_collector.mapping import map_author, map_contact, map_message
from radist_collector.app import _flatten_chats

class MappingTests(unittest.TestCase):
    def test_message_status_reply_and_attachment_are_preserved(self):
        raw = {"message_id":"m1","source_message_id":"s1","chat_id":"external-chat","direction":"outbound","message_type":"file","created_at":"2026-12-09T10:00:00Z","delivered_at":"2026-12-09T10:00:01Z","read_at":"2026-12-09T10:00:02Z","reply_to":{"message_id":"m0"},"file":{"name":"quote.pdf","size":12,"url":"https://file","caption":"КП"},"author":{"id":"a1","external_id":"42","name":"M","user_id":7}}
        row=map_message(raw,{"id":8,"source_chat_id":"external-chat","connection_id":9,"contact_id":10,"connection":{"name":"WA","type":"whatsapp"}})
        self.assertEqual((row["message"],row["chat"],row["source_chat"]),("m1","8","external-chat"))
        self.assertEqual(row["delivered_at"],raw["delivered_at"])
        self.assertEqual(row["read_at"],raw["read_at"])
        self.assertEqual(row["reply_to"],"m0")
        self.assertEqual((row["filename"],row["file_size"],row["attachment_url"]),("quote.pdf",12,"https://file"))
    def test_contact_and_author_keep_external_ids_as_text(self):
        self.assertEqual(map_contact({"id":15,"phones":["+79000000000"],"username":"@x"})["contact"],"15")
        self.assertEqual(map_author({"id":"uuid","external_id":31,"user_id":7})["external"],"31")

    def test_flatten_inbox_chat_id_and_contact_name(self):
        chats, contacts = _flatten_chats([{
            "contact_id": "contact-1",
            "contact_name": "Client",
            "chats": [{"chat_id": "chat-1", "connection_id": 76759, "source_chat_id": "source-1"}],
        }])
        self.assertIn("chat-1", chats)
        self.assertEqual(chats["chat-1"]["id"], "chat-1")
        self.assertEqual(chats["chat-1"]["contact_id"], "contact-1")
        self.assertEqual(contacts["contact-1"]["id"], "contact-1")
        self.assertEqual(contacts["contact-1"]["name"], "Client")

if __name__ == "__main__": unittest.main()
