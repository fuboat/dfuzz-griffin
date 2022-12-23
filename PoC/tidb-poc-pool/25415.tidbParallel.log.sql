select  
  case when coalesce(subq_1.c1,
        ref_0.ttt) >=
-- 1770086200
 subq_0.c0 then subq_1.c1 else subq_1.c1 end
     as c0, 
  subq_2.c6 as c1
from 
  students3 as ref_0
          inner join students3 as ref_1
          on (ref_1.ttt ||
-- 11396610
 ref_0.student_id4)
        right join students as ref_2
          inner join (select  
                ref_3.ttt as c0
              from 
                students3 as ref_3
              where ref_3.student_id4 is not NULL) as subq_0
          on (ref_2.student_id2 /
-- 2060817084
 subq_0.c0)
        on (ref_1.ttt = subq_0.c0 )
      inner join (select  
            ref_4.student_id4 as c0, 
            ref_4.ttt as c1, 
            ref_4.student_id4 as c2
          from 
            students3 as ref_4
          where ref_4.ttt <>
-- 1362332345
 ref_4.student_id4) as subq_1
      on (EXISTS (
          select  
              ref_2.student_id as c0, 
              4 as c1, 
              ref_5.ttt as c2
            from 
              students3 as ref_5
            where subq_1.c2 &&
-- 17435164
 null))
    left join (select  
          ref_6.student_id2 as c0, 
          ref_8.student_id3 as c1, 
          ref_7.ttt as c2, 
          ref_8.student_id3 as c3, 
          ref_8.student_id2 as c4, 
          ref_8.student_id3 as c5, 
          ref_7.ttt as c6, 
          33 as c7
        from 
          students as ref_6
            inner join students3 as ref_7
              left join students as ref_8
              on ((select student_id2 from students)
                     is not NULL)
            on (null !=
-- 865529339
 ref_7.ttt)
        where ((1=1)) 
          or ((ref_7.ttt >=
-- 445173738
 (select xxxxxxxx from students3)
                ) 
            and (ref_6.student_id is NULL))) as subq_2
    on ((select student_id4 from students3)
           %
-- 1552858089
 subq_1.c0)
where (VALUES
-- 1337178684
(
      ref_0.ttt) |
-- 1150724923
 ref_1.xxxxxxxx) 
  or ((subq_2.c3 =
-- 443916314
 null) 
    and ((select xxxxxxxx from students3)
         /
-- 2001252297
 ref_0.xxxxxxxx))