select  
  ref_0.student_id4 as c0, 
  ref_3.student_id2 as c1, 
  subq_1.c0 as c2, 
  ref_1.xxxxxxxx as c3, 
  ref_9.student_id as c4, 
  ref_3.student_id3 as c5, 
  ref_0.ttt as c6, 
  ref_1.xxxxxxxx as c7, 
  ref_16.ttt as c8, 
  ref_0.ttt as c9, 
  (select student_id4 from students3)
     as c10, 
  23 as c11
from 
  students3 as ref_0
            inner join students3 as ref_1
            on (ref_1.student_id4 /
-- 2029489547
 ref_0.student_id4)
          inner join (select  
                ref_2.student_id3 as c0, 
                ref_2.student_id3 as c1, 
                ref_2.student_id2 as c2, 
                (select student_id2 from students)
                   as c3, 
                ref_2.student_id2 as c4
              from 
                students as ref_2
              where ref_2.student_id3 <=
-- 1973586264
 ref_2.student_id) as subq_0
          on (ref_1.xxxxxxxx OR
-- 2045156839
 ref_1.ttt)
        left join students as ref_3
          inner join students3 as ref_4
          on (ref_4.xxxxxxxx <>
-- 972794556
 6)
        on ((31 is NULL) 
            or ((ref_0.xxxxxxxx =
-- 1612870036
 ref_0.xxxxxxxx) 
              or (ref_1.student_id4 is not NULL)))
      inner join (select  
            ref_5.student_id2 as c0, 
            100 as c1, 
            ref_5.student_id2 as c2, 
            ref_5.student_id3 as c3, 
            ref_5.student_id2 as c4
          from 
            students as ref_5
          where (ref_5.student_id is NULL) 
            and (ref_5.student_id3 is NULL)) as subq_1
      on (ref_1.xxxxxxxx <=
-- 1015473649
 ref_0.ttt)
    inner join (select  
            ref_7.student_id4 as c0, 
            (select student_id4 from students3)
               as c1, 
            ref_6.xxxxxxxx as c2, 
            ref_6.student_id4 as c3, 
            ref_7.ttt as c4, 
            ref_8.ttt as c5, 
            ref_8.student_id4 as c6, 
            ref_7.student_id4 as c7, 
            ref_8.student_id4 as c8, 
            ref_6.ttt as c9, 
            ref_6.xxxxxxxx as c10, 
            ref_6.student_id4 as c11, 
            ref_6.student_id4 as c12, 
            ref_6.xxxxxxxx as c13, 
            ref_7.ttt as c14, 
            ref_8.student_id4 as c15, 
            52 as c16, 
            ref_8.ttt as c17, 
            ref_7.ttt as c18, 
            ref_6.ttt as c19
          from 
            students3 as ref_6
              left join students3 as ref_7
                inner join students3 as ref_8
                on (ref_8.student_id4 MOD
-- 2841954
 ref_7.ttt)
              on ((ref_8.student_id4 is NULL) 
                  or (((1=1)) 
                    and ((select ttt from students3)
                         =
-- 999008624
 ref_7.student_id4)))
          where ref_7.xxxxxxxx ||
-- 1542200638
 ref_8.xxxxxxxx) as subq_2
      right join students as ref_9
        inner join students as ref_10
                inner join students3 as ref_11
                on (ref_10.student_id3 is not NULL)
              inner join students as ref_12
                right join students3 as ref_13
                on ((EXISTS (
                      select  
                          ref_14.student_id3 as c0, 
                          ref_14.student_id3 as c1, 
                          ref_14.student_id3 as c2, 
                          ref_13.student_id4 as c3
                        from 
                          students as ref_14
                        where (1<>1))) 
                    or ((ref_12.student_id &&
-- 803274436
 ref_12.student_id3) 
                      and ((1=1))))
              on (ref_11.xxxxxxxx = ref_13.xxxxxxxx )
            inner join students3 as ref_15
            on (ref_15.ttt !=
-- 1480423336
 ref_15.xxxxxxxx)
          right join students3 as ref_16
          on (ref_16.xxxxxxxx *
-- 1640002429
 ref_16.ttt)
        on (ref_11.ttt MOD
-- 429993781
 ref_13.ttt)
      on (VALUES
-- 2136415742
(
            subq_2.c5) XOR
-- 281727883
 ref_11.xxxxxxxx)
    on (subq_1.c3 = subq_2.c0 )
where (ref_16.xxxxxxxx AND
-- 1691576879
 ref_12.student_id2) 
  or (ref_10.student_id3 <
-- 1837592201
 subq_2.c18)