select  
  right
-- 1340179474
(
    case when subq_1.c1 %
-- 511702305
 subq_1.c2 then null else null end
      ,
    null) as c0, 
  subq_1.c0 as c1
from 
  (select  
        subq_0.c1 as c0, 
        ref_1.xxxxxxxx as c1, 
        coalesce(subq_0.c5,
          subq_0.c8) as c2, 
        ref_1.xxxxxxxx as c3
      from 
        (select  
                ref_0.student_id3 as c0, 
                ref_0.student_id3 as c1, 
                ref_0.student_id3 as c2, 
                ref_0.student_id as c3, 
                ref_0.student_id3 as c4, 
                ref_0.student_id2 as c5, 
                ref_0.student_id3 as c6, 
                ref_0.student_id as c7, 
                ref_0.student_id as c8, 
                ref_0.student_id2 as c9, 
                ref_0.student_id as c10
              from 
                students as ref_0
              where ((select xxxxxxxx from students3)
                     =
-- 1065311705
 ref_0.student_id) 
                or ((select ttt from students3)
                     |
-- 427355115
 (select ttt from students3)
                    )) as subq_0
          left join students3 as ref_1
          on (ref_1.xxxxxxxx >=
-- 950390868
 ref_1.ttt)
      where (EXISTS (
          select  
              ref_1.ttt as c0, 
              ref_2.ttt as c1, 
              subq_0.c4 as c2, 
              ref_2.xxxxxxxx as c3, 
              ref_2.student_id4 as c4, 
              subq_0.c10 as c5
            from 
              students3 as ref_2
            where EXISTS (
              select  
                  (select xxxxxxxx from students3)
                     as c0, 
                  51 as c1
                from 
                  students as ref_3
                where ref_1.xxxxxxxx &&
-- 1610120709
 subq_0.c1))) 
        and (ref_1.ttt is NULL)) as subq_1
where ((case when (subq_1.c1 is NULL) 
          and (subq_1.c1 /
-- 2103318776
 (select xxxxxxxx from students3)
              ) then subq_1.c3 else subq_1.c3 end
         &
-- 2053999932
 VALUES
-- 1612071710
(
        subq_1.c2)) 
    and (subq_1.c0 |
-- 1655035325
 (select student_id from students)
        )) 
  or (subq_1.c1 &&
-- 498777856
 subq_1.c3)