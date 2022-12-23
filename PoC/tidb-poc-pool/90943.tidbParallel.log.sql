select  
  RTRIM
-- 1882244712
(
    case when ((null &&
-- 1575003658
 subq_1.c2) 
          or (EXISTS (
            select  
                (select ttt from students3)
                   as c0, 
                ref_5.student_id as c1, 
                ref_5.student_id as c2, 
                subq_1.c0 as c3, 
                ref_5.student_id2 as c4, 
                93 as c5, 
                subq_1.c1 as c6, 
                ref_5.student_id3 as c7, 
                ref_5.student_id2 as c8, 
                subq_1.c3 as c9, 
                ref_5.student_id as c10, 
                ref_5.student_id3 as c11, 
                ref_5.student_id as c12, 
                ref_5.student_id2 as c13, 
                ref_5.student_id2 as c14
              from 
                students as ref_5
              where ref_5.student_id is NULL))) 
        or ((subq_1.c1 >=
-- 28602476
 subq_1.c1) 
          and (subq_1.c4 is not NULL)) then subq_1.c7 else subq_1.c7 end
      ) as c0, 
  (select student_id3 from students)
     as c1, 
  subq_1.c1 as c2, 
  subq_1.c3 as c3
from 
  (select  
        subq_0.c9 as c0, 
        ref_1.xxxxxxxx as c1, 
        ref_0.student_id2 as c2, 
        ref_2.student_id4 as c3, 
        subq_0.c3 as c4, 
        ref_3.student_id4 as c5, 
        ref_1.xxxxxxxx as c6, 
        nullif(ref_3.xxxxxxxx,
          VALUES
-- 1969825970
(
            ref_3.ttt)) as c7, 
        ref_0.student_id as c8
      from 
        students as ref_0
                left join students3 as ref_1
                on (ref_0.student_id = ref_1.student_id4 )
              left join students3 as ref_2
              on (ref_1.student_id4 = ref_2.student_id4 )
            right join students3 as ref_3
            on ((select student_id4 from students3)
                   %
-- 194359979
 ref_1.student_id4)
          left join (select  
                ref_4.student_id3 as c0, 
                ref_4.student_id3 as c1, 
                ref_4.student_id as c2, 
                ref_4.student_id2 as c3, 
                (select student_id from students)
                   as c4, 
                ref_4.student_id2 as c5, 
                ref_4.student_id as c6, 
                56 as c7, 
                ref_4.student_id3 as c8, 
                ref_4.student_id as c9, 
                ref_4.student_id3 as c10
              from 
                students as ref_4
              where (select ttt from students3)
                   <>
-- 1906669942
 null) as subq_0
          on (ref_3.student_id4 = subq_0.c0 )
      where (ref_2.ttt &
-- 282779386
 subq_0.c6) 
        and ((1=1))) as subq_1
where subq_1.c7 <>
-- 214552268
 subq_1.c8