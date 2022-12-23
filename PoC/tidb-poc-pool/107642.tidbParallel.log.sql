select  
  ref_0.student_id as c0, 
  subq_0.c4 as c1
from 
  students as ref_0
    left join (select  
          SUBTIME
-- 1770498598
(
            null,
            (select xxxxxxxx from students3)
              ) as c0, 
          ref_1.student_id as c1, 
          ref_1.student_id2 as c2, 
          ref_1.student_id2 as c3, 
          ref_1.student_id2 as c4, 
          ref_1.student_id3 as c5, 
          ref_1.student_id3 as c6, 
          ref_1.student_id2 as c7, 
          ref_1.student_id2 as c8, 
          ref_1.student_id3 as c9
        from 
          students as ref_1
        where null &
-- 116612849
 (select xxxxxxxx from students3)
            ) as subq_0
    on ((subq_0.c9 >
-- 1995038466
 case when (subq_0.c4 >
-- 1558818427
 null) 
              and (EXISTS (
                select  
                    subq_0.c4 as c0, 
                    ref_2.student_id3 as c1, 
                    ref_0.student_id2 as c2, 
                    ref_2.student_id3 as c3, 
                    (select xxxxxxxx from students3)
                       as c4, 
                    ref_2.student_id2 as c5
                  from 
                    students as ref_2
                  where (select student_id from students)
                       <>
-- 2014020105
 null)) then null else null end
            ) 
        and (subq_0.c6 is NULL))
where (null AND
-- 5814191
 case when (select ttt from students3)
           AND
-- 809044911
 null then character_length
-- 42350266
(
        VALUES
-- 698778155
(
          subq_0.c4)) else character_length
-- 42350266
(
        VALUES
-- 698778155
(
          subq_0.c4)) end
      ) 
  or (subq_0.c8 &&
-- 1075762849
 case when subq_0.c6 OR
-- 75993010
 (select xxxxxxxx from students3)
           then coalesce(INSTR
-- 378141671
(
          null,
          subq_0.c3),
        null) else coalesce(INSTR
-- 378141671
(
          null,
          subq_0.c3),
        null) end
      )