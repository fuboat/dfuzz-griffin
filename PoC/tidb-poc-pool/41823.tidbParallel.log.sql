select  
  case when ((ref_4.xxxxxxxx XOR
-- 1336092622
 subq_0.c4) 
        and ((select xxxxxxxx from students3)
             >=
-- 624549797
 subq_2.c8)) 
      or (subq_0.c9 %
-- 572660336
 ref_8.student_id) then ref_6.student_id2 else ref_6.student_id2 end
     as c0
from 
  (select  
              ref_0.ttt as c0, 
              ref_0.ttt as c1, 
              ref_0.ttt as c2, 
              46 as c3, 
              ref_0.xxxxxxxx as c4, 
              ref_0.ttt as c5, 
              ref_0.student_id4 as c6, 
              ref_0.student_id4 as c7, 
              ref_0.ttt as c8, 
              ref_0.xxxxxxxx as c9, 
              ref_0.xxxxxxxx as c10, 
              ref_0.student_id4 as c11, 
              ref_0.student_id4 as c12, 
              ref_0.xxxxxxxx as c13, 
              ref_0.xxxxxxxx as c14, 
              ref_0.ttt as c15, 
              ref_0.student_id4 as c16
            from 
              students3 as ref_0
            where (((1<>1)) 
                or (ref_0.student_id4 is not NULL)) 
              and ((ref_0.xxxxxxxx >=
-- 624549797
 ref_0.student_id4) 
                or ((ref_0.student_id4 OR
-- 1748806355
 ref_0.student_id4) 
                  or (ref_0.student_id4 OR
-- 241909610
 ref_0.ttt)))) as subq_0
        inner join students as ref_1
        on (null &&
-- 1194953865
 subq_0.c4)
      inner join students as ref_2
          inner join students as ref_3
              left join students3 as ref_4
                inner join students as ref_5
                on ((1=1))
              on ((1<>1))
            inner join students as ref_6
            on (ref_5.student_id = ref_6.student_id )
          on ((select student_id4 from students3)
                 MOD
-- 2009726312
 ref_4.xxxxxxxx)
        left join students3 as ref_7
          inner join students as ref_8
            inner join students3 as ref_9
            on (ref_9.ttt %
-- 1059961393
 ref_9.ttt)
          on (ref_9.xxxxxxxx is NULL)
        on ((1=1))
      on (98 <
-- 1012502954
 ref_4.ttt)
    inner join students3 as ref_10
        right join (select  
              ref_11.student_id2 as c0, 
              ref_12.student_id as c1, 
              ref_11.student_id3 as c2, 
              ref_12.student_id2 as c3, 
              ref_12.student_id3 as c4, 
              ref_12.student_id2 as c5, 
              ref_12.student_id3 as c6, 
              ref_11.student_id as c7
            from 
              students as ref_11
                inner join students as ref_12
                on ((select xxxxxxxx from students3)
                       <>
-- 1823089412
 null)
            where null >=
-- 364319529
 null) as subq_1
        on ((1<>1))
      left join (select distinct 
              ref_13.student_id3 as c0, 
              ref_13.student_id3 as c1, 
              ref_13.student_id3 as c2, 
              (select student_id from students)
                 as c3, 
              69 as c4, 
              ref_13.student_id as c5, 
              ref_13.student_id2 as c6, 
              ref_13.student_id2 as c7, 
              ref_13.student_id as c8, 
              ref_13.student_id2 as c9
            from 
              students as ref_13
            where (select ttt from students3)
                 XOR
-- 478034945
 null) as subq_2
        right join (select  
              ref_14.ttt as c0, 
              ref_14.student_id4 as c1, 
              (select ttt from students3)
                 as c2, 
              ref_14.xxxxxxxx as c3, 
              ref_14.student_id4 as c4, 
              24 as c5, 
              ref_14.ttt as c6, 
              34 as c7, 
              ref_14.ttt as c8, 
              ref_14.ttt as c9, 
              ref_14.student_id4 as c10
            from 
              students3 as ref_14
            where ((1<>1)) 
              or ((ref_14.student_id4 =
-- 555996658
 ref_14.student_id4) 
                and (ref_14.student_id4 <
-- 1012502954
 ref_14.ttt))) as subq_3
        on (subq_2.c7 = subq_3.c1 )
      on (ref_10.student_id4 = subq_2.c0 )
    on (ref_3.student_id3 |
-- 488663950
 ref_1.student_id2)
where VALUES
-- 1942739003
(
    ref_8.student_id3) LIKE
-- 733053144
 subq_0.c8