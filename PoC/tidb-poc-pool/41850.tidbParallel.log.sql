select  
  ref_5.ttt as c0, 
  case when case when ((ref_5.xxxxxxxx *
-- 1394755390
 ref_3.student_id3) 
            or (subq_1.c3 LIKE
-- 1410627421
 ref_8.ttt)) 
          or (ref_0.student_id3 =
-- 1079835108
 ref_4.student_id2) then subq_1.c1 else subq_1.c1 end
         /
-- 142733666
 ref_4.student_id3 then ref_7.ttt else ref_7.ttt end
     as c1, 
  ref_5.student_id4 as c2, 
  coalesce(ref_12.student_id3,
    ref_3.student_id2) as c3
from 
  students as ref_0
      inner join (select  
              ref_1.xxxxxxxx as c0, 
              ref_1.ttt as c1, 
              ref_1.student_id4 as c2
            from 
              students3 as ref_1
            where ref_1.student_id4 =
-- 1079835108
 ref_1.student_id4) as subq_0
        left join students3 as ref_2
          left join students as ref_3
            inner join students as ref_4
                  left join students3 as ref_5
                  on (ref_5.ttt MOD
-- 280039399
 ref_5.ttt)
                inner join students3 as ref_6
                on (ref_6.ttt OR
-- 1003225617
 ref_5.ttt)
              left join students3 as ref_7
              on (((select xxxxxxxx from students3)
                       >
-- 570219457
 ref_5.xxxxxxxx) 
                  and (ref_7.xxxxxxxx is not NULL))
            on (ref_6.student_id4 <>
-- 2027921911
 ref_3.student_id3)
          on (ref_2.student_id4 = ref_7.student_id4 )
        on (ref_2.xxxxxxxx =
-- 1002395888
 ref_7.ttt)
      on (ref_3.student_id3 XOR
-- 2142449575
 ref_4.student_id2)
    left join students3 as ref_8
        inner join students as ref_9
          right join students3 as ref_10
          on ((EXISTS (
                select  
                    ref_11.student_id4 as c0, 
                    ref_9.student_id as c1, 
                    ref_11.student_id4 as c2, 
                    ref_11.ttt as c3, 
                    ref_10.ttt as c4, 
                    (select xxxxxxxx from students3)
                       as c5, 
                    ref_11.xxxxxxxx as c6
                  from 
                    students3 as ref_11
                  where (1=1))) 
              or (ref_10.ttt XOR
-- 1576497590
 ref_10.ttt))
        on (ref_8.student_id4 = ref_10.student_id4 )
      left join students as ref_12
        inner join (select  
              ref_13.student_id as c0, 
              ref_13.student_id as c1, 
              (select student_id4 from students3)
                 as c2, 
              ref_13.student_id2 as c3, 
              ref_13.student_id3 as c4, 
              ref_13.student_id2 as c5
            from 
              students as ref_13
            where (select xxxxxxxx from students3)
                 XOR
-- 413172218
 null) as subq_1
        on (ref_12.student_id = subq_1.c0 )
      on (ref_10.student_id4 LIKE
-- 1524134083
 subq_1.c4)
    on (ref_4.student_id2 = ref_9.student_id )
where ref_2.ttt <>
-- 2010939250
 VALUES
-- 1989703792
(
    subq_1.c5)