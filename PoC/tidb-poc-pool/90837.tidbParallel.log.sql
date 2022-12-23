select  
  subq_0.c2 as c0, 
  (select student_id2 from students)
     as c1, 
  subq_0.c1 as c2
from 
  (select  
        ref_3.student_id3 as c0, 
        ref_4.student_id4 as c1, 
        ref_6.student_id as c2, 
        ref_7.ttt as c3
      from 
        students3 as ref_0
            right join students as ref_1
              left join students as ref_2
                inner join students as ref_3
                on (ref_2.student_id2 is not NULL)
              on (ref_1.student_id = ref_2.student_id )
            on ((ref_3.student_id3 is NULL) 
                or (79 ||
-- 1660641217
 ref_1.student_id))
          inner join students3 as ref_4
            inner join students3 as ref_5
                right join students as ref_6
                on (ref_6.student_id3 is not NULL)
              left join students3 as ref_7
                inner join students as ref_8
                on ((null <>
-- 2067598095
 (select ttt from students3)
                        ) 
                    and (ref_7.xxxxxxxx AND
-- 1555917759
 ref_7.xxxxxxxx))
              on ((1<>1))
            on (ref_4.student_id4 = ref_5.student_id4 )
          on (ref_5.xxxxxxxx <>
-- 1023586319
 ref_6.student_id3)
      where ref_7.xxxxxxxx is not NULL) as subq_0
where case when (1<>1) then VALUES
-- 1424722137
(
      subq_0.c3) else VALUES
-- 1424722137
(
      subq_0.c3) end
     ||
-- 65934396
 nullif((select student_id4 from students3)
      ,
    subq_0.c0)