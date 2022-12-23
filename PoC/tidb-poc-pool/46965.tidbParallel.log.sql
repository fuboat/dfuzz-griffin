select  
  case when subq_0.c8 is not NULL then subq_0.c5 else subq_0.c5 end
     as c0, 
  subq_0.c0 as c1, 
  subq_0.c5 as c2, 
  subq_0.c3 as c3, 
  subq_0.c2 as c4, 
  REPEAT
-- 448092100
(
    (select xxxxxxxx from students3)
      ,
    subq_0.c5) as c5, 
  subq_0.c1 as c6, 
  subq_0.c0 as c7, 
  subq_0.c1 as c8, 
  left
-- 1474601256
(
    subq_0.c3,
    subq_0.c6) as c9, 
  subq_0.c0 as c10, 
  subq_0.c8 as c11, 
  case when subq_0.c4 <
-- 1398104335
 subq_0.c3 then subq_0.c3 else subq_0.c3 end
     as c12, 
  coalesce(79,
    subq_0.c7) as c13
from 
  (select  
        ref_2.student_id3 as c0, 
        ref_3.student_id as c1, 
        ref_1.student_id3 as c2, 
        ref_5.ttt as c3, 
        ref_2.student_id2 as c4, 
        ref_5.ttt as c5, 
        nullif(ref_3.student_id,
          ref_0.student_id2) as c6, 
        ref_3.student_id as c7, 
        ref_2.student_id3 as c8, 
        ref_1.student_id2 as c9
      from 
        students as ref_0
          inner join students as ref_1
              left join students as ref_2
                left join students as ref_3
                  inner join students as ref_4
                  on ((select student_id2 from students)
                         is not NULL)
                on (null |
-- 1150387176
 ref_2.student_id3)
              on ((select ttt from students3)
                     XOR
-- 1610060798
 null)
            inner join students3 as ref_5
            on (ref_2.student_id3 = ref_5.student_id4 )
          on (ref_0.student_id = ref_1.student_id )
      where ref_5.ttt &&
-- 706345994
 ref_0.student_id) as subq_0
where (coalesce(case when subq_0.c3 >=
-- 737874330
 VALUES
-- 142225129
(
            subq_0.c3) then case when subq_0.c2 &&
-- 1560170322
 (select xxxxxxxx from students3)
               then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           else case when subq_0.c2 &&
-- 1560170322
 (select xxxxxxxx from students3)
               then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           end
        ,
      case when (null /
-- 1659131038
 subq_0.c5) 
          and (subq_0.c5 &
-- 2091037287
 subq_0.c3) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ) /
-- 143772480
 nullif(coalesce((select xxxxxxxx from students3)
          ,
        null),
      null)) 
  or (((EXISTS (
        select  
            subq_0.c4 as c0
          from 
            students as ref_6
          where subq_0.c3 >
-- 1479214144
 subq_0.c5)) 
      and ((1=1))) 
    or ((1<>1)))