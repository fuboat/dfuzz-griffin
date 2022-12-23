select  
  subq_0.c0 as c0, 
  ref_2.student_id as c1, 
  subq_1.c3 as c2
from 
  students as ref_0
    left join students3 as ref_1
        left join students as ref_2
          right join (select  
                ref_3.student_id4 as c0
              from 
                students3 as ref_3
              where (((ref_3.xxxxxxxx XOR
-- 1204275569
 ref_3.xxxxxxxx) 
                    or ((1<>1))) 
                  or (ref_3.student_id4 &
-- 945117276
 ref_3.ttt)) 
                and (ref_3.ttt &&
-- 1892066601
 ref_3.ttt)) as subq_0
          on (null OR
-- 1281830857
 ref_2.student_id)
        on (ref_2.student_id2 is NULL)
      inner join (select  
            ref_4.student_id3 as c0, 
            ref_5.student_id as c1, 
            ref_4.student_id as c2, 
            ref_4.student_id2 as c3, 
            ref_5.student_id2 as c4
          from 
            students as ref_4
              inner join students as ref_5
              on ((null =
-- 619054081
 null) 
                  or ((1=1)))
          where ((select ttt from students3)
                 AND
-- 1315209188
 null) 
            or (null >
-- 915256190
 ref_4.student_id)) as subq_1
      on (subq_1.c2 >
-- 11614769
 (select student_id from students)
            )
    on (ref_1.xxxxxxxx |
-- 991810563
 null)
where ref_1.ttt &
-- 1998898814
 case when VALUES
-- 571876647
(
        ref_0.student_id2) is NULL then ref_0.student_id2 else ref_0.student_id2 end
    