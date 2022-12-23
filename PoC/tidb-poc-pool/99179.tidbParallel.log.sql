select  
  subq_1.c0 as c0, 
  subq_0.c0 as c1
from 
  (select  
          ref_0.student_id3 as c0
        from 
          students as ref_0
              left join students3 as ref_1
              on ((1<>1))
            left join students as ref_2
            on (ref_0.student_id2 = ref_2.student_id )
        where ref_2.student_id3 OR
-- 1243439214
 ref_2.student_id2) as subq_0
    left join (select  
          ref_3.student_id as c0, 
          ref_4.ttt as c1
        from 
          students as ref_3
            inner join students3 as ref_4
              inner join students3 as ref_5
                inner join students as ref_6
                on (ref_5.xxxxxxxx |
-- 29777560
 ref_6.student_id2)
              on (ref_4.xxxxxxxx *
-- 8936987
 ref_5.xxxxxxxx)
            on (ref_5.xxxxxxxx >=
-- 1129033333
 ref_4.ttt)
        where ref_4.xxxxxxxx %
-- 135497281
 ref_5.ttt) as subq_1
    on ((1<>1))
where (select xxxxxxxx from students3)
     LIKE
-- 733053144
 coalesce(nullif(null,
      VALUES
-- 588965557
(
        subq_1.c0)),
    case when subq_1.c1 is NULL then null else null end
      )