# Exercise 1 — Create a file with nano and print it with cat

Read `week-07/materials/linux-basics.md`. On the course virtual machine, in `~/week-07`:

1. Create `hello.txt` with `nano`. Put your name on the first line and `Week 7 file` on the second line.
2. Run `pwd`, `ls -l hello.txt`, and `cat hello.txt`.

Copy `hello.txt` to `student_work/homework_answers/hello.txt`.

Paste the output of those three commands into `student_work/homework_answers/exercise_01.md`.
-------
## ANSWER:

```text
tbui25@deai-data-engineering:~/week-07$ pwd
        /home/tbui25/week-07
tbui25@deai-data-engineering:~/week-07$ ls -l hello.txt
        -rw-rw-r-- 1 tbui25 tbui25 24 Nov 20 09:40 hello.txt
tbui25@deai-data-engineering:~/week-07$ cat hello.txt
        BUI CAO THE
        Week 7 file

tbui25@deai-data-engineering:~/week-07$
```