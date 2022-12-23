select  
  case when (select xxxxxxxx from students3)
         <>
-- 946308006
 (select xxxxxxxx from students3)
         then (select student_id4 from students3)
       else (select student_id4 from students3)
       end
     as c0, 
  subq_0.c0 as c1, 
  subq_0.c1 as c2, 
  subq_0.c1 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5
from 
  (select  
        ref_1.student_id2 as c0, 
        ref_2.student_id as c1
      from 
        students3 as ref_0
            inner join students as ref_1
            on (ref_0.xxxxxxxx |
-- 847489294
 ref_0.ttt)
          right join students as ref_2
            left join students3 as ref_3
              left join students3 as ref_4
              on (EXISTS (
                  select  
                      ref_4.student_id4 as c0
                    from 
                      students3 as ref_5
                    where ref_5.student_id4 is NULL))
            on ((1=1))
          on (ref_0.student_id4 = ref_4.student_id4 )
      where ref_4.student_id4 is not NULL) as subq_0
where null <=
-- 1835308596
 DATE_FORMAT
-- 1729611585
(
    JSON_QUOTE
-- 597779326
(
      coalesce(nullif(null,
          null),
        case when (select ttt from students3)
               <>
-- 576316954
 subq_0.c0 then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          )),
    case when ((select ttt from students3)
             ||
-- 405618254
 (select ttt from students3)
            ) 
        or (subq_0.c1 *
-- 1525892152
 (select xxxxxxxx from students3)
            ) then VALUES
-- 1961555832
(
        subq_0.c0) else VALUES
-- 1961555832
(
        subq_0.c0) end
      )