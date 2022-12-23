select  
  subq_0.c2 as c0, 
  subq_0.c2 as c1, 
  subq_0.c0 as c2, 
  subq_0.c3 as c3, 
  subq_0.c3 as c4, 
  coalesce(subq_0.c1,
    subq_0.c2) as c5
from 
  (select  
        ref_2.student_id as c0, 
        ref_1.student_id3 as c1, 
        (select student_id4 from students3)
           as c2, 
        ref_5.student_id2 as c3, 
        ref_3.student_id2 as c4
      from 
        students3 as ref_0
          inner join students as ref_1
                right join students as ref_2
                  left join students as ref_3
                  on (EXISTS (
                      select  
                          ref_4.student_id4 as c0, 
                          ref_3.student_id2 as c1, 
                          ref_3.student_id as c2, 
                          ref_2.student_id3 as c3, 
                          ref_3.student_id2 as c4
                        from 
                          students3 as ref_4
                        where (1=1)))
                on ((1=1))
              inner join students as ref_5
                inner join students as ref_6
                on (ref_5.student_id3 = ref_6.student_id )
              on (ref_1.student_id3 = ref_6.student_id )
            right join students as ref_7
            on ((select xxxxxxxx from students3)
                   |
-- 1047435893
 (select ttt from students3)
                  )
          on (ref_0.ttt <=
-- 674206062
 ref_0.ttt)
      where VALUES
-- 1704702779
(
          ref_0.xxxxxxxx) ||
-- 1120679784
 ref_0.xxxxxxxx) as subq_0
where (((1<>1)) 
    or ((coalesce(null,
          (select xxxxxxxx from students3)
            ) ^
-- 1084258597
 subq_0.c0) 
      and (coalesce((select xxxxxxxx from students3)
            ,
          null) MOD
-- 1013137347
 subq_0.c1))) 
  and (subq_0.c4 is NULL)