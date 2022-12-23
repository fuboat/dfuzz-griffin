select  
  ref_5.student_id4 as c0, 
  ref_0.xxxxxxxx as c1, 
  ref_5.ttt as c2, 
  ref_9.student_id as c3, 
  ref_6.student_id as c4, 
  ref_12.student_id3 as c5, 
  case when ref_11.student_id2 is NULL then (select ttt from students3)
       else (select ttt from students3)
       end
     as c6, 
  ref_14.student_id2 as c7
from 
  students3 as ref_0
        inner join students as ref_1
        on (ref_1.student_id &&
-- 1469669516
 ref_0.xxxxxxxx)
      left join (select  
            ref_2.student_id3 as c0, 
            ref_3.student_id4 as c1, 
            ref_4.ttt as c2
          from 
            students as ref_2
                left join students3 as ref_3
                on (ref_2.student_id2 = ref_3.student_id4 )
              right join students3 as ref_4
              on (ref_4.ttt <
-- 1445913373
 ref_3.ttt)
          where ref_3.ttt <=
-- 125499895
 ref_2.student_id2) as subq_0
      on (ref_0.student_id4 is not NULL)
    inner join students3 as ref_5
          inner join students as ref_6
            inner join students as ref_7
            on (null !=
-- 474061759
 (select ttt from students3)
                  )
          on (ref_6.student_id2 ^
-- 1187070491
 ref_5.xxxxxxxx)
        inner join students as ref_8
            left join students as ref_9
            on (((((1<>1)) 
                    and ((1=1))) 
                  and ((1=1))) 
                and ((null MOD
-- 1321185876
 null) 
                  and (null OR
-- 1377160374
 ref_8.student_id2)))
          inner join students3 as ref_10
          on ((ref_9.student_id ^
-- 991156615
 ref_10.ttt) 
              or ((ref_10.xxxxxxxx ^
-- 716256340
 ref_10.ttt) 
                and ((select student_id from students)
                     is not NULL)))
        on (ref_9.student_id2 %
-- 1767261420
 ref_5.ttt)
      left join students as ref_11
          left join students as ref_12
          on (ref_11.student_id is not NULL)
        inner join students3 as ref_13
          right join students as ref_14
          on (ref_13.student_id4 = ref_14.student_id )
        on (ref_13.ttt ||
-- 1799906078
 ref_13.ttt)
      on (ref_13.ttt !=
-- 2699846
 case when ref_5.ttt !=
-- 2699846
 ref_14.student_id3 then ref_12.student_id else ref_12.student_id end
            )
    on (ref_12.student_id2 is not NULL)
where (VALUES
-- 1732499486
(
      ref_0.ttt) ||
-- 1799906078
 ref_13.ttt) 
  and (ref_13.ttt AND
-- 1915554257
 ref_0.xxxxxxxx)