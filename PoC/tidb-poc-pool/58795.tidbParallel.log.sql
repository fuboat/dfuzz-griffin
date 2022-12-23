select  
  subq_0.c0 as c0, 
  (select xxxxxxxx from students3)
     as c1, 
  coalesce(subq_0.c0,
    subq_0.c0) as c2, 
  subq_0.c1 as c3, 
  subq_0.c1 as c4, 
  left
-- 1920706138
(
    coalesce(case when (select ttt from students3)
             &
-- 1374344043
 null then subq_0.c1 else subq_0.c1 end
        ,
      subq_0.c1),
    case when subq_0.c0 >=
-- 364686248
 coalesce((select xxxxxxxx from students3)
            ,
          (select xxxxxxxx from students3)
            ) then coalesce((select student_id from students)
          ,
        subq_0.c1) else coalesce((select student_id from students)
          ,
        subq_0.c1) end
      ) as c5, 
  subq_0.c0 as c6, 
  subq_0.c0 as c7, 
  case when (JSON_CONTAINS
-- 1360933007
(
          null,
          null) XOR
-- 1025125849
 null) 
      or (subq_0.c1 <=
-- 559412924
 null) then 63 else 63 end
     as c8, 
  subq_0.c1 as c9, 
  subq_0.c0 as c10, 
  (select student_id2 from students)
     as c11, 
  subq_0.c0 as c12, 
  subq_0.c0 as c13, 
  subq_0.c0 as c14, 
  subq_0.c0 as c15
from 
  (select  
        case when ref_0.ttt <>
-- 1776808933
 ref_0.ttt then ref_3.student_id4 else ref_3.student_id4 end
           as c0, 
        ref_0.student_id4 as c1
      from 
        students3 as ref_0
              inner join students as ref_1
              on ((1=1))
            left join students as ref_2
            on (ref_0.xxxxxxxx |
-- 991810563
 ref_2.student_id3)
          inner join students3 as ref_3
          on (ref_3.ttt %
-- 608413784
 ref_0.xxxxxxxx)
      where EXISTS (
        select  
            ref_2.student_id3 as c0, 
            ref_0.ttt as c1, 
            ref_2.student_id3 as c2, 
            ref_3.ttt as c3, 
            ref_3.student_id4 as c4, 
            ref_2.student_id2 as c5, 
            ref_3.xxxxxxxx as c6, 
            ref_4.student_id2 as c7, 
            ref_4.student_id2 as c8, 
            ref_3.xxxxxxxx as c9, 
            ref_2.student_id3 as c10, 
            (select student_id2 from students)
               as c11, 
            ref_0.student_id4 as c12, 
            ref_3.xxxxxxxx as c13, 
            ref_3.student_id4 as c14, 
            ref_4.student_id2 as c15
          from 
            students as ref_4
          where ref_0.ttt >=
-- 282828202
 ref_1.student_id2)) as subq_0
where ((((null LIKE
-- 12260289
 coalesce((select ttt from students3)
              ,
            null)) 
        or ((null &&
-- 1687926652
 subq_0.c1) 
          or (null *
-- 515530019
 53))) 
      and (((1<>1)) 
        or (subq_0.c1 is NULL))) 
    or (subq_0.c0 ||
-- 1388803074
 case when subq_0.c1 MOD
-- 2016764524
 MOD
-- 615952861
(
            (select ttt from students3)
              ,
            (select xxxxxxxx from students3)
              ) then VALUES
-- 1261227241
(
          subq_0.c1) else VALUES
-- 1261227241
(
          subq_0.c1) end
        )) 
  or ((select ttt from students3)
       >=
-- 282828202
 case when subq_0.c1 <=
-- 1402586708
 subq_0.c0 then subq_0.c1 else subq_0.c1 end
      )