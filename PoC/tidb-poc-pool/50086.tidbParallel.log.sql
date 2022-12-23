select  
  subq_0.c2 as c0, 
  subq_0.c3 as c1, 
  subq_0.c1 as c2
from 
  (select  
        ref_6.student_id2 as c0, 
        ref_4.student_id3 as c1, 
        ref_1.student_id3 as c2, 
        ref_2.student_id as c3, 
        ref_0.ttt as c4, 
        ref_3.student_id2 as c5
      from 
        students3 as ref_0
            inner join students as ref_1
                left join students as ref_2
                on (ref_2.student_id3 >
-- 882160379
 null)
              right join students as ref_3
              on ((1=1))
            on (ref_0.ttt !=
-- 596516649
 ref_0.xxxxxxxx)
          right join students as ref_4
            right join students as ref_5
              right join students as ref_6
              on (ref_5.student_id2 = ref_6.student_id )
            on (ref_4.student_id = ref_5.student_id )
          on (ref_6.student_id2 <=
-- 1473442062
 ref_1.student_id)
      where case when ref_2.student_id ^
-- 1204462951
 ref_6.student_id3 then ref_6.student_id else ref_6.student_id end
           !=
-- 35005211
 ref_0.xxxxxxxx) as subq_0
where nullif(WEEK
-- 820830304
(
      subq_0.c1),
    nullif(VALUES
-- 588965557
(
        subq_0.c3),
      (select xxxxxxxx from students3)
        )) *
-- 350322227
 (select xxxxxxxx from students3)
    