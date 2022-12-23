select  
  subq_0.c6 as c0, 
  coalesce(subq_0.c8,
    subq_0.c2) as c1, 
  subq_0.c1 as c2, 
  case when subq_0.c2 !=
-- 139863078
 subq_0.c10 then subq_0.c9 else subq_0.c9 end
     as c3, 
  subq_0.c5 as c4, 
  subq_0.c8 as c5
from 
  (select  
        ref_2.xxxxxxxx as c0, 
        ref_3.student_id as c1, 
        ref_0.xxxxxxxx as c2, 
        ref_2.ttt as c3, 
        ref_0.student_id4 as c4, 
        ref_0.ttt as c5, 
        case when ref_1.student_id2 is not NULL then ref_3.student_id3 else ref_3.student_id3 end
           as c6, 
        ref_2.student_id4 as c7, 
        ref_0.xxxxxxxx as c8, 
        ref_4.student_id2 as c9, 
        ref_0.ttt as c10
      from 
        students3 as ref_0
          left join students as ref_1
            right join students3 as ref_2
              right join students as ref_3
                right join students as ref_4
                on ((1<>1))
              on (ref_2.xxxxxxxx *
-- 816664702
 ref_4.student_id2)
            on ((ref_2.ttt <
-- 685549484
 ref_2.ttt) 
                and (ref_2.ttt is NULL))
          on (ref_4.student_id3 is NULL)
      where (EXISTS (
          select  
              ref_6.xxxxxxxx as c0, 
              ref_5.student_id as c1
            from 
              students as ref_5
                right join students3 as ref_6
                  inner join students as ref_7
                  on (1 is not NULL)
                on (ref_2.xxxxxxxx !=
-- 195958573
 ref_0.xxxxxxxx)
            where ref_6.xxxxxxxx XOR
-- 1022450290
 ref_2.xxxxxxxx)) 
        and (((1<>1)) 
          or (ref_2.xxxxxxxx >
-- 94154073
 ref_1.student_id3))) as subq_0
where TIME_FORMAT
-- 2086830222
(
    VALUES
-- 944090200
(
      subq_0.c8),
    subq_0.c1) |
-- 203706802
 subq_0.c1