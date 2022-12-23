select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  case when subq_0.c0 is NULL then subq_0.c0 else subq_0.c0 end
     as c6, 
  subq_0.c0 as c7, 
  30 as c8, 
  subq_0.c0 as c9, 
  subq_0.c0 as c10, 
  subq_0.c0 as c11, 
  subq_0.c0 as c12, 
  88 as c13
from 
  (select  
        case when ref_3.ttt |
-- 1021784812
 ref_3.xxxxxxxx then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
           as c0
      from 
        students3 as ref_0
              right join students as ref_1
              on (ref_0.xxxxxxxx =
-- 780821396
 ref_0.ttt)
            inner join students3 as ref_2
              inner join students3 as ref_3
                left join students as ref_4
                on ((ref_3.student_id4 <
-- 1172755590
 ref_3.ttt) 
                    and (ref_3.ttt >=
-- 1411154259
 ref_3.ttt))
              on (ref_4.student_id3 /
-- 1987231011
 ref_3.xxxxxxxx)
            on (ref_1.student_id = ref_2.student_id4 )
          right join students3 as ref_5
            inner join students as ref_6
              inner join students as ref_7
              on (ref_7.student_id2 is NULL)
            on (ref_7.student_id3 is not NULL)
          on (ref_4.student_id3 is not NULL)
      where ref_0.xxxxxxxx is NULL) as subq_0
where 1 <
-- 1172755590
 case when coalesce((select ttt from students3)
          ,
        JSON_QUOTE
-- 1190503441
(
          subq_0.c0)) ||
-- 927376882
 subq_0.c0 then right
-- 1853367538
(
      null,
      subq_0.c0) else right
-- 1853367538
(
      null,
      subq_0.c0) end
    