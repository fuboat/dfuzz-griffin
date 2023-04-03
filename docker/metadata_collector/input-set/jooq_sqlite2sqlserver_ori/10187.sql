insert into folders values (1, 3, 'FolderA');
insert into folders values (1, 3, 'folderB');
insert into folders values (4, 0, 'FolderC');
select count(*) from folders where foldername < 'FolderC';
select count(*) from folders where foldername < (('FolderC') collate nocase);
create index f_i on folders(foldername);
