select  
  subq_1.c0 as c0, 
  subq_1.c2 as c1, 
  subq_1.c0 as c2, 
  subq_1.c2 as c3, 
  case when subq_1.c2 |
-- 1772020847
 subq_1.c2 then subq_1.c1 else subq_1.c1 end
     as c4, 
  subq_1.c0 as c5, 
  (select student_id4 from students3)
     as c6, 
  subq_1.c0 as c7, 
  54 as c8, 
  subq_1.c0 as c9, 
  subq_1.c0 as c10, 
  subq_1.c0 as c11, 
  subq_1.c0 as c12, 
  subq_1.c1 as c13, 
  subq_1.c1 as c14, 
  subq_1.c2 as c15, 
  subq_1.c2 as c16, 
  subq_1.c0 as c17, 
  (select student_id4 from students3)
     as c18, 
  subq_1.c0 as c19, 
  subq_1.c0 as c20, 
  subq_1.c0 as c21, 
  nullif((select xxxxxxxx from students3)
      ,
    subq_1.c2) as c22
from 
  (select  
        ref_1.student_id3 as c0, 
        subq_0.c6 as c1, 
        VALUES
-- 1897061151
(
          ref_4.ttt) as c2
      from 
        (select  
                ref_0.student_id2 as c0, 
                ref_0.student_id as c1, 
                ref_0.student_id as c2, 
                ref_0.student_id2 as c3, 
                ref_0.student_id as c4, 
                ref_0.student_id2 as c5, 
                ref_0.student_id3 as c6, 
                ref_0.student_id as c7, 
                ref_0.student_id3 as c8, 
                ref_0.student_id2 as c9
              from 
                students as ref_0
              where null <=
-- 240263333
 (select xxxxxxxx from students3)
                  ) as subq_0
          right join students as ref_1
            inner join students as ref_2
              right join students3 as ref_3
                right join students3 as ref_4
                on (ref_4.xxxxxxxx ||
-- 419237027
 ref_3.xxxxxxxx)
              on ((select student_id from students)
                     is not NULL)
            on ((select student_id4 from students3)
                   LIKE
-- 1316819339
 ref_1.student_id3)
          on (null %
-- 1338620985
 ref_4.ttt)
      where ref_4.ttt OR
-- 1863519112
 ref_4.ttt) as subq_1
where subq_1.c2 <=
-- 423873964
 nullif(coalesce(case when (select ttt from students3)
             OR
-- 1377160374
 subq_1.c2 then coalesce((select ttt from students3)
            ,
          ELT
-- 1907136219
(
            null,
            subq_1.c2)) else coalesce((select ttt from students3)
            ,
          ELT
-- 1907136219
(
            null,
            subq_1.c2)) end
        ,
      (select ttt from students3)
        ),
    JSON_KEYS
-- 674722363
(
      subq_1.c1,
      null))