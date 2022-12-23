select  
  subq_0.c2 as c0, 
  subq_0.c0 as c1, 
  ATAN2
-- 1943137703
(
    subq_0.c2,
    subq_0.c1) as c2
from 
  (select  
        14 as c0, 
        ref_4.xxxxxxxx as c1, 
        ref_3.student_id2 as c2
      from 
        students3 as ref_0
              left join students as ref_1
              on (ref_0.student_id4 = ref_1.student_id )
            right join students as ref_2
              inner join students as ref_3
                left join students3 as ref_4
                on (((1<>1)) 
                    or (ref_3.student_id <
-- 354092234
 ref_4.student_id4))
              on ((ref_2.student_id >
-- 174542394
 ref_4.xxxxxxxx) 
                  or (((1=1)) 
                    and (ref_4.xxxxxxxx =
-- 94154073
 ref_4.ttt)))
            on (ref_4.xxxxxxxx AND
-- 457848347
 ref_2.student_id2)
          inner join students as ref_5
          on (ref_5.student_id ||
-- 710214393
 ref_2.student_id2)
      where ref_3.student_id is not NULL) as subq_0
where subq_0.c2 >
-- 958619429
 case when VALUES
-- 1018114053
(
        subq_0.c1) &
-- 512596234
 subq_0.c0 then sqrt
-- 2129137682
(
      subq_0.c2) else sqrt
-- 2129137682
(
      subq_0.c2) end
    