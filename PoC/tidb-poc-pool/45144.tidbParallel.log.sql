select  
  subq_0.c1 as c0, 
  subq_1.c6 as c1, 
  subq_0.c10 as c2
from 
  (select  
          ref_4.student_id2 as c0, 
          ref_0.ttt as c1, 
          ref_0.student_id4 as c2, 
          ref_0.xxxxxxxx as c3, 
          ref_5.student_id4 as c4, 
          ref_5.xxxxxxxx as c5, 
          ref_1.student_id as c6, 
          ref_1.student_id2 as c7, 
          ref_2.student_id2 as c8, 
          ref_0.student_id4 as c9, 
          case when ref_2.student_id3 <>
-- 600819363
 ref_0.ttt then ref_1.student_id else ref_1.student_id end
             as c10, 
          ref_2.student_id3 as c11, 
          17 as c12, 
          ref_1.student_id3 as c13
        from 
          students3 as ref_0
                right join students as ref_1
                on (ref_0.student_id4 ^
-- 404726037
 ref_0.xxxxxxxx)
              right join students as ref_2
              on (((ref_0.ttt /
-- 1362407396
 ref_0.xxxxxxxx) 
                    or ((ref_2.student_id is not NULL) 
                      or (ref_1.student_id MOD
-- 1287483036
 ref_2.student_id))) 
                  or (EXISTS (
                    select  
                        ref_2.student_id as c0, 
                        ref_0.xxxxxxxx as c1
                      from 
                        students3 as ref_3
                      where (select student_id from students)
                           XOR
-- 129851426
 ref_3.xxxxxxxx)))
            inner join students as ref_4
              left join students3 as ref_5
              on (ref_5.xxxxxxxx &
-- 1945493634
 ref_5.ttt)
            on (ref_2.student_id2 = ref_5.student_id4 )
        where ref_0.xxxxxxxx OR
-- 1942973942
 ref_0.xxxxxxxx) as subq_0
    left join (select  
          ref_6.student_id2 as c0, 
          ref_6.student_id3 as c1, 
          86 as c2, 
          ref_6.student_id2 as c3, 
          ref_6.student_id2 as c4, 
          ref_6.student_id2 as c5, 
          ref_6.student_id3 as c6
        from 
          students as ref_6
        where (((select ttt from students3)
                 =
-- 1883016110
 ref_6.student_id) 
            or (((1<>1)) 
              and ((((1=1)) 
                  or (((ref_6.student_id3 =
-- 835787884
 null) 
                      and (ref_6.student_id2 is not NULL)) 
                    or ((select xxxxxxxx from students3)
                         <>
-- 1503075218
 (select xxxxxxxx from students3)
                        ))) 
                or (null &&
-- 1991516270
 (select xxxxxxxx from students3)
                    )))) 
          and ((select ttt from students3)
               &&
-- 2005525173
 ref_6.student_id2)) as subq_1
    on (CONCAT
-- 1517261129
(
          subq_0.c4,
          (select xxxxxxxx from students3)
            ) MOD
-- 1711670882
 subq_0.c1)
where (coalesce(case when null /
-- 229713172
 subq_1.c6 then VALUES
-- 89439146
(
          subq_0.c1) else VALUES
-- 89439146
(
          subq_0.c1) end
        ,
      subq_1.c2) /
-- 1498664542
 subq_0.c3) 
  and (subq_1.c5 AND
-- 2012422292
 subq_0.c5)