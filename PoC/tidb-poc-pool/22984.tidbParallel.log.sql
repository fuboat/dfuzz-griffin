select  
  subq_0.c0 as c0, 
  nullif(28,
    subq_0.c1) as c1, 
  subq_0.c1 as c2, 
  nullif(coalesce(subq_0.c1,
      subq_0.c1),
    subq_0.c1) as c3, 
  subq_0.c0 as c4, 
  FLOOR
-- 758816155
(
    subq_0.c0) as c5, 
  subq_0.c1 as c6, 
  subq_0.c1 as c7, 
  PERIOD_DIFF
-- 1819663249
(
    case when subq_0.c1 is NULL then nullif(null,
        (select xxxxxxxx from students3)
          ) else nullif(null,
        (select xxxxxxxx from students3)
          ) end
      ,
    (select xxxxxxxx from students3)
      ) as c8, 
  subq_0.c1 as c9, 
  subq_0.c1 as c10, 
  subq_0.c1 as c11, 
  subq_0.c1 as c12, 
  subq_0.c0 as c13, 
  subq_0.c0 as c14, 
  subq_0.c1 as c15, 
  subq_0.c1 as c16, 
  coalesce(subq_0.c1,
    subq_0.c1) as c17, 
  subq_0.c0 as c18, 
  subq_0.c1 as c19, 
  subq_0.c1 as c20, 
  subq_0.c0 as c21
from 
  (select  
        ref_5.ttt as c0, 
        ref_0.student_id4 as c1
      from 
        students3 as ref_0
                inner join students as ref_1
                on (EXISTS (
                    select  
                        ref_2.student_id2 as c0, 
                        ref_1.student_id3 as c1
                      from 
                        students as ref_2
                      where (ref_0.xxxxxxxx MOD
-- 1273707662
 (select ttt from students3)
                            ) 
                        and ((select ttt from students3)
                             &&
-- 512596234
 ref_0.ttt)))
              left join students3 as ref_3
              on (ref_3.student_id4 &&
-- 1945493634
 ref_0.xxxxxxxx)
            right join students3 as ref_4
              inner join students3 as ref_5
              on ((1=1))
            on (ref_3.xxxxxxxx <
-- 1425530777
 ref_5.ttt)
          left join students3 as ref_6
            right join students3 as ref_7
            on (ref_6.ttt = ref_7.ttt )
          on (ref_0.ttt LIKE
-- 527271028
 ref_5.ttt)
      where ref_1.student_id2 >=
-- 724241990
 ref_4.xxxxxxxx) as subq_0
where VALUES
-- 2084261667
(
    subq_0.c1) MOD
-- 1273707662
 subq_0.c0