select  
  subq_0.c0 as c0
from 
  (select  
        ref_5.student_id3 as c0, 
        ref_1.student_id3 as c1
      from 
        students as ref_0
            left join students as ref_1
              left join students as ref_2
                inner join students3 as ref_3
                on ((ref_2.student_id3 LIKE
-- 1626136052
 ref_3.student_id4) 
                    or ((ref_3.ttt is not NULL) 
                      and (ref_3.xxxxxxxx &&
-- 535855657
 ref_2.student_id2)))
              on ((1<>1))
            on (ref_0.student_id3 = ref_3.student_id4 )
          right join students3 as ref_4
            left join students as ref_5
            on ((select xxxxxxxx from students3)
                   *
-- 1849557795
 21)
          on ((select ttt from students3)
                 &&
-- 2112528260
 ref_3.ttt)
      where (1=1)) as subq_0
where case when subq_0.c1 <>
-- 1498003476
 VALUES
-- 1882417411
(
        subq_0.c0) then FROM_DAYS
-- 670088434
(
      (select ttt from students3)
        ) else FROM_DAYS
-- 670088434
(
      (select ttt from students3)
        ) end
     *
-- 1134550627
 null