select  
  UCASE
-- 991567488
(
    coalesce(ref_2.xxxxxxxx,
      ref_2.xxxxxxxx)) as c0, 
  ref_1.student_id2 as c1, 
  ref_2.xxxxxxxx as c2
from 
  students as ref_0
        left join students as ref_1
          inner join students3 as ref_2
          on (ref_1.student_id3 AND
-- 772865196
 null)
        on (((1<>1)) 
            and (ref_2.xxxxxxxx XOR
-- 235979441
 ref_2.ttt))
      inner join (select  
            ref_3.student_id as c0
          from 
            students as ref_3
                inner join students3 as ref_4
                on (ref_3.student_id2 = ref_4.student_id4 )
              right join students3 as ref_5
                right join students as ref_6
                on (ref_5.student_id4 = ref_6.student_id )
              on (ref_3.student_id2 >=
-- 1707132206
 ref_5.ttt)
          where (select ttt from students3)
               is not NULL) as subq_0
      on (ref_2.xxxxxxxx &&
-- 1568037729
 ref_2.ttt)
    inner join students as ref_7
          inner join students3 as ref_8
          on (ref_7.student_id = ref_8.student_id4 )
        right join (select  
              ref_9.xxxxxxxx as c0, 
              ref_9.ttt as c1
            from 
              students3 as ref_9
            where ref_9.ttt AND
-- 1707511956
 ref_9.ttt) as subq_1
        on (ref_8.ttt *
-- 1972983087
 subq_1.c0)
      left join (select  
            ref_10.student_id3 as c0
          from 
            students as ref_10
          where null /
-- 570636148
 (select ttt from students3)
              ) as subq_2
      on ((null OR
-- 615643683
 63) 
          or (ref_8.xxxxxxxx XOR
-- 1247070330
 ref_8.xxxxxxxx))
    on ((((subq_1.c0 &
-- 1003183143
 ref_8.ttt) 
            and (ref_2.student_id4 is not NULL)) 
          and (subq_1.c0 OR
-- 1408251096
 null)) 
        or (ref_2.ttt XOR
-- 1442783184
 ref_7.student_id2))
where (ref_7.student_id2 is NULL) 
  or (ref_2.ttt !=
-- 1624565181
 VALUES
-- 1093277163
(
      subq_1.c1))