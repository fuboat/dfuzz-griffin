select  
  subq_1.c4 as c0, 
  STR_TO_DATE
-- 1099527851
(
    case when (nullif((select xxxxxxxx from students3)
              ,
            (select xxxxxxxx from students3)
              ) MOD
-- 2002495425
 JSON_ARRAY
-- 1804765595
(
            (select xxxxxxxx from students3)
              )) 
        and ((1=1)) then null else null end
      ,
    subq_1.c1) as c1, 
  (select ttt from students3)
     as c2, 
  subq_1.c0 as c3, 
  subq_1.c0 as c4, 
  subq_1.c4 as c5, 
  subq_1.c2 as c6, 
  case when (1<>1) then subq_1.c3 else subq_1.c3 end
     as c7, 
  subq_1.c1 as c8, 
  subq_1.c0 as c9, 
  subq_1.c4 as c10, 
  subq_1.c3 as c11, 
  subq_1.c4 as c12
from 
  (select  
        (select student_id4 from students3)
           as c0, 
        subq_0.c2 as c1, 
        subq_0.c16 as c2, 
        subq_0.c10 as c3, 
        87 as c4
      from 
        (select  
              ref_0.student_id4 as c0, 
              48 as c1, 
              (select student_id2 from students)
                 as c2, 
              ref_2.student_id2 as c3, 
              ref_0.ttt as c4, 
              (select student_id from students)
                 as c5, 
              ref_3.student_id4 as c6, 
              ref_1.student_id4 as c7, 
              (select student_id4 from students3)
                 as c8, 
              ref_3.xxxxxxxx as c9, 
              ref_0.ttt as c10, 
              ref_2.student_id3 as c11, 
              84 as c12, 
              ref_1.xxxxxxxx as c13, 
              ref_3.xxxxxxxx as c14, 
              ref_3.student_id4 as c15, 
              ref_2.student_id2 as c16
            from 
              students3 as ref_0
                  right join students3 as ref_1
                  on (ref_0.ttt = ref_1.ttt )
                inner join students as ref_2
                  inner join students3 as ref_3
                  on (ref_2.student_id2 is not NULL)
                on (ref_1.ttt ||
-- 488663950
 ref_0.ttt)
            where ref_1.student_id4 <>
-- 1850952926
 ref_1.xxxxxxxx) as subq_0
      where 29 is not NULL) as subq_1
where (((null <
-- 1272469786
 subq_1.c3) 
      and (nullif((select xxxxxxxx from students3)
            ,
          coalesce(null,
            null)) |
-- 1985433483
 nullif(subq_1.c4,
          subq_1.c4))) 
    and (VALUES
-- 326127303
(
        subq_1.c3) is NULL)) 
  or (subq_1.c1 *
-- 1573363368
 subq_1.c3)