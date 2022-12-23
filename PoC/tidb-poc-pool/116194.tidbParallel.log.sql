select  
  subq_0.c1 as c0, 
  case when subq_0.c2 is NULL then subq_0.c2 else subq_0.c2 end
     as c1, 
  subq_0.c0 as c2, 
  (select student_id2 from students)
     as c3, 
  31 as c4, 
  subq_0.c2 as c5, 
  subq_0.c1 as c6
from 
  (select  
        ref_0.student_id3 as c0, 
        (select student_id from students)
           as c1, 
        ref_2.student_id2 as c2
      from 
        students as ref_0
              left join students as ref_1
              on (ref_1.student_id2 is not NULL)
            left join students as ref_2
                right join students as ref_3
                on (null ^
-- 716256340
 ref_2.student_id3)
              left join students3 as ref_4
                  inner join students as ref_5
                  on (ref_4.xxxxxxxx !=
-- 1831265917
 ref_4.xxxxxxxx)
                left join students3 as ref_6
                on (ref_6.xxxxxxxx LIKE
-- 985119375
 ref_6.xxxxxxxx)
              on (ref_3.student_id3 = ref_5.student_id )
            on (ref_1.student_id2 = ref_2.student_id )
          right join students3 as ref_7
          on (ref_5.student_id MOD
-- 955982431
 ref_6.ttt)
      where (1=1)) as subq_0
where ((subq_0.c1 is NULL) 
    or (((((select xxxxxxxx from students3)
               AND
-- 82132043
 null) 
          and (EXISTS (
            select  
                ref_8.student_id3 as c0, 
                (select xxxxxxxx from students3)
                   as c1, 
                ref_8.student_id as c2, 
                78 as c3, 
                ref_8.student_id as c4
              from 
                students as ref_8
              where (1=1)))) 
        or (subq_0.c2 is NULL)) 
      or (case when null <=
-- 1117830110
 (select ttt from students3)
               then null else null end
           >
-- 789797141
 subq_0.c0))) 
  or (VALUES
-- 1357953447
(
      subq_0.c0) <
-- 1491567528
 (select xxxxxxxx from students3)
      )