select  
  99 as c0
from 
  (select  
        ref_2.xxxxxxxx as c0
      from 
        students3 as ref_0
              left join students3 as ref_1
                inner join students3 as ref_2
                  inner join students3 as ref_3
                  on (((ref_3.student_id4 is NULL) 
                        or (ref_2.xxxxxxxx is not NULL)) 
                      and (ref_3.xxxxxxxx LIKE
-- 2044897763
 ref_2.student_id4))
                on (ref_2.student_id4 <
-- 424238335
 52)
              on ((ref_1.student_id4 <
-- 424238335
 (select student_id from students)
                      ) 
                  or (ref_1.student_id4 is NULL))
            inner join students as ref_4
                  left join students as ref_5
                  on ((select student_id4 from students3)
                         is NULL)
                inner join students as ref_6
                on (ref_6.student_id3 LIKE
-- 1102520059
 (select xxxxxxxx from students3)
                      )
              inner join students3 as ref_7
              on (ref_6.student_id3 =
-- 596516649
 ref_5.student_id)
            on ((select student_id4 from students3)
                   >
-- 1025202362
 64)
          left join students3 as ref_8
          on (ref_0.student_id4 = ref_8.student_id4 )
      where ref_4.student_id3 >=
-- 1350490027
 ref_5.student_id) as subq_0
where 33 <
-- 424238335
 case when subq_0.c0 is not NULL then case when subq_0.c0 is NULL then 41 else 41 end
       else case when subq_0.c0 is NULL then 41 else 41 end
       end
    