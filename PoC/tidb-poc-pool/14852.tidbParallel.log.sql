select  
  ref_6.student_id2 as c0, 
  subq_0.c2 as c1, 
  ref_6.student_id as c2, 
  ADDDATE
-- 1565545526
(
    subq_2.c0,
    (select ttt from students3)
      ) as c3, 
  ref_7.ttt as c4
from 
  (select  
            ref_0.student_id2 as c0, 
            ref_0.student_id as c1, 
            ref_0.student_id as c2
          from 
            students as ref_0
          where (ref_0.student_id is NULL) 
            or ((1<>1))) as subq_0
      left join students as ref_1
              inner join students3 as ref_2
              on (ref_1.student_id2 &&
-- 376814809
 ref_2.xxxxxxxx)
            left join students as ref_3
            on (ref_2.ttt >
-- 191983739
 ref_2.ttt)
          left join students3 as ref_4
            inner join students as ref_5
            on (ref_4.student_id4 = ref_5.student_id )
          on ((select ttt from students3)
                 %
-- 374301398
 ref_4.ttt)
        right join students as ref_6
            inner join students3 as ref_7
            on (ref_7.ttt MOD
-- 378769585
 ref_6.student_id2)
          left join students as ref_8
          on ((select student_id from students)
                 /
-- 2123472891
 ref_6.student_id3)
        on (ref_2.xxxxxxxx = ref_7.xxxxxxxx )
      on (ref_4.xxxxxxxx >=
-- 193030291
 ref_3.student_id)
    left join (select  
            ref_9.ttt as c0, 
            ref_9.ttt as c1
          from 
            students3 as ref_9
          where ref_9.student_id4 XOR
-- 1511719909
 ref_9.xxxxxxxx) as subq_1
      left join (select  
              ref_10.xxxxxxxx as c0, 
              ref_10.xxxxxxxx as c1, 
              ref_10.student_id4 as c2, 
              ref_11.student_id3 as c3, 
              ref_11.student_id2 as c4, 
              ref_10.xxxxxxxx as c5, 
              ref_11.student_id2 as c6, 
              ref_11.student_id3 as c7, 
              ref_11.student_id as c8, 
              ref_11.student_id as c9, 
              ref_11.student_id2 as c10, 
              50 as c11
            from 
              students3 as ref_10
                left join students as ref_11
                on ((ref_10.ttt <=
-- 471794716
 ref_10.ttt) 
                    or (ref_10.ttt <
-- 1993184210
 ref_11.student_id))
            where ((ref_10.ttt |
-- 1583176316
 ref_10.xxxxxxxx) 
                or (ref_10.ttt OR
-- 580661806
 ref_11.student_id3)) 
              and (EXISTS (
                select  
                    ref_12.student_id2 as c0, 
                    ref_11.student_id2 as c1, 
                    ref_10.student_id4 as c2
                  from 
                    students as ref_12
                  where ref_10.xxxxxxxx MOD
-- 2041555027
 ref_10.xxxxxxxx))) as subq_2
        right join students3 as ref_13
          left join students as ref_14
          on ((ref_14.student_id2 is NULL) 
              or (ref_13.xxxxxxxx <=
-- 210952087
 (select xxxxxxxx from students3)
                  ))
        on ((ref_14.student_id is NULL) 
            or (ref_13.ttt AND
-- 1140693564
 subq_2.c6))
      on (subq_2.c9 <
-- 2014387948
 subq_2.c11)
    on (case when ref_13.xxxxxxxx AND
-- 1464793803
 ref_7.ttt then (select ttt from students3)
             else (select ttt from students3)
             end
           is NULL)
where nullif(ref_13.ttt,
    subq_1.c1) /
-- 1792534373
 VALUES
-- 1195171891
(
    ref_4.ttt)