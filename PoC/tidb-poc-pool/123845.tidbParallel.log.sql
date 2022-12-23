select  
  ref_5.student_id3 as c0
from 
  students as ref_0
      left join students as ref_1
            right join students as ref_2
              left join students as ref_3
                right join students as ref_4
                  inner join students as ref_5
                  on (ref_5.student_id %
-- 137806862
 null)
                on ((1=1))
              on (ref_3.student_id is NULL)
            on (ref_1.student_id3 is NULL)
          left join students as ref_6
          on (ref_1.student_id is NULL)
        left join students3 as ref_7
        on (ref_3.student_id3 /
-- 1350573793
 ref_5.student_id)
      on ((1<>1))
    inner join (select  
            ref_10.student_id4 as c0, 
            ref_10.xxxxxxxx as c1
          from 
            students as ref_8
                inner join students3 as ref_9
                on (((1<>1)) 
                    or ((1=1)))
              right join students3 as ref_10
              on (ref_10.xxxxxxxx &
-- 1984210012
 ref_9.ttt)
          where ref_10.ttt XOR
-- 1376035217
 ref_9.xxxxxxxx) as subq_0
      inner join (select  
            ref_11.student_id4 as c0, 
            ref_11.xxxxxxxx as c1, 
            ref_11.student_id4 as c2, 
            ref_11.xxxxxxxx as c3, 
            ref_11.ttt as c4, 
            ref_11.xxxxxxxx as c5, 
            ref_11.ttt as c6, 
            (select student_id3 from students)
               as c7, 
            ref_11.student_id4 as c8, 
            ref_11.student_id4 as c9, 
            (select xxxxxxxx from students3)
               as c10, 
            ref_11.student_id4 as c11, 
            ref_11.ttt as c12, 
            42 as c13, 
            ref_11.student_id4 as c14, 
            ref_11.student_id4 as c15, 
            ref_11.ttt as c16, 
            ref_11.ttt as c17, 
            ref_11.ttt as c18, 
            ref_11.xxxxxxxx as c19, 
            ref_11.student_id4 as c20, 
            ref_11.student_id4 as c21, 
            ref_11.student_id4 as c22, 
            (select student_id from students)
               as c23, 
            79 as c24, 
            ref_11.ttt as c25
          from 
            students3 as ref_11
          where ref_11.ttt <=
-- 1346811305
 ref_11.xxxxxxxx) as subq_1
      on ((select student_id4 from students3)
             !=
-- 35005211
 subq_1.c1)
    on (subq_1.c17 >=
-- 950390868
 subq_1.c10)
where coalesce(nullif((select student_id from students)
        ,
      subq_1.c7),
    ref_1.student_id3) |
-- 1543324176
 VALUES
-- 571876647
(
    ref_7.ttt)