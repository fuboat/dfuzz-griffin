select  
  (select student_id4 from students3)
     as c0, 
  case when (ref_2.student_id3 &&
-- 79854224
 ref_2.student_id) 
      and (ref_2.student_id3 is NULL) then ref_2.student_id else ref_2.student_id end
     as c1, 
  ref_0.student_id2 as c2
from 
  students as ref_0
        right join (select  
                ref_1.student_id as c0, 
                ref_1.student_id as c1
              from 
                students as ref_1
              where (ref_1.student_id2 &
-- 281844238
 (select xxxxxxxx from students3)
                    ) 
                or ((1<>1))) as subq_0
          right join students as ref_2
          on ((1=1))
        on (ref_0.student_id2 = subq_0.c0 )
      left join (select  
            ref_4.student_id2 as c0, 
            ref_3.ttt as c1, 
            ref_4.student_id as c2, 
            ref_4.student_id as c3
          from 
            students3 as ref_3
              right join students as ref_4
              on (ref_4.student_id2 |
-- 1148917313
 ref_3.student_id4)
          where ref_3.student_id4 is not NULL) as subq_1
      on (RIGHT
-- 2015313220
(
            subq_1.c3,
            (select xxxxxxxx from students3)
              ) AND
-- 1870912643
 ref_0.student_id3)
    inner join students as ref_5
    on (EXISTS (
        select  
            ref_6.xxxxxxxx as c0, 
            ref_2.student_id as c1, 
            subq_0.c1 as c2, 
            ref_0.student_id as c3, 
            ref_2.student_id as c4, 
            (select ttt from students3)
               as c5, 
            ref_2.student_id2 as c6, 
            ref_2.student_id as c7, 
            subq_0.c1 as c8, 
            subq_0.c0 as c9, 
            ref_2.student_id3 as c10, 
            subq_0.c1 as c11, 
            ref_5.student_id2 as c12
          from 
            students3 as ref_6
          where ref_6.xxxxxxxx OR
-- 527281209
 ref_6.xxxxxxxx))
where YEARWEEK
-- 24568036
(
    subq_1.c1,
    nullif(coalesce(VALUES
-- 1275803427
(
          subq_1.c1),
        case when 47 &&
-- 1049783667
 subq_1.c1 then null else null end
          ),
      (select xxxxxxxx from students3)
        )) >=
-- 146092376
 (select student_id4 from students3)
    