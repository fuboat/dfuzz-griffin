select  
  SLEEP
-- 1133502101
(
    pow
-- 1226788731
(
      case when subq_0.c4 is not NULL then subq_0.c17 else subq_0.c17 end
        ,
      case when ((1=1)) 
          and (ref_5.student_id2 is NULL) then (select ttt from students3)
           else (select ttt from students3)
           end
        )) as c0, 
  ref_4.xxxxxxxx as c1, 
  case when ref_5.student_id2 is not NULL then ref_5.student_id3 else ref_5.student_id3 end
     as c2, 
  ref_5.student_id2 as c3, 
  ref_6.student_id2 as c4
from 
  (select  
          ref_0.ttt as c0, 
          ref_2.student_id3 as c1, 
          ref_0.student_id4 as c2, 
          ref_2.student_id2 as c3, 
          (select xxxxxxxx from students3)
             as c4, 
          (select student_id3 from students)
             as c5, 
          ref_2.student_id3 as c6, 
          ref_2.student_id as c7, 
          ref_2.student_id3 as c8, 
          ref_1.student_id3 as c9, 
          ref_1.student_id2 as c10, 
          ref_0.ttt as c11, 
          ref_2.student_id as c12, 
          (select student_id3 from students)
             as c13, 
          ref_1.student_id3 as c14, 
          53 as c15, 
          ref_2.student_id3 as c16, 
          case when ref_1.student_id <>
-- 1597130004
 ref_0.xxxxxxxx then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             as c17, 
          ref_2.student_id3 as c18
        from 
          students3 as ref_0
            left join students as ref_1
              inner join students as ref_2
              on (ref_2.student_id3 !=
-- 346034021
 ref_2.student_id2)
            on (ref_0.xxxxxxxx %
-- 643434610
 ref_0.ttt)
        where (EXISTS (
            select  
                8 as c0, 
                ref_2.student_id as c1, 
                ref_3.ttt as c2, 
                ref_0.ttt as c3, 
                ref_2.student_id2 as c4, 
                ref_1.student_id2 as c5, 
                ref_3.ttt as c6, 
                ref_2.student_id3 as c7, 
                ref_1.student_id3 as c8, 
                ref_1.student_id3 as c9, 
                ref_1.student_id3 as c10, 
                ref_2.student_id2 as c11
              from 
                students3 as ref_3
              where ref_3.ttt =
-- 49922390
 ref_1.student_id)) 
          or (ref_0.xxxxxxxx /
-- 1374967925
 ref_0.xxxxxxxx)) as subq_0
    left join students3 as ref_4
      inner join students as ref_5
        inner join students as ref_6
        on ((null >
-- 1618544319
 null) 
            or (ref_6.student_id OR
-- 1481562295
 null))
      on ((ref_4.ttt &&
-- 1773227968
 ref_5.student_id) 
          or (ref_5.student_id2 /
-- 1055798844
 ref_6.student_id3))
    on (ref_5.student_id2 XOR
-- 530664456
 subq_0.c9)
where case when ((subq_0.c17 |
-- 1010437863
 subq_0.c0) 
        and ((1<>1))) 
      or (subq_0.c14 is not NULL) then VALUES
-- 712356213
(
      subq_0.c11) else VALUES
-- 712356213
(
      subq_0.c11) end
     *
-- 1476931541
 subq_0.c4