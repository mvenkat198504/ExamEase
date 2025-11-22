insert into QuestionType values ('FF6986D8-CEAD-42CA-841F-A4A015F808DE','ESSAY','Essay')
insert into QuestionType values ('D35DDC6E-9520-4055-B99C-81F7C9C87196','MAQ','Multiple Answer Question')
go

IF OBJECT_ID('dbo.StudentAnswerCloned', 'U') IS NOT NULL
    DROP TABLE dbo.StudentAnswerCloned;
GO

CREATE NONCLUSTERED INDEX [IX_StudentAnswer_StudentId_ExamId]
ON [dbo].[StudentAnswer] (StudentId, ExamId);
go

CREATE NONCLUSTERED INDEX IX_StudentAnswer_ExamId_StudentId_QuestionId
ON [dbo].[StudentAnswer] (ExamId, StudentId, QuestionId);
go

alter table StudentAnswer add TeacherRemarks nvarchar(4000) null
go