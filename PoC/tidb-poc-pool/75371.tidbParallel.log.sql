select  
  subq_0.c2 as c0, 
  case when subq_0.c1 %
-- 446255756
 subq_0.c1 then subq_0.c2 else subq_0.c2 end
     as c1, 
  (select ttt from students3)
     as c2, 
  subq_0.c1 as c3, 
  subq_0.c2 as c4
from 
  (select  
        ref_1.student_id4 as c0, 
        case when ref_4.xxxxxxxx XOR
-- 2025270015
 ref_5.xxxxxxxx then ref_4.xxxxxxxx else ref_4.xxxxxxxx end
           as c1, 
        61 as c2
      from 
        students as ref_0
            left join students3 as ref_1
            on (ref_1.student_id4 &&
-- 487986777
 ref_1.xxxxxxxx)
          left join students as ref_2
              inner join students as ref_3
              on (null <
-- 1466886157
 (select xxxxxxxx from students3)
                    )
            inner join students3 as ref_4
                left join students3 as ref_5
                on (ref_4.xxxxxxxx = ref_5.xxxxxxxx )
              left join students3 as ref_6
              on ((1<>1))
            on ((1=1))
          on (ref_2.student_id2 *
-- 2017572725
 (select student_id4 from students3)
                )
      where ref_4.xxxxxxxx >=
-- 840791588
 ref_5.ttt) as subq_0
where QUARTER
-- 2126644461
(
    nullif(VALUES
-- 1058434097
(
        subq_0.c1),
      nullif(DATE
-- 970605814
(
          null),
        null))) MOD
-- 483911450
 coalesce(subq_0.c1,
    (select xxxxxxxx from students3)
      )