WITH 
jennifer_0 AS (select  
    ref_0.ttt as c0
  from 
    students3 as ref_0
  where ref_0.xxxxxxxx <
-- 1640002429
 ref_0.ttt), 

jennifer_1 AS (select  
    ref_1.student_id4 as c0, 
    ref_1.xxxxxxxx as c1, 
    ref_1.ttt as c2, 
    ref_1.xxxxxxxx as c3, 
    ref_1.student_id4 as c4, 
    ref_1.student_id4 as c5, 
    ref_1.ttt as c6, 
    nullif(ref_1.ttt,
      ref_1.ttt) as c7, 
    greatest
-- 904728124
(
      ref_1.xxxxxxxx,
      80) as c8, 
    ref_1.ttt as c9
  from 
    students3 as ref_1
  where (((ref_1.student_id4 XOR
-- 429993781
 ref_1.student_id4) 
        or ((1=1))) 
      and (ref_1.ttt ^
-- 231320970
 ref_1.ttt)) 
    or (ref_1.xxxxxxxx <
-- 1759198234
 (select student_id from students)
        ))
select  
    ref_7.c8 as c0, 
    ref_9.xxxxxxxx as c1, 
    ref_11.c3 as c2, 
    BENCHMARK
-- 224588579
(
      case when ((select xxxxxxxx from students3)
               /
-- 944795869
 ref_9.student_id4) 
          and (ref_11.c7 XOR
-- 1923951713
 ref_5.xxxxxxxx) then ref_2.xxxxxxxx else ref_2.xxxxxxxx end
        ,
      LCASE
-- 773560864
(
        (select xxxxxxxx from students3)
          )) as c3, 
    ref_8.c0 as c4, 
    ref_12.student_id3 as c5, 
    ref_2.xxxxxxxx as c6, 
    ref_6.c0 as c7, 
    ref_11.c4 as c8, 
    ref_4.c0 as c9, 
    ref_12.student_id as c10, 
    ref_9.ttt as c11, 
    ref_7.c9 as c12, 
    ref_2.student_id4 as c13, 
    ref_6.c0 as c14, 
    ref_2.student_id4 as c15, 
    ref_7.c5 as c16
  from 
    students3 as ref_2
            right join jennifer_1 as ref_3
              left join jennifer_0 as ref_4
              on ((1=1))
            on (((((ref_3.c2 AND
-- 2129736077
 ref_2.ttt) 
                      or (ref_3.c9 *
-- 166671026
 ref_3.c1)) 
                    and (ref_3.c7 >
-- 519572366
 ref_3.c4)) 
                  and (ref_3.c4 |
-- 1676431362
 (select ttt from students3)
                      )) 
                and (ref_3.c0 is not NULL))
          inner join students3 as ref_5
            left join jennifer_0 as ref_6
            on (ref_5.ttt = ref_6.c0 )
          on ((ref_3.c3 LIKE
-- 1227977990
 ref_2.xxxxxxxx) 
              or (ref_3.c5 !=
-- 1222068158
 ref_5.student_id4))
        inner join jennifer_1 as ref_7
              left join jennifer_0 as ref_8
              on (ref_7.c7 <
-- 63371421
 ref_7.c5)
            left join students3 as ref_9
            on (ref_7.c1 !=
-- 1523398970
 ref_7.c1)
          right join students3 as ref_10
          on (ref_7.c1 XOR
-- 1546274890
 ref_7.c6)
        on (ref_9.student_id4 <>
-- 996689980
 ref_7.c4)
      inner join jennifer_1 as ref_11
        left join students as ref_12
        on ((ref_11.c9 OR
-- 1012432610
 ref_11.c2) 
            and ((1<>1)))
      on (ref_8.c0 = ref_11.c2 )
  where (VALUES
-- 572597864
(
        ref_11.c1) >=
-- 1567617845
 ref_7.c1) 
    or (ref_8.c0 >=
-- 883843424
 ref_5.ttt)
