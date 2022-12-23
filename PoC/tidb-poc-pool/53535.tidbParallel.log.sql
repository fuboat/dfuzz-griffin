select  
  subq_0.c2 as c0, 
  JSON_ARRAY
-- 1246101662
(
    subq_0.c0,
    coalesce(subq_0.c2,
      subq_0.c2)) as c1, 
  case when ((select ttt from students3)
           /
-- 653468858
 subq_0.c0) 
      and ((select ttt from students3)
           <
-- 706043324
 case when subq_0.c2 ||
-- 1941727088
 subq_0.c1 then null else null end
          ) then subq_0.c1 else subq_0.c1 end
     as c2, 
  subq_0.c2 as c3, 
  subq_0.c1 as c4, 
  DEGREES
-- 701539807
(
    case when (1<>1) then subq_0.c1 else subq_0.c1 end
      ) as c5, 
  nullif(subq_0.c1,
    subq_0.c2) as c6, 
  subq_0.c0 as c7, 
  case when subq_0.c0 is NULL then (select student_id3 from students)
       else (select student_id3 from students)
       end
     as c8, 
  subq_0.c2 as c9, 
  LN
-- 878786386
(
    subq_0.c0) as c10, 
  case when ((((select xxxxxxxx from students3)
               is not NULL) 
          or (subq_0.c1 %
-- 149798315
 (select ttt from students3)
              )) 
        and (subq_0.c1 is NULL)) 
      and ((subq_0.c2 <
-- 722308542
 subq_0.c2) 
        and (subq_0.c1 =
-- 846811127
 (select ttt from students3)
            )) then 62 else 62 end
     as c11, 
  subq_0.c1 as c12, 
  subq_0.c0 as c13, 
  subq_0.c0 as c14, 
  subq_0.c2 as c15, 
  subq_0.c0 as c16
from 
  (select  
        ref_2.xxxxxxxx as c0, 
        ref_5.student_id3 as c1, 
        nullif(ref_5.student_id2,
          ref_1.student_id) as c2
      from 
        students3 as ref_0
            inner join students as ref_1
            on (ref_1.student_id2 >=
-- 1329132133
 (select student_id4 from students3)
                  )
          left join students3 as ref_2
              inner join students as ref_3
              on (ref_3.student_id =
-- 780821396
 ref_2.xxxxxxxx)
            left join students as ref_4
              inner join students as ref_5
              on (ref_4.student_id2 = ref_5.student_id )
            on (ref_3.student_id3 = ref_5.student_id )
          on (ref_2.ttt ||
-- 431530126
 ref_2.student_id4)
      where ref_1.student_id2 |
-- 345367818
 ref_1.student_id2) as subq_0
where coalesce(coalesce(null,
      coalesce(FROM_UNIXTIME
-- 1483332973
(
          subq_0.c2,
          null),
        (select ttt from students3)
          )),
    JSON_UNQUOTE
-- 737654461
(
      case when (null AND
-- 1344247686
 null) 
          or (((subq_0.c0 >
-- 452867621
 (select ttt from students3)
                  ) 
              and ((select student_id2 from students)
                   is NULL)) 
            or (subq_0.c0 is not NULL)) then subq_0.c0 else subq_0.c0 end
        )) AND
-- 1679895436
 case when subq_0.c1 /
-- 2103318776
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
    