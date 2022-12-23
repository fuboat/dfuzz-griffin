select  
  subq_1.c2 as c0, 
  10 as c1, 
  subq_1.c2 as c2, 
  ref_0.student_id as c3, 
  ref_0.student_id as c4, 
  ref_0.student_id as c5, 
  subq_1.c2 as c6
from 
  students as ref_0
    right join (select  
          subq_0.c1 as c0, 
          subq_0.c1 as c1, 
          subq_0.c0 as c2
        from 
          (select  
                ref_1.student_id3 as c0, 
                ref_1.student_id as c1
              from 
                students as ref_1
              where ((select xxxxxxxx from students3)
                     |
-- 480226227
 (select xxxxxxxx from students3)
                    ) 
                and (EXISTS (
                  select  
                      ref_2.ttt as c0, 
                      ref_2.ttt as c1, 
                      ref_2.xxxxxxxx as c2, 
                      ref_2.ttt as c3
                    from 
                      students3 as ref_2
                    where ref_2.xxxxxxxx LIKE
-- 1420955594
 ref_2.xxxxxxxx))) as subq_0
        where subq_0.c0 is NULL) as subq_1
    on (ref_0.student_id3 = subq_1.c0 )
where case when (subq_1.c2 <>
-- 1947148725
 subq_1.c2) 
      and (ref_0.student_id2 is NULL) then VALUES
-- 1364820710
(
      ref_0.student_id3) else VALUES
-- 1364820710
(
      ref_0.student_id3) end
     MOD
-- 1700864693
 nullif(case when EXISTS (
        select  
            subq_1.c0 as c0, 
            (select student_id2 from students)
               as c1, 
            ref_4.student_id4 as c2, 
            ref_4.student_id4 as c3, 
            ref_4.xxxxxxxx as c4, 
            ref_4.xxxxxxxx as c5, 
            ref_4.ttt as c6, 
            ref_3.student_id as c7, 
            ref_4.student_id4 as c8, 
            ref_4.ttt as c9, 
            34 as c10, 
            ref_3.student_id as c11, 
            ref_0.student_id2 as c12
          from 
            students as ref_3
              inner join students3 as ref_4
              on ((1=1))
          where ref_4.ttt <=
-- 851179724
 ref_4.xxxxxxxx) then null else null end
      ,
    (select xxxxxxxx from students3)
      )