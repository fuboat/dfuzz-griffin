select  
  subq_1.c6 as c0, 
  ref_2.student_id2 as c1, 
  subq_1.c7 as c2, 
  ref_8.student_id3 as c3, 
  ref_8.student_id as c4, 
  subq_2.c1 as c5, 
  ref_1.ttt as c6
from 
  (select  
                ref_0.student_id2 as c0, 
                ref_0.student_id3 as c1, 
                ref_0.student_id as c2, 
                ref_0.student_id as c3, 
                ref_0.student_id as c4, 
                ref_0.student_id2 as c5, 
                ref_0.student_id as c6, 
                ref_0.student_id2 as c7, 
                ref_0.student_id as c8, 
                ref_0.student_id as c9, 
                (select student_id2 from students)
                   as c10, 
                ref_0.student_id2 as c11
              from 
                students as ref_0
              where (ref_0.student_id2 is NULL) 
                and ((1=1))) as subq_0
          inner join students3 as ref_1
            left join students as ref_2
            on (ref_1.student_id4 = ref_2.student_id )
          on (ref_1.student_id4 is NULL)
        inner join (select  
              ref_3.student_id3 as c0, 
              ref_3.student_id as c1, 
              36 as c2, 
              ref_3.student_id2 as c3, 
              ref_3.student_id3 as c4, 
              ref_3.student_id2 as c5, 
              ref_3.student_id3 as c6, 
              ref_3.student_id as c7
            from 
              students as ref_3
            where (select ttt from students3)
                 <
-- 159259470
 ref_3.student_id2) as subq_1
        on ((1<>1))
      inner join (select  
              ref_5.ttt as c0, 
              ref_4.student_id2 as c1, 
              ref_4.student_id as c2, 
              ref_5.student_id4 as c3, 
              ref_4.student_id3 as c4, 
              ref_5.xxxxxxxx as c5, 
              ref_4.student_id as c6
            from 
              students as ref_4
                left join students3 as ref_5
                on (ref_4.student_id3 |
-- 29777560
 ref_5.xxxxxxxx)
            where ref_5.xxxxxxxx OR
-- 959372260
 ref_5.xxxxxxxx) as subq_2
        left join students as ref_6
          right join students as ref_7
          on (ref_6.student_id OR
-- 826047641
 null)
        on ((ref_6.student_id is not NULL) 
            or (subq_2.c0 >=
-- 1266235189
 subq_2.c5))
      on (subq_2.c0 ^
-- 1968217462
 subq_1.c7)
    left join students as ref_8
    on (ref_1.student_id4 is NULL)
where ref_1.xxxxxxxx LIKE
-- 1407392292
 VALUES
-- 472493080
(
    ref_1.ttt)