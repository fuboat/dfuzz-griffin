select  
  subq_0.c0 as c0, 
  subq_0.c1 as c1, 
  (select xxxxxxxx from students3)
     as c2, 
  ref_0.student_id as c3, 
  subq_0.c1 as c4, 
  subq_0.c0 as c5, 
  ref_0.student_id2 as c6, 
  subq_0.c0 as c7, 
  ref_0.student_id2 as c8, 
  case when (select ttt from students3)
         XOR
-- 1145336947
 coalesce(null,
        (select ttt from students3)
          ) then subq_0.c0 else subq_0.c0 end
     as c9
from 
  students as ref_0
    left join (select  
          ref_3.student_id3 as c0, 
          ref_1.xxxxxxxx as c1
        from 
          students3 as ref_1
                right join students as ref_2
                on (ref_1.ttt is not NULL)
              inner join students as ref_3
              on (ref_1.xxxxxxxx /
-- 1585584545
 ref_1.ttt)
            left join students as ref_4
                left join students as ref_5
                on (ref_4.student_id2 = ref_5.student_id )
              inner join students as ref_6
                right join students as ref_7
                on (ref_6.student_id !=
-- 373347640
 null)
              on (null OR
-- 314760620
 (select xxxxxxxx from students3)
                    )
            on (ref_4.student_id2 MOD
-- 1768580150
 ref_1.ttt)
        where 56 <>
-- 727393098
 ref_7.student_id2) as subq_0
    on (10 is NULL)
where coalesce(case when subq_0.c1 OR
-- 2134627803
 84 then (select ttt from students3)
         else (select ttt from students3)
         end
      ,
    case when subq_0.c1 /
-- 1676267480
 subq_0.c0 then null else null end
      ) /
-- 670406819
 VALUES
-- 1499833713
(
    subq_0.c0)