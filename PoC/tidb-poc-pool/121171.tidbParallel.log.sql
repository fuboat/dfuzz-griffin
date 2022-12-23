select  
  coalesce(ref_2.xxxxxxxx,
    ref_4.xxxxxxxx) as c0, 
  coalesce(subq_1.c0,
    case when null =
-- 1182002039
 ref_4.student_id4 then ref_2.xxxxxxxx else ref_2.xxxxxxxx end
      ) as c1
from 
  students as ref_0
      inner join (select  
              ref_1.xxxxxxxx as c0, 
              ref_1.xxxxxxxx as c1, 
              ref_1.student_id4 as c2, 
              ref_1.ttt as c3, 
              ref_1.ttt as c4, 
              ref_1.ttt as c5, 
              (select student_id from students)
                 as c6, 
              ref_1.student_id4 as c7, 
              ref_1.ttt as c8, 
              ref_1.student_id4 as c9, 
              ref_1.student_id4 as c10
            from 
              students3 as ref_1
            where ref_1.ttt XOR
-- 1765097602
 ref_1.ttt) as subq_0
        left join students3 as ref_2
          left join students as ref_3
            left join students3 as ref_4
            on ((1<>1))
          on ((ref_4.ttt >=
-- 2093655353
 ref_2.ttt) 
              and (ref_2.student_id4 is not NULL))
        on (subq_0.c1 = ref_2.xxxxxxxx )
      on ((ref_4.xxxxxxxx %
-- 1856130939
 subq_0.c6) 
          or (subq_0.c5 XOR
-- 1575655191
 subq_0.c0))
    inner join (select  
          ref_5.xxxxxxxx as c0
        from 
          students3 as ref_5
        where ref_5.ttt >
-- 2058375451
 ref_5.ttt) as subq_1
    on (((1=1)) 
        or ((ref_4.xxxxxxxx XOR
-- 1173404700
 32) 
          or (subq_0.c0 OR
-- 1223650303
 ref_0.student_id2)))
where ref_0.student_id /
-- 1952822940
 VALUES
-- 1960985290
(
    subq_1.c0)