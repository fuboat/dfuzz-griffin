select  
  subq_0.c1 as c0
from 
  (select  
        ref_1.student_id3 as c0, 
        ref_1.student_id3 as c1
      from 
        students3 as ref_0
          left join students as ref_1
          on (ref_0.ttt AND
-- 60308425
 ref_0.xxxxxxxx)
      where ((ref_1.student_id2 <=
-- 298374069
 ref_0.student_id4) 
          or (ref_0.ttt AND
-- 1579789124
 ref_0.ttt)) 
        or ((((select student_id4 from students3)
                 is not NULL) 
            or (ref_0.ttt AND
-- 60308425
 ref_0.xxxxxxxx)) 
          and ((ref_0.xxxxxxxx &&
-- 180728634
 ref_0.xxxxxxxx) 
            or (((ref_1.student_id %
-- 1170388403
 ref_0.ttt) 
                and ((1=1))) 
              or (ref_1.student_id3 AND
-- 1987563924
 ref_0.xxxxxxxx))))) as subq_0
where subq_0.c0 *
-- 1769130908
 case when ((EXISTS (
          select  
              ref_3.student_id as c0, 
              ref_3.student_id as c1, 
              ref_3.student_id3 as c2
            from 
              students3 as ref_2
                left join students as ref_3
                on ((ref_2.ttt %
-- 522665740
 ref_2.xxxxxxxx) 
                    or (null *
-- 1408492692
 ref_2.ttt))
            where ref_2.student_id4 is not NULL)) 
        and (EXISTS (
          select  
              subq_0.c0 as c0, 
              ref_4.student_id3 as c1, 
              ref_4.student_id3 as c2, 
              subq_0.c0 as c3, 
              87 as c4, 
              ref_4.student_id3 as c5, 
              ref_4.student_id3 as c6, 
              ref_5.xxxxxxxx as c7, 
              ref_5.student_id4 as c8
            from 
              students as ref_4
                left join students3 as ref_5
                on (ref_4.student_id3 = ref_5.student_id4 )
            where ref_5.xxxxxxxx MOD
-- 1863519112
 null))) 
      or ((VALUES
-- 383986452
(
            subq_0.c1) *
-- 1408492692
 TRUNCATE
-- 1468719216
(
            null,
            subq_0.c1)) 
        or ((null XOR
-- 1145336947
 null) 
          and (subq_0.c0 XOR
-- 1523783727
 (select ttt from students3)
              ))) then case when subq_0.c1 <
-- 2060563645
 subq_0.c1 then null else null end
       else case when subq_0.c1 <
-- 2060563645
 subq_0.c1 then null else null end
       end
    