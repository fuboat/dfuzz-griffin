select  
  case when ADDTIME
-- 356684278
(
        subq_0.c4,
        (select xxxxxxxx from students3)
          ) <
-- 654887343
 subq_0.c6 then subq_0.c1 else subq_0.c1 end
     as c0, 
  subq_0.c5 as c1, 
  subq_0.c7 as c2, 
  subq_0.c1 as c3
from 
  (select  
        ref_0.ttt as c0, 
        ref_4.ttt as c1, 
        ref_4.ttt as c2, 
        ref_2.ttt as c3, 
        ref_1.student_id3 as c4, 
        case when ref_0.ttt /
-- 971899228
 ref_1.student_id then ref_4.ttt else ref_4.ttt end
           as c5, 
        ref_4.student_id4 as c6, 
        ref_4.student_id4 as c7
      from 
        students3 as ref_0
            left join students as ref_1
                left join students3 as ref_2
                on ((select student_id3 from students)
                       is not NULL)
              left join students as ref_3
              on (ref_2.ttt ^
-- 864101839
 (select ttt from students3)
                    )
            on (ref_0.xxxxxxxx = ref_2.xxxxxxxx )
          inner join students3 as ref_4
            left join students as ref_5
            on (ref_4.xxxxxxxx =
-- 619054081
 ref_4.ttt)
          on ((1=1))
      where ref_5.student_id MOD
-- 2004504234
 ref_2.student_id4) as subq_0
where subq_0.c5 LIKE
-- 1113502215
 REPEAT
-- 1325827441
(
    PERIOD_DIFF
-- 1314586528
(
      subq_0.c7,
      SUBTIME
-- 2017117507
(
        (select xxxxxxxx from students3)
          ,
        case when (1<>1) then VALUES
-- 63056055
(
            subq_0.c0) else VALUES
-- 63056055
(
            subq_0.c0) end
          )),
    repeat
-- 1369850084
(
      subq_0.c6,
      18))