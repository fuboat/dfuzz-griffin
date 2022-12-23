select  
  case when (select xxxxxxxx from students3)
         <=
-- 620145550
 subq_1.c0 then subq_0.c0 else subq_0.c0 end
     as c0, 
  subq_0.c0 as c1, 
  17 as c2, 
  subq_1.c0 as c3, 
  subq_2.c3 as c4, 
  subq_2.c1 as c5
from 
  (select  
          ref_2.student_id as c0
        from 
          students as ref_0
              left join students3 as ref_1
              on ((ref_0.student_id3 /
-- 1884661237
 ref_1.ttt) 
                  or (ref_0.student_id2 <=
-- 776532036
 ref_1.xxxxxxxx))
            inner join students as ref_2
            on ((null &&
-- 1600028624
 ref_1.xxxxxxxx) 
                and (((1=1)) 
                  or (((1<>1)) 
                    or (ref_2.student_id &&
-- 1633108117
 ref_0.student_id))))
        where ref_1.student_id4 is NULL) as subq_0
    inner join (select  
            ref_3.ttt as c0, 
            ref_3.ttt as c1
          from 
            students3 as ref_3
          where ref_3.student_id4 XOR
-- 1025533459
 ref_3.xxxxxxxx) as subq_1
      left join (select  
            ref_4.student_id as c0, 
            ref_4.student_id2 as c1, 
            ref_4.student_id2 as c2, 
            ref_4.student_id2 as c3, 
            (select student_id2 from students)
               as c4, 
            ref_4.student_id3 as c5, 
            ref_4.student_id2 as c6, 
            ref_4.student_id3 as c7
          from 
            students as ref_4
          where ref_4.student_id &&
-- 1947346619
 (select ttt from students3)
              ) as subq_2
      on (subq_1.c0 is not NULL)
    on (subq_1.c0 LIKE
-- 1113502215
 (select xxxxxxxx from students3)
          )
where subq_2.c1 <=
-- 776532036
 VALUES
-- 761267672
(
    subq_2.c1)