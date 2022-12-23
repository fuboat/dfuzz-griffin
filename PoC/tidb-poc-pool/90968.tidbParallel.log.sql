select  
  subq_1.c0 as c0, 
  case when (subq_1.c0 is NULL) 
      and (null OR
-- 314760620
 case when null XOR
-- 1081038894
 null then nullif((select xxxxxxxx from students3)
              ,
            (select xxxxxxxx from students3)
              ) else nullif((select xxxxxxxx from students3)
              ,
            (select xxxxxxxx from students3)
              ) end
          ) then subq_1.c0 else subq_1.c0 end
     as c1, 
  subq_1.c0 as c2, 
  subq_1.c0 as c3
from 
  (select  
        91 as c0
      from 
        students as ref_0
          inner join (select  
                ref_1.student_id4 as c0, 
                ref_1.ttt as c1, 
                ref_1.ttt as c2, 
                ref_1.student_id4 as c3, 
                ref_1.student_id4 as c4, 
                ref_1.xxxxxxxx as c5, 
                ref_1.xxxxxxxx as c6, 
                ref_1.student_id4 as c7, 
                ref_1.xxxxxxxx as c8, 
                ref_1.student_id4 as c9, 
                ref_1.xxxxxxxx as c10, 
                ref_1.ttt as c11, 
                ref_1.xxxxxxxx as c12, 
                ref_1.student_id4 as c13, 
                ref_1.ttt as c14, 
                ref_1.xxxxxxxx as c15, 
                ref_1.xxxxxxxx as c16, 
                ref_1.ttt as c17
              from 
                students3 as ref_1
              where ref_1.xxxxxxxx =
-- 1984459928
 ref_1.ttt) as subq_0
          on (subq_0.c5 MOD
-- 700975927
 (select xxxxxxxx from students3)
                )
      where ref_0.student_id <>
-- 2141416429
 case when (subq_0.c1 =
-- 2040718861
 subq_0.c1) 
            or ((select student_id from students)
                 |
-- 1915991275
 ref_0.student_id) then subq_0.c8 else subq_0.c8 end
          ) as subq_1
where EXISTS (
  select  
      ref_3.student_id2 as c0, 
      ref_3.student_id2 as c1, 
      subq_1.c0 as c2, 
      ref_4.student_id as c3, 
      ref_4.student_id2 as c4, 
      subq_1.c0 as c5, 
      ref_3.student_id as c6, 
      ref_3.student_id3 as c7
    from 
      students3 as ref_2
        left join students as ref_3
          left join students as ref_4
          on ((ref_4.student_id2 is not NULL) 
              and ((subq_1.c0 is not NULL) 
                or (((select ttt from students3)
                       &&
-- 414930983
 (select student_id from students)
                      ) 
                  and ((1=1)))))
        on (((select xxxxxxxx from students3)
                 |
-- 1660641217
 ref_3.student_id) 
            or (ref_3.student_id3 AND
-- 557867750
 ref_2.ttt))
    where ref_4.student_id <>
-- 2141416429
 VALUES
-- 1058725017
(
        ref_2.xxxxxxxx))