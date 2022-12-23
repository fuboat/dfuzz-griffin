select  
  subq_0.c0 as c0, 
  case when ((subq_0.c1 ||
-- 1464415775
 subq_0.c1) 
        or (EXISTS (
          select  
              ref_7.student_id2 as c0, 
              ref_6.student_id4 as c1, 
              ref_8.xxxxxxxx as c2, 
              ref_8.student_id4 as c3
            from 
              students3 as ref_6
                  left join students as ref_7
                  on (subq_0.c2 |
-- 606199759
 subq_0.c0)
                inner join students3 as ref_8
                  left join students as ref_9
                  on (ref_8.ttt MOD
-- 410409117
 ref_8.ttt)
                on (ref_7.student_id = ref_8.student_id4 )
            where subq_0.c3 >=
-- 1415505363
 ref_6.xxxxxxxx))) 
      or (subq_0.c1 OR
-- 1051858969
 subq_0.c2) then subq_0.c2 else subq_0.c2 end
     as c1, 
  nullif(subq_0.c2,
    case when subq_0.c1 <
-- 1012502954
 subq_0.c2 then subq_0.c2 else subq_0.c2 end
      ) as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  LN
-- 1833469976
(
    subq_0.c2) as c5, 
  subq_0.c0 as c6, 
  coalesce(subq_0.c1,
    subq_0.c1) as c7, 
  (select ttt from students3)
     as c8, 
  subq_0.c2 as c9, 
  36 as c10, 
  subq_0.c3 as c11
from 
  (select  
        ref_0.xxxxxxxx as c0, 
        ref_3.student_id4 as c1, 
        ref_1.ttt as c2, 
        ref_1.xxxxxxxx as c3
      from 
        students3 as ref_0
          left join students3 as ref_1
                left join students3 as ref_2
                on (ref_1.student_id4 is NULL)
              inner join students3 as ref_3
              on (ref_2.student_id4 is NULL)
            left join students3 as ref_4
              right join students3 as ref_5
              on (ref_4.ttt = ref_5.ttt )
            on ((ref_1.ttt ||
-- 1617876982
 ref_1.ttt) 
                or (ref_3.ttt MOD
-- 410409117
 ref_5.ttt))
          on (ref_3.student_id4 OR
-- 887077888
 ref_0.xxxxxxxx)
      where ref_5.student_id4 is not NULL) as subq_0
where VALUES
-- 1334600469
(
    subq_0.c1) MOD
-- 1276673168
 subq_0.c1