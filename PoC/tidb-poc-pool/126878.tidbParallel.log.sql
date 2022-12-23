select  
  case when ((subq_2.c0 is NULL) 
        or (((EXISTS (
              select  
                  subq_2.c1 as c0, 
                  subq_1.c2 as c1
                from 
                  students3 as ref_5
                where ref_3.ttt AND
-- 474613996
 subq_1.c0)) 
            or (((EXISTS (
                  select  
                      subq_0.c3 as c0
                    from 
                      students as ref_6
                    where subq_0.c7 is NULL)) 
                and (subq_2.c0 AND
-- 861543921
 subq_1.c2)) 
              and ((1=1)))) 
          or (EXISTS (
            select  
                subq_1.c1 as c0, 
                ref_3.ttt as c1, 
                subq_0.c4 as c2, 
                (select xxxxxxxx from students3)
                   as c3, 
                subq_1.c2 as c4, 
                ref_3.xxxxxxxx as c5, 
                subq_2.c1 as c6
              from 
                students3 as ref_7
              where (ref_3.xxxxxxxx >
-- 1411154259
 subq_0.c9) 
                or (subq_1.c2 !=
-- 1957747793
 ref_3.student_id4))))) 
      and ((subq_0.c6 <>
-- 1176911340
 subq_0.c7) 
        or ((1<>1))) then subq_0.c8 else subq_0.c8 end
     as c0, 
  subq_1.c2 as c1, 
  subq_1.c1 as c2, 
  subq_1.c2 as c3
from 
  (select  
              (select student_id3 from students)
                 as c0, 
              ref_0.ttt as c1, 
              ref_0.student_id4 as c2, 
              ref_0.student_id4 as c3, 
              ref_0.ttt as c4, 
              ref_0.student_id4 as c5, 
              16 as c6, 
              ref_0.ttt as c7, 
              ref_0.student_id4 as c8, 
              ref_0.xxxxxxxx as c9, 
              (select xxxxxxxx from students3)
                 as c10
            from 
              students3 as ref_0
            where EXISTS (
              select  
                  ref_1.ttt as c0, 
                  ref_0.ttt as c1, 
                  ref_0.xxxxxxxx as c2, 
                  ref_1.student_id4 as c3
                from 
                  students3 as ref_1
                where (1=1))) as subq_0
        right join (select  
              ref_2.student_id4 as c0, 
              ref_2.student_id4 as c1, 
              ref_2.ttt as c2
            from 
              students3 as ref_2
            where ref_2.xxxxxxxx <
-- 87755422
 ref_2.xxxxxxxx) as subq_1
        on (subq_0.c1 = subq_1.c2 )
      inner join students3 as ref_3
      on (UNHEX
-- 1775428484
(
            subq_0.c3) is not NULL)
    left join (select  
          (select student_id2 from students)
             as c0, 
          ref_4.student_id3 as c1
        from 
          students as ref_4
        where LEFT
-- 353056618
(
            null,
            ref_4.student_id) OR
-- 1426819080
 (select ttt from students3)
            ) as subq_2
    on ((subq_0.c5 AND
-- 828388027
 subq_2.c0) 
        and ((subq_0.c4 >=
-- 114723506
 subq_0.c4) 
          or (subq_1.c1 XOR
-- 470591100
 subq_2.c0)))
where subq_2.c1 MOD
-- 2004504234
 VALUES
-- 1028676782
(
    subq_0.c7)