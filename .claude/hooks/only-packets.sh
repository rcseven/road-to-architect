#!/bin/sh
# A grader may only read the packet it was given, so no old grade and no other file can steer it.
grep -Eq '"file_path" *: *"[^"]*/grading/sealed/packets/[^"/]+\.md"' && exit 0
echo 'A grader can only read its packet in grading/sealed/packets/' >&2
exit 2
