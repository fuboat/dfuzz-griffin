select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  coalesce(subq_0.c0,
    subq_0.c0) as c3, 
  subq_0.c1 as c4, 
  subq_0.c1 as c5
from 
  (select  
        ref_0.ttt as c0, 
        ref_3.student_id as c1
      from 
        students3 as ref_0
            right join students as ref_1
            on ((1=1))
          right join students3 as ref_2
              right join students as ref_3
              on (ref_2.student_id4 = ref_3.student_id )
            inner join students3 as ref_4
                left join students as ref_5
                  inner join students3 as ref_6
                  on ((1<>1))
                on (ref_4.student_id4 = ref_6.student_id4 )
              inner join students3 as ref_7
              on (ref_5.student_id is not NULL)
            on (ref_3.student_id = ref_6.student_id4 )
          on ((1=1))
      where (select student_id from students)
           !=
-- 990784207
 ref_7.student_id4) as subq_0
where VALUES
-- 2133971114
(
    subq_0.c0) >=
-- 778070285
 ADDTIME
-- 326611449
(
    subq_0.c0,
    FORMAT
-- 702489022
(
      (select student_id4 from students3)
        ,
      subq_0.c1))