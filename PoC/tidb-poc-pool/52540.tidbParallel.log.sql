select  
  (select student_id4 from students3)
     as c0, 
  nullif(91,
    subq_0.c0) as c1, 
  subq_0.c0 as c2, 
  coalesce(subq_0.c0,
    subq_0.c0) as c3, 
  45 as c4
from 
  (select  
        ref_0.student_id4 as c0
      from 
        students3 as ref_0
            right join students3 as ref_1
            on (2 is not NULL)
          inner join students3 as ref_2
            inner join students as ref_3
              inner join students as ref_4
              on ((ref_4.student_id2 &
-- 1570667748
 (select ttt from students3)
                      ) 
                  or (ref_4.student_id2 is not NULL))
            on ((1<>1))
          on (ref_0.xxxxxxxx ||
-- 575243653
 ref_2.xxxxxxxx)
      where EXISTS (
        select distinct 
            ref_1.xxxxxxxx as c0, 
            ref_0.ttt as c1, 
            ref_4.student_id as c2, 
            ref_2.xxxxxxxx as c3, 
            ref_1.xxxxxxxx as c4, 
            ref_5.xxxxxxxx as c5
          from 
            students3 as ref_5
          where (ref_3.student_id2 |
-- 1232144163
 ref_3.student_id3) 
            or ((1<>1)))) as subq_0
where (case when coalesce((select xxxxxxxx from students3)
            ,
          (select xxxxxxxx from students3)
            ) |
-- 1860285167
 (select ttt from students3)
           then FIELD
-- 93661738
(
        VALUES
-- 1521932586
(
          subq_0.c0),
        14) else FIELD
-- 93661738
(
        VALUES
-- 1521932586
(
          subq_0.c0),
        14) end
       =
-- 2133246419
 case when (select xxxxxxxx from students3)
           |
-- 1061723147
 subq_0.c0 then coalesce(coalesce(null,
          FLOOR
-- 1165933716
(
            subq_0.c0)),
        (select xxxxxxxx from students3)
          ) else coalesce(coalesce(null,
          FLOOR
-- 1165933716
(
            subq_0.c0)),
        (select xxxxxxxx from students3)
          ) end
      ) 
  or (case when (subq_0.c0 <
-- 1834612208
 (select ttt from students3)
            ) 
        or (((subq_0.c0 |
-- 1654313498
 (select ttt from students3)
                ) 
            and (null LIKE
-- 1684062223
 subq_0.c0)) 
          or ((1<>1))) then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
       =
-- 1747768890
 null)