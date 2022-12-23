select  
  subq_0.c4 as c0, 
  subq_0.c3 as c1, 
  ref_1.student_id2 as c2, 
  subq_0.c6 as c3, 
  subq_0.c4 as c4, 
  nullif(subq_2.c4,
    subq_2.c3) as c5, 
  case when EXISTS (
      select  
          40 as c0, 
          subq_1.c1 as c1
        from 
          students as ref_8
        where subq_0.c3 &
-- 610515434
 subq_2.c4) then subq_2.c2 else subq_2.c2 end
     as c6, 
  nullif(ref_1.student_id2,
    subq_2.c11) as c7
from 
  (select  
            ref_0.xxxxxxxx as c0, 
            29 as c1, 
            ref_0.student_id4 as c2, 
            ref_0.ttt as c3, 
            ref_0.student_id4 as c4, 
            ref_0.ttt as c5, 
            ref_0.ttt as c6
          from 
            students3 as ref_0
          where (1=1)) as subq_0
      inner join students as ref_1
        inner join (select  
                (select ttt from students3)
                   as c0, 
                ref_2.student_id2 as c1
              from 
                students as ref_2
              where (select ttt from students3)
                   >
-- 446340713
 null) as subq_1
          inner join students3 as ref_3
          on (((ref_3.student_id4 <
-- 740759355
 ref_3.xxxxxxxx) 
                and (31 /
-- 1789366143
 subq_1.c1)) 
              and (((ref_3.student_id4 <>
-- 1876855542
 subq_1.c1) 
                  or (ref_3.student_id4 OR
-- 826047641
 ref_3.student_id4)) 
                or ((select ttt from students3)
                     |
-- 586235379
 null)))
        on (((ref_3.ttt AND
-- 1448703729
 (select xxxxxxxx from students3)
                  ) 
              or (ref_3.xxxxxxxx OR
-- 1541027284
 subq_1.c0)) 
            and (ref_3.ttt <=
-- 434248626
 ref_3.xxxxxxxx))
      on (ref_3.xxxxxxxx is not NULL)
    left join (select  
          ref_4.xxxxxxxx as c0, 
          ref_5.student_id2 as c1, 
          (select student_id2 from students)
             as c2, 
          ref_4.student_id4 as c3, 
          ref_5.student_id2 as c4, 
          (select student_id3 from students)
             as c5, 
          ref_6.xxxxxxxx as c6, 
          ref_5.student_id as c7, 
          ref_6.ttt as c8, 
          (select xxxxxxxx from students3)
             as c9, 
          ref_6.ttt as c10, 
          ref_6.student_id4 as c11, 
          ref_4.student_id4 as c12, 
          ref_6.ttt as c13, 
          ref_5.student_id3 as c14, 
          ref_5.student_id3 as c15
        from 
          students3 as ref_4
              right join students as ref_5
              on ((ref_4.xxxxxxxx <>
-- 1057467587
 (select xxxxxxxx from students3)
                      ) 
                  or (ref_5.student_id is not NULL))
            inner join students3 as ref_6
            on (ref_4.xxxxxxxx =
-- 195740084
 ref_6.ttt)
        where EXISTS (
          select distinct 
              ref_6.ttt as c0, 
              ref_5.student_id2 as c1, 
              ref_7.student_id as c2, 
              ref_7.student_id3 as c3, 
              ref_6.student_id4 as c4, 
              ref_4.student_id4 as c5
            from 
              students as ref_7
            where ref_7.student_id AND
-- 828388027
 ref_5.student_id)) as subq_2
    on (subq_2.c15 <
-- 740759355
 subq_0.c0)
where subq_2.c6 %
-- 1100661313
 POWER
-- 1401808472
(
    case when subq_2.c9 LIKE
-- 1081174232
 subq_0.c0 then VALUES
-- 761267672
(
        ref_1.student_id2) else VALUES
-- 761267672
(
        ref_1.student_id2) end
      ,
    subq_2.c6)