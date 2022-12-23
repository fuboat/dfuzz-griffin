select  
  case when (subq_0.c6 is not NULL) 
      and (case when subq_0.c9 |
-- 845563291
 subq_0.c9 then subq_0.c9 else subq_0.c9 end
           %
-- 135497281
 subq_0.c5) then subq_0.c5 else subq_0.c5 end
     as c0, 
  subq_0.c3 as c1, 
  coalesce(atan
-- 948761568
(
      subq_0.c7,
      SUBTIME
-- 193836679
(
        subq_0.c6,
        subq_0.c5)),
    subq_0.c8) as c2, 
  subq_0.c14 as c3
from 
  (select  
        ref_5.student_id as c0, 
        ref_2.student_id2 as c1, 
        ref_5.student_id2 as c2, 
        ref_3.student_id as c3, 
        ref_0.student_id2 as c4, 
        VALUES
-- 1791559189
(
          ref_4.xxxxxxxx) as c5, 
        88 as c6, 
        ref_2.student_id2 as c7, 
        ref_2.student_id2 as c8, 
        ref_4.xxxxxxxx as c9, 
        ref_1.student_id as c10, 
        ref_1.student_id2 as c11, 
        16 as c12, 
        45 as c13, 
        ref_5.student_id2 as c14
      from 
        students as ref_0
              inner join students as ref_1
                  right join students as ref_2
                  on (ref_1.student_id =
-- 1756915667
 null)
                inner join students as ref_3
                on ((select xxxxxxxx from students3)
                       OR
-- 1251300606
 null)
              on (ref_0.student_id = ref_1.student_id )
            left join students3 as ref_4
            on (((select ttt from students3)
                     &&
-- 593209441
 ref_4.xxxxxxxx) 
                or ((1=1)))
          right join students as ref_5
          on (ref_5.student_id3 is NULL)
      where ((1<>1)) 
        or ((ref_4.ttt %
-- 1656478042
 ref_2.student_id) 
          or (ref_1.student_id3 is NULL))) as subq_0
where case when (subq_0.c9 is NULL) 
      and (subq_0.c14 is not NULL) then null else null end
     /
-- 213975407
 case when subq_0.c5 XOR
-- 478034945
 subq_0.c0 then subq_0.c9 else subq_0.c9 end
    