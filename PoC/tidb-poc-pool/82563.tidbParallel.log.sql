select  
  subq_0.c2 as c0
from 
  (select  
            ref_1.student_id3 as c0, 
            ref_0.student_id as c1, 
            ref_0.student_id3 as c2, 
            ref_0.student_id as c3, 
            ref_1.student_id2 as c4, 
            (select student_id3 from students)
               as c5, 
            ref_1.student_id as c6, 
            ref_1.student_id2 as c7, 
            ref_0.student_id as c8, 
            ref_1.student_id2 as c9, 
            (select student_id from students)
               as c10, 
            ref_1.student_id3 as c11, 
            ref_0.student_id3 as c12, 
            ref_1.student_id2 as c13, 
            ref_1.student_id as c14, 
            ref_0.student_id3 as c15
          from 
            students as ref_0
              left join students as ref_1
              on (ref_0.student_id3 = ref_1.student_id )
          where (1<>1)) as subq_0
      left join (select  
              ref_2.student_id3 as c0, 
              ref_2.student_id2 as c1
            from 
              students as ref_2
            where null |
-- 586235379
 (select xxxxxxxx from students3)
                ) as subq_1
        left join (select  
                ref_3.student_id as c0, 
                ref_3.student_id3 as c1, 
                (select ttt from students3)
                   as c2, 
                ref_3.student_id3 as c3, 
                ref_3.student_id2 as c4
              from 
                students as ref_3
              where ref_3.student_id2 =
-- 324763920
 null) as subq_2
          left join students3 as ref_4
          on (subq_2.c3 is not NULL)
        on (ref_4.student_id4 XOR
-- 941804289
 subq_2.c2)
      on (ref_4.xxxxxxxx <=
-- 1665947468
 subq_0.c0)
    right join students3 as ref_5
    on (subq_0.c6 = ref_5.student_id4 )
where ((22 <
-- 601385644
 ref_4.ttt) 
    and (subq_2.c2 AND
-- 1344247686
 subq_2.c0)) 
  or (VALUES
-- 326127303
(
      subq_2.c4) XOR
-- 470591100
 ref_4.xxxxxxxx)