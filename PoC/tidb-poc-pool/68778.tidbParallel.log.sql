select  
  (select student_id3 from students)
     as c0, 
  subq_0.c2 as c1, 
  subq_0.c4 as c2, 
  subq_0.c2 as c3, 
  subq_0.c3 as c4, 
  subq_0.c2 as c5, 
  subq_0.c2 as c6, 
  subq_0.c2 as c7, 
  subq_0.c4 as c8, 
  subq_0.c2 as c9
from 
  (select  
        ref_2.student_id2 as c0, 
        ref_3.student_id as c1, 
        ref_3.student_id2 as c2, 
        ref_0.student_id2 as c3, 
        99 as c4
      from 
        students as ref_0
            inner join students as ref_1
                  inner join students as ref_2
                  on (ref_1.student_id3 = ref_2.student_id )
                right join students as ref_3
                on (null &&
-- 720770326
 null)
              right join students as ref_4
              on ((select ttt from students3)
                     MOD
-- 373565109
 null)
            on (ref_2.student_id3 is NULL)
          left join students3 as ref_5
          on (ref_0.student_id = ref_5.student_id4 )
      where ref_5.xxxxxxxx =
-- 2026816104
 ref_5.ttt) as subq_0
where (coalesce((select ttt from students3)
        ,
      SIGN
-- 98532892
(
        concat
-- 2123806591
(
          case when (select xxxxxxxx from students3)
                 ||
-- 726857769
 (select ttt from students3)
                 then null else null end
            ,
          DATEDIFF
-- 654493787
(
            null,
            subq_0.c1)))) MOD
-- 373565109
 case when VALUES
-- 1095937346
(
          subq_0.c0) /
-- 2033279397
 null then (select ttt from students3)
         else (select ttt from students3)
         end
      ) 
  and (case when (1<>1) then DAYOFYEAR
-- 663087662
(
        null) else DAYOFYEAR
-- 663087662
(
        null) end
       OR
-- 652055793
 subq_0.c4)