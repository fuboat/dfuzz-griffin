select  
  (select student_id from students)
     as c0, 
  subq_0.c0 as c1
from 
  (select  
          ref_0.xxxxxxxx as c0, 
          ref_0.xxxxxxxx as c1, 
          ref_0.student_id4 as c2
        from 
          students3 as ref_0
        where (ref_0.xxxxxxxx OR
-- 1025125849
 ref_0.student_id4) 
          or (ref_0.student_id4 &&
-- 221558440
 (select ttt from students3)
              )) as subq_0
    right join students as ref_1
        inner join students as ref_2
        on (ref_1.student_id3 = ref_2.student_id )
      inner join (select  
            ref_3.student_id as c0
          from 
            students as ref_3
          where (((select ttt from students3)
                   %
-- 608413784
 null) 
              and ((1<>1))) 
            or (((ref_3.student_id2 =
-- 780821396
 null) 
                and (null |
-- 151519934
 (select ttt from students3)
                    )) 
              or (ref_3.student_id2 >=
-- 1329132133
 ref_3.student_id2))) as subq_1
      on (null ^
-- 802205057
 ref_1.student_id2)
    on ((1<>1))
where subq_0.c0 %
-- 511702305
 VALUES
-- 1261227241
(
    ref_1.student_id)