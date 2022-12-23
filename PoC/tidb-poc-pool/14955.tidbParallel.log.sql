select  
  subq_0.c10 as c0, 
  ref_5.ttt as c1, 
  UUID_TO_BIN
-- 1897061151
(
    ref_4.xxxxxxxx,
    subq_1.c3) as c2, 
  ref_5.student_id4 as c3
from 
  (select  
              ref_0.student_id3 as c0, 
              ref_0.student_id2 as c1, 
              ref_0.student_id3 as c2, 
              ref_0.student_id2 as c3, 
              ref_0.student_id2 as c4, 
              ref_0.student_id2 as c5, 
              ref_0.student_id as c6, 
              ref_0.student_id2 as c7, 
              ref_0.student_id3 as c8, 
              ref_0.student_id as c9, 
              ref_0.student_id2 as c10, 
              ref_0.student_id2 as c11, 
              ref_0.student_id as c12
            from 
              students as ref_0
            where (select xxxxxxxx from students3)
                 %
-- 1058371774
 (select ttt from students3)
                ) as subq_0
        inner join students as ref_1
        on ((((select xxxxxxxx from students3)
                   ||
-- 419237027
 subq_0.c7) 
              or ((select xxxxxxxx from students3)
                   OR
-- 90403228
 subq_0.c6)) 
            or ((select xxxxxxxx from students3)
                 ||
-- 2038531336
 null))
      inner join (select  
            ref_2.xxxxxxxx as c0, 
            ref_2.student_id4 as c1, 
            (select ttt from students3)
               as c2, 
            ref_2.xxxxxxxx as c3, 
            ref_2.student_id4 as c4, 
            18 as c5, 
            ref_2.xxxxxxxx as c6, 
            ref_2.xxxxxxxx as c7, 
            ref_2.xxxxxxxx as c8
          from 
            students3 as ref_2
          where (select ttt from students3)
               XOR
-- 2074374581
 ref_2.ttt) as subq_1
      on (ref_1.student_id3 ^
-- 2142068427
 subq_1.c5)
    inner join students as ref_3
            inner join students3 as ref_4
            on (ref_3.student_id2 = ref_4.student_id4 )
          inner join students3 as ref_5
          on (ref_4.ttt <>
-- 2106356264
 ref_3.student_id3)
        right join students3 as ref_6
            right join students3 as ref_7
            on (ref_6.xxxxxxxx >=
-- 268323726
 ref_7.xxxxxxxx)
          right join students as ref_8
              left join students3 as ref_9
              on ((ref_8.student_id3 is NULL) 
                  and (ref_9.ttt =
-- 1984459928
 ref_8.student_id3))
            left join students3 as ref_10
            on ((ref_8.student_id MOD
-- 1420169790
 ref_9.xxxxxxxx) 
                and (ref_9.ttt |
-- 1670325922
 ref_8.student_id3))
          on (ref_7.xxxxxxxx =
-- 130901632
 ref_10.ttt)
        on (ref_6.student_id4 XOR
-- 791018654
 ref_5.xxxxxxxx)
      right join students as ref_11
      on ((1=1))
    on ((select xxxxxxxx from students3)
           &&
-- 1927647495
 (select ttt from students3)
          )
where ((VALUES
-- 546299808
(
        ref_9.ttt) %
-- 2036359196
 54) 
    and (ref_1.student_id is NULL)) 
  or (ref_10.ttt ^
-- 1571667694
 ref_7.ttt)