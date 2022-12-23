select  
  ref_1.student_id4 as c0, 
  ref_8.student_id3 as c1, 
  ref_0.ttt as c2, 
  case when ref_3.xxxxxxxx ||
-- 1486139861
 ref_2.student_id4 then ref_1.xxxxxxxx else ref_1.xxxxxxxx end
     as c3
from 
  students3 as ref_0
        inner join students3 as ref_1
            right join students3 as ref_2
              right join students3 as ref_3
              on (((1<>1)) 
                  and (ref_3.student_id4 is not NULL))
            on (ref_2.xxxxxxxx is NULL)
          right join students3 as ref_4
          on (ref_1.ttt <>
-- 256004034
 (select student_id from students)
                )
        on (ref_2.xxxxxxxx is not NULL)
      right join (select  
              ref_6.student_id as c0, 
              ref_6.student_id as c1, 
              ref_5.student_id as c2, 
              ref_5.student_id as c3, 
              ref_6.student_id2 as c4
            from 
              students as ref_5
                inner join students as ref_6
                on (ref_5.student_id = ref_6.student_id )
            where (EXISTS (
                select  
                    ref_7.student_id3 as c0, 
                    ref_5.student_id3 as c1, 
                    24 as c2, 
                    ref_6.student_id as c3, 
                    ref_6.student_id3 as c4, 
                    ref_7.student_id2 as c5, 
                    ref_6.student_id3 as c6, 
                    ref_5.student_id as c7, 
                    38 as c8
                  from 
                    students as ref_7
                  where ((select ttt from students3)
                         &
-- 1191428862
 ref_7.student_id) 
                    or (null =
-- 1245041636
 (select ttt from students3)
                        ))) 
              and (null |
-- 1536932342
 null)) as subq_0
        inner join students as ref_8
        on (subq_0.c0 = ref_8.student_id )
      on (ref_1.student_id4 = subq_0.c0 )
    left join students as ref_9
    on (ref_8.student_id <=
-- 1543291530
 ref_0.student_id4)
where VALUES
-- 349455729
(
    ref_8.student_id2) |
-- 356529569
 ref_4.ttt