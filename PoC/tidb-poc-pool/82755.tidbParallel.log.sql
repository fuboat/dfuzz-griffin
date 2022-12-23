select  
  subq_0.c0 as c0, 
  ref_4.student_id3 as c1, 
  ref_4.student_id as c2, 
  nullif(subq_0.c3,
    subq_0.c0) as c3
from 
  (select  
          ref_2.student_id as c0, 
          ref_2.student_id as c1, 
          ref_2.student_id2 as c2, 
          (select student_id4 from students3)
             as c3, 
          ref_0.student_id4 as c4
        from 
          students3 as ref_0
            left join students3 as ref_1
              right join students as ref_2
              on (ref_1.ttt <>
-- 1581908968
 ref_2.student_id2)
            on ((((1<>1)) 
                  or (ref_0.xxxxxxxx AND
-- 1316819339
 (select xxxxxxxx from students3)
                      )) 
                and (ref_2.student_id |
-- 1210750266
 ref_1.student_id4))
        where EXISTS (
          select  
              ref_1.ttt as c0, 
              ref_1.student_id4 as c1, 
              ref_1.ttt as c2
            from 
              students3 as ref_3
            where ref_0.ttt <=
-- 1456549611
 ref_3.xxxxxxxx)) as subq_0
    right join students as ref_4
    on (EXISTS (
        select  
            subq_0.c2 as c0, 
            ref_5.student_id4 as c1
          from 
            students3 as ref_5
              right join students as ref_6
              on (ref_6.student_id2 *
-- 1134550627
 ref_5.ttt)
          where (1<>1)))
where UNIX_TIMESTAMP
-- 895747335
(
    subq_0.c1) >=
-- 734673185
 case when ((1<>1)) 
      and (null <=
-- 1456549611
 (select xxxxxxxx from students3)
          ) then VALUES
-- 466728141
(
      subq_0.c2) else VALUES
-- 466728141
(
      subq_0.c2) end
    