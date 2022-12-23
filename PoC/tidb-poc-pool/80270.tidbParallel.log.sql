select  
  case when (((subq_0.c0 ||
-- 1711081283
 subq_0.c0) 
          and ((1<>1))) 
        and (subq_0.c0 >
-- 377343408
 (select student_id4 from students3)
            )) 
      and (subq_0.c0 is not NULL) then subq_0.c0 else subq_0.c0 end
     as c0, 
  nullif(case when (((((((1<>1)) 
                  and ((subq_0.c0 is not NULL) 
                    or (subq_0.c0 >
-- 940094764
 subq_0.c1))) 
                and (subq_0.c1 AND
-- 1904545986
 subq_0.c0)) 
              and ((select student_id from students)
                   ||
-- 1510318460
 subq_0.c1)) 
            or ((select student_id from students)
                 LIKE
-- 532934577
 subq_0.c0)) 
          and (EXISTS (
            select  
                subq_0.c0 as c0
              from 
                students as ref_8
              where (1<>1)))) 
        and (14 XOR
-- 76638047
 (select student_id4 from students3)
            ) then subq_0.c1 else subq_0.c1 end
      ,
    null) as c1
from 
  (select  
        ref_2.xxxxxxxx as c0, 
        ref_5.ttt as c1
      from 
        students as ref_0
                right join students as ref_1
                on (ref_0.student_id3 = ref_1.student_id )
              inner join students3 as ref_2
              on (ref_1.student_id = ref_2.student_id4 )
            left join students as ref_3
                right join students3 as ref_4
                on ((1=1))
              right join students3 as ref_5
              on (ref_4.student_id4 is NULL)
            on (ref_2.xxxxxxxx <
-- 700859594
 ref_5.xxxxxxxx)
          right join students as ref_6
            left join students3 as ref_7
            on (ref_6.student_id = ref_7.student_id4 )
          on ((((1=1)) 
                or (ref_2.ttt <
-- 1597833693
 ref_7.ttt)) 
              or (ref_7.xxxxxxxx >=
-- 581030215
 (select student_id from students)
                  ))
      where (1=1)) as subq_0
where ((subq_0.c0 <
-- 700859594
 subq_0.c0) 
    or (subq_0.c1 <>
-- 1466886157
 subq_0.c1)) 
  or (RIGHT
-- 1019002259
(
      VALUES
-- 2057359363
(
        subq_0.c1),
      subq_0.c1) |
-- 1753492792
 subq_0.c0)