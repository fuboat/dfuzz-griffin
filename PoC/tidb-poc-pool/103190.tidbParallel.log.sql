select  
  ref_2.xxxxxxxx as c0, 
  (select ttt from students3)
     as c1
from 
  students as ref_0
        right join (select  
              ref_1.xxxxxxxx as c0, 
              ref_1.ttt as c1, 
              ref_1.ttt as c2, 
              ref_1.ttt as c3
            from 
              students3 as ref_1
            where ((null <=
-- 705178736
 ref_1.xxxxxxxx) 
                or ((1<>1))) 
              and (((ref_1.xxxxxxxx =
-- 195740084
 ref_1.student_id4) 
                  or ((ref_1.xxxxxxxx <=
-- 407487131
 ref_1.xxxxxxxx) 
                    and (ref_1.xxxxxxxx is NULL))) 
                or (ref_1.xxxxxxxx XOR
-- 394633074
 ref_1.student_id4))) as subq_0
        on ((1<>1))
      right join students3 as ref_2
          left join students3 as ref_3
          on ((ref_3.ttt ^
-- 712633417
 ref_2.ttt) 
              and ((ref_3.ttt <=
-- 396473730
 ref_3.student_id4) 
                and (ref_3.ttt *
-- 1573363368
 ref_2.student_id4)))
        left join (select  
              (select student_id3 from students)
                 as c0, 
              ref_4.xxxxxxxx as c1
            from 
              students3 as ref_4
            where ref_4.ttt &
-- 760313750
 ref_4.xxxxxxxx) as subq_1
        on (ref_2.student_id4 = subq_1.c0 )
      on ((1<>1))
    left join (select  
          coalesce(15,
            ref_5.student_id3) as c0
        from 
          students as ref_5
        where (1=1)) as subq_2
    on (ref_0.student_id3 ^
-- 1388391521
 ref_0.student_id)
where (EXISTS (
    select  
        subq_0.c3 as c0, 
        subq_2.c0 as c1
      from 
        students as ref_6
      where case when (subq_0.c3 OR
-- 1314218593
 (select xxxxxxxx from students3)
                ) 
            and (subq_0.c1 /
-- 1139901474
 subq_0.c0) then ref_3.ttt else ref_3.ttt end
           XOR
-- 959372260
 subq_0.c1)) 
  and (subq_0.c1 OR
-- 1297893529
 VALUES
-- 336428585
(
      ref_2.ttt))