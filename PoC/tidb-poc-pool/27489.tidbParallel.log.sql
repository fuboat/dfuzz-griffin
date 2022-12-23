select  
  subq_0.c7 as c0, 
  subq_0.c0 as c1, 
  subq_0.c2 as c2, 
  subq_0.c6 as c3, 
  subq_0.c3 as c4, 
  subq_0.c6 as c5, 
  subq_0.c6 as c6, 
  subq_0.c8 as c7, 
  27 as c8, 
  subq_0.c7 as c9, 
  subq_0.c3 as c10
from 
  (select  
        JSON_MERGE_PATCH
-- 1891630297
(
          ref_1.ttt,
          ref_0.ttt) as c0, 
        ref_2.student_id as c1, 
        ref_6.student_id2 as c2, 
        ref_3.student_id2 as c3, 
        ref_5.student_id3 as c4, 
        ref_5.student_id2 as c5, 
        ref_1.student_id4 as c6, 
        ref_3.student_id3 as c7, 
        ref_3.student_id2 as c8
      from 
        students3 as ref_0
                left join students3 as ref_1
                on (ref_0.ttt = ref_1.ttt )
              left join students as ref_2
                  right join students as ref_3
                  on ((ref_2.student_id &
-- 1858538432
 (select ttt from students3)
                          ) 
                      and ((select ttt from students3)
                           &&
-- 864658196
 (select ttt from students3)
                          ))
                left join students as ref_4
                on ((select ttt from students3)
                       |
-- 1065212892
 (select ttt from students3)
                      )
              on ((ref_1.xxxxxxxx MOD
-- 1476557073
 ref_1.ttt) 
                  and (ref_3.student_id is not NULL))
            left join students as ref_5
            on (ref_1.xxxxxxxx %
-- 1062490223
 ref_0.ttt)
          right join students as ref_6
          on (ref_5.student_id2 is not NULL)
      where ref_3.student_id3 &&
-- 1651559901
 ref_1.ttt) as subq_0
where (subq_0.c6 is not NULL) 
  or (((select ttt from students3)
         /
-- 1894254715
 subq_0.c0) 
    or (subq_0.c4 =
-- 777966854
 coalesce((select xxxxxxxx from students3)
          ,
        VALUES
-- 298969164
(
          subq_0.c2))))