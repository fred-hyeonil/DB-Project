create database 임현일;
use 임현일;

-- 학과 테이블
CREATE TABLE Department (
  did INTEGER NOT NULL PRIMARY KEY,
  dname VARCHAR(20) NOT NULL,
  dbuilding VARCHAR(20)
);

-- 학생 테이블
CREATE TABLE Student (
  sid INTEGER NOT NULL PRIMARY KEY,
  sname VARCHAR(20),
  sphone VARCHAR(15),
  did INTEGER,
  FOREIGN KEY (did) REFERENCES Department(did)
);

-- 교수 테이블
CREATE TABLE Professor (
  pid INTEGER NOT NULL PRIMARY KEY,
  pname VARCHAR(20),
  pphone VARCHAR(15),
  did INTEGER,
  FOREIGN KEY (did) REFERENCES Department(did)
);

-- 강의 테이블
CREATE TABLE Lecture (
  lname VARCHAR(30),
  pid INTEGER,
  did INTEGER,
  PRIMARY KEY (lname, pid, did),
  FOREIGN KEY (pid) REFERENCES Professor(pid),
  FOREIGN KEY (did) REFERENCES Department(did)
);

-- 수강 테이블
CREATE TABLE Soogang (
  sid INTEGER,
  lname VARCHAR(30),
  pid INTEGER,
  did INTEGER,
  PRIMARY KEY (sid, lname, pid, did),
  FOREIGN KEY (sid) REFERENCES Student(sid),
  FOREIGN KEY (lname, pid, did) REFERENCES Lecture(lname, pid, did)
);

-- 학과 데이터
INSERT INTO Department(did, dname, dbuilding) VALUES (1, '인공지능학부', 'AI융합대학');
INSERT INTO Department(did, dname, dbuilding) VALUES (2, '빅데이터융합학과', 'AI융합대학');
INSERT INTO Department(did, dname, dbuilding) VALUES (3, '전자공학과', '공과대학');
INSERT INTO Department(did, dname, dbuilding) VALUES (4, '컴퓨터정보통신공학과', '공과대학');

-- 교수 데이터
INSERT INTO Professor(pid, pname, pphone, did) VALUES (12345, '김만제', '010-1234-5678', 1);
INSERT INTO Professor(pid, pname, pphone, did) VALUES (23456, '김경백', '010-2345-6789', 1);
INSERT INTO Professor(pid, pname, pphone, did) VALUES (34567, '임교수', '010-3456-7890', 2);
INSERT INTO Professor(pid, pname, pphone, did) VALUES (45678, '임교수', '010-3456-7890', 3);
INSERT INTO Professor(pid, pname, pphone, did) VALUES (91234, '박호성', '010-3456-7890', 4);

-- 학생 데이터
INSERT INTO Student(sid, sname, sphone, did) VALUES (215844, '임현일', '010-1111-2222', 1);
INSERT INTO Student(sid, sname, sphone, did) VALUES (220000, '김동욱', '010-2222-3333', 1);
INSERT INTO Student(sid, sname, sphone, did) VALUES (221111, '김영광', '010-3333-4444', 1);
INSERT INTO Student(sid, sname, sphone, did) VALUES (222222, '김떵개', '010-3333-4444', 2);
INSERT INTO Student(sid, sname, sphone, did) VALUES (240927, '정의찬', '010-4444-5555', 3);
INSERT INTO Student(sid, sname, sphone, did) VALUES (240001, '정의찬', '010-3333-4444', 4);
INSERT INTO Student(sid, sname, sphone, did) VALUES (251234, '홍소현', '010-3333-4444', 2);

-- 강의 데이터
INSERT INTO Lecture(lname, pid, did) VALUES ('자료구조', 12345, 1);
INSERT INTO Lecture(lname, pid, did) VALUES ('자료구조', 45678, 3);
INSERT INTO Lecture(lname, pid, did) VALUES ('컴퓨터구조', 91234, 4);
INSERT INTO Lecture(lname, pid, did) VALUES ('데이타베이스시스템', 12345, 1);

-- 수강 데이터
INSERT INTO Soogang(sid, lname, pid, did) VALUES (215844, '자료구조', 12345, 1);
INSERT INTO Soogang(sid, lname, pid, did) VALUES (220000, '데이타베이스시스템', 12345, 1);
INSERT INTO Soogang(sid, lname, pid, did) VALUES (240927, '자료구조', 45678, 3);
INSERT INTO Soogang(sid, lname, pid, did) VALUES (251234, '컴퓨터구조', 91234, 4);