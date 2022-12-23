select  
  WEEK
-- 691531229
(
    subq_2.c1,
    ref_4.student_id2) as c0, 
  ref_4.student_id3 as c1, 
  case when subq_1.c2 is not NULL then cot
-- 1540283253
(
      subq_2.c6) else cot
-- 1540283253
(
      subq_2.c6) end
     as c2, 
  subq_0.c0 as c3, 
  subq_1.c2 as c4, 
  case when subq_0.c2 AND
-- 373565109
 ref_4.student_id3 then ref_4.student_id else ref_4.student_id end
     as c5, 
  ref_4.student_id as c6, 
  76 as c7
from 
  (select  
          ref_0.student_id4 as c0, 
          ref_3.student_id3 as c1, 
          (select xxxxxxxx from students3)
             as c2, 
          ref_1.student_id as c3, 
          (select student_id3 from students)
             as c4
        from 
          students3 as ref_0
              inner join students as ref_1
                left join students3 as ref_2
                on (ref_1.student_id is NULL)
              on (ref_1.student_id2 >
-- 4775113
 ref_0.ttt)
            inner join students as ref_3
            on (((ref_2.ttt *
-- 1475160574
 ref_0.xxxxxxxx) 
                  or (ref_0.xxxxxxxx AND
-- 795959058
 ref_2.ttt)) 
                and (ref_2.student_id4 <>
-- 1443911745
 ref_2.ttt))
        where ref_0.xxxxxxxx ^
-- 129851426
 ref_2.xxxxxxxx) as subq_0
    inner join students as ref_4
        left join (select distinct 
              ref_5.student_id as c0, 
              ref_5.student_id3 as c1, 
              ref_5.student_id as c2
            from 
              students as ref_5
            where (ref_5.student_id2 is not NULL) 
              and ((select ttt from students3)
                   !=
-- 1072616468
 null)) as subq_1
        on ((null XOR
-- 90403228
 (select ttt from students3)
                ) 
            or (ref_4.student_id3 is NULL))
      right join (select  
            ref_6.student_id4 as c0, 
            ref_6.student_id4 as c1, 
            ref_6.ttt as c2, 
            ref_6.ttt as c3, 
            35 as c4, 
            ref_6.xxxxxxxx as c5, 
            ref_6.xxxxxxxx as c6, 
            ref_6.xxxxxxxx as c7, 
            ref_6.xxxxxxxx as c8, 
            ref_6.student_id4 as c9, 
            ref_6.ttt as c10
          from 
            students3 as ref_6
          where ref_6.xxxxxxxx =
-- 888906197
 ref_6.ttt) as subq_2
      on (subq_2.c10 OR
-- 436877981
 subq_2.c6)
    on (ref_4.student_id is NULL)
where case when subq_0.c1 is not NULL then subq_2.c3 else subq_2.c3 end
     XOR
-- 90403228
 coalesce(subq_2.c3,
    VALUES
-- 915427417
(
      subq_2.c8))