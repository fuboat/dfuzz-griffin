select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  32 as c2
from 
  (select  
        ref_4.student_id2 as c0
      from 
        students as ref_0
              right join students as ref_1
              on (ref_0.student_id = ref_1.student_id )
            left join students3 as ref_2
            on (ref_2.ttt |
-- 1372261796
 ref_2.ttt)
          right join students as ref_3
              right join students as ref_4
              on (ref_4.student_id2 *
-- 990892921
 ref_4.student_id2)
            inner join students3 as ref_5
            on (ref_5.ttt <
-- 1096689772
 (select xxxxxxxx from students3)
                  )
          on ((select ttt from students3)
                 AND
-- 1750003033
 ref_2.ttt)
      where ref_2.ttt XOR
-- 1353436873
 ref_2.xxxxxxxx) as subq_0
where BIN
-- 672563970
(
    coalesce(case when subq_0.c0 LIKE
-- 1722060049
 null then null else null end
        ,
      case when subq_0.c0 is not NULL then case when 27 |
-- 1859031536
 null then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           else case when 27 |
-- 1859031536
 null then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           end
        )) *
-- 1373226340
 case when ((case when (select xxxxxxxx from students3)
                 LIKE
-- 1887658390
 null then null else null end
             !=
-- 596516649
 (select xxxxxxxx from students3)
            ) 
        and (subq_0.c0 MOD
-- 1717226057
 (select xxxxxxxx from students3)
            )) 
      or ((1=1)) then VALUES
-- 1118520168
(
      subq_0.c0) else VALUES
-- 1118520168
(
      subq_0.c0) end
    