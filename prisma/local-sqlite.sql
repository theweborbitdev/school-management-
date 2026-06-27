PRAGMA foreign_keys=OFF;

DROP TABLE IF EXISTS "_ClassToTeacher";
DROP TABLE IF EXISTS "_SubjectToTeacher";
DROP TABLE IF EXISTS "Announcement";
DROP TABLE IF EXISTS "Event";
DROP TABLE IF EXISTS "Attendance";
DROP TABLE IF EXISTS "Result";
DROP TABLE IF EXISTS "Assignment";
DROP TABLE IF EXISTS "Exam";
DROP TABLE IF EXISTS "Lesson";
DROP TABLE IF EXISTS "Subject";
DROP TABLE IF EXISTS "Student";
DROP TABLE IF EXISTS "Class";
DROP TABLE IF EXISTS "Grade";
DROP TABLE IF EXISTS "Parent";
DROP TABLE IF EXISTS "Teacher";
DROP TABLE IF EXISTS "Admin";

CREATE TABLE "Admin" (
  "id" TEXT NOT NULL PRIMARY KEY,
  "username" TEXT NOT NULL
);

CREATE TABLE "Teacher" (
  "id" TEXT NOT NULL PRIMARY KEY,
  "username" TEXT NOT NULL,
  "name" TEXT NOT NULL,
  "surname" TEXT NOT NULL,
  "email" TEXT,
  "phone" TEXT,
  "address" TEXT NOT NULL,
  "img" TEXT,
  "bloodType" TEXT NOT NULL,
  "sex" TEXT NOT NULL,
  "createdAt" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  "birthday" DATETIME NOT NULL
);

CREATE TABLE "Parent" (
  "id" TEXT NOT NULL PRIMARY KEY,
  "username" TEXT NOT NULL,
  "name" TEXT NOT NULL,
  "surname" TEXT NOT NULL,
  "email" TEXT,
  "phone" TEXT NOT NULL,
  "address" TEXT NOT NULL,
  "createdAt" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "Grade" (
  "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  "level" INTEGER NOT NULL
);

CREATE TABLE "Class" (
  "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  "name" TEXT NOT NULL,
  "capacity" INTEGER NOT NULL,
  "supervisorId" TEXT,
  "gradeId" INTEGER NOT NULL,
  CONSTRAINT "Class_supervisorId_fkey" FOREIGN KEY ("supervisorId") REFERENCES "Teacher" ("id") ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT "Class_gradeId_fkey" FOREIGN KEY ("gradeId") REFERENCES "Grade" ("id") ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE "Student" (
  "id" TEXT NOT NULL PRIMARY KEY,
  "username" TEXT NOT NULL,
  "name" TEXT NOT NULL,
  "surname" TEXT NOT NULL,
  "email" TEXT,
  "phone" TEXT,
  "address" TEXT NOT NULL,
  "img" TEXT,
  "bloodType" TEXT NOT NULL,
  "sex" TEXT NOT NULL,
  "createdAt" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  "parentId" TEXT NOT NULL,
  "classId" INTEGER NOT NULL,
  "gradeId" INTEGER NOT NULL,
  "birthday" DATETIME NOT NULL,
  CONSTRAINT "Student_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "Parent" ("id") ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT "Student_classId_fkey" FOREIGN KEY ("classId") REFERENCES "Class" ("id") ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT "Student_gradeId_fkey" FOREIGN KEY ("gradeId") REFERENCES "Grade" ("id") ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE "Subject" (
  "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  "name" TEXT NOT NULL
);

CREATE TABLE "Lesson" (
  "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  "name" TEXT NOT NULL,
  "day" TEXT NOT NULL,
  "startTime" DATETIME NOT NULL,
  "endTime" DATETIME NOT NULL,
  "subjectId" INTEGER NOT NULL,
  "classId" INTEGER NOT NULL,
  "teacherId" TEXT NOT NULL,
  CONSTRAINT "Lesson_subjectId_fkey" FOREIGN KEY ("subjectId") REFERENCES "Subject" ("id") ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT "Lesson_classId_fkey" FOREIGN KEY ("classId") REFERENCES "Class" ("id") ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT "Lesson_teacherId_fkey" FOREIGN KEY ("teacherId") REFERENCES "Teacher" ("id") ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE "Exam" (
  "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  "title" TEXT NOT NULL,
  "startTime" DATETIME NOT NULL,
  "endTime" DATETIME NOT NULL,
  "lessonId" INTEGER NOT NULL,
  CONSTRAINT "Exam_lessonId_fkey" FOREIGN KEY ("lessonId") REFERENCES "Lesson" ("id") ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE "Assignment" (
  "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  "title" TEXT NOT NULL,
  "startDate" DATETIME NOT NULL,
  "dueDate" DATETIME NOT NULL,
  "lessonId" INTEGER NOT NULL,
  CONSTRAINT "Assignment_lessonId_fkey" FOREIGN KEY ("lessonId") REFERENCES "Lesson" ("id") ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE "Result" (
  "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  "score" INTEGER NOT NULL,
  "examId" INTEGER,
  "assignmentId" INTEGER,
  "studentId" TEXT NOT NULL,
  CONSTRAINT "Result_examId_fkey" FOREIGN KEY ("examId") REFERENCES "Exam" ("id") ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT "Result_assignmentId_fkey" FOREIGN KEY ("assignmentId") REFERENCES "Assignment" ("id") ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT "Result_studentId_fkey" FOREIGN KEY ("studentId") REFERENCES "Student" ("id") ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE "Attendance" (
  "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  "date" DATETIME NOT NULL,
  "present" BOOLEAN NOT NULL,
  "studentId" TEXT NOT NULL,
  "lessonId" INTEGER NOT NULL,
  CONSTRAINT "Attendance_studentId_fkey" FOREIGN KEY ("studentId") REFERENCES "Student" ("id") ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT "Attendance_lessonId_fkey" FOREIGN KEY ("lessonId") REFERENCES "Lesson" ("id") ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE "Event" (
  "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  "title" TEXT NOT NULL,
  "description" TEXT NOT NULL,
  "startTime" DATETIME NOT NULL,
  "endTime" DATETIME NOT NULL,
  "classId" INTEGER,
  CONSTRAINT "Event_classId_fkey" FOREIGN KEY ("classId") REFERENCES "Class" ("id") ON DELETE SET NULL ON UPDATE CASCADE
);

CREATE TABLE "Announcement" (
  "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  "title" TEXT NOT NULL,
  "description" TEXT NOT NULL,
  "date" DATETIME NOT NULL,
  "classId" INTEGER,
  CONSTRAINT "Announcement_classId_fkey" FOREIGN KEY ("classId") REFERENCES "Class" ("id") ON DELETE SET NULL ON UPDATE CASCADE
);

CREATE TABLE "_ClassToTeacher" (
  "A" INTEGER NOT NULL,
  "B" TEXT NOT NULL,
  CONSTRAINT "_ClassToTeacher_A_fkey" FOREIGN KEY ("A") REFERENCES "Class" ("id") ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT "_ClassToTeacher_B_fkey" FOREIGN KEY ("B") REFERENCES "Teacher" ("id") ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE "_SubjectToTeacher" (
  "A" INTEGER NOT NULL,
  "B" TEXT NOT NULL,
  CONSTRAINT "_SubjectToTeacher_A_fkey" FOREIGN KEY ("A") REFERENCES "Subject" ("id") ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT "_SubjectToTeacher_B_fkey" FOREIGN KEY ("B") REFERENCES "Teacher" ("id") ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE UNIQUE INDEX "Admin_username_key" ON "Admin"("username");
CREATE UNIQUE INDEX "Teacher_username_key" ON "Teacher"("username");
CREATE UNIQUE INDEX "Teacher_email_key" ON "Teacher"("email");
CREATE UNIQUE INDEX "Teacher_phone_key" ON "Teacher"("phone");
CREATE UNIQUE INDEX "Parent_username_key" ON "Parent"("username");
CREATE UNIQUE INDEX "Parent_email_key" ON "Parent"("email");
CREATE UNIQUE INDEX "Parent_phone_key" ON "Parent"("phone");
CREATE UNIQUE INDEX "Grade_level_key" ON "Grade"("level");
CREATE UNIQUE INDEX "Class_name_key" ON "Class"("name");
CREATE UNIQUE INDEX "Student_username_key" ON "Student"("username");
CREATE UNIQUE INDEX "Student_email_key" ON "Student"("email");
CREATE UNIQUE INDEX "Student_phone_key" ON "Student"("phone");
CREATE UNIQUE INDEX "Subject_name_key" ON "Subject"("name");
CREATE UNIQUE INDEX "_ClassToTeacher_AB_unique" ON "_ClassToTeacher"("A", "B");
CREATE INDEX "_ClassToTeacher_B_index" ON "_ClassToTeacher"("B");
CREATE UNIQUE INDEX "_SubjectToTeacher_AB_unique" ON "_SubjectToTeacher"("A", "B");
CREATE INDEX "_SubjectToTeacher_B_index" ON "_SubjectToTeacher"("B");

PRAGMA foreign_keys=ON;
