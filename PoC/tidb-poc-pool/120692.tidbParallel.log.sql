select  
  coalesce(LOWER
-- 1860998146
(
      case when subq_0.c13 is NULL then subq_0.c5 else subq_0.c5 end
        ),
    subq_0.c5) as c0, 
  subq_0.c12 as c1, 
  subq_0.c10 as c2, 
  subq_0.c8 as c3, 
  coalesce(subq_0.c6,
    subq_0.c2) as c4, 
  subq_0.c1 as c5, 
  case when subq_0.c11 <>
-- 777959587
 subq_0.c2 then case when subq_0.c4 =
-- 1193023162
 subq_0.c5 then subq_0.c21 else subq_0.c21 end
       else case when subq_0.c4 =
-- 1193023162
 subq_0.c5 then subq_0.c21 else subq_0.c21 end
       end
     as c6
from 
  (select  
        ref_3.student_id as c0, 
        (select student_id4 from students3)
           as c1, 
        ref_3.student_id3 as c2, 
        ref_1.student_id2 as c3, 
        ref_0.student_id as c4, 
        LOWER
-- 1139871307
(
          ref_2.student_id) as c5, 
        ref_2.student_id3 as c6, 
        case when ref_0.student_id is NULL then ref_0.student_id else ref_0.student_id end
           as c7, 
        ref_0.student_id as c8, 
        ref_1.student_id as c9, 
        ref_0.student_id as c10, 
        ref_1.student_id2 as c11, 
        ref_2.student_id2 as c12, 
        ref_0.student_id2 as c13, 
        ref_3.student_id3 as c14, 
        ref_3.student_id2 as c15, 
        ref_3.student_id as c16, 
        ref_2.student_id as c17, 
        ref_0.student_id2 as c18, 
        ref_2.student_id3 as c19, 
        ref_3.student_id as c20, 
        case when (1=1) then ref_2.student_id else ref_2.student_id end
           as c21
      from 
        students as ref_0
            left join students as ref_1
              inner join students as ref_2
              on (ref_1.student_id2 = ref_2.student_id )
            on (((select xxxxxxxx from students3)
                     |
-- 1667961344
 (select ttt from students3)
                    ) 
                or ((1<>1)))
          left join students as ref_3
          on (ref_3.student_id3 is not NULL)
      where ref_0.student_id3 LIKE
-- 1897561770
 (select xxxxxxxx from students3)
          ) as subq_0
where VALUES
-- 449338207
(
    subq_0.c5) |
-- 1486139861
 DATE_FORMAT
-- 1914603038
(
    subq_0.c14,
    subq_0.c18)