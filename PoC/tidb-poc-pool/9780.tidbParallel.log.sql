select  
  TO_SECONDS
-- 1963558589
(
    ADDTIME
-- 560888650
(
      subq_0.c1,
      subq_0.c1)) as c0, 
  subq_0.c2 as c1, 
  18 as c2, 
  subq_0.c0 as c3
from 
  (select  
        ref_4.student_id2 as c0, 
        (select xxxxxxxx from students3)
           as c1, 
        ref_1.student_id2 as c2
      from 
        students3 as ref_0
            inner join students as ref_1
                right join students as ref_2
                on ((1=1))
              inner join students3 as ref_3
              on (ref_3.ttt <>
-- 2036858009
 ref_2.student_id3)
            on (ref_2.student_id >
-- 167675529
 ref_1.student_id2)
          right join students as ref_4
            inner join students3 as ref_5
            on (ref_4.student_id3 = ref_5.student_id4 )
          on (ref_1.student_id = ref_5.student_id4 )
      where case when (select student_id from students)
               <
-- 1685657682
 ref_3.xxxxxxxx then ref_5.ttt else ref_5.ttt end
           >
-- 697306536
 VALUES
-- 174906776
(
          ref_1.student_id2)) as subq_0
where STR_TO_DATE
-- 547137131
(
    subq_0.c1,
    (select student_id4 from students3)
      ) LIKE
-- 2093469182
 subq_0.c0