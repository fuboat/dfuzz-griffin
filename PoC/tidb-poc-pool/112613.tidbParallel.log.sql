select  
  case when ref_2.student_id4 |
-- 257675105
 subq_1.c4 then ref_0.student_id4 else ref_0.student_id4 end
     as c0, 
  ref_2.xxxxxxxx as c1
from 
  students3 as ref_0
              left join students3 as ref_1
              on ((ref_1.xxxxxxxx !=
-- 1315634022
 ref_0.xxxxxxxx) 
                  and ((ref_0.student_id4 =
-- 719346228
 ref_0.ttt) 
                    and (ref_0.student_id4 MOD
-- 2009726312
 ref_1.xxxxxxxx)))
            right join students3 as ref_2
            on (ref_1.student_id4 is NULL)
          left join students as ref_3
          on (ref_0.ttt AND
-- 552910253
 (select ttt from students3)
                )
        inner join (select  
              (select student_id from students)
                 as c0, 
              ref_4.student_id2 as c1, 
              (select student_id4 from students3)
                 as c2, 
              ref_4.student_id as c3, 
              ref_5.student_id as c4, 
              ref_5.student_id as c5, 
              ref_5.student_id as c6, 
              ref_5.student_id3 as c7, 
              ref_4.student_id3 as c8, 
              (select xxxxxxxx from students3)
                 as c9, 
              ref_5.student_id as c10
            from 
              students as ref_4
                right join students as ref_5
                on (ref_4.student_id2 is NULL)
            where (select xxxxxxxx from students3)
                 LIKE
-- 389040743
 null) as subq_0
        on ((1<>1))
      right join (select  
            ref_7.xxxxxxxx as c0, 
            ref_7.xxxxxxxx as c1, 
            (select ttt from students3)
               as c2, 
            ref_6.xxxxxxxx as c3, 
            ref_7.xxxxxxxx as c4, 
            ref_6.ttt as c5, 
            ref_7.ttt as c6, 
            34 as c7, 
            ref_6.ttt as c8, 
            ref_6.ttt as c9, 
            ref_7.ttt as c10, 
            ref_6.xxxxxxxx as c11, 
            ref_6.ttt as c12, 
            (select student_id4 from students3)
               as c13, 
            ref_7.xxxxxxxx as c14, 
            ref_6.xxxxxxxx as c15, 
            ref_6.student_id4 as c16, 
            ref_6.ttt as c17, 
            (select student_id from students)
               as c18, 
            ref_6.student_id4 as c19, 
            ref_7.student_id4 as c20, 
            ref_6.ttt as c21, 
            ref_7.ttt as c22
          from 
            students3 as ref_6
              inner join students3 as ref_7
              on (ref_7.student_id4 is not NULL)
          where (1<>1)) as subq_1
      on ((ref_2.xxxxxxxx is not NULL) 
          or ((ref_0.student_id4 OR
-- 309198987
 subq_0.c9) 
            and (subq_1.c15 |
-- 216588711
 subq_1.c17)))
    inner join students as ref_8
          inner join students3 as ref_9
          on (ref_9.ttt |
-- 1605539862
 ref_9.ttt)
        right join (select  
              ref_10.student_id2 as c0, 
              ref_10.student_id as c1
            from 
              students as ref_10
            where (1<>1)) as subq_2
        on (ref_9.xxxxxxxx *
-- 350322227
 ref_9.xxxxxxxx)
      right join students as ref_11
        left join students3 as ref_12
        on (ref_11.student_id2 = ref_12.student_id4 )
      on (ref_9.ttt !=
-- 1804289383
 ref_9.ttt)
    on (subq_1.c15 LIKE
-- 337453826
 VALUES
-- 998171884
(
          subq_2.c0))
where (ref_9.student_id4 is not NULL) 
  or (((select xxxxxxxx from students3)
         MOD
-- 1369602726
 subq_1.c12) 
    or ((1=1)))