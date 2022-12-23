select  
  subq_1.c0 as c0, 
  subq_1.c0 as c1, 
  ref_2.student_id2 as c2, 
  coalesce(ref_2.student_id3,
    subq_0.c1) as c3, 
  1 as c4, 
  subq_0.c2 as c5, 
  subq_1.c0 as c6, 
  subq_0.c1 as c7, 
  coalesce(subq_0.c1,
    16) as c8, 
  subq_1.c0 as c9, 
  subq_1.c0 as c10
from 
  (select  
            ref_0.student_id as c0, 
            ref_1.student_id as c1, 
            ref_1.student_id2 as c2, 
            ref_0.student_id as c3
          from 
            students as ref_0
              right join students as ref_1
              on (ref_0.student_id = ref_1.student_id )
          where ((select ttt from students3)
                 <
-- 172192384
 null) 
            or (null >=
-- 37100227
 null)) as subq_0
      right join students as ref_2
      on (subq_0.c3 =
-- 867769063
 (select xxxxxxxx from students3)
            )
    right join (select  
          ref_3.student_id3 as c0
        from 
          students as ref_3
        where EXISTS (
          select  
              ref_4.student_id2 as c0, 
              ref_3.student_id3 as c1, 
              ref_3.student_id as c2, 
              ref_4.student_id3 as c3, 
              ref_4.student_id3 as c4
            from 
              students as ref_4
            where (ref_4.student_id2 AND
-- 1021697246
 (select ttt from students3)
                  ) 
              and (ref_3.student_id /
-- 898955126
 ref_4.student_id3))) as subq_1
    on (null <
-- 145142792
 ref_2.student_id)
where VALUES
-- 926106506
(
    subq_0.c2) >
-- 840764704
 ref_2.student_id