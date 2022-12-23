select  
  subq_0.c1 as c0, 
  round
-- 574105782
(
    NULLIF
-- 1997447975
(
      subq_0.c0,
      case when (1<>1) then null else null end
        ),
    case when subq_0.c0 <
-- 2076532804
 subq_0.c1 then subq_0.c1 else subq_0.c1 end
      ) as c1
from 
  (select  
        ref_5.student_id as c0, 
        ref_3.xxxxxxxx as c1
      from 
        students as ref_0
            inner join students3 as ref_1
            on (ref_1.ttt XOR
-- 1913338638
 ref_1.xxxxxxxx)
          right join students as ref_2
            right join students3 as ref_3
              right join students3 as ref_4
                right join students as ref_5
                on (ref_5.student_id &&
-- 970339393
 ref_4.student_id4)
              on (ref_4.xxxxxxxx %
-- 141399827
 ref_3.xxxxxxxx)
            on (ref_2.student_id3 = ref_4.student_id4 )
          on ((ref_3.xxxxxxxx /
-- 1469055179
 (select student_id4 from students3)
                  ) 
              and (null ||
-- 214837886
 ref_3.xxxxxxxx))
      where ((1=1)) 
        or (EXISTS (
          select  
              ref_0.student_id as c0, 
              ref_5.student_id as c1, 
              ref_3.xxxxxxxx as c2, 
              34 as c3, 
              ref_0.student_id3 as c4, 
              ref_2.student_id as c5, 
              ref_1.xxxxxxxx as c6, 
              ref_0.student_id2 as c7, 
              ref_6.ttt as c8, 
              ref_6.student_id4 as c9, 
              ref_4.ttt as c10
            from 
              students3 as ref_6
            where ref_6.ttt *
-- 820660735
 ref_6.student_id4))) as subq_0
where VALUES
-- 1321828873
(
    subq_0.c1) &
-- 1926700989
 case when (1<>1) then subq_0.c1 else subq_0.c1 end
    