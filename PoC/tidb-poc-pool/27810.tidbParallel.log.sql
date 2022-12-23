select  
  subq_1.c1 as c0, 
  subq_2.c0 as c1
from 
  (select  
          subq_0.c0 as c0, 
          subq_0.c1 as c1, 
          subq_0.c1 as c2, 
          subq_0.c0 as c3, 
          subq_0.c0 as c4, 
          subq_0.c0 as c5, 
          subq_0.c1 as c6
        from 
          (select  
                ref_0.student_id2 as c0, 
                ref_0.student_id3 as c1
              from 
                students as ref_0
              where null *
-- 763949151
 null) as subq_0
        where (1=1)) as subq_1
    right join (select  
          ref_1.student_id2 as c0
        from 
          students as ref_1
        where ((1=1)) 
          or (93 /
-- 61475114
 null)) as subq_2
    on ((select ttt from students3)
           <>
-- 1489665487
 nullif((select xxxxxxxx from students3)
            ,
          (select xxxxxxxx from students3)
            ))
where (VALUES
-- 570614697
(
      subq_1.c2) is NULL) 
  or (subq_2.c0 ||
-- 751598256
 subq_1.c1)