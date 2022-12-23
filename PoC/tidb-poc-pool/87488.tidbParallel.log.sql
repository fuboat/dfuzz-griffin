select  
  subq_0.c0 as c0, 
  ref_4.ttt as c1, 
  case when (((EXISTS (
            select  
                ref_5.student_id4 as c0, 
                (select ttt from students3)
                   as c1, 
                subq_0.c0 as c2, 
                ref_5.xxxxxxxx as c3, 
                ref_4.xxxxxxxx as c4, 
                ref_5.xxxxxxxx as c5, 
                ref_5.xxxxxxxx as c6, 
                ref_4.ttt as c7, 
                ref_5.xxxxxxxx as c8, 
                ref_5.xxxxxxxx as c9, 
                ref_5.ttt as c10
              from 
                students3 as ref_5
              where ref_5.xxxxxxxx is NULL)) 
          and ((select xxxxxxxx from students3)
               ||
-- 1660341662
 (select student_id from students)
              )) 
        or (ref_4.student_id4 MOD
-- 1681345668
 subq_0.c0)) 
      and ((ref_4.ttt *
-- 1536815109
 ref_4.ttt) 
        and ((1<>1))) then subq_0.c0 else subq_0.c0 end
     as c2, 
  ref_4.xxxxxxxx as c3
from 
  (select  
          ref_0.student_id4 as c0
        from 
          students3 as ref_0
        where EXISTS (
          select  
              ref_3.student_id3 as c0, 
              49 as c1, 
              ref_0.student_id4 as c2, 
              ref_3.student_id2 as c3, 
              ref_0.xxxxxxxx as c4, 
              ref_1.student_id2 as c5, 
              ref_3.student_id as c6
            from 
              students as ref_1
                inner join students as ref_2
                  right join students as ref_3
                  on (ref_2.student_id3 = ref_3.student_id )
                on ((ref_3.student_id is NULL) 
                    and (null <=
-- 1137768328
 ref_0.xxxxxxxx))
            where ref_1.student_id &&
-- 1542875900
 ref_0.xxxxxxxx)) as subq_0
    right join students3 as ref_4
    on (subq_0.c0 = ref_4.student_id4 )
where nullif(ref_4.student_id4,
    ref_4.student_id4) ||
-- 384955720
 case when ((ref_4.ttt XOR
-- 1710171034
 ref_4.xxxxxxxx) 
        or (subq_0.c0 <>
-- 1575618491
 VALUES
-- 887528615
(
            ref_4.xxxxxxxx))) 
      or (ref_4.ttt ||
-- 1387533747
 ref_4.xxxxxxxx) then ref_4.xxxxxxxx else ref_4.xxxxxxxx end
    