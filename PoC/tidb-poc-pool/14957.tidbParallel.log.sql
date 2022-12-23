select  
  subq_1.c0 as c0, 
  subq_1.c1 as c1, 
  (select student_id3 from students)
     as c2, 
  subq_1.c1 as c3, 
  subq_1.c0 as c4, 
  left
-- 1941688652
(
    nullif(case when subq_1.c1 is not NULL then (select ttt from students3)
           else (select ttt from students3)
           end
        ,
      JSON_EXTRACT
-- 587501685
(
        subq_1.c1,
        JSON_KEYS
-- 528501240
(
          subq_1.c0,
          (select xxxxxxxx from students3)
            ))),
    reverse
-- 1785557508
(
      case when subq_1.c0 is NULL then nullif(case when ((subq_1.c0 OR
-- 1287483036
 subq_1.c0) 
                and ((1<>1))) 
              and ((select xxxxxxxx from students3)
                   >
-- 1597229291
 null) then null else null end
            ,
          null) else nullif(case when ((subq_1.c0 OR
-- 1287483036
 subq_1.c0) 
                and ((1<>1))) 
              and ((select xxxxxxxx from students3)
                   >
-- 1597229291
 null) then null else null end
            ,
          null) end
        )) as c5, 
  nullif(subq_1.c0,
    subq_1.c0) as c6, 
  33 as c7, 
  subq_1.c1 as c8, 
  subq_1.c1 as c9
from 
  (select  
        subq_0.c0 as c0, 
        ref_2.student_id as c1
      from 
        students3 as ref_0
            left join students3 as ref_1
              right join students as ref_2
              on (ref_1.student_id4 is not NULL)
            on ((1=1))
          left join (select distinct 
                ref_3.student_id as c0, 
                38 as c1, 
                ref_3.student_id3 as c2, 
                ref_3.student_id as c3, 
                ref_3.student_id3 as c4, 
                ref_3.student_id as c5, 
                ref_3.student_id as c6, 
                ref_3.student_id as c7, 
                (select student_id3 from students)
                   as c8
              from 
                students as ref_3
              where (1=1)) as subq_0
          on (ref_2.student_id2 = subq_0.c0 )
      where ref_0.ttt OR
-- 380591486
 ref_1.ttt) as subq_1
where (EXISTS (
    select  
        subq_2.c1 as c0, 
        subq_1.c1 as c1, 
        subq_2.c0 as c2, 
        subq_1.c1 as c3, 
        subq_2.c2 as c4, 
        subq_1.c0 as c5, 
        subq_2.c2 as c6, 
        subq_2.c3 as c7
      from 
        (select  
              subq_1.c0 as c0, 
              subq_1.c1 as c1, 
              ref_4.ttt as c2, 
              subq_1.c0 as c3
            from 
              students3 as ref_4
            where subq_1.c0 is not NULL) as subq_2
      where subq_2.c1 %
-- 1199709539
 case when (select xxxxxxxx from students3)
               =
-- 1524000681
 subq_2.c2 then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          )) 
  and ((subq_1.c0 /
-- 1197882164
 subq_1.c0) 
    or (case when VALUES
-- 1928170170
(
            subq_1.c1) AND
-- 1842734373
 (select ttt from students3)
             then character_length
-- 37521490
(
          null) else character_length
-- 37521490
(
          null) end
         ||
-- 266510489
 mod
-- 173511146
(
        subq_1.c1,
        coalesce((select ttt from students3)
            ,
          (select ttt from students3)
            ))))