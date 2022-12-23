select  
  nullif(ref_1.student_id2,
    ref_8.student_id4) as c0, 
  ref_5.student_id4 as c1
from 
  (select  
          case when ref_0.xxxxxxxx !=
-- 1315634022
 ref_0.xxxxxxxx then 52 else 52 end
             as c0, 
          ref_0.student_id4 as c1, 
          ref_0.ttt as c2, 
          ref_0.student_id4 as c3, 
          ref_0.xxxxxxxx as c4, 
          ref_0.student_id4 as c5
        from 
          students3 as ref_0
        where (1=1)) as subq_0
    inner join students as ref_1
            inner join students3 as ref_2
                  inner join students as ref_3
                  on (ref_2.student_id4 = ref_3.student_id )
                left join students3 as ref_4
                on ((1<>1))
              inner join students3 as ref_5
              on (ref_5.xxxxxxxx is not NULL)
            on (ref_4.xxxxxxxx LIKE
-- 733053144
 null)
          inner join students3 as ref_6
          on (ref_4.student_id4 is not NULL)
        right join students3 as ref_7
        on ((1<>1))
      left join students3 as ref_8
      on (ref_8.xxxxxxxx >=
-- 1034514500
 ref_2.ttt)
    on (ref_2.student_id4 AND
-- 31308902
 ref_6.xxxxxxxx)
where (ref_5.xxxxxxxx >
-- 452867621
 ref_2.ttt) 
  or (LOG10
-- 1862140492
(
      case when ref_2.xxxxxxxx LIKE
-- 672655340
 ref_8.student_id4 then ref_6.ttt else ref_6.ttt end
        ) >=
-- 150517567
 case when (ref_7.ttt >
-- 524688209
 ref_8.student_id4) 
        and (((((1<>1)) 
              or ((null >
-- 524688209
 subq_0.c1) 
                or ((1<>1)))) 
            or (ref_4.ttt ^
-- 1272796157
 (select xxxxxxxx from students3)
                )) 
          and (ref_7.ttt is not NULL)) then VALUES
-- 420544861
(
        ref_5.xxxxxxxx) else VALUES
-- 420544861
(
        ref_5.xxxxxxxx) end
      )