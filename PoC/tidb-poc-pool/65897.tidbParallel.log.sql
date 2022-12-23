select  
  subq_2.c2 as c0, 
  subq_2.c2 as c1, 
  subq_0.c7 as c2
from 
  students as ref_0
      right join (select  
            ref_1.student_id2 as c0, 
            ref_1.student_id2 as c1, 
            ref_1.student_id3 as c2, 
            ref_1.student_id3 as c3, 
            72 as c4, 
            ref_1.student_id3 as c5, 
            ref_1.student_id2 as c6, 
            ref_1.student_id3 as c7, 
            ref_1.student_id2 as c8, 
            ref_1.student_id3 as c9
          from 
            students as ref_1
          where ((select xxxxxxxx from students3)
                 >=
-- 950390868
 (select ttt from students3)
                ) 
            or ((1=1))) as subq_0
      on (ref_0.student_id is not NULL)
    left join (select  
          subq_1.c2 as c0, 
          (select student_id2 from students)
             as c1, 
          subq_1.c7 as c2, 
          subq_1.c7 as c3
        from 
          (select  
                ref_2.xxxxxxxx as c0, 
                ref_2.xxxxxxxx as c1, 
                ref_2.student_id4 as c2, 
                ref_2.ttt as c3, 
                ref_2.xxxxxxxx as c4, 
                ref_2.xxxxxxxx as c5, 
                ref_2.student_id4 as c6, 
                ref_2.xxxxxxxx as c7, 
                ref_2.ttt as c8
              from 
                students3 as ref_2
              where ref_2.xxxxxxxx &
-- 1036140795
 ref_2.xxxxxxxx) as subq_1
        where subq_1.c6 =
-- 296864819
 case when EXISTS (
              select  
                  ref_3.student_id3 as c0, 
                  (select ttt from students3)
                     as c1, 
                  ref_3.student_id as c2, 
                  19 as c3, 
                  ref_3.student_id3 as c4, 
                  subq_1.c8 as c5, 
                  ref_3.student_id as c6
                from 
                  students as ref_3
                where ref_3.student_id3 <>
-- 260152959
 subq_1.c5) then subq_1.c0 else subq_1.c0 end
            ) as subq_2
    on (subq_0.c8 =
-- 382697713
 subq_0.c4)
where case when subq_2.c2 &
-- 855636226
 subq_0.c5 then null else null end
     *
-- 1713258270
 VALUES
-- 322044317
(
    subq_2.c0)