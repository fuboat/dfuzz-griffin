select  
  subq_1.c3 as c0, 
  ref_2.student_id3 as c1
from 
  (select  
              61 as c0, 
              ref_0.xxxxxxxx as c1, 
              ref_0.student_id4 as c2, 
              ref_0.ttt as c3, 
              ref_0.ttt as c4
            from 
              students3 as ref_0
            where (select xxxxxxxx from students3)
                 <>
-- 1927473819
 ref_0.student_id4) as subq_0
        right join (select  
              ref_1.student_id2 as c0, 
              ref_1.student_id3 as c1, 
              ref_1.student_id as c2, 
              ref_1.student_id as c3
            from 
              students as ref_1
            where ref_1.student_id2 >=
-- 734673185
 (select xxxxxxxx from students3)
                ) as subq_1
        on (subq_1.c0 &&
-- 754975230
 subq_0.c1)
      left join students as ref_2
      on (subq_1.c2 XOR
-- 404765852
 ref_2.student_id)
    left join (select  
          ref_5.student_id3 as c0, 
          ref_4.student_id3 as c1, 
          ref_5.student_id as c2, 
          ref_5.student_id as c3, 
          ref_5.student_id2 as c4, 
          ref_5.student_id2 as c5, 
          (select student_id3 from students)
             as c6, 
          ref_3.student_id as c7, 
          ref_4.student_id2 as c8, 
          ref_3.student_id2 as c9, 
          ref_5.student_id as c10
        from 
          students as ref_3
              inner join students as ref_4
              on (null AND
-- 1343300599
 null)
            inner join students as ref_5
            on (((select xxxxxxxx from students3)
                     OR
-- 38267737
 (select ttt from students3)
                    ) 
                or ((select ttt from students3)
                     &
-- 807869899
 (select xxxxxxxx from students3)
                    ))
        where (select ttt from students3)
             !=
-- 1338136476
 null) as subq_2
    on (ref_2.student_id is NULL)
where VALUES
-- 218233570
(
    subq_0.c3) MOD
-- 1741462701
 nullif(subq_2.c1,
    subq_2.c5)