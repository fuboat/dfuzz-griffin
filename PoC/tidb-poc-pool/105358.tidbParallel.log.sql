select  
  subq_0.c3 as c0, 
  ref_4.student_id as c1, 
  NOT
-- 1366405247
(
    ref_2.student_id4) as c2, 
  subq_2.c3 as c3
from 
  (select  
              ref_1.student_id2 as c0, 
              ref_0.student_id2 as c1, 
              ref_0.student_id3 as c2, 
              14 as c3
            from 
              students as ref_0
                left join students as ref_1
                on ((1=1))
            where (1=1)) as subq_0
        right join students3 as ref_2
        on ((1<>1))
      inner join (select  
              ref_3.student_id3 as c0, 
              ref_3.student_id as c1, 
              ref_3.student_id as c2, 
              ref_3.student_id2 as c3, 
              ref_3.student_id3 as c4
            from 
              students as ref_3
            where ref_3.student_id OR
-- 970925433
 (select xxxxxxxx from students3)
                ) as subq_1
        right join students as ref_4
          inner join students as ref_5
          on (ref_4.student_id2 = ref_5.student_id )
        on (((1=1)) 
            or ((null &&
-- 660260756
 subq_1.c3) 
              and (((ref_5.student_id is NULL) 
                  or ((1<>1))) 
                and ((1<>1)))))
      on (subq_0.c3 = ref_5.student_id )
    inner join (select  
          ref_6.student_id as c0, 
          ref_6.student_id as c1, 
          ref_6.student_id as c2, 
          ref_6.student_id3 as c3
        from 
          students as ref_6
        where (select ttt from students3)
             is not NULL) as subq_2
    on (subq_0.c3 <=
-- 552473416
 case when subq_2.c0 &
-- 1918502651
 subq_0.c2 then ref_2.ttt else ref_2.ttt end
          )
where VALUES
-- 1675439379
(
    ref_2.ttt) |
-- 257675105
 ref_2.xxxxxxxx