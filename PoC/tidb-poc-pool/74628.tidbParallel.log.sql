select  
  coalesce(subq_0.c0,
    BIN
-- 190113083
(
      subq_0.c0)) as c0, 
  case when (subq_0.c1 XOR
-- 1826620483
 case when (subq_0.c1 *
-- 112805732
 subq_0.c1) 
            or (EXISTS (
              select  
                  ref_6.student_id3 as c0, 
                  41 as c1
                from 
                  students as ref_6
                where ((subq_0.c0 ||
-- 1388803074
 subq_0.c1) 
                    or (ref_6.student_id MOD
-- 2004504234
 subq_0.c1)) 
                  or (subq_0.c0 |
-- 488663950
 ref_6.student_id2))) then null else null end
          ) 
      or (subq_0.c0 LIKE
-- 12260289
 coalesce(case when subq_0.c0 is not NULL then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ,
          (select xxxxxxxx from students3)
            )) then subq_0.c1 else subq_0.c1 end
     as c1
from 
  (select  
        ref_1.student_id4 as c0, 
        ref_1.ttt as c1
      from 
        students as ref_0
          left join students3 as ref_1
              inner join students as ref_2
                right join students as ref_3
                on ((select ttt from students3)
                       XOR
-- 1983228458
 ref_2.student_id)
              on (ref_1.student_id4 = ref_2.student_id )
            inner join students3 as ref_4
              right join students3 as ref_5
              on (ref_4.xxxxxxxx = ref_5.xxxxxxxx )
            on (ref_1.ttt = ref_5.ttt )
          on ((ref_3.student_id is not NULL) 
              or ((ref_5.ttt <=
-- 1447267605
 (select ttt from students3)
                    ) 
                and (ref_4.ttt LIKE
-- 1380171692
 ref_4.student_id4)))
      where INTERVAL
-- 1752327934
(
          ref_5.xxxxxxxx,
          VALUES
-- 332682669
(
            ref_4.xxxxxxxx)) !=
-- 1804289383
 ref_1.ttt) as subq_0
where coalesce((select xxxxxxxx from students3)
      ,
    case when subq_0.c0 is NULL then ATAN2
-- 445080308
(
        nullif(subq_0.c0,
          subq_0.c0),
        case when subq_0.c1 is not NULL then subq_0.c1 else subq_0.c1 end
          ) else ATAN2
-- 445080308
(
        nullif(subq_0.c0,
          subq_0.c0),
        case when subq_0.c1 is not NULL then subq_0.c1 else subq_0.c1 end
          ) end
      ) &&
-- 631704567
 subq_0.c1