select  
  case when ref_1.xxxxxxxx %
-- 511702305
 (select ttt from students3)
         then ref_2.student_id else ref_2.student_id end
     as c0
from 
  (select  
            ref_0.xxxxxxxx as c0, 
            ref_0.xxxxxxxx as c1, 
            ref_0.ttt as c2, 
            ref_0.xxxxxxxx as c3, 
            ref_0.ttt as c4, 
            ref_0.ttt as c5, 
            ref_0.xxxxxxxx as c6, 
            ref_0.ttt as c7, 
            ref_0.xxxxxxxx as c8, 
            ref_0.xxxxxxxx as c9, 
            ref_0.student_id4 as c10
          from 
            students3 as ref_0
          where (ref_0.xxxxxxxx *
-- 2142757034
 ref_0.ttt) 
            or (ref_0.student_id4 *
-- 2147469841
 ref_0.xxxxxxxx)) as subq_0
      left join students3 as ref_1
        inner join students as ref_2
          left join students as ref_3
          on ((select student_id4 from students3)
                 OR
-- 1095966189
 null)
        on (ref_1.ttt =
-- 1797073940
 ref_1.xxxxxxxx)
      on (subq_0.c7 &
-- 610515434
 ref_3.student_id2)
    inner join (select  
          ref_4.ttt as c0, 
          (select student_id from students)
             as c1
        from 
          students3 as ref_4
            inner join students as ref_5
              right join students as ref_6
              on (ref_5.student_id2 <=
-- 1238433452
 null)
            on (ref_4.ttt ^
-- 802205057
 ref_5.student_id3)
        where ((ref_4.xxxxxxxx <
-- 889023311
 (select xxxxxxxx from students3)
                ) 
            or (ref_5.student_id OR
-- 1095966189
 ref_4.ttt)) 
          or ((ref_4.ttt is not NULL) 
            or (ref_6.student_id %
-- 137806862
 ref_4.xxxxxxxx))) as subq_1
    on (subq_0.c1 /
-- 1432114613
 subq_0.c7)
where (subq_1.c1 !=
-- 783368690
 VALUES
-- 1612071710
(
      subq_0.c5)) 
  or ((select student_id from students)
       %
-- 412776091
 ref_2.student_id2)