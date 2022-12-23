select  
  subq_0.c2 as c0, 
  subq_0.c0 as c1, 
  subq_0.c1 as c2, 
  subq_0.c0 as c3
from 
  (select  
        ref_0.student_id4 as c0, 
        ref_7.student_id4 as c1, 
        ref_1.student_id as c2, 
        ref_6.xxxxxxxx as c3, 
        ref_1.student_id3 as c4
      from 
        students3 as ref_0
                inner join students as ref_1
                on ((1=1))
              inner join students as ref_2
              on ((null &&
-- 1789545183
 ref_0.xxxxxxxx) 
                  and (EXISTS (
                    select  
                        ref_1.student_id2 as c0, 
                        ref_3.xxxxxxxx as c1
                      from 
                        students3 as ref_3
                      where (select student_id4 from students3)
                           !=
-- 848164490
 ref_3.ttt)))
            inner join students as ref_4
              right join students as ref_5
              on ((ref_5.student_id3 &&
-- 2138356941
 (select xxxxxxxx from students3)
                      ) 
                  and (ref_5.student_id2 is NULL))
            on (ref_0.ttt %
-- 927209561
 ref_0.xxxxxxxx)
          right join students3 as ref_6
              left join students3 as ref_7
              on (((1=1)) 
                  and (ref_7.ttt !=
-- 1038455193
 ref_7.student_id4))
            inner join students3 as ref_8
              right join students3 as ref_9
              on ((1=1))
            on (EXISTS (
                select  
                    ref_7.ttt as c0, 
                    ref_9.xxxxxxxx as c1, 
                    ref_8.ttt as c2, 
                    (select xxxxxxxx from students3)
                       as c3, 
                    ref_9.xxxxxxxx as c4, 
                    ref_9.ttt as c5
                  from 
                    students as ref_10
                  where (1<>1)))
          on (ref_0.student_id4 = ref_8.student_id4 )
      where ref_9.ttt XOR
-- 1013137347
 ref_6.xxxxxxxx) as subq_0
where case when (select ttt from students3)
         !=
-- 2138010661
 VALUES
-- 1683085845
(
        subq_0.c3) then coalesce((select ttt from students3)
        ,
      (select ttt from students3)
        ) else coalesce((select ttt from students3)
        ,
      (select ttt from students3)
        ) end
     >=
-- 1945973061
 subq_0.c3